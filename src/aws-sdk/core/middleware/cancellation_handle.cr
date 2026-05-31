# Lets a timeout watchdog interrupt in-flight work. Crystal has no fiber
# cancellation, so a blocked socket read is aborted by closing the IO from
# another fiber. The timeout middleware creates the handle; the connection pool
# attaches a close action for the checked-out client and registers its
# acquire-wait wakeup channel. A cancelled connection is discarded, never re-pooled.
#
# Attachments are multi-slot and token-scoped: the pool attaches to every handle
# on the context stack, so a nested dispatch inside a streaming callback attaches
# to the same outer handle, and its `detach` must not remove the outer close action.
class AWS::CancellationHandle
  @mutex : Mutex
  @cancelled : Bool
  @attachments : Hash(UInt64, Attachment)
  @next_token : UInt64
  @waiter_wakeups : Array(Channel(Nil))

  # `cancel!` invokes close actions outside the mutex; the `@live` CAS keeps a
  # concurrent `detach` from letting it close a connection already re-pooled.
  private class Attachment
    @live = Atomic(UInt8).new(1_u8)

    def initialize(@close_action : Proc(Nil))
    end

    def close_if_live : Nil
      return unless @live.compare_and_set(1_u8, 0_u8)[1]
      @close_action.call
    end

    def mark_detached : Nil
      @live.set(0_u8)
    end
  end

  def initialize
    @mutex = Mutex.new
    @cancelled = false
    @attachments = {} of UInt64 => Attachment
    @next_token = 0_u64
    @waiter_wakeups = [] of Channel(Nil)
  end

  # Registers a close action (typically `{ client.close }` from the pool).
  # Returns a token for `detach`, or `nil` when already cancelled: the caller
  # must not proceed.
  def attach(&close_action : ->) : UInt64?
    @mutex.synchronize do
      return if @cancelled
      @next_token &+= 1
      my_token = @next_token
      @attachments[my_token] = Attachment.new(close_action)
      my_token
    end
  end

  # Releases the attachment for `token`, so an in-flight `cancel!` that already
  # captured it does not close a resource returned to the pool.
  def detach(token : UInt64) : Nil
    attachment = @mutex.synchronize { @attachments.delete(token) }
    attachment.try(&.mark_detached)
  end

  # Registers a wakeup channel for a fiber about to park in the pool's acquire
  # queue; `cancel!` sends on it once. Returns `false` when already cancelled.
  # The channel needs capacity for one message per handle it is registered with.
  def register_waiter(wakeup : Channel(Nil)) : Bool
    @mutex.synchronize do
      return false if @cancelled
      @waiter_wakeups << wakeup
      true
    end
  end

  # Drops a wakeup channel so a long-lived handle doesn't accumulate one per
  # attempt. No-op for a channel that was never registered.
  def unregister_waiter(wakeup : Channel(Nil)) : Nil
    @mutex.synchronize do
      @waiter_wakeups.delete(wakeup)
    end
  end

  # Runs every live close action, wakes every registered pool waiter, and makes
  # later `attach`/`register_waiter` calls refuse. Idempotent.
  def cancel! : Nil
    attachments = nil
    wakeups = nil
    @mutex.synchronize do
      return if @cancelled
      @cancelled = true
      # The entries stay, so a `detach` can still reach a captured action.
      attachments = @attachments.values
      wakeups = @waiter_wakeups
      @waiter_wakeups = [] of Channel(Nil)
    end
    # Outside the mutex: close actions touch the network, and poking
    # pool-owned channels under our lock risks lock-order inversion.
    attachments.try &.each do |attachment|
      attachment.close_if_live
    rescue
      # Best-effort: the close may already have run from the request
      # fiber, and a second close can raise anything.
    end
    wakeups.try(&.each(&.send(nil)))
  end

  # Read under the mutex so it is ordered with `cancel!` under multi-threaded execution contexts.
  def cancelled? : Bool
    @mutex.synchronize { @cancelled }
  end
end
