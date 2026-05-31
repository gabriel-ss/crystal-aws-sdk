require "../spec_helper"
require "../../src/aws-sdk/core/waiters"

# Records delays instead of sleeping.
private SLEPT      = [] of Time::Span
private SLEEP_SHIM = ->(d : Time::Span) {
  SLEPT << d
  nil
}

describe AWS::Waiters do
  before_each { SLEPT.clear; AWS::Waiters.sleep_fn = SLEEP_SHIM }
  after_each { AWS::Waiters.sleep_fn = ->(d : Time::Span) { ::sleep d } }

  it "returns the block's value on a non-State result" do
    attempts = 0
    result = AWS::Waiters.poll(max_attempts: 5) do
      attempts += 1
      "ok"
    end
    result.should eq("ok")
    attempts.should eq(1)
    SLEPT.should be_empty
  end

  it "retries on State::Retry and returns once a success bubbles up" do
    attempts = 0
    result = AWS::Waiters.poll(max_attempts: 10, min_delay: 1.second, max_delay: 30.seconds) do
      attempts += 1
      attempts < 3 ? AWS::Waiters::State::Retry : :done
    end
    result.should eq(:done)
    attempts.should eq(3)
    # Smithy: `delay = random(minDelay, cap)` with an exponentially growing
    # cap. On attempt 1 the cap equals `min_delay`, so the delay is exactly
    # `min_delay`; it never drops below it.
    SLEPT.size.should eq(2)
    SLEPT[0].should eq(1.second)
    SLEPT[1].should be >= 1.second
    SLEPT[1].should be <= 2.seconds
  end

  it "raises WaiterFailed when State::Failure matches" do
    expect_raises(AWS::Waiters::WaiterFailed, /failure acceptor matched/) do
      AWS::Waiters.poll(max_attempts: 5) do
        AWS::Waiters::State::Failure
      end
    end
  end

  it "preserves the underlying ServiceError as WaiterFailed#cause when a Failure carries one" do
    # From an errorType failure acceptor; `cause` shows which error matched.
    underlying = AWS::ServiceError.new(
      "resource is in a failed state",
      aws_error_code: "ResourceFailedException",
      http_status_code: 400,
    )
    ex = expect_raises(AWS::Waiters::WaiterFailed) do
      AWS::Waiters.poll(max_attempts: 5) do
        AWS::Waiters::Failure.new(cause: underlying)
      end
    end
    ex.cause.should be(underlying)
  end

  it "output-shape Failure (no underlying error) still raises WaiterFailed cleanly" do
    # Output-matched failure acceptors carry no `cause`.
    ex = expect_raises(AWS::Waiters::WaiterFailed) do
      AWS::Waiters.poll(max_attempts: 5) do
        AWS::Waiters::Failure.new
      end
    end
    ex.cause.should be_nil
  end

  it "raises WaiterFailed when max_attempts is exhausted" do
    attempts = 0
    expect_raises(AWS::Waiters::WaiterFailed, /exhausted attempt budget after 3 attempts/) do
      AWS::Waiters.poll(max_attempts: 3, min_delay: 1.second, max_delay: 1.minute) do
        attempts += 1
        AWS::Waiters::State::Retry
      end
    end
    attempts.should eq(3)
  end

  # `max_wait` is enforced before each attempt, so no poll starts past the
  # deadline; an in-flight request is not cancelled.
  it "returns the matched success even when the poll finishes past max_wait" do
    # A poll already sent within budget keeps its matched success, as
    # aws-smithy-runtime does.
    result = AWS::Waiters.poll(max_attempts: Int32::MAX, max_wait: 1.millisecond) do
      ::sleep 25.milliseconds
      :success
    end
    result.should eq(:success)
  end

  # Neither budget admits an attempt, so fail before any network call.
  it "raises WaiterFailed immediately on a zero max_wait without invoking the block" do
    invoked = false
    expect_raises(AWS::Waiters::WaiterFailed, /exceeded max_wait/) do
      AWS::Waiters.poll(max_attempts: 5, max_wait: Time::Span.zero) do
        invoked = true
        AWS::Waiters::State::Retry
      end
    end
    invoked.should be_false
  end

  it "raises WaiterFailed immediately on a negative max_wait without invoking the block" do
    invoked = false
    expect_raises(AWS::Waiters::WaiterFailed, /exceeded max_wait/) do
      AWS::Waiters.poll(max_attempts: 5, max_wait: -1.second) do
        invoked = true
        AWS::Waiters::State::Retry
      end
    end
    invoked.should be_false
  end

  it "raises WaiterFailed immediately on a zero-or-negative max_attempts without invoking the block" do
    {0, -1}.each do |bad|
      invoked = false
      expect_raises(AWS::Waiters::WaiterFailed, /attempt budget/) do
        AWS::Waiters.poll(max_attempts: bad, max_wait: 5.minutes) do
          invoked = true
          AWS::Waiters::State::Retry
        end
      end
      invoked.should be_false
    end
  end

  it "raises WaiterFailed when max_wait is exceeded mid-poll" do
    # Wall-clock budget, independent of attempts left.
    attempts = 0
    expect_raises(AWS::Waiters::WaiterFailed, /exceeded max_wait/) do
      AWS::Waiters.poll(max_attempts: 100, max_wait: 5.milliseconds, min_delay: 1.second, max_delay: 1.minute) do
        attempts += 1
        # Real sleep, bypassing the shimmed `sleep_fn`.
        ::sleep 10.milliseconds
        AWS::Waiters::State::Retry
      end
    end
    attempts.should be < 10
  end

  it "clamps the next delay so the waiter does not overshoot max_wait" do
    # A delay never exceeds the remaining budget.
    expect_raises(AWS::Waiters::WaiterFailed) do
      AWS::Waiters.poll(max_attempts: 100, max_wait: 50.milliseconds, min_delay: 1.minute, max_delay: 10.minutes) do
        ::sleep 1.millisecond
        AWS::Waiters::State::Retry
      end
    end
    SLEPT.each(&.should(be <= 50.milliseconds))
  end

  # Smithy waiter spec: if `remainingTime - delay <= minDelay`, the delay
  # becomes the whole remaining time so one last poll runs at the deadline.
  it "sleeps the whole remaining budget when a delay would leave at most min_delay" do
    # A 2s delay would leave about 1s of the 3s budget.
    expect_raises(AWS::Waiters::WaiterFailed) do
      AWS::Waiters.poll(max_attempts: 2, max_wait: 3.seconds, min_delay: 2.seconds, max_delay: 2.seconds) do
        AWS::Waiters::State::Retry
      end
    end
    SLEPT.size.should eq(1)
    SLEPT[0].should be > 2.seconds
  end

  # After sleeping the whole remainder the deadline has passed, but the final
  # poll must still run.
  it "runs the final poll after sleeping the whole remaining budget" do
    AWS::Waiters.sleep_fn = ->(d : Time::Span) { ::sleep d }
    attempts = 0
    result = AWS::Waiters.poll(max_attempts: 100, max_wait: 30.milliseconds, min_delay: 20.milliseconds, max_delay: 20.milliseconds) do
      attempts += 1
      attempts == 1 ? AWS::Waiters::State::Retry : "ready"
    end
    result.should eq("ready")
    attempts.should eq(2)
  end

  it "caps the exponential shift so a high max_attempts does not overflow" do
    # `1 << (attempt - 1)` overflows Int32 at attempt 32; the shift is capped
    # at 30, so later attempts use `max_delay`.
    AWS::Waiters.poll(max_attempts: 40, min_delay: 1.second, max_delay: 4.seconds) do
      AWS::Waiters::State::Retry
    end rescue nil
    SLEPT.size.should eq(39)
    SLEPT.each do |d|
      d.should be >= Time::Span.zero
      d.should be <= 4.seconds
    end
  end

  it "caps each delay at max_delay" do
    AWS::Waiters.poll(max_attempts: 6, min_delay: 1.second, max_delay: 4.seconds) do
      AWS::Waiters::State::Retry
    end rescue nil
    # Each delay is at most its cap: 1s, 2s, 4s, then max_delay.
    SLEPT.size.should eq(5)
    [1.second, 2.seconds, 4.seconds, 4.seconds, 4.seconds].each_with_index do |cap, i|
      SLEPT[i].should be <= cap
      SLEPT[i].should be >= Time::Span.zero
    end
  end

  describe "unmatched-error fails fast (Smithy step-4 terminal failure)" do
    # Smithy waiter workflow step 4: an error matching no acceptor fails the
    # waiter at once. Generated blocks raise `WaiterUnmatchedError`; `poll`
    # rewraps it with the original error as `cause`.

    it "raises WaiterFailed(ErrorUnmatched) on the first attempt, with the error as its cause" do
      cause_ex = ArgumentError.new("AccessDenied: bucket owned by another account")
      attempts = 0
      ex = expect_raises(AWS::Waiters::WaiterFailed, /operation error matched no acceptor/) do
        AWS::Waiters.poll(max_attempts: 50, min_delay: 1.second, max_delay: 1.minute) do
          attempts += 1
          raise AWS::Waiters::WaiterUnmatchedError.new(cause_ex)
        end
      end
      ex.reason.should eq(AWS::Waiters::WaiterFailed::Reason::ErrorUnmatched)
      ex.cause.should be(cause_ex)
      attempts.should eq(1)
      SLEPT.should be_empty
    end
  end

  it "jitters delays between min_delay and the growing cap, differently across runs" do
    # Identical sequences from two runs are vanishingly unlikely.
    SLEPT.clear
    AWS::Waiters.poll(max_attempts: 6, min_delay: 1.second, max_delay: 8.seconds) do
      AWS::Waiters::State::Retry
    end rescue nil
    first = SLEPT.dup
    SLEPT.clear
    AWS::Waiters.poll(max_attempts: 6, min_delay: 1.second, max_delay: 8.seconds) do
      AWS::Waiters::State::Retry
    end rescue nil
    second = SLEPT.dup
    first.should_not eq(second)
    {first, second}.each do |delays|
      # The last delay may be the whole remaining time.
      delays[...-1].each_with_index do |delay, i|
        delay.should be >= 1.second
        delay.should be <= {1.second * (1 << i), 8.seconds}.min
      end
    end
  end
end
