require "../../spec_helper"
require "../../../src/aws-sdk/core/middleware/cancellation_handle"

describe AWS::CancellationHandle do
  it "starts uncancelled" do
    handle = AWS::CancellationHandle.new
    handle.cancelled?.should be_false
  end

  it "runs the attached close action when cancelled" do
    handle = AWS::CancellationHandle.new
    closes = 0
    handle.attach { closes += 1 }.should_not be_nil
    handle.cancel!
    closes.should eq(1)
    handle.cancelled?.should be_true
  end

  it "refuses attach when already cancelled, without running the action" do
    # The watchdog can fire before the work fiber has a connection; nil tells
    # the pool not to start.
    handle = AWS::CancellationHandle.new
    handle.cancel!
    closes = 0
    handle.attach { closes += 1 }.should be_nil
    closes.should eq(0)
  end

  it "is a no-op when cancelled with nothing attached" do
    handle = AWS::CancellationHandle.new
    handle.cancel!
    handle.cancelled?.should be_true
  end

  it "runs the close action at most once across repeated cancels" do
    handle = AWS::CancellationHandle.new
    closes = 0
    handle.attach { closes += 1 }
    handle.cancel!
    handle.cancel!
    closes.should eq(1)
  end

  it "does not run a detached close action" do
    # A late cancel must not close a connection already returned to the pool.
    handle = AWS::CancellationHandle.new
    closes = 0
    token = handle.attach { closes += 1 }.not_nil!
    handle.detach(token)
    handle.cancel!
    closes.should eq(0)
  end

  it "ignores a stale detach token after a newer attach" do
    # A late-unwinding abandoned attempt must not strip the current attempt's action.
    handle = AWS::CancellationHandle.new
    old_closes = 0
    new_closes = 0
    old_token = handle.attach { old_closes += 1 }.not_nil!
    handle.attach { new_closes += 1 }
    handle.detach(old_token) # stale — no-op
    handle.cancel!
    old_closes.should eq(0)
    new_closes.should eq(1)
  end

  it "swallows a close action that raises" do
    handle = AWS::CancellationHandle.new
    handle.attach { raise IO::Error.new("already dead") }
    handle.cancel! # must not raise
    handle.cancelled?.should be_true
  end

  describe "waiter registration" do
    it "pokes registered waiter channels on cancel" do
      handle = AWS::CancellationHandle.new
      wakeup = Channel(Nil).new(1)
      handle.register_waiter(wakeup).should be_true
      handle.cancel!
      wakeup.receive.should be_nil
    end

    it "refuses registration when already cancelled" do
      handle = AWS::CancellationHandle.new
      handle.cancel!
      handle.register_waiter(Channel(Nil).new(1)).should be_false
    end

    it "pokes each registered channel exactly once even across repeated cancels" do
      handle = AWS::CancellationHandle.new
      wakeup = Channel(Nil).new(2)
      handle.register_waiter(wakeup)
      handle.cancel!
      handle.cancel!
      wakeup.receive
      select
      when wakeup.receive
        fail "channel was poked twice"
      else
        # empty — exactly one poke
      end
    end

    it "unregister_waiter drops the channel so cancel! doesn't poke it" do
      # The pool registers a channel per attempt; unregistering keeps them from
      # accumulating for the life of the operation.
      handle = AWS::CancellationHandle.new
      survivor = Channel(Nil).new(1)
      retired = Channel(Nil).new(1)
      handle.register_waiter(survivor)
      handle.register_waiter(retired)
      handle.unregister_waiter(retired)
      handle.cancel!
      survivor.receive
      select
      when retired.receive
        fail "unregistered channel was still poked by cancel!"
      else
        # empty — unregister stuck
      end
    end

    it "unregister_waiter on a never-registered channel is a no-op" do
      # The pool's `ensure` unregisters even when registration failed.
      handle = AWS::CancellationHandle.new
      handle.unregister_waiter(Channel(Nil).new(1)) # would crash if intolerant
    end
  end

  describe "multi-slot attach (nested dispatch)" do
    it "runs BOTH close actions on cancel! when two attaches are live" do
      # A call nested in a streaming block (`s3.get_object { dynamo.put_item }`)
      # attaches on the same fiber-inherited handle; cancel! must close both.
      handle = AWS::CancellationHandle.new
      outer_closes = 0
      inner_closes = 0
      handle.attach { outer_closes += 1 }
      handle.attach { inner_closes += 1 }
      handle.cancel!
      outer_closes.should eq(1)
      inner_closes.should eq(1)
    end

    it "detaching the inner attach leaves the outer live for cancel!" do
      # The completed inner call detached; an operation timeout must still
      # close the outer streaming connection.
      handle = AWS::CancellationHandle.new
      outer_closes = 0
      inner_closes = 0
      handle.attach { outer_closes += 1 }
      inner_token = handle.attach { inner_closes += 1 }.not_nil!
      handle.detach(inner_token)
      handle.cancel!
      outer_closes.should eq(1)
      inner_closes.should eq(0)
    end
  end

  describe "close-action / detach race" do
    it "skips a captured close action that is detached while cancel! runs" do
      # `cancel!` captures the actions under the mutex and runs them outside it.
      # A connection detached in between may already serve another caller. The
      # first action detaches the second here to land in that window.
      handle = AWS::CancellationHandle.new
      closed = 0
      second_token = nil.as(UInt64?)
      handle.attach { second_token.try { |token| handle.detach(token) } }
      second_token = handle.attach { closed += 1 }
      handle.cancel!
      closed.should eq(0)
    end
  end
end
