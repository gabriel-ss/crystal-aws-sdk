require "../../spec_helper"
require "../../support/middleware_context"
require "log/spec"
require "../../../src/aws-sdk/core/middleware/response_checksum"

private def make_context(
  *,
  validate : Bool = false,
  algorithms : Array(String) = [] of String,
  response_streaming : Bool = false,
  response_checksum_validation : AWS::Config::ChecksumPolicy = AWS::Config::ChecksumPolicy::WhenSupported,
)
  MiddlewareSpecHelpers.context(
    config: MiddlewareSpecHelpers.config(response_checksum_validation: response_checksum_validation),
    traits: AWS::Middleware::OperationTraits.new(
      response_streaming: response_streaming,
      response_checksum_algorithms: algorithms,
      validate_response_checksum: validate,
    ),
  )
end

private def response_with_checksum(body : String, algorithm : String)
  expected = AWS::Core::ChecksumAlgorithm.compute(algorithm, body)
  HTTP::Client::Response.new(
    HTTP::Status::OK,
    body: body,
    headers: HTTP::Headers{AWS::Core::ChecksumAlgorithm.header_name(algorithm) => expected},
  )
end

describe AWS::ResponseChecksumMiddleware do
  describe "request-side checksum-mode header injection" do
    # Validation needs `x-amz-checksum-mode: ENABLED` on the request, or S3
    # returns no checksum header to validate.

    it "sets x-amz-checksum-mode: ENABLED when the op models validation" do
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[CRC32C])
      captured_header : String? = nil
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        captured_header = c.request.headers["x-amz-checksum-mode"]?
        ::HTTP::Client::Response.new(200, body: "")
      })
      captured_header.should eq("ENABLED")
    end

    it "preserves a caller-supplied x-amz-checksum-mode (input-field path)" do
      # The modeled `ChecksumMode` input field may already have set it.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[CRC32C])
      ctx.request.headers["x-amz-checksum-mode"] = "ALREADY_SET"
      captured_header : String? = nil
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        captured_header = c.request.headers["x-amz-checksum-mode"]?
        ::HTTP::Client::Response.new(200, body: "")
      })
      captured_header.should eq("ALREADY_SET")
    end

    it "does NOT set the header for ops that don't model validation" do
      ctx = make_context(validate: false, algorithms: %w[CRC32C])
      AWS::ResponseChecksumMiddleware.new.call(ctx, ->(_c : AWS::Middleware::Context) {
        ::HTTP::Client::Response.new(200, body: "")
      })
      ctx.request.headers["x-amz-checksum-mode"]?.should be_nil
    end
  end

  describe "no-op cases" do
    it "does not validate when validate_response_checksum is false" do
      ctx = make_context(validate: false, algorithms: %w[CRC32C])
      response = AWS::ResponseChecksumMiddleware.new.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status::OK, body: "hello", headers: HTTP::Headers{"x-amz-checksum-crc32c" => "AAAAAA=="})
      })
      response.body.should eq("hello")
    end

    it "does not ask for a checksum when no algorithms are declared" do
      ctx = make_context(validate: true, algorithms: [] of String)
      response = AWS::ResponseChecksumMiddleware.new.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        response_with_checksum("hello", "CRC32C")
      })
      response.status_code.should eq(200)
      ctx.request.headers["x-amz-checksum-mode"]?.should be_nil
    end

    it "warns when validation was requested but no supported algorithm was returned" do
      # Validation was asked for but nothing came back to check; the SDK trusts
      # the body and says so at `warn`.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[CRC32C SHA256])
      ::Log.capture("aws", level: ::Log::Severity::Warn) do |entries|
        mw.call(ctx, ->(_c : AWS::Middleware::Context) {
          HTTP::Client::Response.new(HTTP::Status::OK, body: "hello")
        })
        entries.check(:warn, /response checksum validation requested.*no supported algorithm.*CRC32C, SHA256/)
      end
    end

    it "skips a composite (multipart) checksum value" do
      # Multipart checksums (`AAAA-N`) hash the part hashes, not the body.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[CRC32C])
      response = mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status::OK, body: "hello", headers: HTTP::Headers{"x-amz-checksum-crc32c" => "AAAA-2"})
      })
      response.status_code.should eq(200)
    end

    it "validates an empty body against the empty-input digest (legitimate empty pass)" do
      # A checksum header on an empty body is validated, not skipped: a proxy
      # truncating to zero bytes is exactly what this catches.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[SHA256])
      empty_digest = AWS::Core::ChecksumAlgorithm.compute("SHA256", "")
      response = mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status::OK,
          body: "",
          headers: HTTP::Headers{"x-amz-checksum-sha256" => empty_digest},
        )
      })
      response.headers["x-aws-sdk-checksum-validated"]?.should eq("SHA256")
    end

    it "raises ChecksumMismatchError on empty body when header claims a non-empty digest" do
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[SHA256])
      mismatching = AWS::Core::ChecksumAlgorithm.compute("SHA256", "definitely not empty")
      expect_raises(AWS::ChecksumMismatchError) do
        mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
          HTTP::Client::Response.new(
            HTTP::Status::OK,
            body: "",
            headers: HTTP::Headers{"x-amz-checksum-sha256" => mismatching},
          )
        })
      end
    end

    it "validates only 200 responses" do
      # As in Go. A 206 carries the full object's checksum, and a mismatch on an
      # error envelope would hide the real error.
      mismatching = AWS::Core::ChecksumAlgorithm.compute("SHA256", "some other content")
      {202, 206, 400}.each do |status|
        ctx = make_context(validate: true, algorithms: %w[SHA256])
        response = AWS::ResponseChecksumMiddleware.new.call(ctx, ->(_ctx : AWS::Middleware::Context) {
          HTTP::Client::Response.new(status, body: "body", headers: HTTP::Headers{"x-amz-checksum-sha256" => mismatching})
        })
        response.status_code.should eq(status)
      end
    end

    it "passes through for response-streaming operations (validation happens in stream_dispatch)" do
      # GetObject has `response_streaming` but not `request_streaming`; its
      # buffered `body` is empty, so checking it here would always mismatch.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[CRC32C], response_streaming: true)
      # Mismatching on purpose: validating in-band here would raise.
      bogus = AWS::Core::ChecksumAlgorithm.compute("CRC32C", "different content")
      response = mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status::OK,
          body: "anything",
          headers: HTTP::Headers{"x-amz-checksum-crc32c" => bogus},
        )
      })
      response.status_code.should eq(200)
    end
  end

  describe "validation cases" do
    # Smithy requires exposing which algorithm was validated: the middleware sets
    # `x-aws-sdk-checksum-validated`, which generated `from_response` reads into
    # `<Output>#checksum_validated_algorithm`.
    it "strips a pre-existing x-aws-sdk-checksum-validated header from the wire when validation is disabled" do
      # The header is SDK-internal; a value from the wire must not reach the caller.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: false, algorithms: %w[SHA256])
      response = mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status::OK,
          body: "hello world",
          headers: HTTP::Headers{"x-aws-sdk-checksum-validated" => "SPOOFED"},
        )
      })
      response.headers["x-aws-sdk-checksum-validated"]?.should be_nil
    end

    it "strips a pre-existing x-aws-sdk-checksum-validated header when no supported algorithm is returned" do
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[SHA256])
      response = mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status::OK,
          body: "hello world",
          headers: HTTP::Headers{"x-aws-sdk-checksum-validated" => "SPOOFED"},
        )
      })
      response.headers["x-aws-sdk-checksum-validated"]?.should be_nil
    end

    it "emits a debug log naming the algorithm on successful validation" do
      # Success logs at debug; only anomalies log higher.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[CRC32C])
      ::Log.capture("aws", level: ::Log::Severity::Debug) do |entries|
        mw.call(ctx, ->(_c : AWS::Middleware::Context) {
          response_with_checksum("hello world", "CRC32C")
        })
        entries.check(:debug, /response checksum validated.*CRC32C/)
      end
    end

    it "validates each supported algorithm and names it on the response" do
      %w[CRC64NVME CRC32C CRC32 SHA1 SHA256 SHA512 MD5].each do |algorithm|
        ctx = make_context(validate: true, algorithms: [algorithm])
        response = AWS::ResponseChecksumMiddleware.new.call(ctx, ->(_ctx : AWS::Middleware::Context) {
          response_with_checksum("hello world", algorithm)
        })
        response.body.should eq("hello world")
        response.headers["x-aws-sdk-checksum-validated"]?.should eq(algorithm)
      end
    end

    it "raises ChecksumMismatchError when the body doesn't match the header" do
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[SHA256])
      ex = expect_raises(AWS::ChecksumMismatchError) do
        mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
          bogus = AWS::Core::ChecksumAlgorithm.compute("SHA256", "hello")
          HTTP::Client::Response.new(HTTP::Status::OK, body: "world", headers: HTTP::Headers{"x-amz-checksum-sha256" => bogus})
        })
      end
      ex.algorithm.should eq("SHA256")
    end

    it "picks the highest-preference algorithm when multiple match" do
      # Both headers sent; CRC32C has higher preference and matches.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[CRC32C SHA256])
      body = "hello world"
      crc_header = AWS::Core::ChecksumAlgorithm.compute("CRC32C", body)
      bad_sha = AWS::Core::ChecksumAlgorithm.compute("SHA256", "totally different")
      response = mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status::OK,
          body: body,
          headers: HTTP::Headers{
            "x-amz-checksum-crc32c" => crc_header,
            "x-amz-checksum-sha256" => bad_sha,
          },
        )
      })
      response.status_code.should eq(200)
    end

    it "skips algorithms the operation doesn't declare even if the server sent them" do
      # Only modeled algorithms are trusted.
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(validate: true, algorithms: %w[CRC32])
      response = mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        bogus = AWS::Core::ChecksumAlgorithm.compute("SHA256", "anything else")
        HTTP::Client::Response.new(HTTP::Status::OK, body: "hello", headers: HTTP::Headers{"x-amz-checksum-sha256" => bogus})
      })
      response.status_code.should eq(200)
    end
  end

  describe "Config#response_checksum_validation gate" do
    # https://smithy.io/2.0/aws/aws-core.html#aws-protocols-httpchecksum-trait
    # `when_required` validates only when the caller set `ChecksumMode: ENABLED`;
    # `when_supported` (default) sets the request header and always validates.

    it "when_required + no caller opt-in → skips validation" do
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(
        validate: true,
        algorithms: %w[SHA256],
        response_checksum_validation: AWS::Config::ChecksumPolicy::WhenRequired,
      )
      captured_mode_header : String? = nil
      bogus = AWS::Core::ChecksumAlgorithm.compute("SHA256", "totally different")
      response = mw.call(ctx, ->(c : AWS::Middleware::Context) {
        captured_mode_header = c.request.headers["x-amz-checksum-mode"]?
        HTTP::Client::Response.new(HTTP::Status::OK, body: "actual body", headers: HTTP::Headers{"x-amz-checksum-sha256" => bogus})
      })
      captured_mode_header.should be_nil
      response.status_code.should eq(200)
    end

    it "when_required + caller explicit ENABLED → validates anyway (caller intent wins)" do
      mw = AWS::ResponseChecksumMiddleware.new
      ctx = make_context(
        validate: true,
        algorithms: %w[SHA256],
        response_checksum_validation: AWS::Config::ChecksumPolicy::WhenRequired,
      )
      # The serializer renders `ChecksumMode: ENABLED` into this header.
      ctx.request.headers["x-amz-checksum-mode"] = "ENABLED"
      bogus = AWS::Core::ChecksumAlgorithm.compute("SHA256", "totally different")
      expect_raises(AWS::ChecksumMismatchError) do
        mw.call(ctx, ->(_c : AWS::Middleware::Context) {
          HTTP::Client::Response.new(HTTP::Status::OK, body: "actual body", headers: HTTP::Headers{"x-amz-checksum-sha256" => bogus})
        })
      end
    end
  end
end
