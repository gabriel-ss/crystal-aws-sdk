require "../../spec_helper"
require "../../support/stub_http"
require "../../../src/aws-sdk/core/auth"

# Counts `attach` calls, i.e. whether anything registered a close action.
private class CountingHandle < ::AWS::CancellationHandle
  getter attach_count : Int32 = 0

  def attach(&close_action : ->) : UInt64?
    @attach_count += 1
    super(&close_action)
  end
end

# Exposes one handle to `CancellationContext.current_cancel_handles`.
private class StubCancellableWithHandle
  include ::AWS::CancellableContext

  property? cancelled : Bool = false

  def initialize(@handle : ::AWS::CancellationHandle)
  end

  def attempt_cancelled? : Bool
    false
  end

  def cancel_handles_snapshot : Array(::AWS::CancellationHandle)
    [@handle]
  end
end

describe AWS::Auth do
  describe ".with_aws_http_client" do
    it "does not wire the calling operation's cancellation into the credential socket" do
      # A credential fetch is shared: other callers wait on the refresh mutex, so
      # one caller's attempt timeout must not close the socket they all need.
      # Connect/read timeouts already bound the fetch. Go likewise detaches the
      # caller's context, and Ruby never propagates cancellation into refresh.
      # Asserted on the contract, since a mid-read cancel can't be raced
      # deterministically.
      handle = CountingHandle.new
      ctx = StubCancellableWithHandle.new(handle)

      StubHTTP.wrap do
        StubHTTP.stub(:get, "http://credentials.example.com/fetch")
          .to_return(status: 200, body: "ok")

        ::AWS::CancellationContext.with(ctx) do
          response = AWS::Auth.with_aws_http_client(URI.parse("http://credentials.example.com")) do |client|
            client.get("/fetch")
          end
          response.status_code.should eq(200)
        end
      end

      handle.attach_count.should eq(0)
    end

    it "still refuses to open a socket for an already-cancelled operation" do
      # The pre-send guard stays: an unwound caller doesn't start a fetch.
      # `TimeoutMiddleware` sets the cancel flags (`cancel!`, `__attempt_cancel!`)
      # that `CancellationContext.cancelled?` reads, so the handles aren't needed.
      handle = ::AWS::CancellationHandle.new
      ctx = StubCancellableWithHandle.new(handle)
      ctx.cancelled = true
      handle.cancel!

      ::AWS::CancellationContext.with(ctx) do
        expect_raises(::AWS::RequestCancelledError) do
          AWS::Auth.with_aws_http_client(URI.parse("http://credentials.example.com")) do |client|
            client.get("/fetch")
          end
        end
      end
    end
  end
end
