require "../spec_helper"
require "../support/mt_stress"

# `AWS::CancellationContext` is the fiber-keyed stack of operation contexts.
# Sub-fetches (credential refresh, endpoint discovery, S3 Express
# CreateSession) call `guard!`, which raises `RequestCancelledError` once the
# outer operation is cancelled.

private def fixture_context : AWS::Middleware::Context
  AWS::Middleware::Context.new(
    request: HTTP::Request.new("GET", "/"),
    endpoint: URI.parse("https://example.com"),
    service: "svc",
    region: "us-east-1",
    operation: "OpX",
    traits: AWS::Middleware::OperationTraits.new,
    config: AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
    ),
  )
end

# Minimal `CancellableContext`, cheap enough to build in a stress loop.
private class StubCancellable
  include ::AWS::CancellableContext
  property? cancelled : Bool = false

  def attempt_cancelled? : Bool
    false
  end

  def cancel_handles_snapshot : Array(::AWS::CancellationHandle)
    [] of ::AWS::CancellationHandle
  end
end

describe AWS::CancellationContext do
  it "returns false when no dispatch is in flight" do
    AWS::CancellationContext.cancelled?.should be_false
    AWS::CancellationContext.guard! # no-op, no raise
  end

  it "returns true when the pushed context has been cancelled" do
    ctx = fixture_context
    ctx.scope.cancel!
    AWS::CancellationContext.with(ctx) do
      AWS::CancellationContext.cancelled?.should be_true
      expect_raises(AWS::RequestCancelledError, /sub-dispatch cancelled/) do
        AWS::CancellationContext.guard!
      end
    end
  end

  it "returns true when the pushed context has attempt_cancelled? set" do
    ctx = fixture_context
    ctx.__attempt_cancel!
    AWS::CancellationContext.with(ctx) do
      AWS::CancellationContext.cancelled?.should be_true
    end
  end

  it "pops the frame after the block returns (normal exit)" do
    ctx = fixture_context
    ctx.scope.cancel!
    AWS::CancellationContext.with(ctx) { }
    AWS::CancellationContext.cancelled?.should be_false
  end

  it "pops the frame after an exception unwinds through the block" do
    ctx = fixture_context
    ctx.scope.cancel!
    expect_raises(Exception, /boom/) do
      AWS::CancellationContext.with(ctx) { raise "boom" }
    end
    AWS::CancellationContext.cancelled?.should be_false
  end

  it "walks the whole stack — inner dispatch on the same fiber inherits outer's cancel" do
    outer = fixture_context
    inner = fixture_context
    # A sub-dispatch pushes `inner` over `outer`; cancelling `outer` must be
    # visible from inside `inner`.
    AWS::CancellationContext.with(outer) do
      AWS::CancellationContext.with(inner) do
        outer.__attempt_cancel!
        AWS::CancellationContext.cancelled?.should be_true
        expect_raises(AWS::RequestCancelledError) do
          AWS::CancellationContext.guard!
        end
      end
    end
  end

  it "detached hides the caller's frames for the block, then restores them" do
    ctx = fixture_context
    ctx.scope.cancel!
    AWS::CancellationContext.with(ctx) do
      AWS::CancellationContext.detached do
        AWS::CancellationContext.cancelled?.should be_false
        # A dispatch inside the block still sees its own context.
        inner = fixture_context
        inner.scope.cancel!
        AWS::CancellationContext.with(inner) { AWS::CancellationContext.cancelled?.should be_true }
        AWS::CancellationContext.cancelled?.should be_false
      end
      AWS::CancellationContext.cancelled?.should be_true

      expect_raises(Exception, /boom/) { AWS::CancellationContext.detached { raise "boom" } }
      AWS::CancellationContext.snapshot_current_stack.should eq([ctx])
    end
  end

  it "different fibers hold different stacks" do
    ctx = fixture_context
    ctx.scope.cancel!
    other_saw_cancelled = false
    ch = Channel(Nil).new
    AWS::CancellationContext.with(ctx) do
      spawn do
        other_saw_cancelled = AWS::CancellationContext.cancelled?
        ch.send(nil)
      end
      ch.receive
    end
    other_saw_cancelled.should be_false
  end

  # Each fiber pushes its own context and cancels it; `cancelled?` must reflect
  # only the current fiber's stack.
  it "cancelled? observes only the current fiber's stack, correctly, under concurrent flips" do
    wrong = ::Atomic(Int32).new(0)
    AWS::Spec.mt_stress(fibers: 8, iterations: 100) do |_|
      ctx = StubCancellable.new
      AWS::CancellationContext.with(ctx) do
        wrong.add(1) if AWS::CancellationContext.cancelled?
        ctx.cancelled = true
        wrong.add(1) unless AWS::CancellationContext.cancelled?
      end
    end
    wrong.get.should eq(0)
  end
end
