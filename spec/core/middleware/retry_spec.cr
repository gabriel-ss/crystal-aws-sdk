require "../../spec_helper"
require "openssl"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/retry"
require "../../../src/aws-sdk/core/middleware/request_checksum"
require "../../../src/aws-sdk/core/middleware/response_checksum"
require "../../../src/aws-sdk/core/middleware/signing"
require "../../../src/aws-sdk/core/checksums/algorithm"
require "../../../src/aws-sdk/core/retryable_file_body"

# Which outcomes are retried, how long the loop waits, and what each attempt
# sends. The retry budget and the adaptive limiter are in retry_budget_spec.cr.

private alias SilentRetry = MiddlewareSpecHelpers::SilentRetry
private alias TestBucket = AWS::RetryTokenBucket

# `OpenSSL::SSL::Error` needs a real SSL pointer to construct; this subclass
# keeps the type and takes a plain message.
private class FakeSSLError < ::OpenSSL::SSL::Error
  @error = ::OpenSSL::SSL::ErrorType::NONE
  @underlying_eof = false

  def initialize(message : String)
    @message = message
  end
end

# Records the backoff each retry asks for, without waiting.
private class CaptureSleepMiddleware < AWS::RetryMiddleware
  getter sleeps = [] of Time::Span

  protected def cancellable_sleep(context : AWS::Middleware::Context, duration : Time::Span) : Nil
    @sleeps << duration
  end
end

# A fixed backoff that doubles per retry, so sleeps can be asserted exactly.
private class FixedBackoffMiddleware < CaptureSleepMiddleware
  BACKOFF = 700.milliseconds

  def backoff_delay(attempt : Int32) : Time::Span
    BACKOFF * (1 << attempt)
  end
end

# A microsecond base backoff makes computed backoff easy to tell apart from
# second-scale Retry-After hints.
private def capture_retry(max_retries = 3)
  CaptureSleepMiddleware.new(max_retries: max_retries, base_backoff: 1.microsecond)
end

private def fast_retry(max_retries = 2)
  AWS::RetryMiddleware.new(max_retries: max_retries, base_backoff: 1.microsecond)
end

# An RPC v2 CBOR error response: `__type` and `message` in a CBOR map.
private def cbor_error_response(status : Int32, type : String, extra_headers = HTTP::Headers.new) : HTTP::Client::Response
  io = IO::Memory.new
  encoder = AWS::Core::CBOR::Encoder.new(io)
  encoder.write_map_start(2)
  encoder.write("__type")
  encoder.write(type)
  encoder.write("message")
  encoder.write("slow down")
  headers = HTTP::Headers{"smithy-protocol" => "rpc-v2-cbor", "Content-Type" => "application/cbor"}
  headers.merge!(extra_headers)
  HTTP::Client::Response.new(HTTP::Status.new(status), headers: headers, body: String.new(io.to_slice))
end

private def fixture_context(body : IO? = nil)
  MiddlewareSpecHelpers.context(method: body ? "POST" : "GET", body: body)
end

private def streaming_context(body : IO? = nil) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "PUT", path: "/key", body: body, traits: AWS::Middleware::OperationTraits.new(request_streaming: true))
end

# S3 `PutObject` allows a nil body; nil is trivially replayable, so the retry
# loop applies.
private def streaming_nil_body_context
  MiddlewareSpecHelpers.context(method: "POST", traits: AWS::Middleware::OperationTraits.new(request_streaming: true))
end

# An operation whose responses `ResponseChecksumMiddleware` validates.
private def checksum_context
  MiddlewareSpecHelpers.context(traits: AWS::Middleware::OperationTraits.new(
    response_checksum_algorithms: ["SHA256"],
    validate_response_checksum: true,
  ))
end

# A streaming upload with a caller-chosen checksum, which goes in a trailer.
private def make_context(body : ::IO) : ::AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "PUT", path: "/probe", body: body, traits: AWS::Middleware::OperationTraits.new(
    request_checksum_algorithm: "SHA256",
    request_streaming: true,
  ))
end

# Reads the whole body, as `HTTP::Client.exec` does when sending.
private def drain_body(request : HTTP::Request) : String
  body = request.body
  return "" unless body.is_a?(IO)
  body.gets_to_end
end

# Retry -> ResponseChecksum -> terminal returning `producer`'s response per attempt.
private def chained_call(retry_mw : AWS::RetryMiddleware, ctx : AWS::Middleware::Context, &producer : Int32 -> HTTP::Client::Response)
  checksum_mw = AWS::ResponseChecksumMiddleware.new
  attempt = 0
  terminal = ->(_inner_ctx : AWS::Middleware::Context) {
    attempt += 1
    producer.call(attempt)
  }
  inner = ->(c : AWS::Middleware::Context) { checksum_mw.call(c, terminal) }
  retry_mw.call(ctx, inner)
end

describe AWS::RetryMiddleware do
  it "returns a successful response without retrying" do
    calls = 0
    response = fast_retry.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
      calls += 1
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    })

    calls.should eq(1)
    response.status_code.should eq(200)
  end

  it "retries on each retryable status code up to max_retries" do
    # 408 is retried, as in Boto3, Go v2 and Java v2.
    {408, 429, 500, 502, 503, 504}.each do |status|
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(status), body: "")
      })

      calls.should eq(3) # initial + 2 retries
    end
  end

  it "does not retry on non-retryable status codes" do
    {400, 401, 403, 404, 422}.each do |status|
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(status), body: "")
      })

      calls.should eq(1)
    end
  end

  it "retries on transient OpenSSL::SSL::Error (TLS handshake hiccup) and eventually re-raises" do
    calls = 0
    expect_raises(FakeSSLError) do
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        raise FakeSSLError.new("handshake reset")
      })
    end

    calls.should eq(3)
  end

  it "retries on transient IO::Error and eventually re-raises" do
    calls = 0
    expect_raises(IO::Error) do
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        raise IO::Error.new("connection refused")
      })
    end

    calls.should eq(3)
  end

  it "increments context.attempt across retries" do
    attempts = [] of Int32
    fast_retry(max_retries: 2).call(fixture_context, ->(ctx : AWS::Middleware::Context) {
      attempts << ctx.attempt
      HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
    })

    attempts.should eq([0, 1, 2])
  end

  describe "OperationTimeoutError handling" do
    it "retries an attempt-level OperationTimeoutError" do
      # Each attempt gets a fresh attempt deadline.
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        if calls < 3
          raise AWS::OperationTimeoutError.new(:attempt, 1.second, 2.seconds)
        end
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
      calls.should eq(3)
    end

    it "does NOT retry an operation-level OperationTimeoutError" do
      # The operation deadline is the caller's total budget; retrying past it
      # would defeat it.
      calls = 0
      expect_raises(AWS::OperationTimeoutError) do
        fast_retry(max_retries: 4).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          calls += 1
          raise AWS::OperationTimeoutError.new(:operation, 1.second, 2.seconds)
        })
      end
      calls.should eq(1)
    end
  end

  describe "AWS error-code-aware retries" do
    it "retries on a 4xx whose JSON envelope carries a retryable __type" do
      {"ThrottlingException", "ProvisionedThroughputExceededException",
       "RequestLimitExceeded", "TooManyRequestsException", "SlowDown"}.each do |code|
        calls = 0
        fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          calls += 1
          HTTP::Client::Response.new(HTTP::Status.new(400), body: %({"__type":"#{code}","message":"slow down"}))
        })

        calls.should eq(3), "expected retries on #{code}"
      end
    end

    it "retries on a 4xx whose RPC v2 CBOR body carries a throttling __type" do
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        cbor_error_response(400, "com.amazonaws.example#ThrottlingException")
      })
      calls.should eq(3)
    end

    it "ignores X-Amzn-Errortype on an RPC v2 CBOR response, as the protocol requires" do
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        cbor_error_response(400, "com.amazonaws.example#ValidationException", HTTP::Headers{"X-Amzn-Errortype" => "ThrottlingException"})
      })
      calls.should eq(1)
    end

    it "takes a query-compatible RPC v2 CBOR error's code from x-amzn-query-error" do
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        cbor_error_response(400, "com.amazonaws.example#SomeModeledError", HTTP::Headers{"x-amzn-query-error" => "Throttling;Sender"})
      })
      calls.should eq(3)
    end

    it "retries on a 4xx whose JSON envelope carries a `code` key (awsQuery JSON variant)" do
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(400), body: %({"code":"Throttling","message":"too fast"}))
      })

      calls.should eq(3)
    end

    it "retries when the X-Amzn-Errortype header advertises a throttle (restJson1)" do
      calls = 0
      headers = HTTP::Headers{"X-Amzn-Errortype" => "ThrottlingException:http://internal.amazon.com/coral/throttle/"}
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(400), headers: headers, body: "")
      })

      calls.should eq(3)
    end

    it "normalizes X-Amzn-Errortype with smithy.api# namespace prefix" do
      # Qualified shape IDs (`smithy.api#TooManyRequestsException`) are
      # stripped to the bare name; `TooManyRequestsException` does not match the
      # `Throttl` prefix fallback, so this depends on the stripping.
      calls = 0
      headers = HTTP::Headers{"X-Amzn-Errortype" => "smithy.api#TooManyRequestsException"}
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(400), headers: headers, body: "")
      })

      calls.should eq(3)
    end

    it "retries on a 4xx whose XML error envelope carries a retryable Code" do
      body = <<-XML
        <ErrorResponse>
          <Error>
            <Code>Throttling</Code>
            <Message>Rate exceeded</Message>
          </Error>
        </ErrorResponse>
        XML

      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(400), body: body)
      })

      calls.should eq(3)
    end

    it "retries on a namespace-prefixed XML error envelope (STS sts:Code)" do
      # STS awsQuery errors use prefixed elements (`<sts:Code>`); matching uses
      # `AWS::Core::XML.local_name`.
      body = <<-XML
        <sts:ErrorResponse xmlns:sts="https://sts.amazonaws.com/doc/2011-06-15/">
          <sts:Error>
            <sts:Code>Throttling</sts:Code>
            <sts:Message>Rate exceeded</sts:Message>
          </sts:Error>
        </sts:ErrorResponse>
        XML

      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(400), body: body)
      })

      calls.should eq(3)
    end

    it "matches any `Throttl…`-prefixed code (service-specific variants)" do
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(400), body: %({"__type":"ThrottlingExceptionXYZ"}))
      })

      calls.should eq(3)
    end

    # Clock-skew and signature codes retry once per operation: SigningMiddleware
    # records the offset and the retry re-signs. A repeat failure is terminal so
    # bad credentials surface immediately.
    it "retries once on each clock-skew and signature code, then surfaces the response" do
      {"RequestTimeTooSkewed", "RequestExpired", "SignatureDoesNotMatch",
       "InvalidSignatureException", "AuthFailure", "RequestInTheFuture"}.each do |code|
        calls = 0
        response = fast_retry(max_retries: 5).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          calls += 1
          HTTP::Client::Response.new(HTTP::Status.new(403), body: %({"__type":"#{code}"}))
        })
        calls.should eq(2), "expected one retry on #{code}"
        response.status_code.should eq(403)
      end
    end

    it "still allows the skew retry after a transient 5xx consumed the first retry slot" do
      # The cap is one skew retry per operation, not "only on attempt 0".
      calls = 0
      fast_retry(max_retries: 5).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        case calls
        when 1 then HTTP::Client::Response.new(HTTP::Status.new(500), body: "")
        when 2 then HTTP::Client::Response.new(HTTP::Status.new(403), body: %({"__type":"RequestTimeTooSkewed"}))
        else        HTTP::Client::Response.new(HTTP::Status.new(200), body: "{}")
        end
      })
      calls.should eq(3)
    end

    it "does not retry on a 4xx whose error code is non-retryable" do
      {"ValidationException", "AccessDeniedException", "ResourceNotFoundException"}.each do |code|
        calls = 0
        fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          calls += 1
          HTTP::Client::Response.new(HTTP::Status.new(400), body: %({"__type":"#{code}"}))
        })

        calls.should eq(1), "should not retry on #{code}"
      end
    end

    it "does not retry on a 4xx with an unparseable body" do
      calls = 0
      fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(400), body: "not json or xml")
      })

      calls.should eq(1)
    end

    it "leaves the response body intact for the caller after a retry decision" do
      body = %({"__type":"ValidationException","message":"bad input"})
      response = fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(400), body: body)
      })

      response.body.should eq(body)
    end

    # Sent as a 400, which is otherwise final. S3 answers a stalled upload with
    # `RequestTimeout`.
    %w[RequestTimeout RequestTimeoutException IDPCommunicationError].each do |code|
      it "retries a 400 #{code}" do
        calls = 0
        response = fast_retry(max_retries: 2).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          calls += 1
          calls == 1 ? HTTP::Client::Response.new(400, body: "<Error><Code>#{code}</Code></Error>") : HTTP::Client::Response.new(200, body: "")
        })
        response.status_code.should eq(200)
        calls.should eq(2)
      end
    end

    it "retries on a modeled @retryable error code from OperationTraits" do
      # Smithy `@retryable` codes (e.g. MediaConnect's 409 `ConflictException`)
      # arrive via `OperationTraits#retryable_error_codes`; neither the status
      # nor the built-in code list would retry this.
      ctx = AWS::Middleware::Context.new(
        request: HTTP::Request.new("POST", "/"),
        endpoint: URI.parse("https://example.amazonaws.com"),
        service: "test",
        region: "us-east-1",
        operation: "CreateBridge",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        ),
        traits: AWS::Middleware::OperationTraits.new(
          retryable_error_codes: Set(String){"ConflictException"},
        ),
      )
      calls = 0
      fast_retry(max_retries: 2).call(ctx, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(409), body: %({"__type":"ConflictException"}))
      })

      calls.should eq(3)
    end

    it "classifies a modeled @retryable(throttling: true) code as throttling" do
      # Status 400, so only the modeled sets make it retryable; distinct costs
      # tell throttling from transient.
      ctx = AWS::Middleware::Context.new(
        request: HTTP::Request.new("POST", "/"),
        endpoint: URI.parse("https://example.amazonaws.com"),
        service: "test",
        region: "us-east-1",
        operation: "ModeledThrottle",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        ),
        traits: AWS::Middleware::OperationTraits.new(
          retryable_error_codes: Set(String){"FleetCapacityExceeded"},
          throttling_error_codes: Set(String){"FleetCapacityExceeded"},
        ),
      )
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0, throttling_cost: 9.0, retry_cost: 3.0)
      mw = AWS::RetryMiddleware.new(max_retries: 1, base_backoff: 1.microsecond, token_bucket: bucket)
      calls = 0
      mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(400), body: %({"__type":"FleetCapacityExceeded"}))
      })
      calls.should eq(2)
      bucket.available_tokens.should eq(91.0)
    end
  end

  describe ".response_retryable? (class-method seam for AWS::Auth.with_retry)" do
    # Used by `AWS::Auth.with_retry` for credential-refresh calls; reads the
    # error code with the same precedence as the instance classifier, headers
    # included.

    it "retries a 400 carrying X-Amzn-Errortype: ThrottlingException with no body" do
      # `X-Amzn-Errortype` without a body (e.g. gateway throttles) still retries.
      response = ::HTTP::Client::Response.new(
        400,
        body: "",
        headers: ::HTTP::Headers{"X-Amzn-Errortype" => "ThrottlingException"},
      )
      AWS::RetryMiddleware.response_retryable?(response).should be_true
    end

    it "normalizes the URN-suffixed errortype form" do
      # Smithy permits `<Code>:https://example.com/error.html`. `SlowDown` is
      # matched by exact name, so this depends on dropping the suffix.
      response = ::HTTP::Client::Response.new(
        400,
        body: "",
        headers: ::HTTP::Headers{"X-Amzn-Errortype" => "SlowDown:https://example.com/error.html"},
      )
      AWS::RetryMiddleware.response_retryable?(response).should be_true
    end

    it "retries a 400 whose RPC v2 CBOR body carries a throttling __type" do
      AWS::RetryMiddleware.response_retryable?(cbor_error_response(400, "com.amazonaws.example#ThrottlingException")).should be_true
      AWS::RetryMiddleware.response_retryable?(cbor_error_response(400, "com.amazonaws.example#ValidationException")).should be_false
    end

    it "does NOT retry a 400 with a non-transient X-Amzn-Errortype" do
      # Only transient codes retry.
      response = ::HTTP::Client::Response.new(
        400,
        body: "",
        headers: ::HTTP::Headers{"X-Amzn-Errortype" => "ValidationException"},
      )
      AWS::RetryMiddleware.response_retryable?(response).should be_false
    end
  end

  describe "backoff" do
    it "grows the backoff with each retry" do
      mw = FixedBackoffMiddleware.new(max_retries: 3)
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
      })
      mw.sleeps.should eq([700.milliseconds, 1400.milliseconds, 2800.milliseconds])
    end

    it "default max_retries = 2 (3 attempts total — matches AWS SDK standard mode)" do
      # Standard mode: 3 attempts total (Go v2 DefaultMaxAttempts, smithy-typescript
      # DEFAULT_MAX_ATTEMPTS).
      AWS::RetryMiddleware::DEFAULT_MAX_RETRIES.should eq(2)
      mw = AWS::RetryMiddleware.new(base_backoff: 1.microsecond) # default max_retries
      attempts = 0
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        attempts += 1
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
      })
      attempts.should eq(3)
    end

    it "distributes uniformly over [0, BACKOFF_MAX] in the saturated regime" do
      # The exponential term is clamped to BACKOFF_MAX before jitter is applied,
      # so saturated samples are uniform (mean about BACKOFF_MAX/2) rather than
      # piled up at the cap.
      mw = AWS::RetryMiddleware.new
      samples = (1..1000).map { mw.backoff_delay(30).total_seconds }
      mean = samples.sum / samples.size
      max = AWS::RetryMiddleware::BACKOFF_MAX.total_seconds
      samples.max.should be <= max
      mean.should be_close(max / 2, max * 0.2)
    end

    it "caps the shift at 30 so high attempt counts don't overflow Int32 negative" do
      # `1 << 31` overflows Int32 to a negative span, which `sleep` treats as
      # zero; reachable with e.g. `AWS_MAX_ATTEMPTS=35`.
      mw = AWS::RetryMiddleware.new(max_retries: 35, base_backoff: 1.microsecond)
      (28..34).each do |attempt|
        100.times do
          span = mw.backoff_delay(attempt)
          span.should be >= Time::Span.zero
        end
      end
    end
  end

  describe "Retry-After honoring" do
    it "uses Retry-After seconds form instead of the computed backoff" do
      mw = capture_retry(max_retries: 2)
      calls = 0
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        headers = HTTP::Headers{"Retry-After" => "3"}
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: headers)
      })

      # Both sleeps use the 3s hint, not the microsecond base backoff.
      calls.should eq(3)
      mw.sleeps.size.should eq(2)
      mw.sleeps.each(&.should(eq(3.seconds)))
    end

    it "uses Retry-After HTTP-date form (relative to wall clock)" do
      # About 5s out; the wall clock can't be pinned, so the window is loose.
      future = Time.utc + 5.seconds
      mw = capture_retry(max_retries: 1)
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        headers = HTTP::Headers{"Retry-After" => Time::Format::HTTP_DATE.format(future)}
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: headers)
      })

      mw.sleeps.size.should eq(1)
      mw.sleeps[0].should be > 3.seconds
      mw.sleeps[0].should be <= 5.seconds
    end

    it "measures an HTTP-date Retry-After against the server's Date header" do
      # Both dates are far from the local clock; only their difference counts.
      server_now = Time.utc(2030, 1, 1)
      mw = capture_retry(max_retries: 1)
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        headers = HTTP::Headers{
          "Date"        => Time::Format::HTTP_DATE.format(server_now),
          "Retry-After" => Time::Format::HTTP_DATE.format(server_now + 3.seconds),
        }
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: headers)
      })

      mw.sleeps.should eq([3.seconds])
    end

    it "clamps a large hint in either header to backoff + RETRY_AFTER_HEADROOM" do
      # As Go's `adjustForRetryAfterHeader` does.
      {
        HTTP::Headers{"Retry-After" => "3600"},
        HTTP::Headers{"X-Amz-Retry-After" => "300000"},
      }.each do |headers|
        mw = FixedBackoffMiddleware.new(max_retries: 1)
        mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: headers)
        })
        mw.sleeps.should eq([FixedBackoffMiddleware::BACKOFF + AWS::RetryMiddleware::RETRY_AFTER_HEADROOM])
      end
    end

    it "clamps a small Retry-After hint UP to the jittered local backoff" do
      # A hint below the jittered backoff is raised to it, so a fleet given the
      # same short hint does not retry in lockstep.
      mw = capture_retry
      hint = 1.second
      backoff = 3.seconds
      mw.clamp_retry_after(hint, backoff).should eq(backoff)
      mw.clamp_retry_after(4.seconds, backoff).should eq(4.seconds)
      mw.clamp_retry_after(30.seconds, backoff).should eq(backoff + AWS::RetryMiddleware::RETRY_AFTER_HEADROOM)
      mw.clamp_retry_after(nil, backoff).should eq(backoff)
    end

    it "sleeps the computed backoff for a zero, past or malformed Retry-After" do
      past = Time::Format::HTTP_DATE.format(Time.utc - 5.minutes)
      {"0", past, "not-a-number-or-date"}.each do |hint|
        mw = FixedBackoffMiddleware.new(max_retries: 1)
        mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: HTTP::Headers{"Retry-After" => hint})
        })
        mw.sleeps.should eq([FixedBackoffMiddleware::BACKOFF]), "unexpected sleep for #{hint}"
      end
    end

    # `X-Amz-Retry-After` (integer milliseconds) takes precedence over the
    # standard `Retry-After` (seconds or HTTP-date).

    it "honors X-Amz-Retry-After in milliseconds" do
      mw = capture_retry(max_retries: 1)
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        headers = HTTP::Headers{"X-Amz-Retry-After" => "2500"}
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: headers)
      })
      mw.sleeps.size.should eq(1)
      mw.sleeps[0].should eq(2500.milliseconds)
    end

    it "prefers X-Amz-Retry-After over Retry-After when both are present" do
      mw = capture_retry(max_retries: 1)
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        headers = HTTP::Headers{
          "X-Amz-Retry-After" => "1500",
          "Retry-After"       => "30",
        }
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: headers)
      })
      mw.sleeps.size.should eq(1)
      mw.sleeps[0].should eq(1500.milliseconds)
    end

    it "falls back to Retry-After when X-Amz-Retry-After is malformed" do
      mw = capture_retry(max_retries: 1)
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        headers = HTTP::Headers{
          "X-Amz-Retry-After" => "not-an-integer",
          "Retry-After"       => "4",
        }
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: headers)
      })
      mw.sleeps.size.should eq(1)
      mw.sleeps[0].should eq(4.seconds)
    end

    it "does NOT carry a Retry-After hint forward to a subsequent transport-error retry" do
      # The transport-error retry has no header, so its backoff is computed,
      # not the previous response's hint.
      mw = capture_retry(max_retries: 3)
      calls = 0
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        case calls
        when 1
          headers = HTTP::Headers{"Retry-After" => "10"}
          HTTP::Client::Response.new(HTTP::Status.new(503), body: "", headers: headers)
        when 2
          raise IO::Error.new("transient")
        else
          HTTP::Client::Response.new(HTTP::Status::OK, body: "")
        end
      })

      mw.sleeps.size.should eq(2)
      # The 10s hint is clamped to about RETRY_AFTER_HEADROOM.
      mw.sleeps[0].should be >= AWS::RetryMiddleware::RETRY_AFTER_HEADROOM
      mw.sleeps[0].should be <= (AWS::RetryMiddleware::RETRY_AFTER_HEADROOM + 1.second)
      mw.sleeps[1].should be < 1.millisecond # computed, not stale hint
    end
  end

  describe "cancellation during backoff" do
    it "bails immediately when register_waiter races against cancel" do
      # `register_waiter` returns false for an already-cancelled handle; the
      # middleware must bail then rather than sleep out the 30s backoff.
      handle = AWS::CancellationHandle.new
      handle.cancel!
      context = fixture_context
      context.scope.push_cancel_handle(handle)
      mw = AWS::RetryMiddleware.new(max_retries: 5, base_backoff: 30.seconds)
      elapsed = Time.measure do
        expect_raises(AWS::RequestCancelledError) do
          mw.call(context, ->(_ctx : AWS::Middleware::Context) {
            HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
          })
        end
      end
      elapsed.should be < 1.second
    end

    it "cancellable_sleep wakes on the operation-scoped cancel flag even after the handle was popped" do
      # OperationTimeoutMiddleware pops its handle right after timing out, so
      # backoff also waits on the operation scope's cancel flag, which fires
      # with no handles installed.
      context = fixture_context
      spawn do
        sleep 20.milliseconds
        context.scope.cancel!
      end
      mw = AWS::RetryMiddleware.new(max_retries: 5, base_backoff: 30.seconds)
      elapsed = Time.measure do
        expect_raises(AWS::RequestCancelledError) do
          mw.call(context, ->(_ctx : AWS::Middleware::Context) {
            HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
          })
        end
      end
      elapsed.should be < 1.second
    end
  end

  describe "streaming requests" do
    it "forwards a single attempt when traits.request_streaming? and body is genuinely non-replayable" do
      call_count = 0
      retry_mw = AWS::RetryMiddleware.new

      # A pipe cannot rewind, so there is no retry.
      pipe_reader, _pipe_writer = IO.pipe
      context = streaming_context(pipe_reader)

      response = retry_mw.call(context, ->(_c : AWS::Middleware::Context) {
        call_count += 1
        ::HTTP::Client::Response.new(503, body: "")
      })

      call_count.should eq(1)
      response.status_code.should eq(503)
      context.attempt.should eq(0)
    end

    it "retries a streaming request when the body is rewindable" do
      # Each attempt reads its own `IO::Memory.dup` (shared buffer,
      # independent position) from `ctx.request.body`.
      body = IO::Memory.new("payload-data")
      retry_mw = AWS::RetryMiddleware.new(max_retries: 2, base_backoff: 1.microsecond)
      context = streaming_context(body)

      observed_lengths = [] of Int32
      call_count = 0
      retry_mw.call(context, ->(ctx : AWS::Middleware::Context) {
        call_count += 1
        attempt_body = ctx.request.body.as(::IO)
        observed_lengths << attempt_body.gets_to_end.bytesize
        ::HTTP::Client::Response.new(503, body: "")
      })

      call_count.should eq(3) # initial + 2 retries
      observed_lengths.should eq([12, 12, 12])
    end

    it "engages the retry loop for a nil-body streaming request that hits 5xx" do
      calls = 0
      mw = AWS::RetryMiddleware.new(max_retries: 2, base_backoff: 1.microsecond)
      mw.call(streaming_nil_body_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
      })
      calls.should eq(3)
    end
  end

  # Once the user's block has the response stream (`response_consumed`), failures
  # are terminal: a retry would run the block again on top of partial output.
  describe "Context#response_consumed" do
    it "DOES retry an AWS::ServiceError raised BEFORE response_consumed flips true (streaming 503)" do
      # The streaming dispatcher raises `ServiceError` for a non-2xx before the
      # user's block runs, so `response_consumed` is still false and the error is
      # classified like any response.
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond)
      ctx = fixture_context
      calls = 0

      response = mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        calls += 1
        if calls == 1
          raise AWS::ServiceError.new(
            "slow down",
            aws_error_code: "SlowDown",
            http_status_code: 503,
          )
        else
          HTTP::Client::Response.new(HTTP::Status::OK, body: "ok")
        end
      })
      response.status_code.should eq(200)
      calls.should eq(2)
    end

    it "does NOT retry an AWS::ServiceError with a terminal 4xx (e.g. 400 ValidationException)" do
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond)
      ctx = fixture_context
      calls = 0

      expect_raises(AWS::ServiceError) do
        mw.call(ctx, ->(_c : AWS::Middleware::Context) {
          calls += 1
          raise AWS::ServiceError.new(
            "bad input",
            aws_error_code: "ValidationException",
            http_status_code: 400,
          )
        })
      end
      calls.should eq(1)
    end

    it "does NOT retry an AWS::ServiceError raised AFTER response_consumed flips true" do
      # E.g. a mid-stream parse error raised as a ServiceError.
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond)
      ctx = fixture_context
      calls = 0

      expect_raises(AWS::ServiceError) do
        mw.call(ctx, ->(c : AWS::Middleware::Context) {
          calls += 1
          c.response_consumed = true
          raise AWS::ServiceError.new(
            "slow down",
            aws_error_code: "SlowDown",
            http_status_code: 503,
          )
        })
      end
      calls.should eq(1)
    end

    it "DOES retry an AWS::ServiceError with a modeled @retryable code (streaming path)" do
      # The code comes from the raised error, not from a response body.
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond)
      request = HTTP::Request.new("GET", "/")
      ctx = AWS::Middleware::Context.new(
        request: request,
        endpoint: URI.parse("https://example.amazonaws.com"),
        service: "test",
        region: "us-east-1",
        operation: "InvokeAgentRuntime",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        ),
        traits: AWS::Middleware::OperationTraits.new(
          retryable_error_codes: Set{"RetryableConflictException"},
        ),
      )
      calls = 0

      response = mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        calls += 1
        if calls == 1
          # 409 is not a built-in transient status; only the modeled code retries it.
          raise AWS::ServiceError.new(
            "conflict",
            aws_error_code: "RetryableConflictException",
            http_status_code: 409,
          )
        else
          HTTP::Client::Response.new(HTTP::Status::OK, body: "ok")
        end
      })
      response.status_code.should eq(200)
      calls.should eq(2)
    end
  end

  # Sending drains an `IO::Memory` body to `pos = size`. The retry loop must
  # restore the initial position between attempts, or the next attempt signs and
  # sends an empty body.
  describe "non-streaming body replay across retries" do
    it "rewinds an IO::Memory body to its initial pos between attempts" do
      payload = "hello world"
      body = ::IO::Memory.new(payload)
      ctx = fixture_context(body)
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond)
      attempts_seen = [] of String
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        attempts_seen << drain_body(c.request)
        if attempts_seen.size < 3
          HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
        else
          HTTP::Client::Response.new(HTTP::Status::OK, body: "")
        end
      })

      attempts_seen.should eq([payload, payload, payload])
    end

    it "isolates per-attempt header dicts across retries" do
      # A write by an abandoned attempt's fiber must not reach the next attempt.
      ctx = fixture_context(::IO::Memory.new("payload"))
      mw = SilentRetry.new(max_retries: 1, base_backoff: 1.microsecond)
      headers_per_attempt = [] of HTTP::Headers
      leaked = [] of Bool
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        headers_per_attempt << c.request.headers
        leaked << c.request.headers.has_key?("X-Late-Mutation")
        c.request.headers["X-Late-Mutation"] = "from-prior-attempt"
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
      })

      leaked.should eq([false, false])
      headers_per_attempt[0].should_not be(headers_per_attempt[1])
    end

    it "gives a retry its own copy of an IO::Memory body" do
      # An abandoned attempt may still be reading its own.
      ctx = fixture_context(::IO::Memory.new("payload"))
      mw = SilentRetry.new(max_retries: 1, base_backoff: 1.microsecond)
      bodies = [] of IO
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        bodies << c.request.body.not_nil!
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
      })

      bodies.size.should eq(2)
      bodies[1].should_not be(bodies[0])
    end

    it "preserves a pre-seeked IO::Memory's starting offset on retry (ranged read)" do
      # A pre-seeked body sends `size - pos` bytes (and `ContentLengthMiddleware`
      # declares that many), so retries restore the initial pos, not 0.
      body = ::IO::Memory.new("hello world")
      body.pos = 6 # caller intends to send "world"
      ctx = fixture_context(body)
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond)
      attempts_seen = [] of String
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        attempts_seen << drain_body(c.request)
        if attempts_seen.size < 2
          HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
        else
          HTTP::Client::Response.new(HTTP::Status::OK, body: "")
        end
      })

      attempts_seen.should eq(["world", "world"])
    end

    it "re-signs with the correct payload hash on retry when SigningMiddleware sits downstream" do
      # A real `SigningMiddleware` downstream of retry must hash the full body on
      # every attempt, not the empty-payload hash.
      payload = "the quick brown fox"
      expected_hash = ::Digest::SHA256.hexdigest(payload.to_slice)
      body = ::IO::Memory.new(payload)
      ctx = fixture_context(body)
      ctx.request.headers["Host"] = "example.amazonaws.com"
      signer = AWS::Core::SigV4Signer.new("test", "us-east-1", AWS::CredentialsResolver.static("AK", "SK"))
      signing = AWS::SigningMiddleware.new(signer)
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond)

      hashes_seen = [] of String
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        signing.call(c, ->(c2 : AWS::Middleware::Context) {
          hashes_seen << c2.request.headers["X-Amz-Content-Sha256"]
          drain_body(c2.request)
          if hashes_seen.size < 2
            HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
          else
            HTTP::Client::Response.new(HTTP::Status::OK, body: "")
          end
        })
      })

      hashes_seen.should eq([expected_hash, expected_hash])
    end
  end

  # With a trailing checksum, `RequestChecksumMiddleware` leaves the original body
  # on `context.request` (the `TrailerRequest` is built per attempt by the
  # terminal), so retry can still classify and replay it.
  describe "trailing-checksum retry safety" do
    it "retries a 503 on a PutObject(RetryableFileBody) over HTTPS — middleware doesn't bypass" do
      # `RetryableFileBody` opens a fresh fd per attempt, like Rust's
      # `SdkBody::retryable(path_loader)`.
      payload = "hello world"
      path = ::File.tempfile("trailer_retry") { |io| io.write(payload.to_slice) }
      begin
        body = ::AWS::Core::RetryableFileBody.new(path.path)
        ctx = make_context(body)
        # Pipeline: checksum → retry → terminal (closure).
        retry_mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond)
        checksum_mw = ::AWS::RequestChecksumMiddleware.new

        attempts = 0
        attempt_poses = [] of Int64
        terminal = ->(c : ::AWS::Middleware::Context) {
          attempts += 1
          # Each attempt gets its own `RetryableFileBody` (fresh fd at pos 0);
          # draining it does not affect other attempts.
          attempt_body = c.request.body.as(::AWS::Core::RetryableFileBody)
          attempt_poses << attempt_body.pos.to_i64
          attempt_body.gets_to_end
          if attempts < 3
            ::HTTP::Client::Response.new(::HTTP::Status.new(503), body: "")
          else
            ::HTTP::Client::Response.new(::HTTP::Status::OK, body: "")
          end
        }

        response = checksum_mw.call(ctx, ->(c : ::AWS::Middleware::Context) {
          retry_mw.call(c, terminal)
        })

        response.status_code.should eq(200)
        attempts.should eq(3)
        attempt_poses.should eq([0_i64, 0_i64, 0_i64])
      ensure
        path.delete
      end
    end

    it "reopens the raw File on each retry rather than sharing the caller's fd" do
      contents = "abcdef"
      path = ::File.tempfile("raw_file_reopen") { |io| io.write(contents.to_slice) }
      begin
        ::File.open(path.path, "r") do |file|
          # Each attempt reopens the file and reads from position 0.
          ctx = make_context(file)
          retry_mw = SilentRetry.new(max_retries: 2, base_backoff: 1.microsecond)
          observed_bodies = [] of String
          retry_mw.call(ctx, ->(c : ::AWS::Middleware::Context) {
            body = c.request.body
            case body
            in ::File
              observed_bodies << body.gets_to_end
              ::HTTP::Client::Response.new(::HTTP::Status.new(503), body: "")
            in ::IO, ::String, ::Bytes, Nil
              raise "unexpected body type: #{body.class}"
            end
          })
          # With a shared fd, the second attempt would read "".
          observed_bodies.should eq([contents, contents, contents])
        end
      ensure
        path.delete
      end
    end

    it "reopens a raw File at the caller's starting offset" do
      path = ::File.tempfile("raw_file_offset") { |io| io.write("abcdef".to_slice) }
      begin
        ::File.open(path.path, "r") do |file|
          file.pos = 2
          retry_mw = SilentRetry.new(max_retries: 1, base_backoff: 1.microsecond)
          observed_bodies = [] of String
          retry_mw.call(make_context(file), ->(c : ::AWS::Middleware::Context) {
            observed_bodies << c.request.body.as(::File).gets_to_end
            ::HTTP::Client::Response.new(::HTTP::Status.new(503), body: "")
          })
          observed_bodies.should eq(["cdef", "cdef"])
        end
      ensure
        path.delete
      end
    end
  end

  # Retried as transient, as Boto3, Java v2 and Go v2 do. Retry wraps
  # ResponseChecksum, as in `PooledClient.default_pipeline`.
  describe "ChecksumMismatchError" do
    it "retries on a ChecksumMismatchError and returns the next attempt's good response" do
      bucket = TestBucket.new
      starting = bucket.available_tokens
      retry_mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond, token_bucket: bucket)
      correct = AWS::Core::ChecksumAlgorithm.compute("SHA256", "hello world")

      response = chained_call(retry_mw, checksum_context) do |attempt|
        # Attempt 1's body mismatches the header; attempt 2's matches.
        body = attempt == 1 ? "MANGLED" : "hello world"
        HTTP::Client::Response.new(
          HTTP::Status::OK,
          body: body,
          headers: HTTP::Headers{"x-amz-checksum-sha256" => correct},
        )
      end

      response.body.should eq("hello world")
      # Retry cost withdrawn, then refunded on the retried success.
      bucket.available_tokens.should eq(starting)
    end
  end

  # Every attempt, including the first, runs on a clone of the caller's Context.
  # `PooledClient#dispatch` pushes the caller's context onto the fiber's
  # `CancellationContext` stack; an attempt-1 `__attempt_cancel!` on it would make
  # later sub-fetches (auth, endpoint discovery, CreateSession) raise
  # `RequestCancelledError` on every retry.
  describe "attempt-1 Context isolation" do
    it "attempt-1 __attempt_cancel! lands on internal clone, not caller-supplied Context" do
      caller_ctx = fixture_context
      attempt_ctx = nil.as(AWS::Middleware::Context?)

      fast_retry(max_retries: 0).call(caller_ctx, ->(inner : AWS::Middleware::Context) {
        # As AttemptTimeoutMiddleware does when attempt 1's deadline fires.
        attempt_ctx = inner
        inner.__attempt_cancel!
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })

      caller_ctx.attempt_cancelled?.should be_false
      attempt_ctx.not_nil!.same?(caller_ctx).should be_false
    end
  end
end
