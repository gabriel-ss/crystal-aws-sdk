require "http/client"
require "uri"

# Stubbed HTTP responses for specs, served below `HTTP::Client`.
#
#     StubHTTP.wrap do
#       StubHTTP.stub(:get, "https://sts.us-east-1.amazonaws.com/").to_return(status: 200, body: "...")
#       client.get_caller_identity
#     end
#
# Inside `wrap`, a client that would open a socket gets an in-memory connection.
# The request is parsed from the bytes the client wrote, and the response is
# parsed by the client from the bytes written back, so everything above the
# socket is the code that runs in production. The first matching stub answers.
#
# A request that matches no stub, or that a server would misread, raises
# `BadRequest`, and so does the end of `wrap`, in case the code under test
# rescued it.
#
# Outside `wrap`, only connections to this machine are allowed, for specs that
# start a server of their own.
module StubHTTP
  extend self

  # Not an `IO::Error`, so the SDK doesn't retry it.
  class BadRequest < ::Exception
  end

  class ConnectionNotAllowed < ::Exception
  end

  @@mutex = Mutex.new

  # What one `wrap` holds.
  private class Session
    getter stubs = [] of Stub
    getter bad_requests = [] of String
    getter connections = [] of Connection
  end

  # nil outside `wrap`.
  @@session : Session?

  def wrap(&)
    session = Session.new
    outer = @@mutex.synchronize do
      @@session.tap { @@session = session }
    end
    begin
      result = yield
    ensure
      overlapped = @@mutex.synchronize do
        innermost = @@session.same?(session)
        @@session = outer
        !innermost
      end
    end
    raise "StubHTTP.wrap blocks in different fibers overlap" if overlapped
    raise BadRequest.new(session.bad_requests.join('\n')) unless session.bad_requests.empty?
    result
  end

  # Drops the stubs of the current `wrap`.
  def reset : Nil
    @@mutex.synchronize { @@session.try(&.stubs.clear) }
  end

  # Connections of the current `wrap` that the client hasn't closed.
  def open_connections : Int32
    @@mutex.synchronize { @@session.try(&.connections.count { |connection| !connection.closed? }) || 0 }
  end

  # `uri` is matched against the whole URI: a String by its parts, with query
  # parameters in any order.
  def stub(method : Symbol | String, uri : String | Regex) : Stub
    stub = Stub.new(method.to_s.upcase, uri.is_a?(String) ? URI.parse(uri) : uri)
    @@mutex.synchronize do
      session = @@session || raise "StubHTTP.stub called outside StubHTTP.wrap"
      session.stubs << stub
    end
    stub
  end

  # The whole body, which stays readable.
  def body(request : HTTP::Request) : String?
    body = request.body.try(&.gets_to_end)
    request.body = body if body
    body
  end

  # A connection for a client about to dial, or nil to open a socket.
  # :nodoc:
  def connect(host : String, port : Int32, tls : Bool) : Connection?
    @@mutex.synchronize do
      if session = @@session
        connection = Connection.new(tls ? "https" : "http", host)
        session.connections << connection
        return connection
      end
    end
    return if host.in?("127.0.0.1", "localhost", "::1", "[::1]")
    raise ConnectionNotAllowed.new("a spec tried to connect to #{host}:#{port}; stub the request or use a local server")
  end

  # :nodoc:
  def answer(request : HTTP::Request, scheme : String) : HTTP::Client::Response
    uri = URI.parse("#{scheme}://#{request.headers["Host"]?}#{request.resource}")
    stubs = @@mutex.synchronize { @@session.try(&.stubs.dup) }
    stub = stubs.try(&.find(&.matches?(request, uri)))
    reject("no stub for #{request.method} #{uri}") unless stub
    stub.answer(request)
  end

  # :nodoc:
  def reject(message : String) : NoReturn
    @@mutex.synchronize { @@session.try(&.bad_requests.push(message)) }
    raise BadRequest.new(message)
  end

  class Stub
    @query : Hash(String, String)?
    @body : String?
    @headers : Hash(String, String)?
    @responder : HTTP::Request -> HTTP::Client::Response

    def initialize(@method : String, @uri : URI | Regex)
      @responder = ->(_request : HTTP::Request) { HTTP::Client::Response.new(200, body: "") }
    end

    # Further conditions a request must meet.
    def with(*, @query = nil, @body = nil, @headers = nil) : self
      self
    end

    def to_return(*, status : Int32 = 200, body : String = "", headers : HTTP::Headers | Hash(String, String)? = nil) : self
      to_return { |_request| HTTP::Client::Response.new(status, body: body, headers: StubHTTP::Stub.headers(headers)) }
    end

    # Sent chunked, unless `headers` has a `Content-Length`. The client reads
    # from `body_io` as it consumes the body, and gets the errors it raises.
    def to_return(*, status : Int32 = 200, body_io : IO, headers : HTTP::Headers | Hash(String, String)? = nil) : self
      to_return { |_request| HTTP::Client::Response.new(status, body_io: body_io, headers: StubHTTP::Stub.headers(headers)) }
    end

    # An `IO::Error` raised by the block reaches the client as a failed read.
    def to_return(&@responder : HTTP::Request -> HTTP::Client::Response) : self
      self
    end

    protected def self.headers(headers) : HTTP::Headers
      HTTP::Headers.new.tap { |copy| headers.try(&.each { |name, value| copy[name] = value }) }
    end

    # :nodoc:
    def answer(request : HTTP::Request) : HTTP::Client::Response
      @responder.call(request)
    end

    # :nodoc:
    def matches?(request : HTTP::Request, uri : URI) : Bool
      return false unless @method.in?("ANY", request.method)
      return false unless matches_uri?(uri)
      return false if (body = @body) && body != StubHTTP.body(request)
      @headers.try(&.each { |name, value| return false unless request.headers[name]? == value })
      true
    end

    private def matches_uri?(uri : URI) : Bool
      case expected = @uri
      in Regex
        expected.matches?(uri.to_s)
      in URI
        query = expected.query_params
        @query.try(&.each { |name, value| query.add(name, value) })
        {expected.scheme, expected.host, port(expected), expected.path.presence || "/"} == {uri.scheme, uri.host, port(uri), uri.path.presence || "/"} &&
          query.to_a.sort! == uri.query_params.to_a.sort!
      end
    end

    private def port(uri : URI) : Int32?
      uri.port || URI.default_port(uri.scheme || "")
    end
  end

  # The client's end of an in-memory connection. The request is answered when
  # the client starts reading, that is, once it has sent all of it.
  # :nodoc:
  class Connection < IO
    include IO::Buffered

    # Room for presigned URLs and long metadata.
    MAX_HEAD_SIZE = 256 * 1024
    CHUNK_SIZE    = 8 * 1024

    @request = IO::Memory.new
    # Bytes of the response ready to read.
    @ready = IO::Memory.new
    # Rest of a streamed body, and whether it needs chunk framing.
    @stream : IO?
    @chunked = false
    @closed = false
    # Set once either side has announced `Connection: close`.
    @last_response_sent = false

    def initialize(@scheme : String, @host : String)
    end

    private def unbuffered_write(slice : Bytes) : Nil
      check_open
      @request.write(slice)
    end

    private def unbuffered_read(slice : Bytes) : Int32
      check_open
      if (count = @ready.read(slice)) > 0
        return count
      end
      if stream = @stream
        read_stream(stream)
      elsif @request.empty?
        # Nothing left to answer: the server has closed its end.
        return 0
      else
        respond
      end
      # The answer may have taken a while; the client may be gone.
      check_open
      @ready.read(slice)
    end

    private def respond : Nil
      sent = @request.rewind
      @request = IO::Memory.new
      request = HTTP::Request.from_io(sent, max_request_line_size: MAX_HEAD_SIZE, max_headers_size: MAX_HEAD_SIZE)
      StubHTTP.reject("malformed HTTP request: #{sent.to_s.inspect[0, 500]}") unless request.is_a?(HTTP::Request)
      body = StubHTTP.body(request)
      check_request(request, body.try(&.bytesize) || 0, sent.size - sent.pos)

      response = StubHTTP.answer(request, @scheme)
      @last_response_sent = !request.keep_alive? || !response.keep_alive?
      write_response(request, response)
    end

    private def check_request(request : HTTP::Request, body_size : Int32, left_over : Int32) : Nil
      name = "#{request.method} #{request.resource}"
      StubHTTP.reject("#{name} sent on a connection that announced `Connection: close`") if @last_response_sent
      declared = request.headers["Content-Length"]?.try(&.to_i64)
      if left_over > 0 || (declared && declared != body_size)
        StubHTTP.reject("#{name} declares a body of #{declared || 0} bytes and sends #{body_size + left_over}")
      end
      host = URI.parse("//#{request.headers["Host"]?}").hostname
      StubHTTP.reject("#{name} for host #{host} sent to #{@host}") unless host == @host.lchop('[').rchop(']')
    end

    private def write_response(request : HTTP::Request, response : HTTP::Client::Response) : Nil
      headers = response.headers.dup
      # No body follows these, whatever the headers say (RFC 9112 section 6.3).
      bodiless = request.method == "HEAD" || response.status_code.in?(204, 304)
      stream = response.body_io?
      body = stream ? "" : response.body
      framed = headers.has_key?("Content-Length") || headers.has_key?("Transfer-Encoding")
      if stream
        @chunked = !headers.has_key?("Content-Length")
        headers["Transfer-Encoding"] = "chunked" if @chunked
      elsif !framed && !bodiless
        headers["Content-Length"] = body.bytesize.to_s
      end

      ready = IO::Memory.new
      ready << response.version << ' ' << response.status_code << ' ' << response.status_message << "\r\n"
      headers.serialize(ready)
      ready << "\r\n"
      ready << body unless bodiless
      @stream = stream unless bodiless
      @ready = ready.rewind
    end

    private def read_stream(stream : IO) : Nil
      buffer = Bytes.new(CHUNK_SIZE)
      count = stream.read(buffer)
      @stream = nil if count == 0
      ready = IO::Memory.new
      if @chunked
        count.to_s(ready, 16)
        ready << "\r\n"
        ready.write(buffer[0, count])
        ready << "\r\n"
      else
        ready.write(buffer[0, count])
      end
      @ready = ready.rewind
    end

    private def unbuffered_flush : Nil
    end

    private def unbuffered_close : Nil
      @closed = true
    end

    private def unbuffered_rewind : Nil
      raise IO::Error.new("can't rewind a connection")
    end

    def closed? : Bool
      @closed
    end
  end
end

class HTTP::Client
  private def io
    # Without `@reconnect` the client was given its connection and never dials.
    @io ||= StubHTTP.connect(@host, @port, tls: !@tls.nil?) if @reconnect
    previous_def
  end
end
