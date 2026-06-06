require "../../spec_helper"
require "../../support/stub_http"
require "../../support/middleware_context"
require "../../../src/aws-sdk/s3"
require "../../../src/aws-sdk/core/middleware/request_checksum"
require "../../../src/aws-sdk/core/clients/trailer_request"
require "digest/sha256"

# Serialized via `TrailerRequest#to_io` (what `HTTP::Client#exec` calls). The
# aws-chunked framing travels inside the message body, delimited by
# `Content-Length` = encoded size, with no `Transfer-Encoding`; as a transfer
# coding, the server's HTTP layer strips the framing and S3 rejects the
# truncated body. Go sends the same shape.

private def build_trailer_context(body : ::IO, algorithm : String = "SHA256", content_length : Int? = nil) : ::AWS::Middleware::Context
  headers = ::HTTP::Headers{"Host" => "127.0.0.1"}
  # A pipe has no derivable size; a caller-set Content-Length is the decoded size.
  headers["Content-Length"] = content_length.to_s if content_length
  MiddlewareSpecHelpers.context(
    method: "PUT",
    path: "/probe",
    headers: headers,
    body: body,
    # Trailer mode is HTTPS-only.
    endpoint: "https://127.0.0.1",
    traits: ::AWS::Middleware::OperationTraits.new(
      request_checksum_algorithm: algorithm,
      request_streaming: true,
    ),
  )
end

# Builds the `TrailerRequest` as the private
# `PooledClient#build_effective_request` does per attempt.
private def realize_trailer_request(ctx : ::AWS::Middleware::Context) : ::AWS::Core::TrailerRequest
  body = ctx.request.body.as(::IO)
  algorithm = ctx.trailing_checksum_algorithm.not_nil!
  trailer_header_name = ctx.request.headers["x-amz-trailer"]
  hashing_body = ::AWS::Core::RequestHashingIO.new(body, algorithm)
  ::AWS::Core::TrailerRequest.new(
    method: ctx.request.method,
    resource: ctx.request.resource,
    headers: ctx.request.headers,
    hashing_body: hashing_body,
    trailer_header_name: trailer_header_name,
  )
end

# Serializes the request and returns {header_section, body_bytes}.
private def serialize_and_split(request : ::AWS::Core::TrailerRequest) : {String, String}
  sink = ::IO::Memory.new
  request.to_io(sink)
  wire = sink.to_s
  boundary = wire.index!("\r\n\r\n")
  {wire[0, boundary + 4], wire[(boundary + 4)..]}
end

# Returns at most `max_per_read` bytes per read, like a pipe or socket.
private class DribbleIO < ::IO
  def initialize(@source : ::IO, @max_per_read : Int32)
  end

  def read(slice : Bytes) : Int32
    @source.read(slice[0, Math.min(slice.size, @max_per_read)])
  end

  def write(slice : Bytes) : Nil
    raise ::IO::Error.new("DribbleIO is read-only")
  end
end

private NEXT_NOOP = ->(_c : ::AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::Core::TrailerRequest do
  it "frames the body as aws-chunked inside a Content-Length'd message (no Transfer-Encoding)" do
    payload = "the quick brown fox jumps over the lazy dog"
    expected_digest = ::Base64.strict_encode(::Digest::SHA256.new.tap(&.update(payload)).final)

    reader, writer = ::IO.pipe
    spawn { writer.print(payload); writer.close }
    ctx = build_trailer_context(reader, "SHA256", content_length: payload.bytesize)
    ::AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_NOOP)

    ctx.trailing_checksum_mode?.should be_true
    # The terminal, not the middleware, builds the `TrailerRequest`.
    trailer_request = realize_trailer_request(ctx)
    head, body = serialize_and_split(trailer_request)

    head.should contain("PUT /probe HTTP/1.1\r\n")
    head.should_not contain("Transfer-Encoding")
    head.should contain("Content-Encoding: aws-chunked\r\n")
    head.should contain("x-amz-trailer: x-amz-checksum-sha256\r\n")
    head.should contain("x-amz-sdk-checksum-algorithm: SHA256\r\n")
    head.should contain("X-Amz-Decoded-Content-Length: #{payload.bytesize}\r\n")

    # The signed Content-Length (encoded size) must equal the bytes sent.
    declared = ctx.request.headers["Content-Length"].to_i
    head.should contain("Content-Length: #{declared}\r\n")
    body.bytesize.should eq(declared)

    body.should start_with("#{payload.bytesize.to_s(16)}\r\n#{payload}\r\n")
    # Bare-colon trailer separator, as Go and botocore send; it is part of the
    # encoded-length math.
    body.should end_with("0\r\nx-amz-checksum-sha256:#{expected_digest}\r\n\r\n")
  end

  it "is what the S3 client sends for a File body over HTTPS" do
    payload = "the quick brown fox"
    path = ::File.tempfile("trailer_client", &.write(payload.to_slice))
    wire = ""
    begin
      client = ::AWS::S3::Client.new(::AWS::Config.new(
        region: "us-east-1",
        credentials_provider: ::AWS::CredentialsResolver.static("AKID", "secret"),
      ))
      ::StubHTTP.wrap do
        ::StubHTTP.stub(:any, /.*/).to_return do |request|
          sink = ::IO::Memory.new
          request.to_io(sink)
          wire = sink.to_s
          ::HTTP::Client::Response.new(200, body: "")
        end
        ::File.open(path.path, "r") do |file|
          client.put_object(::AWS::S3::PutObjectRequest.new(bucket: "my-bucket", key: "my-key", body: file))
        end
      end
    ensure
      path.delete
    end

    digest = ::AWS::Core::ChecksumAlgorithm.compute("CRC32", payload)
    wire.should contain("Content-Encoding: aws-chunked\r\n")
    wire.should end_with("\r\n\r\n#{payload.bytesize.to_s(16)}\r\n#{payload}\r\n0\r\nx-amz-checksum-crc32:#{digest}\r\n\r\n")
  end

  it "preserves the request's original headers in the wire output" do
    # Signing headers must reach the wire verbatim.
    reader, writer = ::IO.pipe
    spawn { writer.print("body"); writer.close }
    ctx = build_trailer_context(reader, "CRC32", content_length: 4)
    ctx.request.headers["Authorization"] = "AWS4-HMAC-SHA256 Credential=AKID/...,SignedHeaders=..."
    ctx.request.headers["x-amz-date"] = "20260623T000000Z"
    ctx.request.headers["x-amz-content-sha256"] = "STREAMING-UNSIGNED-PAYLOAD-TRAILER"
    ::AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_NOOP)

    trailer_request = realize_trailer_request(ctx)
    head, _body = serialize_and_split(trailer_request)

    head.should contain("Authorization: AWS4-HMAC-SHA256")
    head.should contain("x-amz-date: 20260623T000000Z")
    head.should contain("x-amz-content-sha256: STREAMING-UNSIGNED-PAYLOAD-TRAILER")
  end

  it "produces fixed-size chunks and a body matching the declared Content-Length (multi-chunk)" do
    # Every chunk but the last is exactly CHUNK_SIZE; the encoded-length math
    # depends on it.
    payload_size = ::AWS::Core::TrailerRequest::CHUNK_SIZE + 1024
    payload = "y" * payload_size
    reader, writer = ::IO.pipe
    spawn { writer.print(payload); writer.close }
    ctx = build_trailer_context(reader, "CRC32", content_length: payload_size)
    ::AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_NOOP)

    trailer_request = realize_trailer_request(ctx)
    _head, body = serialize_and_split(trailer_request)

    body.should start_with("#{::AWS::Core::TrailerRequest::CHUNK_SIZE.to_s(16)}\r\n")
    body.should contain("\r\n#{1024.to_s(16)}\r\n")
    body.should contain("\r\n0\r\nx-amz-checksum-crc32:")
    body.bytesize.should eq(ctx.request.headers["Content-Length"].to_i)
  end

  it "fills chunks to CHUNK_SIZE even when the source returns short reads" do
    # Short reads must not become short chunks, or the framing overhead would
    # no longer match the signed Content-Length.
    payload_size = ::AWS::Core::TrailerRequest::CHUNK_SIZE + 500
    source = DribbleIO.new(::IO::Memory.new("z" * payload_size), 1000)
    ctx = build_trailer_context(source, "CRC32", content_length: payload_size)
    ::AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_NOOP)

    trailer_request = realize_trailer_request(ctx)
    _head, body = serialize_and_split(trailer_request)

    body.should start_with("#{::AWS::Core::TrailerRequest::CHUNK_SIZE.to_s(16)}\r\n")
    body.should contain("\r\n#{500.to_s(16)}\r\n")
    body.bytesize.should eq(ctx.request.headers["Content-Length"].to_i)
  end

  it "writes just the terminator + trailer for an empty body" do
    trailer_name = "x-amz-checksum-crc32"
    encoded = ::AWS::Core::TrailerRequest.encoded_length(0_i64, trailer_name, "CRC32")
    headers = ::HTTP::Headers{
      "Content-Length"               => encoded.to_s,
      "X-Amz-Decoded-Content-Length" => "0",
    }
    hashing = ::AWS::Core::RequestHashingIO.new(::IO::Memory.new, "CRC32")
    request = ::AWS::Core::TrailerRequest.new("PUT", "/probe", headers, hashing, trailer_name)
    _head, body = serialize_and_split(request)
    body.should eq("0\r\n#{trailer_name}:#{::AWS::Core::ChecksumAlgorithm.compute("CRC32", "")}\r\n\r\n")
    body.bytesize.should eq(encoded)
  end

  it "preserves the encoded Content-Length through construction" do
    # `HTTP::Request#body=(nil)` in `super` sets `Content-Length: 0` for PUT; the
    # constructor restores the signed encoded value.
    headers = ::HTTP::Headers{"Content-Length" => "12345"}
    hashing = ::AWS::Core::RequestHashingIO.new(::IO::Memory.new, "CRC32")
    request = ::AWS::Core::TrailerRequest.new("PUT", "/probe", headers, hashing, "x-amz-checksum-crc32")
    request.headers["Content-Length"].should eq("12345")
  end

  it "raises when the body yields fewer bytes than x-amz-decoded-content-length declared" do
    # A body that shrank after sizing would leave the server waiting; raise instead.
    headers = ::HTTP::Headers{"X-Amz-Decoded-Content-Length" => "10"}
    hashing = ::AWS::Core::RequestHashingIO.new(::IO::Memory.new("short"), "CRC32")
    request = ::AWS::Core::TrailerRequest.new("PUT", "/probe", headers, hashing, "x-amz-checksum-crc32")
    expect_raises(::IO::Error, /declared 10/) do
      request.to_io(::IO::Memory.new)
    end
  end

  it "raises when the body yields more bytes than x-amz-decoded-content-length declared" do
    headers = ::HTTP::Headers{"X-Amz-Decoded-Content-Length" => "3"}
    hashing = ::AWS::Core::RequestHashingIO.new(::IO::Memory.new("longer than three"), "CRC32")
    request = ::AWS::Core::TrailerRequest.new("PUT", "/probe", headers, hashing, "x-amz-checksum-crc32")
    expect_raises(::IO::Error, /more than the 3 bytes/) do
      request.to_io(::IO::Memory.new)
    end
  end

  describe "TrailerRequest.encoded_length" do
    it "matches the serialized byte count across chunk boundaries" do
      chunk = ::AWS::Core::TrailerRequest::CHUNK_SIZE
      trailer_name = "x-amz-checksum-sha256"
      [0, 1, chunk - 1, chunk, chunk + 1, 2*chunk, 2*chunk + 77].each do |size|
        headers = ::HTTP::Headers{"X-Amz-Decoded-Content-Length" => size.to_s}
        hashing = ::AWS::Core::RequestHashingIO.new(::IO::Memory.new("a" * size), "SHA256")
        request = ::AWS::Core::TrailerRequest.new("PUT", "/probe", headers, hashing, trailer_name)
        sink = ::IO::Memory.new
        request.to_io(sink)
        wire = sink.to_s
        body_size = wire.bytesize - (wire.index!("\r\n\r\n") + 4)
        body_size.to_i64.should eq(
          ::AWS::Core::TrailerRequest.encoded_length(size.to_i64, trailer_name, "SHA256")
        )
      end
    end
  end
end
