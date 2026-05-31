require "http/client"
require "./errors"

# Runtime for generated `wait_until_<name>` methods (Smithy `@waitable`).
# The generated block runs the operation once and returns the response on
# success, or `State::Retry` / `State::Failure` / `Failure`; `poll` loops
# with backoff and raises `WaiterFailed` on failure or an exhausted budget.
module AWS::Waiters
  # Non-success results of one attempt. Any other block result is success.
  enum State
    Retry
    Failure
  end

  # A matched failure acceptor that carries the operation error (an
  # `errorType` matcher); it becomes `WaiterFailed#cause`.
  class Failure
    getter cause : Exception?

    def initialize(@cause : Exception? = nil)
    end
  end

  # Defaults per the Smithy waiters spec.
  DEFAULT_MIN_DELAY = 2.seconds
  DEFAULT_MAX_DELAY = 120.seconds

  # Raised when a failure acceptor matches, an operation error matches no
  # acceptor (the error is the `cause`), or the attempt / `max_wait`
  # budget runs out.
  class WaiterFailed < ::AWS::Error
    enum Reason
      FailureAcceptor
      MaxAttemptsExhausted
      MaxWaitExceeded
      # Smithy waiter workflow: an error no acceptor matches is a terminal
      # failure, not a retry.
      ErrorUnmatched
    end

    getter waiter_name : String
    getter reason : Reason
    getter attempts : Int32
    getter elapsed : Time::Span

    def initialize(
      @waiter_name : String,
      @reason : Reason,
      @attempts : Int32,
      @elapsed : Time::Span,
      cause : ::Exception? = nil,
    )
      super(build_message, cause)
    end

    private def build_message : String
      tail = case @reason
             in Reason::FailureAcceptor
               "failure acceptor matched"
             in Reason::MaxAttemptsExhausted
               "exhausted attempt budget"
             in Reason::MaxWaitExceeded
               "exceeded max_wait budget"
             in Reason::ErrorUnmatched
               "operation error matched no acceptor"
             end
      "#{@waiter_name}: #{tail} after #{@attempts} attempt#{@attempts == 1 ? "" : "s"} in #{@elapsed.total_milliseconds.round(1)}ms"
    end
  end

  # Raised by generated waiter blocks when an operation error matches no
  # acceptor; `poll` wraps it in `WaiterFailed(ErrorUnmatched)`.
  class WaiterUnmatchedError < ::Exception
    def initialize(cause : ::Exception)
      super("unmatched waiter error", cause)
    end
  end

  # Runs the polling loop: returns the first success result, backs off on
  # `State::Retry`, raises `WaiterFailed` on a failure. Generated waiters
  # pass service-specific delays, `max_attempts = Int32::MAX` and a
  # required `max_wait`.
  def self.poll(
    waiter_name : String = "waiter",
    max_attempts : Int32 = 20,
    max_wait : Time::Span = 5.minutes,
    min_delay : Time::Span = DEFAULT_MIN_DELAY,
    max_delay : Time::Span = DEFAULT_MAX_DELAY,
    & : -> T
  ) : T forall T
    # A budget that admits no attempt fails before any call.
    if max_wait <= Time::Span.zero
      raise WaiterFailed.new(waiter_name, WaiterFailed::Reason::MaxWaitExceeded, 0, Time::Span.zero)
    end
    if max_attempts <= 0
      raise WaiterFailed.new(waiter_name, WaiterFailed::Reason::MaxAttemptsExhausted, 0, Time::Span.zero)
    end
    started = ::Time.instant
    attempt = 0
    # Set when the last backoff slept the whole remaining budget (Smithy's
    # final-retry rule): the next poll skips the deadline check so that
    # final attempt still runs.
    final_retry_next = false
    loop do
      is_final_retry = final_retry_next
      final_retry_next = false

      # No new attempt once the deadline has passed.
      unless is_final_retry
        elapsed = ::Time.instant - started
        if elapsed >= max_wait
          raise WaiterFailed.new(waiter_name, WaiterFailed::Reason::MaxWaitExceeded, attempt, elapsed)
        end
      end

      result = begin
        yield
      rescue ex : WaiterUnmatchedError
        raise WaiterFailed.new(
          waiter_name,
          WaiterFailed::Reason::ErrorUnmatched,
          attempt + 1,
          ::Time.instant - started,
          cause: ex.cause,
        )
      end

      elapsed = ::Time.instant - started
      case result
      when State::Retry
        # fall through to backoff below
      when State::Failure
        raise WaiterFailed.new(waiter_name, WaiterFailed::Reason::FailureAcceptor, attempt + 1, elapsed)
      when Failure
        raise WaiterFailed.new(
          waiter_name,
          WaiterFailed::Reason::FailureAcceptor,
          attempt + 1,
          elapsed,
          cause: result.cause,
        )
      else
        # A matched success is returned even if the poll ended past
        # `max_wait`, as aws-smithy-runtime does.
        return result
      end

      attempt += 1
      if attempt >= max_attempts
        raise WaiterFailed.new(waiter_name, WaiterFailed::Reason::MaxAttemptsExhausted, attempt, ::Time.instant - started)
      end

      elapsed = ::Time.instant - started
      if elapsed >= max_wait
        raise WaiterFailed.new(waiter_name, WaiterFailed::Reason::MaxWaitExceeded, attempt, elapsed)
      end

      remaining = max_wait - elapsed
      delay = backoff_delay(attempt, min_delay, max_delay, remaining)
      # `backoff_delay` returns `remaining` when the final-retry rule applies.
      final_retry_next = delay >= remaining
      sleep(delay)
    end
  end

  # Smithy waiter backoff: `random(min_delay, min(max_delay,
  # min_delay * 2^(attempt-1)))`, never longer than `remaining`. The floor
  # keeps polls from coming faster than `min_delay`.
  private def self.backoff_delay(attempt : Int32, min_delay : Time::Span, max_delay : Time::Span, remaining : Time::Span) : Time::Span
    # Capped so a large `max_attempts` can't overflow the Int32 shift.
    shift = Math.min(attempt - 1, 30)
    growth = min_delay * (1 << shift)
    cap = growth < max_delay ? growth : max_delay
    jittered = min_delay + (cap - min_delay) * rand
    # Smithy final-retry rule: if what would be left after this delay is
    # within `min_delay`, sleep all of `remaining` so one last poll runs
    # at the deadline.
    if remaining - jittered <= min_delay
      return remaining
    end
    jittered < remaining ? jittered : remaining
  end

  # Replaceable so specs can skip real sleeps.
  class_property sleep_fn : Proc(Time::Span, Nil) = ->(d : Time::Span) { ::sleep d }

  private def self.sleep(duration : Time::Span) : Nil
    @@sleep_fn.call(duration)
  end
end
