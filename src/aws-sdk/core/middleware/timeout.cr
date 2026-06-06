require "./pipeline"
require "../errors"
require "../cancellation_context"

# Wall-clock deadlines. `OperationTimeoutMiddleware` (outermost) bounds the
# whole operation including retries; `AttemptTimeoutMiddleware` (inside the
# retry loop) bounds one attempt. A nil `Config#api_call_timeout` /
# `api_call_attempt_timeout` disables them.
#
# The downstream call runs in a spawned fiber raced against the deadline.
# On timeout the middleware cancels its `CancellationHandle`; the pool
# closes the checked-out client (a blocked read raises) or refuses the
# checkout, so the abandoned fiber unwinds with `RequestCancelledError`.
# Crystal has no fiber cancellation, so closing the IO is the only way to
# abort a blocked read. CPU-bound work in the abandoned fiber runs to
# completion and is discarded.
#
# For streaming responses the attempt timeout covers time to first byte
# only (disarmed via `OperationScope#disarm_timeouts!`, as Go and JS read
# bodies outside the middleware stack); the operation timeout also covers
# the caller's body read.
abstract class AWS::TimeoutMiddleware < AWS::Middleware::Base
  # Reported on the raised `OperationTimeoutError`.
  abstract def level : AWS::OperationTimeoutError::Level

  # nil disables the middleware for this call.
  abstract def deadline_for(context : AWS::Middleware::Context) : Time::Span?

  # Whether the watchdog stops at first byte of a streaming response.
  abstract def disarms_on_first_byte? : Bool

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    deadline = deadline_for(context)
    return next_call.call(context) if deadline.nil?

    handle = AWS::CancellationHandle.new
    scope = context.scope
    scope.push_cancel_handle(handle)
    # Buffered so `disarm_timeouts!` never blocks.
    disarm_chan = Channel(Nil).new(1)
    scope.push_timeout_disarm(disarm_chan) if disarms_on_first_byte?

    # `CancellationContext` is per fiber: carry the caller's frames into the
    # spawned fiber so nested calls still see the outer cancellation flags.
    inherited_frames = ::AWS::CancellationContext.snapshot_current_stack
    # Buffered so the work fiber's send succeeds after a timeout.
    result_chan = Channel(HTTP::Client::Response | Exception).new(1)
    spawn do
      ::AWS::CancellationContext.with_inherited(inherited_frames, context) do
        result_chan.send(next_call.call(context))
        nil
      end
    rescue ex
      result_chan.send(ex)
    end

    started = Time.instant
    begin
      select
      when outcome = result_chan.receive
        case outcome
        when HTTP::Client::Response then outcome
        else                             raise outcome.as(Exception)
        end
      when disarm_chan.receive
        # First byte reached: wait for the caller's block with no deadline.
        outcome = result_chan.receive
        case outcome
        when HTTP::Client::Response then outcome
        else                             raise outcome.as(Exception)
        end
      when timeout(deadline)
        # `select` picks randomly among ready arms, so a result or disarm that
        # arrived alongside the timer must still win: reporting a timeout for
        # a write that succeeded invites a duplicate write.
        raced_outcome = nil.as(HTTP::Client::Response | Exception?)
        select
        when value = result_chan.receive
          raced_outcome = value
        when disarm_chan.receive
          value = result_chan.receive
          raced_outcome = value
        else
          # Timed out.
        end
        if raced_outcome
          case raced_outcome
          when HTTP::Client::Response then raced_outcome
          else                             raise raced_outcome.as(Exception)
          end
        else
          # The operation timeout cancels every handle, including the
          # attempt's; the attempt timeout cancels only its own, so the
          # operation can still retry. Flags are set before handles are
          # cancelled, so a fiber at `guard_pre_wire_cancel!` can't see a
          # cancelled handle with the flag still unset.
          if level.operation?
            scope.cancel!
            scope.cancel_handles_snapshot.each(&.cancel!)
          else
            # Stops the abandoned fiber at `guard_pre_wire_cancel!` after the
            # handle is popped below.
            context.__attempt_cancel!
            handle.cancel!
          end
          raise AWS::OperationTimeoutError.new(
            level: level,
            deadline: deadline,
            elapsed: Time.instant - started,
            operation: context.operation,
          )
        end
      end
    ensure
      scope.delete_cancel_handle(handle)
      scope.delete_timeout_disarm(disarm_chan)
    end
  end
end

# Bounds one attempt; the resulting `OperationTimeoutError` (level
# `Attempt`) is retried. Catches a slow drip that `read_timeout`, which
# resets on every read, never trips.
class AWS::AttemptTimeoutMiddleware < AWS::TimeoutMiddleware
  def level : AWS::OperationTimeoutError::Level
    AWS::OperationTimeoutError::Level::Attempt
  end

  def deadline_for(context : AWS::Middleware::Context) : Time::Span?
    context.config.api_call_attempt_timeout
  end

  def disarms_on_first_byte? : Bool
    true
  end
end

# Bounds the whole operation: attempts, backoff, signing. Not retried.
class AWS::OperationTimeoutMiddleware < AWS::TimeoutMiddleware
  def level : AWS::OperationTimeoutError::Level
    AWS::OperationTimeoutError::Level::Operation
  end

  def deadline_for(context : AWS::Middleware::Context) : Time::Span?
    context.config.api_call_timeout
  end

  def disarms_on_first_byte? : Bool
    false
  end
end
