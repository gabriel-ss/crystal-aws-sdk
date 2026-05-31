require "../../spec_helper"
require "../../support/stub_http"
require "openssl"
require "../../../src/aws-sdk/core/auth"

# `AWS::Auth.with_retry` retries credential-refresh HTTP calls on transport
# errors and retryable responses.

# The stdlib constructor needs a live `LibSSL::SSL` pointer; this subclass
# keeps the type (still rescued as `OpenSSL::SSL::Error`) with a String
# constructor.
private class FakeSSLError < ::OpenSSL::SSL::Error
  @error = ::OpenSSL::SSL::ErrorType::NONE
  @underlying_eof = false

  def initialize(message : String)
    @message = message
  end
end

private def no_sleep
  ->(_span : Time::Span) { nil }
end

describe AWS::Auth do
  describe ".with_retry" do
    it "returns the response immediately on a 2xx" do
      calls = 0
      response = AWS::Auth.with_retry(sleep_for: no_sleep) do
        calls += 1
        ::HTTP::Client::Response.new(200, body: "ok")
      end
      response.status_code.should eq(200)
      calls.should eq(1)
    end

    it "retries on each of the AWS-recommended retryable status codes" do
      # The auth path classifies via `RetryMiddleware.response_retryable?`, so it
      # retries the same status codes as the middleware.
      {408, 429, 500, 502, 503, 504}.each do |code|
        calls = 0
        response = AWS::Auth.with_retry(max_attempts: 3, sleep_for: no_sleep) do
          calls += 1
          calls < 2 ? ::HTTP::Client::Response.new(code, body: "") : ::HTTP::Client::Response.new(200, body: "ok")
        end
        response.status_code.should eq(200)
        calls.should eq(2)
      end
    end

    it "retries on a 4xx whose body carries a transient AWS error code (STS IDPCommunicationError)" do
      # STS returns the transient `IDPCommunicationError` as HTTP 400, so the
      # body's error code must be checked, not just the status.
      body = <<-XML
        <ErrorResponse>
          <Error>
            <Code>IDPCommunicationError</Code>
            <Message>IdP federation hiccup</Message>
          </Error>
        </ErrorResponse>
        XML
      calls = 0
      AWS::Auth.with_retry(max_attempts: 3, base_backoff: 1.microsecond, sleep_for: ->(_s : Time::Span) { nil }) do
        calls += 1
        ::HTTP::Client::Response.new(400, body: body)
      end
      calls.should eq(3) # initial + 2 retries
    end

    it "retries on a 4xx whose JSON envelope carries a throttling code" do
      # Some STS / SSO flows return `400 ThrottlingException` instead of 429.
      body = %({"__type":"ThrottlingException","Message":"slow down"})
      calls = 0
      AWS::Auth.with_retry(max_attempts: 3, base_backoff: 1.microsecond, sleep_for: ->(_s : Time::Span) { nil }) do
        calls += 1
        ::HTTP::Client::Response.new(400, body: body)
      end
      calls.should eq(3)
    end

    it "does NOT retry on a non-retryable 4xx (e.g. 403 AccessDenied)" do
      # Retrying would make permanent denials look like flakiness.
      calls = 0
      response = AWS::Auth.with_retry(max_attempts: 4, sleep_for: no_sleep) do
        calls += 1
        ::HTTP::Client::Response.new(403, body: "AccessDenied")
      end
      response.status_code.should eq(403)
      calls.should eq(1)
    end

    it "returns the last retryable response when attempts are exhausted" do
      # The caller turns this into a typed error via `from_response`.
      calls = 0
      response = AWS::Auth.with_retry(max_attempts: 3, sleep_for: no_sleep) do
        calls += 1
        ::HTTP::Client::Response.new(503, body: "throttled")
      end
      response.status_code.should eq(503)
      calls.should eq(3)
    end

    it "retries on IO::Error and returns the eventual success" do
      calls = 0
      response = AWS::Auth.with_retry(max_attempts: 4, sleep_for: no_sleep) do
        calls += 1
        raise ::IO::Error.new("read timeout") if calls < 3
        ::HTTP::Client::Response.new(200, body: "ok")
      end
      response.status_code.should eq(200)
      calls.should eq(3)
    end

    it "retries on OpenSSL::SSL::Error and returns the eventual success" do
      # TLS hiccups on the IMDS / STS / SSO paths raise `OpenSSL::SSL::Error`.
      calls = 0
      response = AWS::Auth.with_retry(max_attempts: 4, sleep_for: no_sleep) do
        calls += 1
        raise FakeSSLError.new("handshake failure") if calls < 2
        ::HTTP::Client::Response.new(200, body: "ok")
      end
      response.status_code.should eq(200)
      calls.should eq(2)
    end

    it "rethrows the last transport exception when attempts are exhausted" do
      calls = 0
      err = expect_raises(::IO::Error, "perma-failure") do
        AWS::Auth.with_retry(max_attempts: 3, sleep_for: no_sleep) do
          calls += 1
          raise ::IO::Error.new("perma-failure")
        end
      end
      calls.should eq(3)
      err.message.should eq("perma-failure")
    end

    it "keeps the last response for error decoding without reusing its delay after a transport failure" do
      delays = [] of Time::Span
      capture = ->(delay : Time::Span) { delays << delay; nil }
      throttled = HTTP::Client::Response.new(429, headers: HTTP::Headers{"X-Amz-Retry-After" => "1500"})
      calls = 0
      response = AWS::Auth.with_retry(max_attempts: 3, base_backoff: Time::Span.zero, sleep_for: capture) do
        calls += 1
        raise IO::Error.new("connection lost") if calls > 1
        throttled
      end

      response.should be(throttled)
      delays.should eq([1500.milliseconds, Time::Span.zero])
    end

    it "does not retry on File::NotFoundError — surfaces immediately" do
      # `File::NotFoundError < IO::Error`, but a missing token file (WebIdentity,
      # ECS) is a config error, not a rotation race: kubelet writes projected
      # tokens atomically.
      calls = 0
      expect_raises(::File::NotFoundError) do
        AWS::Auth.with_retry(sleep_for: no_sleep) do
          calls += 1
          raise ::File::NotFoundError.new("not found", file: "/nonexistent")
        end
      end
      calls.should eq(1)
    end

    it "does not retry non-retryable exceptions (e.g. ArgumentError)" do
      calls = 0
      expect_raises(::ArgumentError, "boom") do
        AWS::Auth.with_retry(sleep_for: no_sleep) do
          calls += 1
          raise ::ArgumentError.new("boom")
        end
      end
      calls.should eq(1)
    end

    it "sleeps the requested backoff between attempts" do
      # Full-jitter exponential backoff: check the bounds, base * 2^attempt.
      sleeps = [] of Time::Span
      capture_sleep = ->(span : Time::Span) {
        sleeps << span
        nil
      }
      calls = 0
      AWS::Auth.with_retry(max_attempts: 4, base_backoff: 100.milliseconds, sleep_for: capture_sleep) do
        calls += 1
        calls < 4 ? ::HTTP::Client::Response.new(503, body: "") : ::HTTP::Client::Response.new(200, body: "ok")
      end

      sleeps.size.should eq(3)
      sleeps.all?(&.positive?).should be_true
      sleeps[0].total_milliseconds.should be < 100
      sleeps[1].total_milliseconds.should be < 200
      sleeps[2].total_milliseconds.should be < 400
    end

    # Throttled STS / SSO / IMDS / ECS / WebIdentity calls honor `Retry-After`,
    # as the middleware does.
    it "honors Retry-After (integer seconds) on a retryable response" do
      slept = [] of Time::Span
      capture_sleep = ->(span : Time::Span) {
        slept << span
        nil
      }
      calls = 0
      AWS::Auth.with_retry(max_attempts: 3, base_backoff: 100.milliseconds, sleep_for: capture_sleep) do
        calls += 1
        if calls < 3
          ::HTTP::Client::Response.new(503, body: "", headers: ::HTTP::Headers{"Retry-After" => "2"})
        else
          ::HTTP::Client::Response.new(200, body: "ok")
        end
      end
      # The 2s hint, not the 100ms backoff base.
      slept.size.should eq(2)
      slept.all? { |s| s == 2.seconds }.should be_true
    end

    it "clamps a large Retry-After (HTTP-date) hint to backoff + RETRY_AFTER_HEADROOM" do
      slept = [] of Time::Span
      capture_sleep = ->(span : Time::Span) {
        slept << span
        nil
      }
      # 10 minutes ahead per the server Date: the parser caps at RETRY_AFTER_MAX
      # (60s), then the loop clamps to `backoff + 5s`, about 5s here.
      future = ::Time.utc + 10.minutes
      AWS::Auth.with_retry(max_attempts: 2, base_backoff: 1.milliseconds, sleep_for: capture_sleep) do
        ::HTTP::Client::Response.new(
          503,
          body: "",
          headers: ::HTTP::Headers{
            "Retry-After" => Time::Format::HTTP_DATE.format(future),
            "Date"        => Time::Format::HTTP_DATE.format(::Time.utc),
          },
        )
      end
      slept.size.should eq(1)
      slept[0].should be >= AWS::RetryMiddleware::RETRY_AFTER_HEADROOM
      slept[0].should be <= (AWS::RetryMiddleware::RETRY_AFTER_HEADROOM + 1.second)
    end

    # Jitter is applied after clamping, as in `RetryMiddleware#backoff_delay`.
    # Jitter-then-clamp would put a point mass at BACKOFF_MAX (~37% of draws
    # with the default base), weakening the anti-stampede spread where fleets
    # share a refresh window.
    it "in the saturated regime, draws are uniformly distributed in [0, BACKOFF_MAX) — no point-mass at the cap" do
      slept = [] of Time::Span
      capture_sleep = ->(span : Time::Span) {
        slept << span
        nil
      }
      # From attempt ~5 a 1s base exceeds the 20s cap.
      AWS::Auth.with_retry(max_attempts: 100, base_backoff: 1.seconds, sleep_for: capture_sleep) do
        ::HTTP::Client::Response.new(503, body: "")
      end
      saturated = slept.skip(5)
      at_cap = saturated.count { |s| s == AWS::RetryMiddleware::BACKOFF_MAX }
      # `rand` is in [0.0, 1.0), so clamp-then-jitter never reaches the cap.
      (at_cap.to_f / saturated.size).should be < 0.05
      # The mean sits near BACKOFF_MAX/2 (wide tolerance for 95 samples).
      avg = saturated.sum(&.total_seconds) / saturated.size
      expected = AWS::RetryMiddleware::BACKOFF_MAX.total_seconds / 2.0
      (avg - expected).abs.should be < expected * 0.4
    end

    it "with_retry aborts between attempts when outer attempt is cancelled" do
      ctx = AWS::Middleware::Context.new(
        request: HTTP::Request.new("GET", "/"),
        endpoint: URI.parse("https://example.com"),
        service: "svc",
        region: "us-east-1",
        operation: "OpX",
        traits: AWS::Middleware::OperationTraits.new,
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        ),
      )
      calls = 0
      AWS::CancellationContext.with(ctx) do
        expect_raises(AWS::RequestCancelledError, /sub-dispatch cancelled/) do
          AWS::Auth.with_retry(max_attempts: 5, base_backoff: 1.microsecond) do
            calls += 1
            # Cancel after the first attempt; the guard before the retry fires.
            ctx.__attempt_cancel! if calls == 1
            HTTP::Client::Response.new(HTTP::Status.new(503), body: "")
          end
        end
      end
      calls.should eq(1)
    end
  end
end
