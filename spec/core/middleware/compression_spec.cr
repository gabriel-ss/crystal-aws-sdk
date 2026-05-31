require "compress/gzip"
require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/compression"

# `CompressionMiddleware` gzips request bodies for `@requestCompression`
# operations. It runs before signing (the signature covers the compressed body)
# and outside retry (compressed once per operation).

private def context_for(
  body : IO?,
  compress : Bool = false,
  request_streaming : Bool = false,
  request_min_compression_size : Int32 = 0,
  disable_request_compression : Bool? = nil,
  config_request_min_compression_size_bytes : Int32? = nil,
) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(
    method: "POST",
    body: body,
    config: MiddlewareSpecHelpers.config(
      disable_request_compression: disable_request_compression,
      request_min_compression_size_bytes: config_request_min_compression_size_bytes,
    ),
    # Threshold defaults to 0 here (Smithy's default is 10 KiB) so short
    # payloads compress; tests that need a threshold pass it.
    traits: AWS::Middleware::OperationTraits.new(
      compress: compress,
      request_streaming: request_streaming,
      request_min_compression_size: request_min_compression_size,
    ),
  )
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

private def gunzip(s : String) : String
  ::Compress::Gzip::Reader.open(::IO::Memory.new(s), &.gets_to_end)
end

describe AWS::CompressionMiddleware do
  it "compresses the body when traits.compress? is true" do
    payload = "hello, gzip world! " * 64
    context = context_for(::IO::Memory.new(payload), compress: true)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)

    compressed = context.request.body.try(&.gets_to_end).not_nil!
    gunzip(compressed).should eq(payload)
    compressed.bytesize.should be < payload.bytesize
  end

  it "appends gzip to a Content-Encoding header the caller pre-set" do
    # restJson1 can bind Content-Encoding via `@httpHeader`; gzip is appended,
    # not substituted.
    context = context_for(::IO::Memory.new("payload"), compress: true)
    context.request.headers["Content-Encoding"] = "identity"
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Encoding"].should eq("identity, gzip")
  end

  it "sets Content-Encoding: gzip when there is no caller-bound value" do
    context = context_for(::IO::Memory.new("payload"), compress: true)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Encoding"].should eq("gzip")
  end

  it "appends gzip when caller-bound Content-Encoding is empty string" do
    context = context_for(::IO::Memory.new("payload"), compress: true)
    context.request.headers["Content-Encoding"] = ""
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Encoding"].should eq("gzip")
  end

  it "no-ops when traits.compress? is false" do
    payload = "untouched"
    context = context_for(::IO::Memory.new(payload), compress: false)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.body.try(&.gets_to_end).should eq(payload)
    context.request.headers["Content-Encoding"]?.should be_nil
  end

  it "short-circuits when traits.request_streaming? is true (do not consume the IO)" do
    # A streaming upload is never buffered; the IO is left untouched.
    body = ::IO::Memory.new("would-be-buffered")
    context = context_for(body, compress: true, request_streaming: true)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    body.pos.should eq(0)
    context.request.body.should be(body)
    context.request.headers["Content-Encoding"]?.should be_nil
  end

  it "short-circuits without draining the IO when body is below threshold (IO::Memory size probe)" do
    # `IO::Memory#size` is checked without reading, so a sub-threshold body is
    # left as is.
    body = ::IO::Memory.new("a" * 100)
    context = context_for(body, compress: true, request_min_compression_size: 10_240)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    body.pos.should eq(0)
    context.request.body.should be(body) # same object, not replaced via gets_to_end + writeback
    context.request.headers["Content-Encoding"]?.should be_nil
  end

  it "applies the threshold to the bytes left in a pre-seeked body" do
    body = ::IO::Memory.new("a" * 90 + "remaining!")
    body.pos = 90
    context = context_for(body, compress: true, request_min_compression_size: 50)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.body.try(&.gets_to_end).should eq("remaining!")
    context.request.headers["Content-Encoding"]?.should be_nil
  end

  it "leaves an empty body alone (no Content-Encoding header)" do
    context = context_for(::IO::Memory.new(""), compress: true)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.body.try(&.gets_to_end).should eq("")
    context.request.headers["Content-Encoding"]?.should be_nil
  end

  it "skips compression when Content-Encoding already contains gzip" do
    # Smithy `@requestCompression`: an already-gzipped body is not compressed again.
    payload = "x" * 16384
    body = ::IO::Memory.new(payload)
    context = context_for(body, compress: true, request_min_compression_size: 1024)
    context.request.headers["Content-Encoding"] = "gzip"
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Encoding"].should eq("gzip")
    context.request.body.not_nil!.gets_to_end.should eq(payload)
  end

  it "skips compression when Content-Encoding has gzip among multiple encodings" do
    # Content-Encoding is a list (RFC 9110 §8.4); gzip anywhere counts.
    payload = "x" * 16384
    body = ::IO::Memory.new(payload)
    context = context_for(body, compress: true, request_min_compression_size: 1024)
    context.request.headers["Content-Encoding"] = "br, gzip"
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Encoding"].should eq("br, gzip")
    context.request.body.not_nil!.gets_to_end.should eq(payload)
  end

  it "leaves a nil-body request alone" do
    context = context_for(nil, compress: true)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-Encoding"]?.should be_nil
  end

  it "does NOT compress when Config#disable_request_compression is true" do
    payload = "hello, gzip world! " * 64
    context = context_for(::IO::Memory.new(payload), compress: true, disable_request_compression: true)
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.body.try(&.gets_to_end).should eq(payload)
    context.request.headers["Content-Encoding"]?.should be_nil
  end

  # The config threshold overrides the trait's.
  it "honors Config#request_min_compression_size_bytes over the trait threshold" do
    payload = "a" * 512 # 512 bytes
    context = context_for(
      ::IO::Memory.new(payload),
      compress: true,
      request_min_compression_size: 0,                 # trait says "compress always"
      config_request_min_compression_size_bytes: 1024, # user says "not under 1 KiB"
    )
    AWS::CompressionMiddleware.new.call(context, NEXT_CALL)
    context.request.body.try(&.gets_to_end).should eq(payload)
    context.request.headers["Content-Encoding"]?.should be_nil
  end

  it "still passes the request down the chain" do
    called = 0
    context = context_for(::IO::Memory.new("data"), compress: true)
    AWS::CompressionMiddleware.new.call(context, ->(_ctx : AWS::Middleware::Context) {
      called += 1
      ::HTTP::Client::Response.new(200, body: "")
    })
    called.should eq(1)
  end
end
