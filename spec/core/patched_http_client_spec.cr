require "../spec_helper"
require "../../src/aws-sdk/core/patched_http_client"
require "../../src/aws-sdk/sts"
require "http/server"

# Minimal `CancellableContext` for the fiber-keyed cancellation stack.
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

# Counts complete requests written (each ends with CRLF CRLF).
private class FakeSocket < IO
  getter request_count : Int32 = 0
  @write_buffer : String = ""

  def write(slice : Bytes) : Nil
    @write_buffer += String.new(slice)
    # Writes may split a request; count each completed one.
    while idx = @write_buffer.index("\r\n\r\n")
      @request_count += 1
      @write_buffer = @write_buffer[(idx + 4)..]
    end
  end

  def read(slice : Bytes) : Int32
    raise IO::Error.new("connection reset (fake)")
  end

  def flush
  end

  def close
  end
end

# Like FakeSocket, but the read error carries `Errno::ECONNRESET`, which
# stdlib's `should_retry_request?` retries.
private class ECONNResetSocket < IO
  getter request_count : Int32 = 0
  @write_buffer : String = ""

  def write(slice : Bytes) : Nil
    @write_buffer += String.new(slice)
    while idx = @write_buffer.index("\r\n\r\n")
      @request_count += 1
      @write_buffer = @write_buffer[(idx + 4)..]
    end
  end

  def read(slice : Bytes) : Int32
    raise IO::Error.from_os_error("read", Errno::ECONNRESET)
  end

  def flush
  end

  def close
  end
end

describe AWS::PatchedHTTPClient do
  # Stdlib's `HTTP::Client` closes the socket and resends a replayable request
  # (idempotent, no body) once after ECONNRESET on a reused connection. A client
  # on an injected IO cannot reconnect, so a resend shows as "cannot be
  # reconnected" in place of the ECONNRESET.
  it "surfaces ECONNRESET on a replayable request instead of resending it" do
    socket = ECONNResetSocket.new
    client = AWS::PatchedHTTPClient.new(socket, host: "example.com")

    error = expect_raises(IO::Error) { client.exec(HTTP::Request.new("GET", "/")) }
    error.os_error.should eq(Errno::ECONNRESET)
    socket.request_count.should eq(1)
  end

  # The block form (streaming dispatch) takes another path through stdlib.
  it "surfaces ECONNRESET from the block-form exec instead of resending" do
    socket = ECONNResetSocket.new
    client = AWS::PatchedHTTPClient.new(socket, host: "example.com")

    error = expect_raises(IO::Error) do
      client.exec(HTTP::Request.new("GET", "/blob")) { |_response| fail "no response arrived" }
    end
    error.os_error.should eq(Errno::ECONNRESET)
    socket.request_count.should eq(1)
  end

  it "control: stdlib HTTP::Client does attempt the resend" do
    client = HTTP::Client.new(ECONNResetSocket.new, host: "example.com")
    expect_raises(Exception, "This HTTP::Client cannot be reconnected") do
      client.exec(HTTP::Request.new("GET", "/"))
    end
  end

  # An attempt timeout during connect/TLS: `close` cannot interrupt a
  # connect in progress (`@io` is not yet set), so the client re-checks the
  # cancel flag after connecting and before sending. Simulated with a
  # pre-cancelled context.
  it "raises RequestCancelledError between connect and send when the outer op is cancelled" do
    socket = FakeSocket.new
    client = AWS::PatchedHTTPClient.new(socket, host: "example.com")

    ctx = StubCancellable.new
    ctx.cancelled = true

    ::AWS::CancellationContext.with(ctx) do
      expect_raises(::AWS::RequestCancelledError) do
        client.exec(HTTP::Request.new("POST", "/", body: "payload"))
      end
    end

    socket.request_count.should eq(0)
  end

  it "raises RequestCancelledError before wire send on the block-form exec too" do
    socket = FakeSocket.new
    client = AWS::PatchedHTTPClient.new(socket, host: "example.com")

    ctx = StubCancellable.new
    ctx.cancelled = true

    ::AWS::CancellationContext.with(ctx) do
      expect_raises(::AWS::RequestCancelledError) do
        client.exec(HTTP::Request.new("PUT", "/", body: "b")) do |_r|
          fail "unreachable — cancel raises before response block"
        end
      end
    end

    socket.request_count.should eq(0)
  end

  # `close` nils `@io` and stdlib reconnects lazily on next use, so a cancel
  # landing between `guard!` and the send could otherwise go out on a fresh
  # socket. After `poison!` the client refuses to reconnect.
  it "refuses to reconnect after poison! (cancel latch — parallel-runtime race)" do
    socket = FakeSocket.new
    client = AWS::PatchedHTTPClient.new(socket, host: "example.com")
    client.poison!
    expect_raises(::IO::Error, /poisoned|refusing to reconnect/) do
      client.exec(HTTP::Request.new("POST", "/", body: "payload"))
    end
    socket.request_count.should eq(0)
  end

  # Plain `close` must not latch: stdlib closes after every `Connection:
  # close` response and the pool may hand the client out again, which must
  # then reconnect.
  it "plain close (routine after-response) does NOT latch — reuse works" do
    # A real server, since FakeSocket cannot reconnect.
    server = ::HTTP::Server.new do |ctx|
      ctx.response.headers["Connection"] = "close"
      ctx.response.print "ok"
    end
    addr = server.bind_tcp 0
    spawn server.listen
    begin
      client = AWS::PatchedHTTPClient.new(addr.address, addr.port)
      r1 = client.exec("GET", "/")
      r1.status_code.should eq(200)
      r1.keep_alive?.should be_false
      r2 = client.exec("GET", "/")
      r2.status_code.should eq(200)
    ensure
      server.close
    end
  end

  it "dispatch raises when a buffered response body ends before its Content-Length" do
    server = TCPServer.new("127.0.0.1", 0)
    spawn do
      if socket = server.accept?
        # Read the whole request: closing with unread input resets the connection.
        request = HTTP::Request.from_io(socket)
        request.body.try(&.gets_to_end) if request.is_a?(HTTP::Request)
        socket << "HTTP/1.1 200 OK\r\nContent-Length: 1000\r\n\r\nshort"
        socket.close
      end
    end
    client = AWS::STS::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
      endpoint_url: "http://127.0.0.1:#{server.local_address.port}",
      max_attempts: 1,
    ))
    error = expect_raises(AWS::NetworkError, /Content-Length=1000 but delivered 5 bytes/) do
      client.get_caller_identity(AWS::STS::GetCallerIdentityRequest.new)
    end
    error.underlying.should be_a(IO::Error)
  ensure
    client.try(&.close)
    server.try(&.close)
  end
end
