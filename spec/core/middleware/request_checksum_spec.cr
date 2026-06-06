require "base64"
require "digest/crc32"
require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/request_checksum"
require "../../../src/aws-sdk/core/retryable_file_body"

# `RequestChecksumMiddleware` implements the `aws.protocols#httpChecksum`
# request side; CRC32 is the default algorithm, as in every AWS SDK. The legacy
# `@httpChecksumRequired` (Content-MD5) is `ContentMd5Middleware`'s.

private def context_for(
  body : ::IO | String?,
  request_checksum_required : Bool = false,
  request_checksum_algorithm : String? = nil,
  request_checksum_algorithm_modeled : Bool = false,
  request_streaming : Bool = false,
  endpoint : String = "https://example.amazonaws.com",
  request_checksum_calculation : AWS::Config::ChecksumPolicy = AWS::Config::ChecksumPolicy::WhenSupported,
) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(
    method: "POST",
    path: "/?delete",
    body: body,
    endpoint: endpoint,
    config: MiddlewareSpecHelpers.config(request_checksum_calculation: request_checksum_calculation),
    traits: AWS::Middleware::OperationTraits.new(
      request_checksum_required: request_checksum_required,
      request_checksum_algorithm: request_checksum_algorithm,
      request_checksum_algorithm_modeled: request_checksum_algorithm_modeled,
      request_streaming: request_streaming,
    ),
  )
end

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

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

# A seekable IO that is not IO::Memory, a file descriptor or RetryableFileBody;
# `compute_inline_digest` must hash it inline rather than use the trailer.
private class SeekableWrapperIO < ::IO
  def initialize(payload : String)
    @inner = ::IO::Memory.new(payload)
  end

  def read(slice : Bytes) : Int32
    @inner.read(slice)
  end

  def write(slice : Bytes) : Nil
    @inner.write(slice)
  end

  def pos : Int64
    @inner.pos.to_i64
  end

  def pos=(v)
    @inner.pos = v
  end
end

private def crc32_b64(s : String) : String
  ::Base64.strict_encode(::Digest::CRC32.new.tap(&.update(s)).final)
end

describe AWS::RequestChecksumMiddleware do
  it "is a no-op when both required and algorithm are nil" do
    ctx = context_for(::IO::Memory.new("payload"))
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["x-amz-checksum-crc32"]?.should be_nil
    ctx.request.headers["x-amz-sdk-checksum-algorithm"]?.should be_nil
  end

  it "fires when only request_checksum_algorithm is set (no requestChecksumRequired)" do
    # S3 PutObject models `requestAlgorithmMember` without
    # `requestChecksumRequired`; a chosen algorithm still needs its digest
    # header, or S3 answers 400 RequiredChecksumMissing.
    payload = "<PutObject body>"
    ctx = context_for(
      ::IO::Memory.new(payload),
      request_checksum_required: false,
      request_checksum_algorithm: "SHA256",
    )
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["x-amz-checksum-sha256"]?.should_not be_nil
    ctx.request.headers["x-amz-sdk-checksum-algorithm"].should eq("SHA256")
  end

  it "defaults to CRC32 when the caller didn't pick an algorithm" do
    # Smithy requires a default algorithm; the AWS SDKs use CRC32.
    payload = "<Delete><Object><Key>k</Key></Object></Delete>"
    ctx = context_for(::IO::Memory.new(payload), request_checksum_required: true)
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["x-amz-checksum-crc32"].should eq(crc32_b64(payload))
    ctx.request.headers["x-amz-sdk-checksum-algorithm"].should eq("CRC32")
  end

  it "honors the caller's algorithm choice (SHA256)" do
    payload = "x" * 10
    ctx = context_for(::IO::Memory.new(payload), request_checksum_required: true, request_checksum_algorithm: "SHA256")
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    expected = AWS::Core::ChecksumAlgorithm.compute("SHA256", payload)
    ctx.request.headers["x-amz-checksum-sha256"].should eq(expected)
    ctx.request.headers["x-amz-sdk-checksum-algorithm"].should eq("SHA256")
  end

  it "sends a caller-supplied checksum header as is, whatever its algorithm or casing" do
    # Per Smithy `@httpChecksum`, the caller's checksum wins; no CRC32 is added.
    {"x-amz-checksum-crc32", "x-amz-checksum-sha256", "X-Amz-Checksum-CRC64NVME"}.each do |name|
      ctx = context_for(::IO::Memory.new("payload"), request_checksum_required: true)
      ctx.request.headers[name] = "caller-supplied"
      AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
      ctx.request.headers[name].should eq("caller-supplied")
      ctx.request.headers.has_key?("x-amz-sdk-checksum-algorithm").should be_false
    end
  end

  it "routes a File-backed body over HTTPS to the trailer path (one-read win)" do
    # Over HTTPS a File goes to the trailer path (read once), signed as
    # `STREAMING-UNSIGNED-PAYLOAD-TRAILER` with TLS protecting the body, as
    # botocore and Go do. The middleware only sets context flags and headers;
    # the terminal builds the `TrailerRequest` per attempt.
    path = ::File.tempfile("checksum_spec") do |io|
      io.write("hello world".to_slice)
    end
    begin
      ::File.open(path.path, "r") do |file|
        ctx = context_for(file, request_checksum_required: false, request_streaming: true, request_checksum_algorithm: "SHA256")
        AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
        ctx.trailing_checksum_mode?.should be_true
        ctx.trailing_checksum_algorithm.should eq("SHA256")
        ctx.request.headers["x-amz-trailer"].should eq("x-amz-checksum-sha256")
        # aws-chunked framing is in the body, delimited by the encoded
        # Content-Length; no Transfer-Encoding.
        ctx.request.headers["Transfer-Encoding"]?.should be_nil
        ctx.request.headers["Content-Length"].should eq(
          ::AWS::Core::TrailerRequest.encoded_length("hello world".bytesize.to_i64, "x-amz-checksum-sha256", "SHA256").to_s
        )
        ctx.request.headers["X-Amz-Decoded-Content-Length"].should eq("hello world".bytesize.to_s)
        ctx.request.headers["Content-Encoding"].should eq("aws-chunked")
        # The File stays the visible body so retry can check `replayable_body?`
        # and rewind it.
        ctx.request.body.should be(file)
        file.pos.should eq(0)
      end
    ensure
      path.delete
    end
  end

  it "appends `aws-chunked` to an existing Content-Encoding (gzip-then-AWS-chunked)" do
    # A caller's `Content-Encoding: gzip` is kept; `aws-chunked` is appended
    # (comma-joined, as botocore does) so S3 still stores the gzip coding.
    reader, writer = ::IO.pipe
    spawn { writer.print("x" * 32); writer.close }
    ctx = build_trailer_context(reader, "CRC32", content_length: 32)
    ctx.request.headers["Content-Encoding"] = "gzip"
    ::AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["Content-Encoding"].should eq("gzip,aws-chunked")
  end

  it "is idempotent when `aws-chunked` is already in Content-Encoding" do
    # No duplicate token; the comparison is case-insensitive.
    reader, writer = ::IO.pipe
    spawn { writer.print("x" * 8); writer.close }
    ctx = build_trailer_context(reader, "CRC32", content_length: 8)
    ctx.request.headers["Content-Encoding"] = "gzip, AWS-Chunked"
    ::AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["Content-Encoding"].should eq("gzip, AWS-Chunked")
  end

  it "leaves context.request.body pointing at the original RetryableFileBody post-middleware" do
    # The request is not replaced by a body-less `TrailerRequest`, so retry can
    # rewind and resend the original body.
    path = ::File.tempfile("identity_check") { |io| io.write("body".to_slice) }
    begin
      body = ::AWS::Core::RetryableFileBody.new(path.path)
      ctx = build_trailer_context(body)
      ::AWS::RequestChecksumMiddleware.new.call(ctx, ->(_c : ::AWS::Middleware::Context) {
        ::HTTP::Client::Response.new(200, body: "")
      })
      ctx.request.body.should be(body)
      ctx.trailing_checksum_mode?.should be_true
    ensure
      path.delete
    end
  end

  it "routes a File-backed body over HTTP to the inline two-read path (SigV4 body coverage)" do
    # Without TLS, the body stays covered by SigV4: read for the digest, rewind,
    # read again for the send.
    path = ::File.tempfile("checksum_spec_http") do |io|
      io.write("hello world".to_slice)
    end
    begin
      ::File.open(path.path, "r") do |file|
        ctx = context_for(
          file,
          request_checksum_required: false,
          request_streaming: true,
          request_checksum_algorithm: "SHA256",
          endpoint: "http://localhost:4566",
        )
        AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
        ctx.trailing_checksum_mode?.should be_false
        ctx.request.headers["x-amz-sdk-checksum-algorithm"].should eq("SHA256")
        ctx.request.headers["x-amz-checksum-sha256"]?.should_not be_nil
        file.pos.should eq(0)
        file.gets_to_end.should eq("hello world")
      end
    ensure
      path.delete
    end
  end

  it "raises TrailerChecksumNotSupportedError on a non-rewindable stream over plain HTTP" do
    # A pipe cannot be read twice, and over HTTP an unsigned-payload trailer
    # leaves body and checksum unprotected. Refused, as in Go; the caller can
    # use HTTPS, a buffered body, or no checksum algorithm.
    reader, writer = IO.pipe
    spawn { writer.print("hello"); writer.close }
    ctx = context_for(
      reader,
      request_checksum_required: false,
      request_streaming: true,
      request_checksum_algorithm: "SHA256",
      endpoint: "http://localhost:4566",
    )
    expect_raises(AWS::TrailerChecksumNotSupportedError, /plain HTTP/) do
      AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    end
  end

  it "switches to trailing-checksum mode for a non-rewindable stream with a known size" do
    # A pipe with a caller-declared Content-Length uses the trailer; the body
    # stays the original pipe.
    reader, writer = IO.pipe
    spawn { writer.print("hello world"); writer.close }
    ctx = context_for(reader, request_checksum_required: false, request_streaming: true, request_checksum_algorithm: "SHA256")
    ctx.request.headers["Content-Length"] = "11"
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.trailing_checksum_mode?.should be_true
    ctx.trailing_checksum_algorithm.should eq("SHA256")
    ctx.request.headers["Transfer-Encoding"]?.should be_nil
    ctx.request.headers["Content-Encoding"].should eq("aws-chunked")
    ctx.request.headers["x-amz-trailer"].should eq("x-amz-checksum-sha256")
    ctx.request.headers["x-amz-sdk-checksum-algorithm"].should eq("SHA256")
    ctx.request.headers["Content-Length"].should eq(
      ::AWS::Core::TrailerRequest.encoded_length(11_i64, "x-amz-checksum-sha256", "SHA256").to_s
    )
    ctx.request.headers["X-Amz-Decoded-Content-Length"].should eq("11")
    ctx.request.body.should be(reader)
  end

  it "raises TrailerChecksumLengthRequiredError for a non-rewindable stream of unknown size" do
    # The encoded Content-Length needs the decoded size, and S3 rejects
    # length-less single-shot uploads anyway; the error names the options
    # (spool, set Content-Length, multipart).
    reader, writer = IO.pipe
    spawn { writer.print("hello world"); writer.close }
    ctx = context_for(reader, request_checksum_required: false, request_streaming: true, request_checksum_algorithm: "SHA256")
    expect_raises(AWS::TrailerChecksumLengthRequiredError, /derivable size/) do
      AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    end
  end

  it "also uses trailing-checksum mode when a non-rewindable stream's op REQUIRES a checksum" do
    # No algorithm chosen, so the trailer uses the default CRC32.
    reader, writer = IO.pipe
    spawn { writer.print("x" * 100); writer.close }
    ctx = context_for(reader, request_checksum_required: true, request_streaming: true)
    ctx.request.headers["Content-Length"] = "100"
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.trailing_checksum_mode?.should be_true
    ctx.trailing_checksum_algorithm.should eq("CRC32")
    ctx.request.headers["x-amz-trailer"].should eq("x-amz-checksum-crc32")
  end

  it "preserves a precomputed digest header AND the algorithm signal header" do
    # A caller with a precomputed digest sends both headers via `make_headers`;
    # both are kept (S3 Object Lock uploads require the algorithm header).
    reader, writer = IO.pipe
    spawn { writer.print("anything"); writer.close }
    # The pipe body would otherwise take the trailer path; the precomputed
    # headers short-circuit first.
    ctx = context_for(reader, request_checksum_required: false, request_streaming: true, request_checksum_algorithm: "SHA256")
    ctx.request.headers["x-amz-sdk-checksum-algorithm"] = "SHA256"
    ctx.request.headers["x-amz-checksum-sha256"] = "caller-precomputed-digest"
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["x-amz-sdk-checksum-algorithm"].should eq("SHA256")
    ctx.request.headers["x-amz-checksum-sha256"].should eq("caller-precomputed-digest")
    ctx.trailing_checksum_mode?.should be_false
  end

  it "preserves IO::Memory position (doesn't consume the body)" do
    payload = "x" * 50
    body = ::IO::Memory.new(payload)
    ctx = context_for(body, request_checksum_required: true)
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    body.pos.should eq(0)
    ctx.request.headers["x-amz-checksum-crc32"].should eq(crc32_b64(payload))
  end

  it "hashes a body from its position and leaves it there" do
    seekable = SeekableWrapperIO.new("sent-already:payload")
    [::IO::Memory.new("sent-already:payload"), seekable].each do |body|
      body.pos = 13
      # Over HTTP a seekable IO is hashed up front.
      ctx = context_for(body, request_checksum_required: true, endpoint: "http://localhost:4566")
      AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
      ctx.request.headers["x-amz-checksum-crc32"].should eq(crc32_b64("payload"))
      body.pos.should eq(13)
    end
  end

  it "computes the empty digest on a nil body (Unit-input + requestChecksumRequired)" do
    # Unit-input ops with the trait still send the (well-defined) empty digest.
    ctx = context_for(nil, request_checksum_required: true)
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["x-amz-checksum-crc32"].should eq(crc32_b64(""))
  end

  it "hashes an arbitrary seekable IO inline (any IO that responds to pos)" do
    # Any IO answering `pos`/`pos=` is hashed inline (as Go does for any
    # `io.Seeker`), so it does not hit the plain-HTTP trailer refusal.
    payload = "seekable-io-body"
    body = SeekableWrapperIO.new(payload)
    ctx = context_for(
      body,
      request_checksum_algorithm: "SHA256",
      endpoint: "http://localhost:4566",
    )
    AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers.has_key?("x-amz-trailer").should be_false
    ctx.request.headers["x-amz-checksum-sha256"].should eq(
      AWS::Core::ChecksumAlgorithm.compute("SHA256", payload)
    )
  end

  describe "Config#request_checksum_calculation gate" do
    # `when_supported` (default): compute whenever the op models the trait.
    # `when_required`: compute only when the trait requires it or the caller
    # picked an algorithm.

    it "when_supported (default) + modeled member + no caller pick → still computes default CRC32" do
      # S3 PutObject shape: algorithm member modeled, none chosen.
      ctx = context_for(
        ::IO::Memory.new("payload"),
        request_checksum_algorithm_modeled: true,
        request_checksum_calculation: AWS::Config::ChecksumPolicy::WhenSupported,
      )
      AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
      ctx.request.headers["x-amz-checksum-crc32"].should eq(crc32_b64("payload"))
      ctx.request.headers["x-amz-sdk-checksum-algorithm"].should eq("CRC32")
    end

    it "when_required + modeled member + no caller pick + trait not required → skips" do
      ctx = context_for(
        ::IO::Memory.new("payload"),
        request_checksum_algorithm_modeled: true,
        request_checksum_calculation: AWS::Config::ChecksumPolicy::WhenRequired,
      )
      AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
      ctx.request.headers.has_key?("x-amz-checksum-crc32").should be_false
      ctx.request.headers.has_key?("x-amz-sdk-checksum-algorithm").should be_false
    end

    it "when_required + caller explicit pick → respects caller's choice (always)" do
      ctx = context_for(
        ::IO::Memory.new("payload"),
        request_checksum_algorithm: "SHA256",
        request_checksum_algorithm_modeled: true,
        request_checksum_calculation: AWS::Config::ChecksumPolicy::WhenRequired,
      )
      AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
      ctx.request.headers.has_key?("x-amz-checksum-sha256").should be_true
      ctx.request.headers["x-amz-sdk-checksum-algorithm"].should eq("SHA256")
    end

    it "when_required + requestChecksumRequired → still computes (spec MUST)" do
      # `requestChecksumRequired` cannot be opted out of.
      ctx = context_for(
        ::IO::Memory.new("payload"),
        request_checksum_required: true,
        request_checksum_calculation: AWS::Config::ChecksumPolicy::WhenRequired,
      )
      AWS::RequestChecksumMiddleware.new.call(ctx, NEXT_CALL)
      ctx.request.headers["x-amz-checksum-crc32"].should eq(crc32_b64("payload"))
    end
  end
end
