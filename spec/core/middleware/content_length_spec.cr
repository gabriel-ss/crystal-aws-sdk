require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/content_length"

private def context_for(body : IO?, *, request_streaming : Bool = false, requires_length : Bool = false) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "PUT", body: body, traits: AWS::Middleware::OperationTraits.new(request_streaming: request_streaming, requires_length: requires_length))
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::ContentLengthMiddleware do
  it "derives Content-Length from a fresh IO::Memory" do
    context = context_for(::IO::Memory.new("hello world"))
    AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Length"]?.should eq("11")
  end

  it "derives Content-Length from a partially-consumed IO::Memory using `size - pos`" do
    # Only the remaining `size - pos` bytes go on the wire.
    body = ::IO::Memory.new("hello world")
    body.read(Bytes.new(4))
    context = context_for(body)
    AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Length"]?.should eq("7")
  end

  it "derives Content-Length from a File" do
    path = File.tempname("aws-sdk-cr-cl-test-")
    File.write(path, "x" * 256)
    begin
      File.open(path, "r") do |file|
        context = context_for(file)
        AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
        context.request.headers["Content-Length"]?.should eq("256")
      end
    ensure
      File.delete(path) rescue nil
    end
  end

  it "honors the file's read position" do
    path = File.tempname("aws-sdk-cr-cl-test-")
    File.write(path, "x" * 256)
    begin
      File.open(path, "r") do |file|
        file.read(Bytes.new(100))
        context = context_for(file)
        AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
        context.request.headers["Content-Length"]?.should eq("156")
      end
    ensure
      File.delete(path) rescue nil
    end
  end

  it "leaves the body's read position untouched (no consumption side-effect)" do
    body = ::IO::Memory.new("hello world")
    context = context_for(body)
    AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
    body.pos.should eq(0)
    body.gets_to_end.should eq("hello world")
  end

  it "skips when the caller has already set Content-Length explicitly" do
    # The caller's value wins (e.g. intentional range upload).
    body = ::IO::Memory.new("hello world")
    context = context_for(body)
    context.request.headers["Content-Length"] = "5"
    AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Length"].should eq("5")
  end

  it "stamps Content-Length: 0 for a nil-body PUT" do
    # The stdlib emits `Content-Length: 0` for body-less POST/PUT/PATCH only at
    # serialization; stamping it first puts it in SignedHeaders.
    context = context_for(nil)
    AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Length"]?.should eq("0")
  end

  it "does not stamp Content-Length on a nil-body GET" do
    # The stdlib sends no Content-Length for a body-less GET, so none is signed.
    request = ::HTTP::Request.new("GET", "/key", ::HTTP::Headers.new, nil)
    context = AWS::Middleware::Context.new(
      request: request,
      endpoint: URI.parse("https://s3.us-east-1.amazonaws.com"),
      service: "s3",
      region: "us-east-1",
      operation: "GetObject",
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
      ),
      traits: AWS::Middleware::OperationTraits.new,
    )
    AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Length"]?.should be_nil
  end

  it "leaves Content-Length unset for an IO with no derivable size" do
    # The stdlib then frames the body as `Transfer-Encoding: chunked`. Ops that
    # cannot accept that are refused by `enforce_requires_length!` or
    # `RequestChecksumMiddleware`.
    body = ::IO::Stapled.new(::IO::Memory.new("hello"), ::IO::Memory.new)
    context = context_for(body)
    AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Length"]?.should be_nil
  end

  it "skips when Transfer-Encoding is already set" do
    # RFC 9112 §6.2: a sender MUST NOT send `Content-Length`
    # alongside `Transfer-Encoding`.
    body = ::IO::Memory.new("payload")
    context = context_for(body)
    context.request.headers["Transfer-Encoding"] = "chunked"
    AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Length"]?.should be_nil
  end

  describe "@requiresLength enforcement" do
    # Glacier `UploadArchive`/`UploadMultipartPart` and Omics uploads model
    # `@requiresLength`; a body with no derivable size is refused before sending.

    it "raises RequiresLengthError when the body has no derivable size" do
      body = ::IO::Stapled.new(::IO::Memory.new("hello"), ::IO::Memory.new)
      context = context_for(body, request_streaming: true, requires_length: true)
      expect_raises(::AWS::RequiresLengthError, /requiresLength/) do
        AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
      end
    end

    it "passes through when the body is a sizable IO" do
      context = context_for(::IO::Memory.new("payload"), requires_length: true)
      AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
      context.request.headers["Content-Length"]?.should eq("7")
    end

    it "passes through when the caller pre-set Content-Length on an opaque IO" do
      body = ::IO::Stapled.new(::IO::Memory.new("hello"), ::IO::Memory.new)
      context = context_for(body, request_streaming: true, requires_length: true)
      context.request.headers["Content-Length"] = "5"
      AWS::ContentLengthMiddleware.new.call(context, NEXT_CALL)
      context.request.headers["Content-Length"].should eq("5")
    end
  end

  it "still passes the request down the chain" do
    called = 0
    context = context_for(::IO::Memory.new("data"))
    AWS::ContentLengthMiddleware.new.call(context, ->(_ctx : AWS::Middleware::Context) {
      called += 1
      ::HTTP::Client::Response.new(200, body: "")
    })
    called.should eq(1)
  end
end
