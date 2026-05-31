require "./errors"

module AWS
  # Anything the cancellation stack can hold: an `AWS::Middleware::Context`
  # in production, a stub in specs. Structural so this file needn't
  # require the middleware layer, which would create a require cycle.
  module CancellableContext
    abstract def cancelled? : Bool
    abstract def attempt_cancelled? : Bool
    # The cancellation handles installed on this context, one per armed
    # timeout watchdog. Consumers attach a close action to each so a firing
    # watchdog aborts blocked work.
    abstract def cancel_handles_snapshot : Array(AWS::CancellationHandle)

    # True when the operation flag or any installed handle is cancelled.
    # SDK-internal checks use this: the flag alone misses per-attempt
    # cancels, and the handles alone miss a cancel that arrived after the
    # timeout middleware removed its handle.
    def cancellation_observed? : Bool
      cancelled? || cancel_handles_snapshot.any?(&.cancelled?)
    end
  end

  # Per-fiber stack of the operation contexts active on that fiber.
  # Dispatch pushes the operation's context; sub-fetches under it
  # (credential refreshes, endpoint discovery, S3 Express `CreateSession`)
  # consult `cancelled?` so an outer timeout stops them. Endpoint-discovery
  # dispatches attach handles and abort mid-flight; `CreateSession` checks
  # before each attempt. A credential refresh is only refused before it
  # starts and then runs `detached`, because other callers wait for its
  # result.
  #
  # `cancelled?` walks the whole stack: a nested dispatch's sub-fetch must
  # still see the outer operation's timeout.
  module CancellationContext
    @@mutex = Mutex.new
    @@stacks = {} of UInt64 => Array(CancellableContext)

    # Pushes `context` onto the current fiber's stack for the duration of
    # the block.
    def self.with(context : CancellableContext, & : -> T) : T forall T
      push(context)
      begin
        yield
      ensure
        pop(context)
      end
    end

    def self.push(context : CancellableContext) : Nil
      fiber_id = Fiber.current.object_id
      @@mutex.synchronize do
        (@@stacks[fiber_id] ||= [] of CancellableContext) << context
      end
    end

    def self.pop(context : CancellableContext) : Nil
      fiber_id = Fiber.current.object_id
      @@mutex.synchronize do
        stack = @@stacks[fiber_id]?
        next if stack.nil?
        # Removes every occurrence; a context is pushed at most once per
        # stack, so this equals a LIFO pop.
        stack.delete(context)
        @@stacks.delete(fiber_id) if stack.empty?
      end
    end

    # Runs the block without the caller's frames, for work whose result is
    # shared: it must not stop because the caller that started it timed out.
    def self.detached(& : -> T) : T forall T
      fiber_id = Fiber.current.object_id
      frames = @@mutex.synchronize { @@stacks.delete(fiber_id) }
      begin
        yield
      ensure
        @@mutex.synchronize { @@stacks[fiber_id] = frames } if frames
      end
    end

    # True when any context on this fiber's stack is cancelled at the
    # operation or attempt level; false when the stack is empty.
    def self.cancelled? : Bool
      fiber_id = Fiber.current.object_id
      # Copied under the mutex, checked outside it.
      stack = @@mutex.synchronize { @@stacks[fiber_id]?.try(&.dup) }
      return false if stack.nil?
      stack.any? { |ctx| ctx.cancelled? || ctx.attempt_cancelled? }
    end

    # A copy of the current fiber's stack (empty if none), for the timeout
    # middleware to re-push on the fiber it spawns via `with_inherited`.
    def self.snapshot_current_stack : Array(CancellableContext)
      fiber_id = Fiber.current.object_id
      @@mutex.synchronize { @@stacks[fiber_id]?.try(&.dup) } || [] of CancellableContext
    end

    # Runs the block with the parent fiber's `frames`, then `context` on
    # top, pushed onto the current fiber's stack.
    #
    # `context` is skipped when `frames` already holds it (nested attempt
    # and operation timeouts share a context); a duplicate frame would
    # report every handle twice from `current_cancel_handles`.
    def self.with_inherited(frames : Array(CancellableContext), context : CancellableContext, & : -> T) : T forall T
      pushed = frames.dup
      pushed << context unless pushed.includes?(context)
      pushed.each { |f| push(f) }
      begin
        yield
      ensure
        pushed.reverse_each { |f| pop(f) }
      end
    end

    # Raises `RequestCancelledError` when any outer context is cancelled.
    # Checked before a credential refresh, each auth HTTP fetch and its retries.
    def self.guard! : Nil
      return unless cancelled?
      raise ::AWS::RequestCancelledError.new(
        "sub-dispatch cancelled: outer operation timed out or was cancelled while a credential refresh / endpoint discovery / other secondary HTTP call was in flight"
      )
    end

    # Every cancellation handle on the current fiber's stack, so a caller
    # can attach a close action that a firing timeout triggers.
    def self.current_cancel_handles : Array(::AWS::CancellationHandle)
      fiber_id = Fiber.current.object_id
      frames = @@mutex.synchronize { @@stacks[fiber_id]?.try(&.dup) } || [] of CancellableContext
      handles = [] of ::AWS::CancellationHandle
      frames.each { |frame| handles.concat(frame.cancel_handles_snapshot) }
      handles
    end
  end
end
