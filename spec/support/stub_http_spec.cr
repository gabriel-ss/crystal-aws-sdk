require "../spec_helper"
require "./stub_http"

private def client(url = "https://svc.us-east-1.amazonaws.com") : AWS::PatchedHTTPClient
  AWS::PatchedHTTPClient.new(URI.parse(url))
end

private class FailingBody < IO
  def initialize(@good : String)
    @sent = false
  end

  def read(slice : Bytes) : Int32
    raise IO::Error.new("connection reset") if @sent
    @sent = true
    @good.to_slice.copy_to(slice)
    @good.bytesize
  end

  def write(slice : Bytes) : Nil
  end
end

describe StubHTTP do
  it "gives the stub the request as sent, with its real host and scheme" do
    StubHTTP.wrap do
      seen = nil
      StubHTTP.stub(:post, "https://svc.us-east-1.amazonaws.com/path?b=2&a=1").to_return do |request|
        seen = {request.resource, request.headers["Host"], request.headers["Content-Length"], StubHTTP.body(request)}
        HTTP::Client::Response.new(200, body: "done")
      end
      response = client.post("/path?a=1&b=2", body: "héllo")
      response.body.should eq("done")
      response.headers["Content-Length"].should eq("4")
      seen.should eq({"/path?a=1&b=2", "svc.us-east-1.amazonaws.com", "6", "héllo"})
    end
  end

  it "answers with the first stub that matches the method, URI, body and headers" do
    StubHTTP.wrap do
      StubHTTP.stub(:get, /amazonaws/).to_return(status: 500)
      StubHTTP.stub(:put, "http://svc.us-east-1.amazonaws.com/").to_return(status: 501)
      StubHTTP.stub(:put, /amazonaws/).with(body: "other").to_return(status: 502)
      StubHTTP.stub(:put, /amazonaws/).with(headers: {"X-Kind" => "other"}).to_return(status: 503)
      StubHTTP.stub(:any, /amazonaws/).with(body: "mine", headers: {"X-Kind" => "mine"}).to_return(status: 201)
      StubHTTP.stub(:any, /amazonaws/).to_return(status: 504)
      client.put("/", body: "mine", headers: HTTP::Headers{"X-Kind" => "mine"}).status_code.should eq(201)
    end
  end

  it "keeps the connection open between requests unless a response closes it" do
    StubHTTP.wrap do
      StubHTTP.stub(:get, /.*/).to_return(body: "x")
      http = client
      2.times { http.get("/").body.should eq("x") }
    end
  end

  it "sends the declared Content-Length, even a wrong one" do
    StubHTTP.wrap do
      StubHTTP.stub(:get, /.*/).to_return(body: "short", headers: {"Content-Length" => "50"})
      response = client.get("/")
      response.headers["Content-Length"].should eq("50")
      response.body.should eq("short")
    end
  end

  it "sends no body for HEAD" do
    StubHTTP.wrap do
      StubHTTP.stub(:head, /.*/).to_return(status: 404, body: "<Error/>", headers: {"Content-Length" => "8"})
      response = client.head("/")
      response.body?.presence.should be_nil
      response.headers["Content-Length"].should eq("8")
    end
  end

  it "streams a body IO as the client reads it, passing on its errors" do
    StubHTTP.wrap do
      StubHTTP.stub(:get, /.*/).to_return(body_io: FailingBody.new("first"))
      client.get("/") do |response|
        response.headers["Transfer-Encoding"].should eq("chunked")
        response.body_io.read_string(5).should eq("first")
        expect_raises(IO::Error, "connection reset") { response.body_io.read_byte }
      end
    end
  end

  it "fails the read when the client closes the connection before the answer" do
    StubHTTP.wrap do
      http = client
      StubHTTP.stub(:get, /.*/).to_return do |_request|
        http.close
        HTTP::Client::Response.new(200, body: "late")
      end
      expect_raises(IO::Error) { http.get("/") }
    end
  end

  it "raises for a request no stub matches, even if that was rescued, and restores the outer stubs" do
    StubHTTP.wrap do
      StubHTTP.stub(:get, /outer/).to_return(body: "outer")
      expect_raises(StubHTTP::BadRequest, "no stub for GET https://outer.example/x") do
        StubHTTP.wrap do
          expect_raises(StubHTTP::BadRequest) { client("https://outer.example").get("/x") }
        end
      end
      client("https://outer.example").get("/x").body.should eq("outer")
    end
  end

  {
    "a body shorter than its Content-Length" => {"POST / HTTP/1.1\r\nHost: svc\r\nContent-Length: 9\r\n\r\nshort", "declares a body of 9 bytes and sends 5"},
    "a body longer than its Content-Length"  => {"POST / HTTP/1.1\r\nHost: svc\r\nContent-Length: 2\r\n\r\nshort", "declares a body of 2 bytes and sends 5"},
    "a Host other than the one dialled"      => {"GET / HTTP/1.1\r\nHost: other\r\n\r\n", "for host other sent to svc"},
    "bytes that are not HTTP"                => {"nonsense\r\n\r\n", "malformed HTTP request"},
  }.each do |fault, (bytes, message)|
    it "rejects #{fault}" do
      expect_raises(StubHTTP::BadRequest, message) do
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return(body: "ok")
          connection = StubHTTP.connect("svc", 80, tls: false).not_nil!
          connection << bytes
          connection.flush
          connection.read_byte
        end
      end
    end
  end

  it "rejects a second request after `Connection: close`" do
    expect_raises(StubHTTP::BadRequest, "GET /2 sent on a connection that announced `Connection: close`") do
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return(body: "ok", headers: {"Connection" => "close"})
        connection = StubHTTP.connect("svc", 80, tls: false).not_nil!
        connection << "GET /1 HTTP/1.1\r\nHost: svc\r\n\r\n"
        connection.flush
        HTTP::Client::Response.from_io(connection).body.should eq("ok")
        connection << "GET /2 HTTP/1.1\r\nHost: svc\r\n\r\n"
        connection.flush
        connection.read_byte
      end
    end
  end

  it "refuses to connect to another machine without a stub" do
    expect_raises(StubHTTP::ConnectionNotAllowed, "svc.us-east-1.amazonaws.com:443") { client.get("/") }
  end
end
