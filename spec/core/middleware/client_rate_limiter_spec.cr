require "../../spec_helper"
require "../../support/mt_stress"
require "../../../src/aws-sdk/core/middleware/client_rate_limiter"

# Deterministic clock and recorded sleeps, so the CUBIC/AIMD values can be
# asserted exactly.
private class FakeClockLimiter < AWS::ClientRateLimiter
  getter sleeps = [] of Time::Span
  property current_time : Float64 = 0.0

  protected def now_seconds : Float64
    @current_time
  end

  # Records the duration and advances the fake clock; returns early on
  # cancellation like the real implementation.
  protected def cancellable_sleep(context : AWS::Middleware::Context, duration : Time::Span) : Nil
    return if context.cancellation_observed?
    @sleeps << duration
    @current_time += duration.total_seconds
  end

  def advance(seconds : Float64) : Nil
    @current_time += seconds
  end
end

# Fakes only the clock, so waits go through the real cancellable sleep.
private class RealSleepLimiter < AWS::ClientRateLimiter
  protected def now_seconds : Float64
    0.0
  end
end

# A clock that moves only when set, and waits that return at once.
private class NoWaitLimiter < AWS::ClientRateLimiter
  property clock : Float64 = 0.0

  protected def now_seconds : Float64
    @clock
  end

  protected def cancellable_sleep(context : AWS::Middleware::Context, duration : Time::Span) : Nil
  end
end

private def fixture_context
  AWS::Middleware::Context.new(
    request: HTTP::Request.new("GET", "/"),
    endpoint: URI.parse("https://example.amazonaws.com"),
    service: "test",
    region: "us-east-1",
    operation: "Test",
    config: AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    ),
  )
end

describe AWS::ClientRateLimiter do
  describe "lazy enable" do
    it "starts disabled — acquire_token is a no-op before any throttle is observed" do
      # As in boto3, smithy-typescript and Go v2, the limiter stays off until the
      # first throttle, so clean traffic pays no locking or clock cost.
      limiter = FakeClockLimiter.new
      limiter.enabled?.should be_false

      ctx = fixture_context
      limiter.acquire_token(ctx)
      limiter.sleeps.size.should eq(0)
    end

    it "remains disabled across many successful updates" do
      limiter = FakeClockLimiter.new
      10.times do
        limiter.update(throttling: false)
        limiter.advance(0.1)
      end
      limiter.enabled?.should be_false
    end

    it "enables permanently on the first throttle and never disables again" do
      limiter = FakeClockLimiter.new
      limiter.update(throttling: true)
      limiter.enabled?.should be_true

      100.times do
        limiter.update(throttling: false)
        limiter.advance(0.5)
      end
      limiter.enabled?.should be_true
    end
  end

  describe "AIMD dynamics" do
    it "drops the fill rate on throttle to ≈ measured_tx_rate * BETA" do
      # Trace (`update_measured_rate_locked` / `cubic_throttle`):
      #   t=0.0  update(false)  no bucket crossing; measured = 0
      #   t=0.5  update(false)  rate=2/0.5=4, measured=4*0.8=3.2
      #   t=1.0  update(false)  rate=1/0.5=2, measured=2*0.8+3.2*0.2=2.24
      #   t=1.0  update(true)   last_max_rate=2.24, fill_rate=2.24*0.7=1.568
      # The decrease anchors at the measured rate, not at the pre-throttle
      # fill_rate (which is floored at MIN_FILL_RATE).
      limiter = FakeClockLimiter.new
      limiter.update(throttling: false)
      limiter.advance(0.5)
      limiter.update(throttling: false)
      limiter.advance(0.5)
      limiter.update(throttling: false)

      limiter.update(throttling: true)
      limiter.fill_rate.should be_close(1.568, 0.001)
    end

    it "climbs the fill rate post-throttle along the cubic-success curve" do
      # Continuing the trace: at t=1.5,
      #   cubic_success = 0.4*(0.5-1.189)^3 + 2.24 ≈ 2.109, up from 1.568.
      limiter = FakeClockLimiter.new
      limiter.update(throttling: false)
      limiter.advance(0.5)
      limiter.update(throttling: false)
      limiter.advance(0.5)
      limiter.update(throttling: false)
      limiter.update(throttling: true)

      limiter.advance(0.5)
      limiter.update(throttling: false)
      limiter.fill_rate.should be_close(2.109, 0.001)
    end

    it "never drops the fill rate below MIN_FILL_RATE" do
      limiter = FakeClockLimiter.new
      # Measured rate is 0, so the decrease gives 0 and the floor applies.
      limiter.update(throttling: true)
      limiter.fill_rate.should eq(AWS::ClientRateLimiter::MIN_FILL_RATE)

      5.times do
        limiter.advance(0.1)
        limiter.update(throttling: true)
      end
      limiter.fill_rate.should be >= AWS::ClientRateLimiter::MIN_FILL_RATE
    end
  end

  describe "acquire_token blocking" do
    it "sleeps for deficit / fill_rate seconds when the bucket is empty" do
      limiter = FakeClockLimiter.new
      limiter.update(throttling: true) # enables at MIN_FILL_RATE, 0.5 tokens/s
      limiter.advance(2.0)             # refills the single token

      ctx = fixture_context
      limiter.acquire_token(ctx)
      limiter.sleeps.should be_empty
      limiter.acquire_token(ctx)
      limiter.sleeps.should eq([2.seconds])
    end
  end

  describe "cancellation" do
    it "wakes a waiting fiber when its cancel handle fires" do
      limiter = RealSleepLimiter.new
      limiter.update(throttling: true) # empty bucket: the next acquire waits 2 s

      ctx = fixture_context
      handle = AWS::CancellationHandle.new
      ctx.scope.push_cancel_handle(handle)
      spawn { handle.cancel! }

      elapsed = Time.measure { limiter.acquire_token(ctx) }
      handle.cancelled?.should be_true
      elapsed.should be < 1.second
    end
  end

  describe "available_tokens is read-only" do
    # The diagnostic accessor projects the refill without committing it to
    # `@current_capacity` or `@last_timestamp`.
    it "polling available_tokens does not perturb the next acquire_token" do
      limiter = FakeClockLimiter.new
      limiter.update(throttling: true) # enables, last_timestamp=0, cap=0
      limiter.current_time = 1.0       # 1s × 0.5 fill_rate, below the 1.0 cap

      limiter.available_tokens.should eq(0.5)
      limiter.available_tokens.should eq(0.5)

      # Half a token is still missing: 0.5 / 0.5 per second.
      limiter.acquire_token(fixture_context)
      limiter.sleeps.should eq([1.second])
    end
  end

  describe "cancellation refund" do
    # `acquire_token` debits before sleeping (as Java, Go and botocore do) so
    # concurrent fibers see the shrunken budget; a cancelled wait refunds it.
    it "refunds pre-debited tokens when the wait is cancelled" do
      limiter = FakeClockLimiter.new
      limiter.update(throttling: true) # enables, current_capacity=0, max_capacity=1.0
      limiter.advance(1.0)             # refill_token_bucket_locked will credit 0.5

      ctx = fixture_context
      handle = AWS::CancellationHandle.new
      ctx.scope.push_cancel_handle(handle)
      handle.cancel!

      before = limiter.available_tokens

      # Debit, cancelled sleep returns at once, refund: net zero.
      limiter.acquire_token(ctx)

      after = limiter.available_tokens
      after.should be_close(before, 0.0001)
    end
  end

  describe "constants" do
    it "matches the AWS SDK reference values" do
      # Values shared by the AWS SDKs' adaptive retry implementations.
      AWS::ClientRateLimiter::BETA.should eq(0.7)
      AWS::ClientRateLimiter::SCALE_CONSTANT.should eq(0.4)
      AWS::ClientRateLimiter::SMOOTH.should eq(0.8)
      AWS::ClientRateLimiter::MIN_FILL_RATE.should eq(0.5)
      AWS::ClientRateLimiter::MIN_CAPACITY.should eq(1.0)
      AWS::ClientRateLimiter::TIME_BUCKET_RANGE.should eq(0.5)
    end
  end

  describe "concurrent access" do
    it "counts every debit and every response from parallel callers" do
      limiter = NoWaitLimiter.new
      limiter.update(throttling: true) # enables with an empty bucket
      AWS::Spec.mt_stress(fibers: 8, iterations: 1) do
        ctx = fixture_context
        20_000.times do
          limiter.acquire_token(ctx)
          limiter.update(throttling: false)
        end
      end
      # The clock stood still, so nothing refilled: 160,000 one-token debits.
      limiter.available_tokens.should eq(-160_000.0)

      # After this long the cubic curve is far above the cap of twice the
      # measured rate, so the fill rate shows the count: 160,002 updates in
      # 1000 s, smoothed by 0.8.
      limiter.clock = 1000.0
      limiter.update(throttling: false)
      limiter.fill_rate.should be_close(256.0032, 1e-6)
    end
  end
end
