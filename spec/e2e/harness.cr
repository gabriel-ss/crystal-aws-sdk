require "http/server"
require "../../src/aws-sdk"

# In-process HTTP server for the e2e specs. `Config#endpoint_url` points the
# SDK at it, so requests go through a real socket, which `StubHTTP` replaces.
# One server per `describe`; `reset` between examples.
module E2E
  class LocalHttpFixture
    getter port : Int32
    getter requests : Array(RecordedRequest)

    # Snapshot of a received request; the live request's body IO is consumed.
    record RecordedRequest,
      method : String,
      path : String,
      query : String?,
      headers : ::HTTP::Headers,
      body : String,
      # Tells whether two requests shared a connection.
      peer : ::Socket::Address?

    @mutex = Mutex.new
    @routes = [] of {String, Regex, Proc(::HTTP::Server::Context, Nil)}
    @server : ::HTTP::Server
    @requests : Array(RecordedRequest)

    def initialize
      @requests = [] of RecordedRequest
      @server = ::HTTP::Server.new do |ctx|
        # Drain the body first so the snapshot holds the bytes the SDK sent.
        body_bytes = ctx.request.body.try(&.gets_to_end) || ""
        recorded = RecordedRequest.new(
          method: ctx.request.method,
          path: ctx.request.path,
          query: ctx.request.query,
          headers: ctx.request.headers.dup,
          body: body_bytes,
          peer: ctx.remote_address,
        )
        @mutex.synchronize { @requests << recorded }
        ctx.request.body = ::IO::Memory.new(body_bytes)

        route = @mutex.synchronize do
          @routes.find { |m, r, _| m == ctx.request.method && r =~ ctx.request.path }
        end
        if route
          begin
            route[2].call(ctx)
          rescue ex
            # 599 (not an AWS status) with the error message, so the SDK doesn't hang.
            ctx.response.status_code = 599
            ctx.response.print "e2e harness handler error: #{ex.class}: #{ex.message}"
          end
        else
          ctx.response.status_code = 599
          ctx.response.print "e2e harness: unmatched #{ctx.request.method} #{ctx.request.path}"
        end
      end
      addr = @server.bind_tcp("127.0.0.1", 0)
      @port = addr.port
      spawn { @server.listen }
    end

    # Registers a handler; the first (method, path) match wins.
    def stub(method : String, path : Regex, &handler : ::HTTP::Server::Context ->) : Nil
      @mutex.synchronize { @routes << {method, path, handler} }
    end

    def stub_ok(method : String, path : Regex, body : String, content_type : String = "application/octet-stream") : Nil
      stub(method, path) do |ctx|
        ctx.response.headers["Content-Type"] = content_type
        ctx.response.print body
      end
    end

    def stub_status(method : String, path : Regex, status : Int32, body : String = "", content_type : String? = nil) : Nil
      stub(method, path) do |ctx|
        ctx.response.status_code = status
        ctx.response.headers["Content-Type"] = content_type if content_type
        ctx.response.print body
      end
    end

    # Writes `body_bytes` with a matching Content-Length.
    def stub_fixed_body(method : String, path : Regex, body_bytes : Bytes, content_type : String = "application/octet-stream") : Nil
      stub(method, path) do |ctx|
        ctx.response.headers["Content-Type"] = content_type
        ctx.response.content_length = body_bytes.size
        ctx.response.write(body_bytes)
      end
    end

    # Static AWS test-vector credentials; path-style S3 so bucket names stay in
    # the path the harness routes on.
    def config(region : String = "us-east-1") : AWS::Config
      AWS::Config.new(
        region: region,
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        endpoint_url: "http://127.0.0.1:#{@port}",
        force_path_style: true,
      )
    end

    # Clears requests and routes. Call from `before_each`.
    def reset : Nil
      @mutex.synchronize do
        @requests.clear
        @routes.clear
      end
    end

    def close : Nil
      @server.close
    end
  end

  # Raw TCP server for faults `HTTP::Server` can't produce, such as closing
  # before any response bytes. The handler gets the socket and a 1-based
  # attempt counter.
  class FaultInjector
    getter port : Int32
    @attempt : Atomic(Int32) = Atomic(Int32).new(0)
    @handler_mutex : Mutex = Mutex.new
    @handler : Proc(::TCPSocket, Int32, Nil)? = nil
    @server : ::TCPServer
    @accept_fiber : Fiber?

    def initialize
      @server = ::TCPServer.new("127.0.0.1", 0)
      @port = @server.local_address.port
      @accept_fiber = spawn do
        accept_loop
      end
    end

    private def accept_loop
      loop do
        client = @server.accept?
        break if client.nil?
        current_attempt = @attempt.add(1) + 1
        handler = @handler_mutex.synchronize { @handler }
        spawn do
          if handler
            begin
              handler.call(client, current_attempt)
            rescue
              # Close so the SDK sees a socket error instead of hanging.
              client.close rescue nil
            end
          else
            client.close rescue nil
          end
        end
      end
    end

    def on_connect(&handler : ::TCPSocket, Int32 ->) : Nil
      @handler_mutex.synchronize { @handler = handler }
    end

    # Reads up to the end of the request headers so the client's write doesn't
    # block; any body is discarded with the socket.
    def self.drain_http_request(socket : ::TCPSocket) : Nil
      buffer = Bytes.new(4096)
      loop do
        n = socket.read(buffer)
        break if n == 0
        break if buffer[0, n].to_a.each_cons(4).any? { |quad| quad == [0x0D, 0x0A, 0x0D, 0x0A] }
      end
    rescue ::IO::Error
      # Client already disconnected.
    end

    def config(region : String = "us-east-1") : AWS::Config
      AWS::Config.new(
        region: region,
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        endpoint_url: "http://127.0.0.1:#{@port}",
        force_path_style: true,
      )
    end

    def close : Nil
      @server.close
    end
  end
end
