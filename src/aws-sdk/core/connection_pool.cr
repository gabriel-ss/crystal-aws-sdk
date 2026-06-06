require "./errors"
require "./middleware/cancellation_handle"

module AWS::Core
  # Most bytes read and discarded from an unfinished response body to keep
  # its connection reusable; past this a reconnect is cheaper.
  DRAIN_FOR_REUSE_BUDGET = 64 * 1024
  # Wall-clock cap on the drain: each read resets the socket read timeout,
  # so a trickling peer could otherwise stretch it indefinitely. A silent
  # peer is still bounded only by the socket read timeout.
  DRAIN_FOR_REUSE_TIMEOUT = 1.second

  # Reads `io` to EOF; true when it got there within `budget` bytes and
  # `timeout`, so the connection is reusable. False when either limit was
  # hit or the IO raised. A `nil` IO is clean.
  def self.drain_for_reuse?(io : IO?, budget : Int32 = DRAIN_FOR_REUSE_BUDGET, timeout : Time::Span = DRAIN_FOR_REUSE_TIMEOUT) : Bool
    return true if io.nil?
    buffer = Bytes.new(4096)
    remaining = budget
    deadline = ::Time.instant + timeout
    loop do
      return false if ::Time.instant >= deadline
      if remaining <= 0
        # Probe one byte: a body of exactly `budget` bytes is at EOF.
        return io.read(buffer[0, 1]).zero?
      end
      read = io.read(buffer[0, {buffer.size, remaining}.min])
      return true if read.zero?
      remaining -= read
    end
    # `OpenSSL::SSL::Error` is not an `IO::Error`; a TLS reset mid-drain
    # raises it.


  rescue IO::Error | OpenSSL::SSL::Error
    false
  end

  # Yielded by `ConnectionPool#checkout` with the resource. `discard!`
  # marks the connection's protocol state unknown (e.g. an unfinished
  # streamed body), so the pool closes it instead of re-pooling it.
  class ConnectionLease
    # Time spent acquiring the connection (queueing plus factory time).
    # Reported on observability events; sustained growth means
    # `pool_size` is too small.
    getter pool_wait : Time::Span

    getter? discarded = false

    def initialize(@pool_wait : Time::Span)
    end

    def discard! : Nil
      @discarded = true
    end
  end

  # Shared empty default for `checkout`; never mutated.
  NO_CANCELLATION = Array(AWS::CancellationHandle).new

  # Fiber-safe pool for the SDK's `HTTP::Client` connections.
  #
  # - `max_size` bounds live resources (idle + checked out); `0` means
  #   unbounded.
  # - `max_idle` bounds resources kept between checkouts; a release past
  #   it closes the resource.
  # - `checkout` blocks when exhausted and raises
  #   `AWS::PoolCheckoutTimeoutError` after `checkout_timeout`.
  # - A block that raises discards the resource: the connection may be
  #   mid-response, and re-pooling it would hand the next operation the
  #   previous request's bytes.
  #
  # Waiters are FIFO, and a release hands its resource straight to the
  # oldest waiter so new `checkout` calls can't starve them.
  #
  # The factory runs outside the mutex against a slot reserved inside it;
  # a factory that raises frees the slot and wakes one waiter.
  #
  # Cancellation handles passed to `checkout` refuse the checkout if
  # already cancelled, abort a parked waiter, and are attached to the
  # checked-out resource so `cancel!` closes that connection. Attachments
  # are token-scoped, so overlapping attempts can't detach each other's.
  class ConnectionPool(T)
    def initialize(
      *,
      @max_size : Int32 = 10,
      @max_idle : Int32 = 10,
      @checkout_timeout : Time::Span = 5.seconds,
      @idle_timeout : Time::Span? = nil,
      &factory : -> T
    )
      raise ArgumentError.new("max_size must be >= 0, got #{@max_size}") if @max_size < 0
      raise ArgumentError.new("max_idle must be >= 0, got #{@max_idle}") if @max_idle < 0
      @factory = factory
      @mutex = Mutex.new
      # Idle resources carry their park time so ones older than
      # `idle_timeout` are discarded: servers close idle keep-alives
      # (S3 after ~20s, ALBs at 60s), and reusing one triggers stdlib's
      # silent resend, a duplicate request no hook sees. `nil` disables.
      @idle = Deque({T, Time::Instant}).new
      # One single-slot channel per waiter. A wakeup carries a handed-off
      # resource, or `nil`: a slot was freed or the pool closed, so retry.
      @waiters = Deque(Channel(T?)).new
      @live = 0
      @closed = false
    end

    # Checks out a resource, yields it with a `ConnectionLease`, and
    # returns the block's value. The resource goes back to the pool when
    # the block returns normally; it is closed and discarded when the
    # block raises or exits non-locally, called `lease.discard!`, or a
    # cancellation fired (its close action already tore the connection
    # down).
    #
    # `cancellation` is copied at entry: the caller's array keeps changing,
    # and this checkout must detach only what it attached.
    def checkout(cancellation : Array(AWS::CancellationHandle) = NO_CANCELLATION, & : T, ConnectionLease -> R) : R forall R
      handles = cancellation.empty? ? NO_CANCELLATION : cancellation.dup
      wait_started = monotonic_now
      resource = acquire(handles)
      tokens = attach_cancellation(handles, resource)
      lease = ConnectionLease.new(pool_wait: monotonic_now - wait_started)
      # Cleanup lives in `ensure` so a non-local exit from the block
      # (`return` inside a streaming `get_object` block) can't leak the
      # slot. `completed` stays false on raise and on non-local exit;
      # both discard, since the body may be undrained.
      completed = false # ameba:disable Lint/UselessAssign
      begin
        result = yield resource, lease
        completed = true
        result
      ensure
        detach_cancellation(handles, tokens)
        if completed && !lease.discarded? && handles.none?(&.cancelled?)
          release(resource)
        else
          discard(resource)
        end
      end
    end

    # Closes every idle resource and wakes every waiter (they raise
    # `AWS::PoolClosedError`). Checked-out resources are closed as
    # their checkouts release them. Idempotent.
    def close : Nil
      to_close = [] of T
      @mutex.synchronize do
        return if @closed
        @closed = true
        while entry = @idle.shift?
          @live -= 1
          to_close << entry[0]
        end
        while waiter = @waiters.shift?
          waiter.send(nil)
        end
      end
      to_close.each { |resource| close_resource(resource) }
    end

    # Closes idle resources older than `idle_timeout`, for pools that no
    # longer see checkouts (which reap lazily). No-op without a timeout.
    def reap_expired_idle : Nil
      return if @idle_timeout.nil?
      expired = @mutex.synchronize { harvest_expired_front }
      expired.try(&.each { |resource| close_resource(resource) })
    end

    # Shifts expired entries off the front of the idle deque (park times
    # increase toward the back). Caller holds `@mutex` and closes the
    # returned resources outside it. Nil when nothing expired.
    private def harvest_expired_front : Array(T)?
      cutoff = expiry_cutoff
      return if cutoff.nil?
      expired = nil
      while (entry = @idle.first?) && entry[1] < cutoff
        @idle.shift
        @live -= 1
        (expired ||= [] of T) << entry[0]
      end
      expired
    end

    # Live resources, idle plus checked out.
    def size : Int32
      @mutex.synchronize { @live }
    end

    # Resources parked between checkouts.
    def idle_count : Int32
      @mutex.synchronize { @idle.size }
    end

    # Fibers currently blocked in `checkout`.
    def waiting_count : Int32
      @mutex.synchronize { @waiters.size }
    end

    private def acquire(handles : Array(AWS::CancellationHandle)) : T
      # Registered with every handle; capacity equals the handle count
      # and each handle fires at most once, so sends never block.
      cancel_wakeup = Channel(Nil).new(handles.size)
      handles.each do |handle|
        unless handle.register_waiter(cancel_wakeup)
          # Already cancelled: unregister from the handles registered so far.
          handles.each(&.unregister_waiter(cancel_wakeup))
          raise RequestCancelledError.new
        end
      end

      # The `ensure` unregisters the channel on every exit, so a handle
      # spanning several retries doesn't accumulate one per attempt.
      begin
        deadline = monotonic_now + @checkout_timeout
        # Set after consuming a nil (free slot) wakeup. A cancel seen
        # before the slot is claimed forwards the wake to the next waiter
        # so the capacity isn't stranded.
        consumed_free_slot_wake = false
        loop do
          # A cancel may have landed while not parked.
          if handles.any?(&.cancelled?)
            wake_next_waiter_for_free_slot if consumed_free_slot_wake
            raise RequestCancelledError.new
          end

          found = nil
          expired = nil
          waiter = nil
          reserved = false
          @mutex.synchronize do
            raise PoolClosedError.new if @closed
            # Reuse LIFO from the back so cold connections age out
            # instead of the whole pool being kept lukewarm.
            expired = harvest_expired_front
            found = @idle.pop?.try(&.[0])
            if found.nil?
              if @max_size <= 0 || @live < @max_size
                @live += 1
                reserved = true
              else
                waiter = Channel(T?).new(1)
                @waiters << waiter
              end
            end
          end

          expired.try(&.each { |resource| close_resource(resource) })
          if found
            return found
          end

          return create_resource if reserved

          # Exhausted: park until a handoff, a freed slot, a cancel, or
          # the deadline.
          waiter = waiter.not_nil!
          remaining = deadline - monotonic_now
          return drain_or_timeout(waiter) if remaining <= Time::Span.zero
          consumed_free_slot_wake = false
          select
          when handed = waiter.receive
            return handed if handed
            # nil: a slot was freed or the pool closed; loop again.
            consumed_free_slot_wake = true
          when cancel_wakeup.receive
            abort_cancelled_wait(waiter)
          when timeout(remaining)
            return drain_or_timeout(waiter)
          end
        end
      ensure
        handles.each(&.unregister_waiter(cancel_wakeup))
      end
    end

    # `nil` when expiry is disabled; otherwise the park-time before
    # which an idle entry counts as stale.
    private def expiry_cutoff : Time::Instant?
      @idle_timeout.try { |timeout| monotonic_now - timeout }
    end

    # Clock seam; specs override it to test idle expiry without sleeping.
    protected def monotonic_now : Time::Instant
      Time.instant
    end

    # Cancelled while parked. If removal fails, a handoff already landed:
    # a resource goes back to the pool (it's clean), and a nil free-slot
    # wake is forwarded to the next waiter.
    private def abort_cancelled_wait(waiter : Channel(T?)) : NoReturn
      removed = @mutex.synchronize { @waiters.delete(waiter) }
      unless removed
        if handed = waiter.receive
          release(handed)
        else
          wake_next_waiter_for_free_slot
        end
      end
      raise RequestCancelledError.new
    end

    # Attaches this checkout's close action to every handle and returns
    # the detach tokens. A refused attach means a cancel fired during
    # handoff: undo earlier attachments and discard the resource.
    private def attach_cancellation(handles : Array(AWS::CancellationHandle), resource : T) : Array(UInt64)
      tokens = Array(UInt64).new(handles.size)
      handles.each do |handle|
        # `poison!` also stops `HTTP::Client` from lazily re-dialing on
        # the next `exec`.
        token = handle.attach do
          if resource.responds_to?(:poison!)
            resource.poison!
          else
            resource.close
          end
        end
        if token.nil?
          detach_cancellation(handles, tokens)
          discard(resource)
          raise RequestCancelledError.new
        end
        tokens << token
      end
      tokens
    end

    private def detach_cancellation(handles : Array(AWS::CancellationHandle), tokens : Array(UInt64)) : Nil
      tokens.each_with_index { |token, i| handles[i].detach(token) }
    end

    # Timeout path. Senders shift the waiter and send while holding the
    # mutex, so a failed removal means a value is already in the channel:
    # claim a resource, or forward a nil wake and time out.
    private def drain_or_timeout(waiter : Channel(T?)) : T
      removed = @mutex.synchronize { @waiters.delete(waiter) }
      unless removed
        if handed = waiter.receive
          return handed
        end
        # Nil wake: forward it so the freed slot isn't stranded.
        wake_next_waiter_for_free_slot
      end
      # One consistent snapshot. A closed pool raises `PoolClosedError`,
      # distinct from the backpressure signal of a checkout timeout.
      closed_snap, pool_size_snap, live_snap, idle_snap, waiters_snap = @mutex.synchronize do
        {@closed, @max_size, @live, @idle.size, @waiters.size}
      end
      raise PoolClosedError.new if closed_snap
      raise PoolCheckoutTimeoutError.new(
        @checkout_timeout,
        pool_size: pool_size_snap,
        live: live_snap,
        idle: idle_snap,
        waiters: waiters_snap,
      )
    end

    private def create_resource : T
      @factory.call
    rescue ex
      free_slot
      raise ex
    end

    private def release(resource : T) : Nil
      close = false
      @mutex.synchronize do
        if @closed
          @live -= 1
          close = true
        elsif waiter = @waiters.shift?
          waiter.send(resource)
        elsif @idle.size < @max_idle
          @idle << {resource, monotonic_now}
        else
          @live -= 1
          close = true
        end
      end
      # Closing can hit the network (TLS shutdown) — never under the mutex.
      close_resource(resource) if close
    end

    private def discard(resource : T) : Nil
      close_resource(resource)
      free_slot
    end

    # Gives a reserved-but-unused slot back and wakes one waiter so it
    # can claim the freed capacity. Used when a checked-out resource is
    # discarded or the factory fails.
    private def free_slot : Nil
      @mutex.synchronize do
        @live -= 1
        if waiter = @waiters.shift?
          waiter.send(nil)
        end
      end
    end

    # Passes an unused free-slot wake to the next waiter, if any. `@live`
    # is unchanged: `free_slot` already decremented it.
    private def wake_next_waiter_for_free_slot : Nil
      @mutex.synchronize do
        if waiter = @waiters.shift?
          waiter.send(nil)
        end
      end
    end

    private def close_resource(resource : T) : Nil
      resource.close
    rescue
      # Bare rescue on purpose: a cancellation watchdog may already have
      # closed the transport, and a second close can raise `IO::Error`,
      # `OpenSSL::SSL::Error`, or a plain `Exception`. The resource is
      # dropped either way.
    end
  end
end
