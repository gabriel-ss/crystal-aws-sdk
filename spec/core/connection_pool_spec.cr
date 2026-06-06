require "../spec_helper"
require "../support/mt_stress"

# Per-example accounting of fake connections; `live` (created, not closed)
# is the invariant each example ends on.
private class ConnRegistry
  property created = 0
  property closed = 0

  def live : Int32
    created - closed
  end
end

private class FakeConn
  getter? closed = false
  # Set while a checkout block holds it, so stress tests catch a connection
  # handed to two fibers.
  property? in_use = false

  def initialize(@registry : ConnRegistry)
    @registry.created += 1
  end

  def close
    # Each connection must be closed exactly once.
    raise "double close on FakeConn" if @closed
    @closed = true
    @registry.closed += 1
  end
end

private class TestBoom < Exception
end

# A client that `close` alone lets reconnect, as `HTTP::Client` does.
private class ReconnectingConn
  getter? poisoned = false

  def poison! : Nil
    @poisoned = true
  end

  def close : Nil
  end
end

# `FakeConn` for real parallelism: its counters are atomic.
private class FakePoolResource
  @holders = ::Atomic(Int32).new(0)

  # Marks the resource as held and returns how many held it already.
  def hold : Int32
    @holders.add(1)
  end

  def let_go : Nil
    @holders.sub(1)
  end

  def close : Nil
  end
end

private def new_pool(max_size = 2, max_idle = 2, checkout_timeout = 100.milliseconds)
  registry = ConnRegistry.new
  pool = AWS::Core::ConnectionPool(FakeConn).new(
    max_size: max_size,
    max_idle: max_idle,
    checkout_timeout: checkout_timeout,
  ) { FakeConn.new(registry) }
  {pool, registry}
end

# A pool with a settable clock, so idle expiry needs no real sleeps.
private class ClockedPool < AWS::Core::ConnectionPool(FakeConn)
  property clock : Time::Instant = Time.instant

  protected def monotonic_now : Time::Instant
    @clock
  end
end

private def clocked_pool(max_size = 2, max_idle = 2, idle_timeout : Time::Span? = 10.seconds)
  registry = ConnRegistry.new
  pool = ClockedPool.new(
    max_size: max_size,
    max_idle: max_idle,
    idle_timeout: idle_timeout,
  ) { FakeConn.new(registry) }
  {pool, registry}
end

# Spin until `condition` holds. Only for waiting until a spawned fiber parks
# in the waiters deque, which has no completion signal.
private def eventually(timeout = 1.second, &condition : -> Bool)
  deadline = Time.instant + timeout
  until condition.call
    raise "condition not met within #{timeout}" if Time.instant > deadline
    Fiber.yield
  end
end

describe AWS::Core::ConnectionPool do
  describe "checkout" do
    it "creates lazily, yields the resource, and returns the block value" do
      pool, registry = new_pool
      registry.created.should eq(0)
      value = pool.checkout { |conn| conn.should be_a(FakeConn); 42 }
      value.should eq(42)
      registry.created.should eq(1)
      pool.size.should eq(1)
      pool.idle_count.should eq(1)
    end

    it "reuses the idle resource across sequential checkouts" do
      pool, registry = new_pool
      first = pool.checkout { |conn| conn }
      second = pool.checkout { |conn| conn }
      second.should be(first)
      registry.created.should eq(1)
    end

    it "reuses the most recently parked of several idle resources" do
      pool, _ = new_pool
      parked_last = pool.checkout do |outer|
        pool.checkout { }
        outer
      end
      pool.idle_count.should eq(2)
      pool.checkout(&.should(be(parked_last)))
    end

    it "rejects negative sizing" do
      registry = ConnRegistry.new
      expect_raises(ArgumentError, "max_size") do
        AWS::Core::ConnectionPool(FakeConn).new(max_size: -1) { FakeConn.new(registry) }
      end
      expect_raises(ArgumentError, "max_idle") do
        AWS::Core::ConnectionPool(FakeConn).new(max_idle: -1) { FakeConn.new(registry) }
      end
    end
  end

  describe "capacity" do
    it "never exceeds max_size and hands a released resource directly to a waiter" do
      pool, registry = new_pool(max_size: 1)
      held = Channel(FakeConn).new
      release_now = Channel(Nil).new
      spawn do
        pool.checkout do |conn|
          held.send(conn)
          release_now.receive
        end
      end
      first = held.receive

      got = Channel(FakeConn).new
      spawn do
        pool.checkout { |conn| got.send(conn) }
      end
      eventually { pool.waiting_count == 1 }
      registry.created.should eq(1)

      release_now.send(nil)
      got.receive.should be(first)
      registry.created.should eq(1)
      pool.waiting_count.should eq(0)
    end

    it "serves waiters in arrival order" do
      pool, _ = new_pool(max_size: 1, checkout_timeout: 5.seconds)
      entered = Channel(Nil).new
      release_now = Channel(Nil).new
      spawn do
        pool.checkout do
          entered.send(nil)
          release_now.receive
        end
      end
      entered.receive

      served = Channel(Int32).new
      2.times do |i|
        spawn { pool.checkout { served.send(i) } }
        eventually { pool.waiting_count == i + 1 }
      end

      release_now.send(nil)
      {served.receive, served.receive}.should eq({0, 1})
    end

    it "treats max_size 0 as unbounded" do
      pool, registry = new_pool(max_size: 0, max_idle: 2)
      conns = Channel(FakeConn).new
      release_now = Channel(Nil).new
      8.times do
        spawn do
          pool.checkout do |conn|
            conns.send(conn)
            release_now.receive
          end
        end
      end
      seen = Array(FakeConn).new(8) { conns.receive }
      seen.uniq!.size.should eq(8)
      pool.size.should eq(8)
      8.times { release_now.send(nil) }
      eventually { pool.size == 2 }
      pool.idle_count.should eq(2)
      registry.live.should eq(2)
    end

    it "closes releases beyond max_idle" do
      pool, registry = new_pool(max_size: 3, max_idle: 1)
      conns = Channel(FakeConn).new
      release_now = Channel(Nil).new
      3.times do
        spawn do
          pool.checkout do |conn|
            conns.send(conn)
            release_now.receive
          end
        end
      end
      3.times { conns.receive }
      registry.created.should eq(3)
      3.times { release_now.send(nil) }
      eventually { pool.size == 1 }
      pool.idle_count.should eq(1)
      registry.closed.should eq(2)
    end

    it "creates fresh each time when max_idle is 0" do
      pool, registry = new_pool(max_idle: 0)
      first = pool.checkout { |conn| conn }
      first.closed?.should be_true
      second = pool.checkout { |conn| conn }
      second.should_not be(first)
      registry.created.should eq(2)
      registry.live.should eq(0)
    end
  end

  describe "checkout timeout" do
    it "raises PoolCheckoutTimeoutError after the deadline when exhausted" do
      pool, _ = new_pool(max_size: 1, checkout_timeout: 60.milliseconds)
      pool.checkout do
        started = Time.instant
        expect_raises(AWS::PoolCheckoutTimeoutError, "60.0ms") do
          pool.checkout { }
        end
        (Time.instant - started).should be >= 60.milliseconds
      end
      # The timed-out waiter must not linger in the deque.
      pool.waiting_count.should eq(0)
    end

    it "carries a {pool_size, live, idle, waiters} snapshot on PoolCheckoutTimeoutError" do
      # Taken under the pool's mutex, so the four fields are consistent.
      pool, _ = new_pool(max_size: 2, checkout_timeout: 30.milliseconds)
      pool.checkout do
        pool.checkout do
          ex = expect_raises(AWS::PoolCheckoutTimeoutError) do
            pool.checkout { }
          end
          ex.pool_size.should eq(2)
          ex.live.should eq(2)
          ex.idle.should eq(0)
          # The timed-out fiber has already left the deque.
          ex.waiters.should eq(0)
          ex.message.not_nil!.should contain("pool_size=2 live=2 idle=0 waiters=0")
        end
      end
    end

    it "recovers cleanly after a timeout — the held resource is still released and reusable" do
      pool, registry = new_pool(max_size: 1, checkout_timeout: 20.milliseconds)
      held = pool.checkout do |conn|
        expect_raises(AWS::PoolCheckoutTimeoutError) { pool.checkout { } }
        conn
      end
      pool.checkout(&.should(be(held)))
      registry.created.should eq(1)
    end
  end

  describe "non-local exit from the checkout block" do
    # `return`/`break`/`next` out of the block (e.g. an early return from a
    # streaming op's block) must still free the slot. It is treated as a
    # discard, since the body may be left undrained.
    it "returns the slot to the pool on a non-local `return` (via ensure)" do
      pool, registry = new_pool(max_size: 1, checkout_timeout: 100.milliseconds)
      helper = -> do
        pool.checkout { |_c, _l| return }
      end
      5.times { helper.call }
      pool.checkout { |c, _l| c.should_not be_nil }
      pool.size.should eq(1)
      registry.closed.should be >= 5
    end

    it "returns the slot on a `break` out of a wrapping loop" do
      pool, registry = new_pool(max_size: 1, checkout_timeout: 100.milliseconds)
      3.times do
        pool.checkout do |_c, _l|
          break
        end
      end
      pool.checkout { |c, _l| c.should_not be_nil }
      pool.size.should eq(1)
      registry.closed.should be >= 3
    end

    it "returns the slot on a `next` inside a block-run loop" do
      pool, _ = new_pool(max_size: 1, checkout_timeout: 100.milliseconds)
      3.times do
        pool.checkout do |_c, _l|
          next
        end
      end
      pool.checkout { |c, _l| c.should_not be_nil }
      pool.size.should eq(1)
    end
  end

  describe "discard on block exception" do
    it "closes the resource instead of re-pooling it" do
      pool, registry = new_pool
      poisoned = nil
      expect_raises(TestBoom) do
        pool.checkout do |conn|
          poisoned = conn
          raise TestBoom.new
        end
      end
      poisoned.not_nil!.closed?.should be_true
      pool.size.should eq(0)
      pool.idle_count.should eq(0)
      fresh = pool.checkout { |conn| conn }
      fresh.should_not be(poisoned)
      registry.created.should eq(2)
    end

    it "frees the slot for a blocked waiter" do
      pool, registry = new_pool(max_size: 1, checkout_timeout: 1.second)
      entered = Channel(Nil).new
      boom_now = Channel(Nil).new
      spawn do
        pool.checkout do
          entered.send(nil)
          boom_now.receive
          raise TestBoom.new
        end
      rescue TestBoom
      end
      entered.receive

      got = Channel(FakeConn).new
      spawn do
        pool.checkout { |conn| got.send(conn) }
      end
      eventually { pool.waiting_count == 1 }

      boom_now.send(nil)
      # The woken waiter builds a fresh connection, not the poisoned one.
      waiter_conn = got.receive
      waiter_conn.closed?.should be_false
      registry.created.should eq(2)
      registry.closed.should eq(1)
    end
  end

  describe "factory failure" do
    it "propagates the error and frees the reserved slot" do
      registry = ConnRegistry.new
      fail_factory = true
      pool = AWS::Core::ConnectionPool(FakeConn).new(max_size: 1) do
        raise TestBoom.new if fail_factory
        FakeConn.new(registry)
      end
      expect_raises(TestBoom) { pool.checkout { } }
      pool.size.should eq(0)
      fail_factory = false
      pool.checkout(&.should(be_a(FakeConn)))
      registry.created.should eq(1)
    end

    it "wakes a wait-queued fiber so it can retry (and surface its own factory error)" do
      registry = ConnRegistry.new
      fail_factory = false
      pool = AWS::Core::ConnectionPool(FakeConn).new(max_size: 1, checkout_timeout: 1.second) do
        raise TestBoom.new if fail_factory
        FakeConn.new(registry)
      end
      entered = Channel(Nil).new
      boom_now = Channel(Nil).new
      spawn do
        pool.checkout do
          entered.send(nil)
          boom_now.receive
          raise TestBoom.new # discard → frees the only slot
        end
      rescue TestBoom
      end
      entered.receive

      result = Channel(Exception?).new
      spawn do
        pool.checkout { }
        result.send(nil)
      rescue ex
        result.send(ex)
      end
      eventually { pool.waiting_count == 1 }

      fail_factory = true
      boom_now.send(nil)
      # The woken waiter reserves the freed slot and hits the factory
      # failure itself, without hanging or leaking the slot.
      result.receive.should be_a(TestBoom)
      pool.size.should eq(0)
    end
  end

  describe "close" do
    it "closes idle resources and is idempotent" do
      pool, registry = new_pool
      pool.checkout { }
      registry.live.should eq(1)
      pool.close
      registry.live.should eq(0)
      pool.close
      registry.closed.should eq(1)
    end

    it "raises PoolClosedError on checkout after close" do
      pool, _ = new_pool
      pool.close
      expect_raises(AWS::PoolClosedError) { pool.checkout { } }
    end

    it "wakes pending waiters with PoolClosedError" do
      pool, _ = new_pool(max_size: 1, checkout_timeout: 5.seconds)
      entered = Channel(Nil).new
      release_now = Channel(Nil).new
      spawn do
        pool.checkout do
          entered.send(nil)
          release_now.receive
        end
      end
      entered.receive

      result = Channel(Exception?).new
      spawn do
        pool.checkout { }
        result.send(nil)
      rescue ex
        result.send(ex)
      end
      eventually { pool.waiting_count == 1 }

      pool.close
      result.receive.should be_a(AWS::PoolClosedError)
      release_now.send(nil)
    end

    it "closes an in-flight resource when its checkout releases after close" do
      pool, registry = new_pool
      entered = Channel(Nil).new
      release_now = Channel(Nil).new
      done = Channel(Nil).new
      spawn do
        pool.checkout do
          entered.send(nil)
          release_now.receive
        end
        done.send(nil)
      end
      entered.receive
      pool.close
      registry.live.should eq(1) # still checked out, not closed yet
      release_now.send(nil)
      done.receive
      registry.live.should eq(0)
      pool.size.should eq(0)
    end
  end

  describe "idle expiry" do
    it "discards an idle connection older than idle_timeout and builds a fresh one" do
      pool, registry = clocked_pool(idle_timeout: 10.seconds)
      stale = pool.checkout { |conn| conn }
      pool.clock += 11.seconds
      fresh = pool.checkout { |conn| conn }
      fresh.should_not be(stale)
      stale.closed?.should be_true
      registry.created.should eq(2)
      pool.size.should eq(1)
    end

    it "reuses an idle connection younger than idle_timeout" do
      pool, registry = clocked_pool(idle_timeout: 10.seconds)
      first = pool.checkout { |conn| conn }
      pool.clock += 9.seconds
      pool.checkout(&.should(be(first)))
      registry.created.should eq(1)
    end

    it "never expires when idle_timeout is nil" do
      pool, registry = clocked_pool(idle_timeout: nil)
      first = pool.checkout { |conn| conn }
      pool.clock += 365.days
      pool.checkout(&.should(be(first)))
      registry.created.should eq(1)
    end

    it "expires a stale entry while reusing a fresher one" do
      pool, registry = clocked_pool(max_size: 2, idle_timeout: 10.seconds)
      conns = Channel(FakeConn).new
      release_now = Channel(Nil).new
      2.times do
        spawn do
          pool.checkout do |conn|
            conns.send(conn)
            release_now.receive
          end
        end
      end
      older = conns.receive
      newer = conns.receive
      release_now.send(nil)
      eventually { pool.idle_count == 1 }
      pool.clock += 5.seconds
      release_now.send(nil)
      eventually { pool.idle_count == 2 }
      # The first entry is expired (12s), the second fresh (7s). Which
      # connection parked first depends on fiber wakeup order, so only the
      # policy is asserted.
      pool.clock += 7.seconds
      survivor = pool.checkout { |conn| conn }
      survivor.closed?.should be_false
      registry.closed.should eq(1)
      pool.size.should eq(1)
      {older, newer}.to_a.count(&.closed?).should eq(1)
    end

    it "reap_expired_idle closes stale idle connections without a checkout" do
      pool, registry = clocked_pool(idle_timeout: 10.seconds)
      pool.checkout { }
      pool.idle_count.should eq(1)
      pool.clock += 11.seconds
      pool.reap_expired_idle
      pool.idle_count.should eq(0)
      pool.size.should eq(0)
      registry.live.should eq(0)
    end

    it "reap_expired_idle leaves fresh connections alone" do
      pool, _ = clocked_pool(idle_timeout: 10.seconds)
      pool.checkout { }
      pool.clock += 5.seconds
      pool.reap_expired_idle
      pool.idle_count.should eq(1)
    end
  end

  describe "pool_wait" do
    it "is near-zero on an uncontended checkout" do
      pool, _ = new_pool
      pool.checkout do |_, lease|
        lease.pool_wait.should be >= Time::Span.zero
        lease.pool_wait.should be < 1.second
      end
    end

    it "reflects time spent queued behind a busy pool" do
      pool, _ = new_pool(max_size: 1, checkout_timeout: 5.seconds)
      entered = Channel(Nil).new
      release_now = Channel(Nil).new
      spawn do
        pool.checkout do
          entered.send(nil)
          release_now.receive
        end
      end
      entered.receive

      waited = Channel(Time::Span).new
      spawn do
        pool.checkout { |_, lease| waited.send(lease.pool_wait) }
      end
      eventually { pool.waiting_count == 1 }
      sleep 30.milliseconds
      release_now.send(nil)
      waited.receive.should be >= 25.milliseconds
    end
  end

  describe "lease" do
    it "discard! closes the resource on normal block exit instead of re-pooling" do
      pool, registry = new_pool
      discarded = nil
      pool.checkout do |conn, lease|
        discarded = conn
        lease.discard!
      end
      discarded.not_nil!.closed?.should be_true
      pool.size.should eq(0)
      pool.idle_count.should eq(0)
      fresh = pool.checkout { |conn| conn }
      fresh.should_not be(discarded)
      registry.created.should eq(2)
    end

    it "discard! frees the slot for a blocked waiter" do
      pool, registry = new_pool(max_size: 1, checkout_timeout: 1.second)
      entered = Channel(Nil).new
      finish = Channel(Nil).new
      spawn do
        pool.checkout do |_, lease|
          entered.send(nil)
          finish.receive
          lease.discard!
        end
      end
      entered.receive

      got = Channel(FakeConn).new
      spawn do
        pool.checkout { |conn| got.send(conn) }
      end
      eventually { pool.waiting_count == 1 }

      finish.send(nil)
      got.receive.closed?.should be_false
      registry.created.should eq(2)
      registry.closed.should eq(1)
    end
  end

  describe "cancellation" do
    it "refuses checkout up-front when a handle was already cancelled" do
      pool, registry = new_pool
      handle = AWS::CancellationHandle.new
      handle.cancel!
      expect_raises(AWS::RequestCancelledError) do
        pool.checkout([handle]) { }
      end
      registry.created.should eq(0)
      pool.size.should eq(0)
    end

    it "poisons a connection that could reconnect, so nothing is sent after the cancel" do
      pool = AWS::Core::ConnectionPool(ReconnectingConn).new(max_size: 1, max_idle: 1, checkout_timeout: 100.milliseconds) { ReconnectingConn.new }
      handle = AWS::CancellationHandle.new
      pool.checkout([handle]) do |conn|
        handle.cancel!
        conn.poisoned?.should be_true
      end
    end

    it "discards the connection when a cancel lands before it can be attached" do
      registry = ConnRegistry.new
      earlier = AWS::CancellationHandle.new
      cancelled = AWS::CancellationHandle.new
      pool = AWS::Core::ConnectionPool(FakeConn).new(max_size: 1, max_idle: 1, checkout_timeout: 100.milliseconds) do
        cancelled.cancel!
        FakeConn.new(registry)
      end
      expect_raises(AWS::RequestCancelledError) do
        pool.checkout([earlier, cancelled]) { fail "checked out after the cancel" }
      end
      registry.created.should eq(1)
      registry.live.should eq(0)
      pool.size.should eq(0)
      earlier.@attachments.should be_empty
    end

    it "closes the checked-out connection when cancelled mid-flight, and the unwind discards it" do
      pool, registry = new_pool
      handle = AWS::CancellationHandle.new
      seen = nil
      expect_raises(IO::Error, "socket closed") do
        pool.checkout([handle]) do |conn|
          seen = conn
          handle.cancel! # watchdog fires while "on the wire"
          conn.closed?.should be_true
          raise IO::Error.new("socket closed") # what exec would do
        end
      end
      seen.not_nil!.closed?.should be_true
      pool.size.should eq(0)
      pool.idle_count.should eq(0)
      registry.created.should eq(1)
    end

    it "discards rather than re-pools when a cancel lands but the block still returns normally" do
      pool, _ = new_pool
      handle = AWS::CancellationHandle.new
      pool.checkout([handle]) do |_conn|
        handle.cancel! # closed the conn just as work finished
      end
      pool.size.should eq(0)
      pool.idle_count.should eq(0)
    end

    it "aborts a fiber parked in the waiter queue immediately, well before checkout_timeout" do
      pool, registry = new_pool(max_size: 1, checkout_timeout: 5.seconds)
      entered = Channel(Nil).new
      release_now = Channel(Nil).new
      spawn do
        pool.checkout do
          entered.send(nil)
          release_now.receive
        end
      end
      entered.receive

      handle = AWS::CancellationHandle.new
      result = Channel(Exception?).new
      started = Time.instant
      spawn do
        pool.checkout([handle]) { }
        result.send(nil)
      rescue ex
        result.send(ex)
      end
      eventually { pool.waiting_count == 1 }

      handle.cancel!
      result.receive.should be_a(AWS::RequestCancelledError)
      (Time.instant - started).should be < 1.second
      pool.waiting_count.should eq(0)

      release_now.send(nil)
      eventually { pool.idle_count == 1 }
      registry.created.should eq(1)
      registry.live.should eq(1)
    end

    it "a released connection skips dead cancelled waiters and reaches a live one" do
      pool, registry = new_pool(max_size: 1, checkout_timeout: 5.seconds)
      entered = Channel(Nil).new
      release_now = Channel(Nil).new
      spawn do
        pool.checkout do |_conn|
          entered.send(nil)
          release_now.receive
        end
      end
      entered.receive

      doomed_handle = AWS::CancellationHandle.new
      doomed = Channel(Exception?).new
      spawn do
        pool.checkout([doomed_handle]) { }
        doomed.send(nil)
      rescue ex
        doomed.send(ex)
      end
      eventually { pool.waiting_count == 1 }

      live = Channel(FakeConn).new
      spawn do
        pool.checkout { |conn| live.send(conn) }
      end
      eventually { pool.waiting_count == 2 }

      doomed_handle.cancel!
      doomed.receive.should be_a(AWS::RequestCancelledError)
      eventually { pool.waiting_count == 1 }

      release_now.send(nil)
      live.receive.closed?.should be_false
      registry.created.should eq(1)
    end

    it "detaches on release so a later cancel cannot close a re-pooled connection" do
      pool, _ = new_pool
      handle = AWS::CancellationHandle.new
      conn = pool.checkout([handle]) { |checked_out| checked_out }
      handle.cancel! # fires after the checkout fully released
      conn.closed?.should be_false
      pool.idle_count.should eq(1)
      # The cancelled handle still blocks its next checkout.
      expect_raises(AWS::RequestCancelledError) do
        pool.checkout([handle]) { }
      end
    end

    it "scopes detach per checkout — an earlier checkout's release does not strip a later attachment" do
      pool, _ = new_pool(max_size: 2)
      handle = AWS::CancellationHandle.new
      second_conn = nil
      pool.checkout([handle]) do |_first|
      end
      entered = Channel(Nil).new
      finish = Channel(Nil).new
      caught = Channel(Exception?).new
      spawn do
        pool.checkout([handle]) do |conn|
          second_conn = conn
          entered.send(nil)
          finish.receive
          raise IO::Error.new("closed under us") if conn.closed?
        end
        caught.send(nil)
      rescue ex
        caught.send(ex)
      end
      entered.receive
      # The second connection is closed: detaching after the first checkout
      # must not have cleared the handle's coverage.
      handle.cancel!
      finish.send(nil)
      caught.receive.should be_a(IO::Error)
      second_conn.not_nil!.closed?.should be_true
    end
  end

  # Interleavings that cannot be sequenced from outside: handoff-vs-timeout
  # races, discard wakeups, slot accounting under churn. FakeConn's
  # double-close check and `in_use` flag make pool bugs hard failures.
  describe "stress" do
    it "preserves invariants under churn with failing checkouts" do
      pool, registry = new_pool(max_size: 4, max_idle: 4, checkout_timeout: 5.seconds)
      active = 0
      max_active = 0
      done = Channel(Nil).new
      fibers = 32
      iterations = 25

      fibers.times do |fiber_i|
        spawn do
          iterations.times do |i|
            pool.checkout do |conn|
              raise "resource handed to two fibers" if conn.in_use?
              conn.in_use = true
              active += 1
              max_active = {max_active, active}.max
              Fiber.yield
              begin
                raise TestBoom.new if (fiber_i + i) % 7 == 0
              ensure
                active -= 1
                conn.in_use = false
              end
            end
          rescue TestBoom
          end
          done.send(nil)
        end
      end
      fibers.times { done.receive }

      max_active.should be <= 4
      pool.waiting_count.should eq(0)
      pool.size.should eq(pool.idle_count)
      registry.live.should eq(pool.size)
      pool.close
      registry.live.should eq(0)
    end

    it "preserves invariants when cancellations churn against checkouts and waiters" do
      pool, registry = new_pool(max_size: 2, max_idle: 2, checkout_timeout: 50.milliseconds)
      done = Channel(Nil).new
      fibers = 12
      iterations = 20

      fibers.times do |fiber_i|
        spawn do
          iterations.times do |i|
            handle = AWS::CancellationHandle.new
            begin
              case (fiber_i + i) % 3
              when 0
                # Cancel mid-flight and unwind as a failed exec would.
                pool.checkout([handle]) do |conn|
                  raise "resource handed to two fibers" if conn.in_use?
                  conn.in_use = true
                  begin
                    handle.cancel!
                    raise IO::Error.new("cancelled")
                  ensure
                    conn.in_use = false
                  end
                end
              when 1
                # Cancel from a sibling fiber while (possibly) parked.
                spawn { handle.cancel! }
                pool.checkout([handle]) do |conn|
                  raise "resource handed to two fibers" if conn.in_use?
                  conn.in_use = true
                  Fiber.yield
                  conn.in_use = false
                end
              else
                pool.checkout do |conn|
                  raise "resource handed to two fibers" if conn.in_use?
                  conn.in_use = true
                  Fiber.yield
                  conn.in_use = false
                end
              end
            rescue IO::Error | AWS::RequestCancelledError | AWS::PoolCheckoutTimeoutError
            end
          end
          done.send(nil)
        end
      end
      fibers.times { done.receive }

      pool.waiting_count.should eq(0)
      pool.size.should eq(pool.idle_count)
      registry.live.should eq(pool.size)
      pool.close
      registry.live.should eq(0)
    end

    it "loses no resource when checkout timeouts race releases on a single-connection pool" do
      pool, registry = new_pool(max_size: 1, max_idle: 1, checkout_timeout: 2.milliseconds)
      successes = 0
      timeouts = 0
      done = Channel(Nil).new
      fibers = 16
      iterations = 30

      fibers.times do |fiber_i|
        spawn do
          iterations.times do |i|
            pool.checkout do |conn|
              raise "resource handed to two fibers" if conn.in_use?
              conn.in_use = true
              # Sometimes hold past other fibers' 2ms deadlines to hit
              # the timeout-vs-handoff path.
              sleep((fiber_i + i) % 3 == 0 ? 3.milliseconds : Time::Span.zero)
              conn.in_use = false
            end
            successes += 1
          rescue AWS::PoolCheckoutTimeoutError
            timeouts += 1
          end
          done.send(nil)
        end
      end
      fibers.times { done.receive }

      (successes + timeouts).should eq(fibers * iterations)
      successes.should be > 0
      timeouts.should be > 0
      pool.waiting_count.should eq(0)
      # The single connection was never lost or double-closed.
      pool.size.should be <= 1
      registry.live.should eq(pool.size)
      pool.close
      registry.live.should eq(0)
    end

    # A race would over-allocate past `max_size` or lease one resource to two
    # fibers at once.
    it "ConnectionPool respects max_size + no double-lease under contention" do
      created = ::Atomic(Int32).new(0)
      pool = AWS::Core::ConnectionPool(FakePoolResource).new(
        max_size: 4,
        max_idle: 4,
        checkout_timeout: 5.seconds,
      ) { created.add(1); FakePoolResource.new }
      double_lease = ::Atomic(Int32).new(0)
      AWS::Spec.mt_stress(fibers: 8, iterations: 200) do
        pool.checkout do |resource, _lease|
          double_lease.add(1) if resource.hold != 0
          Fiber.yield
          resource.let_go
        end
      end
      double_lease.get.should eq(0)
      created.get.should be <= 4
    ensure
      pool.try &.close
    end
  end
end

describe "AWS::Core.drain_for_reuse?" do
  it "treats a nil IO as clean (bodiless response)" do
    AWS::Core.drain_for_reuse?(nil).should be_true
  end

  it "treats an already-EOF IO as clean" do
    io = IO::Memory.new("payload")
    io.gets_to_end
    AWS::Core.drain_for_reuse?(io).should be_true
  end

  it "drains a small remainder to EOF and reports clean" do
    io = IO::Memory.new("x" * 10_000)
    io.skip(4_000) # caller read part of the body
    AWS::Core.drain_for_reuse?(io).should be_true
    io.pos.should eq(10_000) # remainder was consumed off the wire
  end

  it "drains exactly up to the budget boundary" do
    io = IO::Memory.new("x" * AWS::Core::DRAIN_FOR_REUSE_BUDGET)
    AWS::Core.drain_for_reuse?(io).should be_true
  end

  it "gives up on a remainder larger than the budget" do
    io = IO::Memory.new("x" * (AWS::Core::DRAIN_FOR_REUSE_BUDGET + 1))
    AWS::Core.drain_for_reuse?(io).should be_false
  end

  it "respects an explicit budget" do
    AWS::Core.drain_for_reuse?(IO::Memory.new("x" * 100), budget: 99).should be_false
    AWS::Core.drain_for_reuse?(IO::Memory.new("x" * 100), budget: 100).should be_true
  end

  it "reports unclean when the IO raises (e.g. caller closed it)" do
    io = IO::Memory.new("payload")
    io.close
    AWS::Core.drain_for_reuse?(io).should be_false
  end

  it "reports unclean when the wall-clock deadline crosses before EOF" do
    # A trickling peer resets the per-read timeout on every read, so
    # `DRAIN_FOR_REUSE_TIMEOUT` bounds total wall clock. A zero timeout must
    # reject even a body within the byte budget.
    io = ::IO::Memory.new("x" * 4_096)
    AWS::Core.drain_for_reuse?(io, timeout: 0.nanoseconds).should be_false
  end
end
