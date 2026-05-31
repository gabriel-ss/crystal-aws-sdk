require "./cancellation_handle"

module AWS::Middleware
  # State shared across every retry attempt of a single operation. State
  # that must outlive an abandoned attempt belongs here; per-attempt state
  # belongs on `Context`.
  #
  # `Context#clone_for_new_attempt` shares the scope by reference, so the
  # operation-level timeout and each attempt see the same object.
  #
  # Accessed concurrently by the live attempt and abandoned attempts still
  # unwinding: arrays are mutex-guarded and the cancel flag is atomic.
  class OperationScope
    # One cancellation handle per enclosing timeout middleware.
    # `ConnectionPool#checkout` uses them to refuse or abort a checkout
    # and to close the checked-out client when a timeout fires.
    getter cancel_handles : Array(AWS::CancellationHandle) = [] of AWS::CancellationHandle

    # Disarm channels from `TimeoutMiddleware`s. Streaming operations signal
    # them before the caller's body-read block runs, so the timeouts cover
    # time to first byte and not the body read (as in Go and JS).
    getter timeout_disarms : Array(Channel(Nil)) = [] of Channel(Nil)

    # Guards both arrays: mutate through the push/delete methods and
    # iterate `cancel_handles_snapshot`.
    @handle_ops_mutex : ::Mutex = ::Mutex.new

    # Set when the operation timeout fires; checked by
    # `PooledClient.guard_pre_wire_cancel!` before every checkout, to stop
    # work that hasn't reached the wire yet (cancel handles cover work on
    # the wire). Atomic because the watchdog and the attempts may run on
    # different threads.
    @cancelled : ::Atomic(::UInt8) = ::Atomic(::UInt8).new(0_u8)
    @waiters_mutex : ::Mutex = ::Mutex.new
    @waiter_wakeups : ::Array(::Channel(::Nil)) = [] of ::Channel(::Nil)

    def push_cancel_handle(handle : AWS::CancellationHandle) : Nil
      @handle_ops_mutex.synchronize { @cancel_handles << handle }
    end

    def delete_cancel_handle(handle : AWS::CancellationHandle) : Nil
      @handle_ops_mutex.synchronize { @cancel_handles.delete(handle) }
    end

    def cancel_handles_snapshot : Array(AWS::CancellationHandle)
      @handle_ops_mutex.synchronize { @cancel_handles.dup }
    end

    def push_timeout_disarm(chan : Channel(Nil)) : Nil
      @handle_ops_mutex.synchronize { @timeout_disarms << chan }
    end

    def delete_timeout_disarm(chan : Channel(Nil)) : Nil
      @handle_ops_mutex.synchronize { @timeout_disarms.delete(chan) }
    end

    # Tells every registered `TimeoutMiddleware` to stop its watchdog.
    # Called by `PooledClient#stream_dispatch` before the caller's block.
    # Idempotent; sends outside the lock.
    def disarm_timeouts! : Nil
      snapshot = @handle_ops_mutex.synchronize do
        current = @timeout_disarms
        @timeout_disarms = [] of Channel(Nil)
        current
      end
      snapshot.each(&.send(nil))
    end

    def cancelled? : Bool
      @cancelled.get != 0_u8
    end

    # Sets the flag and wakes every registered waiter. Called by
    # `TimeoutMiddleware` when the operation deadline fires, before it raises
    # `OperationTimeoutError`. Safe from any fiber; only the first call acts.
    def cancel! : Nil
      return unless @cancelled.compare_and_set(0_u8, 1_u8)[1]
      wakeups = @waiters_mutex.synchronize do
        drained = @waiter_wakeups
        @waiter_wakeups = [] of ::Channel(::Nil)
        drained
      end
      wakeups.each(&.send(nil))
    end

    # Retry backoff and adaptive rate limiting wait on the same cancellation
    # sources. Each can send once, even if cancellation races with cleanup.
    def sleep_until_cancelled(duration : Time::Span) : Nil
      handles = cancel_handles_snapshot
      wakeup = ::Channel(Nil).new(handles.size + 1)
      return unless register_cancel_waiter(wakeup)
      begin
        handles.each do |handle|
          return unless handle.register_waiter(wakeup)
        end
        select
        when wakeup.receive
        when timeout(duration)
        end
      ensure
        # Unregistering an unregistered handle is a no-op, including after
        # a partial registration when a handle was already cancelled.
        handles.each(&.unregister_waiter(wakeup))
        unregister_cancel_waiter(wakeup)
      end
    end

    # Registers a channel that `cancel!` sends to once, so backoff sleeps
    # wake on cancellation. Returns false when already cancelled. The
    # channel needs capacity for one message per source it registers with.
    def register_cancel_waiter(wakeup : ::Channel(::Nil)) : Bool
      @waiters_mutex.synchronize do
        return false if cancelled?
        @waiter_wakeups << wakeup
        true
      end
    end

    def unregister_cancel_waiter(wakeup : ::Channel(::Nil)) : Nil
      @waiters_mutex.synchronize do
        @waiter_wakeups.delete(wakeup)
      end
    end
  end
end
