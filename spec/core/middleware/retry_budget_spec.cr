require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/retry"
require "../../../src/aws-sdk/core/clients/pooled_client"

# What `RetryMiddleware` spends and reports: the retry token bucket and, in
# adaptive mode, the client rate limiter.

private alias SilentRetry = MiddlewareSpecHelpers::SilentRetry

private def fixture_context
  MiddlewareSpecHelpers.context
end

# No `pos=`, so `replayable_body?` is false.
private class UnseekableIO < IO
  def initialize(@source : IO::Memory)
  end

  def read(slice : Bytes)
    @source.read(slice)
  end

  def write(slice : Bytes) : Nil
    raise "read-only"
  end
end

private def make_context(streaming_body : IO) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "PUT", body: streaming_body, traits: AWS::Middleware::OperationTraits.new(request_streaming: true))
end

# A pipe stands in for a non-replayable `request_streaming` body (e.g. a socket).
private def streaming_socket_context
  reader, _writer = IO.pipe
  make_context(reader)
end

# S3 `PutObject` allows a nil body; nil is trivially replayable, so the retry
# loop applies.
private def streaming_nil_body_context
  MiddlewareSpecHelpers.context(method: "POST", traits: AWS::Middleware::OperationTraits.new(request_streaming: true))
end

# Counts acquire/update calls. Non-replayable streaming skips the retry loop but
# must still go through the adaptive limiter.
private class CountingRateLimiter < AWS::ClientRateLimiter
  getter acquire_count = 0
  getter throttle_updates = 0
  getter success_updates = 0

  def acquire_token(context : AWS::Middleware::Context, amount : Float64 = 1.0) : Nil
    @acquire_count += 1
  end

  def update(throttling : Bool) : Nil
    if throttling
      @throttle_updates += 1
    else
      @success_updates += 1
    end
  end
end

private class FakeClockLimiter < AWS::ClientRateLimiter
  property current_time : Float64 = 0.0
  getter sleeps = [] of Time::Span

  protected def now_seconds : Float64
    @current_time
  end

  # Advances the fake clock instead of sleeping.
  protected def cancellable_sleep(context : AWS::Middleware::Context, duration : Time::Span) : Nil
    @sleeps << duration
    @current_time += duration.total_seconds
  end
end

private class CountingLimiter < FakeClockLimiter
  getter acquire_calls = 0
  getter update_calls = [] of Bool

  def acquire_token(context : AWS::Middleware::Context, amount : Float64 = 1.0) : Nil
    @acquire_calls += 1
    super
  end

  def update(throttling : Bool) : Nil
    @update_calls << throttling
    super
  end
end

private def adaptive_retry(max_retries = 2, limiter : AWS::ClientRateLimiter? = nil)
  SilentRetry.new(
    max_retries: max_retries,
    base_backoff: 1.microsecond,
    client_rate_limiter: limiter,
  )
end

describe AWS::RetryMiddleware do
  describe "token bucket integration" do
    it "withdraws RETRY_COST per transient retry and refunds RETRY_COST on the successful recovery" do
      # Two retries withdraw 2 x RETRY_COST; the retried success refunds one.
      bucket = AWS::RetryTokenBucket.new
      starting = bucket.available_tokens
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond, token_bucket: bucket)
      calls = 0
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        calls < 3 ? HTTP::Client::Response.new(HTTP::Status.new(503), body: "") : HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
      calls.should eq(3)
      expected = starting - AWS::RetryTokenBucket::RETRY_COST
      bucket.available_tokens.should eq(expected)
    end

    throttles = {
      "a 429"                         => HTTP::Client::Response.new(429, body: ""),
      "x-amzn-query-error Throttling" => HTTP::Client::Response.new(400, body: "", headers: HTTP::Headers{"x-amzn-query-error" => "Throttling;Sender"}),
    }
    # The codes Ruby, boto3, Go and Rust treat as throttling.
    %w[
      ProvisionedThroughputExceededException RequestLimitExceeded TooManyRequestsException
      RequestThrottled RequestThrottledException SlowDown TransactionInProgressException
      EC2ThrottledException BandwidthLimitExceeded LimitExceededException PriorRequestNotComplete
    ].each do |code|
      throttles["__type #{code}"] = HTTP::Client::Response.new(400, body: %({"__type":"#{code}","message":"sim"}))
    end
    throttles.each do |signal, throttled|
      it "withdraws and refunds the throttling cost for #{signal}" do
        # Distinct costs tell throttling from transient.
        bucket = AWS::RetryTokenBucket.new(capacity: 100.0, throttling_cost: 9.0, retry_cost: 3.0)
        mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond, token_bucket: bucket)
        during_retry = nil
        mw.call(fixture_context, ->(ctx : AWS::Middleware::Context) {
          if ctx.attempt == 0
            throttled
          else
            during_retry = bucket.available_tokens
            HTTP::Client::Response.new(HTTP::Status::OK, body: "")
          end
        })
        during_retry.should eq(91.0)
        bucket.available_tokens.should eq(100.0)
      end
    end

    it "refunds only the last withdrawal after a throttle and a transient error" do
      # The default costs are equal, so use distinct values to detect a wrong refund.
      bucket = AWS::RetryTokenBucket.new(throttling_cost: 9.0, retry_cost: 3.0)
      starting = bucket.available_tokens
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond, token_bucket: bucket)
      calls = 0
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        case calls
        when 1 then HTTP::Client::Response.new(HTTP::Status.new(400), body: %({"__type":"PriorRequestNotComplete","message":""}))
        when 2 then HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
        else        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
        end
      })
      bucket.available_tokens.should eq(starting - 9.0)
    end

    it "surfaces the current transport failure when a previous response spent the quota" do
      bucket = AWS::RetryTokenBucket.new(capacity: AWS::RetryTokenBucket::RETRY_COST)
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond, token_bucket: bucket)
      failure = IO::Error.new("second attempt failed")
      raised = expect_raises(IO::Error) do
        mw.call(fixture_context, ->(ctx : AWS::Middleware::Context) {
          raise failure if ctx.attempt > 0
          HTTP::Client::Response.new(503, body: "first attempt failed")
        })
      end
      raised.should be(failure)
    end

    it "surfaces the current response when a previous transport error spent the quota" do
      bucket = AWS::RetryTokenBucket.new(capacity: AWS::RetryTokenBucket::RETRY_COST)
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond, token_bucket: bucket)
      response = HTTP::Client::Response.new(503, body: "second attempt failed")
      result = mw.call(fixture_context, ->(ctx : AWS::Middleware::Context) {
        raise IO::Error.new("first attempt failed") if ctx.attempt == 0
        response
      })
      result.should be(response)
    end

    it "refunds NO_RETRY_REFUND on a first-attempt success" do
      # Starts partially drained so the +1 is observable below capacity.
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw(20.0) # bucket = 80
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond, token_bucket: bucket)
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
      bucket.available_tokens.should eq(80.0 + AWS::RetryTokenBucket::NO_RETRY_REFUND)
    end

    it "does not withdraw when max_retries is exhausted without a retry being attempted past the budget" do
      # The 5th attempt is the last allowed, so no withdrawal follows it.
      bucket = AWS::RetryTokenBucket.new
      starting = bucket.available_tokens
      mw = SilentRetry.new(max_retries: 4, base_backoff: 1.microsecond, token_bucket: bucket)
      calls = 0
      response = mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
      })
      response.status_code.should eq(503)
      calls.should eq(5) # initial + 4 retries
      bucket.available_tokens.should eq(starting - 4 * AWS::RetryTokenBucket::RETRY_COST)
    end

    it "surfaces the last retryable response when the bucket runs dry mid-retry" do
      # Funds one retry. The last response is returned as if retries ran out, as
      # in Ruby and botocore.
      bucket = AWS::RetryTokenBucket.new(capacity: AWS::RetryTokenBucket::RETRY_COST)
      mw = SilentRetry.new(max_retries: 5, base_backoff: 1.microsecond, token_bucket: bucket)
      calls = 0
      response = mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
      })
      calls.should eq(2)
      response.status_code.should eq(503)
    end

    it "recovers the budget across successful retries (brownout recovery)" do
      # A RETRY_COST budget funds one retry per call; the refund on success
      # restores it, so every cycle can retry.
      bucket = AWS::RetryTokenBucket.new(capacity: AWS::RetryTokenBucket::RETRY_COST)
      mw = SilentRetry.new(max_retries: 3, base_backoff: 1.microsecond, token_bucket: bucket)
      3.times do
        calls = 0
        mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          calls += 1
          calls < 2 ? HTTP::Client::Response.new(HTTP::Status.new(503), body: "") : HTTP::Client::Response.new(HTTP::Status::OK, body: "")
        })
        calls.should eq(2)
      end
      bucket.available_tokens.should eq(AWS::RetryTokenBucket::RETRY_COST)
    end

    it "shares the per-client budget when two pipelines are built with the same bucket" do
      bucket = AWS::RetryTokenBucket.new
      signer = AWS::Core::SigV4Signer.new("svc", "us-east-1", AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"))
      2.times do
        pipeline = AWS::PooledClient.default_pipeline(signer, token_bucket: bucket)
        retry_mw = pipeline.middlewares.find!(&.is_a?(AWS::RetryMiddleware)).as(AWS::RetryMiddleware)
        retry_mw.token_bucket.should be(bucket)
      end
    end

    it "charges the Timeout cost tier for IO::TimeoutError and PoolCheckoutTimeoutError" do
      # Network timeouts cost the higher Timeout tier (as in Rust and Ruby). With
      # capacity 10, one timeout retry empties the bucket.
      [::IO::TimeoutError, AWS::PoolCheckoutTimeoutError].each do |exc_class|
        calls = 0
        bucket = AWS::RetryTokenBucket.new(capacity: 10)
        middleware = AWS::RetryMiddleware.new(max_retries: 5, base_backoff: 1.microsecond, token_bucket: bucket)
        expect_raises(Exception) do
          middleware.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
            calls += 1
            if exc_class == ::IO::TimeoutError
              raise ::IO::TimeoutError.new("read timed out")
            else
              raise AWS::PoolCheckoutTimeoutError.new(1.second)
            end
          })
        end
        # Initial attempt is free; the one retry takes all 10 tokens.
        calls.should eq(2)
      end
    end

    it "refunds the withdrawn token when a cancel arrives during backoff" do
      # An attempt cancelled during backoff never reaches the wire, so its token
      # is refunded.
      bucket = AWS::RetryTokenBucket.new
      starting = bucket.available_tokens
      handle = AWS::CancellationHandle.new
      context = fixture_context
      context.scope.push_cancel_handle(handle)
      mw = AWS::RetryMiddleware.new(max_retries: 5, base_backoff: 1.microsecond, token_bucket: bucket)
      calls = 0
      expect_raises(AWS::RequestCancelledError) do
        mw.call(context, ->(_ctx : AWS::Middleware::Context) {
          calls += 1
          handle.cancel!
          HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
        })
      end
      bucket.available_tokens.should eq(starting)
    end

    it "does NOT refund the bucket on a terminal 4xx response" do
      # Quota is refunded only on success (AWS Standard mode, as in Ruby and Go);
      # a terminal 4xx refunds nothing.
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw_for(AWS::RetryTokenBucket::Kind::Transient)
      after_withdraw = bucket.available_tokens
      mw = AWS::RetryMiddleware.new(token_bucket: bucket)
      mw.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(404), body: "")
      })
      bucket.available_tokens.should eq(after_withdraw)
    end
  end

  # A non-replayable streaming body bypasses the retry loop, but a successful
  # call must still refund the token bucket (Standard retry's +1 on success).
  describe "non-replayable streaming success" do
    it "records success on the bucket so the +1 replenishment fires" do
      bucket = AWS::RetryTokenBucket.new
      starting = bucket.available_tokens
      # Withdraw once so we can observe the +1 refund on success.
      bucket.try_withdraw_for(AWS::RetryTokenBucket::Kind::Transient).should be_true
      after_withdraw = bucket.available_tokens
      after_withdraw.should be < starting

      mw = AWS::RetryMiddleware.new(token_bucket: bucket)
      ctx = make_context(UnseekableIO.new(IO::Memory.new("streamed body")))
      response = mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status::OK, body: "ok")
      })
      response.status_code.should eq(200)

      bucket.available_tokens.should eq(after_withdraw + 1.0)
    end

    it "does NOT record success on the bucket when the streaming call returns 5xx" do
      # Partly drained, so a refund would show below the capacity cap.
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw(20.0).should be_true

      mw = AWS::RetryMiddleware.new(token_bucket: bucket)
      ctx = make_context(UnseekableIO.new(IO::Memory.new("body")))
      response = mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
      })
      response.status_code.should eq(503)
      bucket.available_tokens.should eq(80.0)
    end
  end

  # As `PooledClient.default_pipeline` wires the limiter in adaptive retry mode.
  # Every response updates it (throttling true or false), and a token is acquired
  # before every attempt, not only retries.
  describe "adaptive integration" do
    it "calls update(throttling: true) on each throttle response" do
      limiter = CountingLimiter.new
      middleware = adaptive_retry(max_retries: 2, limiter: limiter)

      calls = 0
      middleware.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        calls += 1
        HTTP::Client::Response.new(HTTP::Status.new(429), body: "")
      })

      calls.should eq(3) # initial + 2 retries
      limiter.update_calls.size.should eq(3)
      limiter.update_calls.all? { |t| t == true }.should be_true
    end

    it "signals throttling for a 5xx whose RPC v2 CBOR body carries a throttling __type" do
      limiter = CountingLimiter.new
      io = IO::Memory.new
      encoder = AWS::Core::CBOR::Encoder.new(io)
      encoder.write_map_start(1)
      encoder.write("__type")
      encoder.write("com.amazonaws.example#ThrottlingException")
      headers = HTTP::Headers{"smithy-protocol" => "rpc-v2-cbor", "Content-Type" => "application/cbor"}
      adaptive_retry(max_retries: 1, limiter: limiter).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(503), headers: headers, body: String.new(io.to_slice))
      })
      limiter.update_calls.should eq([true, true])
    end

    it "calls update(throttling: false) on success" do
      limiter = CountingLimiter.new
      middleware = adaptive_retry(limiter: limiter)

      middleware.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })

      limiter.update_calls.should eq([false])
    end

    it "updates the limiter on every outcome, tagging non-throttling responses as throttling=false" do
      # Every outcome is reported, as in Go's `retry/adaptive.go` and Ruby's
      # `Retry::Adaptive`; only throttling responses shrink the rate. A 500 is
      # transient, not throttling.
      limiter = CountingLimiter.new
      middleware = adaptive_retry(max_retries: 2, limiter: limiter)

      middleware.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(500), body: "")
      })

      limiter.update_calls.should eq([false, false, false])
    end

    it "acquires a token before EVERY attempt (incl. the first)" do
      # The limiter governs send rate, so first attempts are gated too (as in
      # boto3, smithy-typescript and Go v2).
      limiter = CountingLimiter.new
      middleware = adaptive_retry(max_retries: 2, limiter: limiter)

      middleware.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(429), body: "")
      })

      limiter.acquire_calls.should eq(3)
    end

    it "interleaves throttle update + cubic-throttle decrease — fill_rate drops over a throttle sequence" do
      # Seeds a measured rate with successes, then throttles repeatedly.
      limiter = CountingLimiter.new
      middleware = adaptive_retry(max_retries: 2, limiter: limiter)

      5.times do |i|
        limiter.current_time = (i * 0.5).to_f
        middleware.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
          HTTP::Client::Response.new(HTTP::Status::OK, body: "")
        })
      end

      limiter.enabled?.should be_false
      limiter.current_time = 3.0
      rates = [] of Float64
      middleware.call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        rates << limiter.fill_rate
        HTTP::Client::Response.new(HTTP::Status.new(429), body: "")
      })
      rates << limiter.fill_rate

      limiter.enabled?.should be_true
      # Before the first throttle the limiter is off; each throttle then cuts
      # the rate, down to the floor.
      rates.size.should eq(4)
      rates[1..].each_cons_pair { |before, after| after.should be < before }
      rates.last.should be > 0.0
    end
  end

  describe "adaptive limiter on non-replayable streaming" do
    it "calls acquire_token and update even when the retry loop is bypassed" do
      limiter = CountingRateLimiter.new
      mw = AWS::RetryMiddleware.new(
        max_retries: 0,
        base_backoff: 1.microsecond,
        client_rate_limiter: limiter,
      )
      mw.call(streaming_socket_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
      limiter.acquire_count.should eq(1)
      limiter.success_updates.should eq(1)
      limiter.throttle_updates.should eq(0)
    end

    it "feeds a 429 response back as a throttling signal on the non-replayable path" do
      limiter = CountingRateLimiter.new
      mw = AWS::RetryMiddleware.new(
        max_retries: 0,
        base_backoff: 1.microsecond,
        client_rate_limiter: limiter,
      )
      mw.call(streaming_socket_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(429), body: "")
      })
      limiter.acquire_count.should eq(1)
      limiter.throttle_updates.should eq(1)
      limiter.success_updates.should eq(0)
    end

    it "feeds the limiter once and does not retry a failure after response_consumed" do
      # The caller's block has seen bytes, so a retry would run it twice; the
      # request reached the wire, so the limiter still gets one sample.
      failures = [
        IO::Error.new("boom"),
        AWS::OperationTimeoutError.new(:attempt, 1.second, 2.seconds),
        AWS::ChecksumMismatchError.new(algorithm: "SHA256", expected: "x", computed: "y"),
      ] of Exception
      failures.each do |failure|
        limiter = CountingRateLimiter.new
        mw = AWS::RetryMiddleware.new(
          max_retries: 2,
          base_backoff: 1.microsecond,
          client_rate_limiter: limiter,
        )
        raised = expect_raises(Exception) do
          mw.call(streaming_nil_body_context, ->(inner : AWS::Middleware::Context) {
            inner.response_consumed = true
            raise failure
          })
        end
        raised.should be(failure)
        limiter.acquire_count.should eq(1)
        limiter.success_updates.should eq(1)
        limiter.throttle_updates.should eq(0)
      end
    end

    it "feeds the limiter on an unretryable streaming ServiceError (nil-classification)" do
      # A non-retryable ServiceError raised by the streaming block is re-raised;
      # the response reached the wire, so the limiter is still updated.
      limiter = CountingRateLimiter.new
      mw = AWS::RetryMiddleware.new(
        max_retries: 2,
        base_backoff: 1.microsecond,
        client_rate_limiter: limiter,
      )
      err = AWS::ServiceError.new(
        message: "bad request",
        http_status_code: 400,
        aws_error_code: "ValidationException",
        aws_error_type: "Sender",
        aws_request_id: "rid",
      )
      expect_raises(AWS::ServiceError) do
        mw.call(streaming_socket_context, ->(_ctx : AWS::Middleware::Context) {
          raise err
        })
      end
      limiter.acquire_count.should eq(1)
      limiter.success_updates.should eq(1)
      limiter.throttle_updates.should eq(0)
    end

    # Non-replayable streaming skips the retry loop but still reports each outcome
    # to the limiter, including a `ServiceError` raised by the streaming dispatcher.
    it "non-replayable streaming: raised ServiceError (throttle) still updates the limiter" do
      limiter = CountingLimiter.new
      middleware = adaptive_retry(limiter: limiter)
      ctx = AWS::Middleware::Context.new(
        request: HTTP::Request.new("POST", "/", body: IO.pipe[0]),
        endpoint: URI.parse("https://example.amazonaws.com"),
        service: "test",
        region: "us-east-1",
        operation: "Test",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        ),
        traits: AWS::Middleware::OperationTraits.new(request_streaming: true),
      )

      expect_raises(AWS::ServiceError) do
        middleware.call(ctx, ->(_ctx : AWS::Middleware::Context) {
          raise AWS::ServiceError.new(
            "Throttled",
            aws_error_code: "ThrottlingException",
            http_status_code: 429,
          )
        })
      end

      limiter.acquire_calls.should eq(1)
      limiter.update_calls.should eq([true])
    end
  end
end
