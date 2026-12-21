require "../../spec_helper"
require "log/spec"
require "../../../src/aws-sdk/core/middleware/signing"

# No `pos=`, so the body is not replayable.
private class NonReplayableIO < IO
  def initialize(content : String)
    @inner = ::IO::Memory.new(content)
  end

  def read(slice : Bytes) : Int32
    @inner.read(slice)
  end

  def write(slice : Bytes) : Nil
    @inner.write(slice)
  end
end

private def fixture_context(request_streaming : Bool = false, body : IO? = nil, endpoint : String = "https://example.amazonaws.com", unsigned_payload : Bool = false)
  AWS::Middleware::Context.new(
    request: HTTP::Request.new("GET", "/", ::HTTP::Headers.new, body),
    endpoint: URI.parse(endpoint),
    service: "execute-api",
    region: "us-east-1",
    operation: "TestOp",
    config: AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    ),
    traits: AWS::Middleware::OperationTraits.new(request_streaming: request_streaming, unsigned_payload: unsigned_payload),
  )
end

private def fixture_signer
  AWS::Core::SigV4Signer.new(
    "execute-api",
    "us-east-1",
    AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
  )
end

private def noop_next : AWS::Middleware::Context -> HTTP::Client::Response
  ->(_ctx : AWS::Middleware::Context) {
    HTTP::Client::Response.new(HTTP::Status::OK, body: "")
  }
end

private class RotatingCredentialProvider
  include AWS::Auth::CredentialProvider

  def initialize(@credentials : AWS::Auth::Credentials)
  end

  def set(creds : AWS::Auth::Credentials)
    @credentials = creds
  end

  def credentials : AWS::Auth::Credentials
    @credentials
  end
end

describe AWS::SigningMiddleware do
  it "adds an AWS4-HMAC-SHA256 Authorization header" do
    context = fixture_context
    AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)

    auth = context.request.headers["Authorization"]?
    auth.should_not be_nil
    auth.not_nil!.starts_with?("AWS4-HMAC-SHA256").should be_true
  end

  it "preserves an upstream-set Host header (S3VhostMiddleware path)" do
    # S3VhostMiddleware sets the virtual-hosted Host before signing; the signer
    # must keep it rather than replace it with the endpoint host.
    context = fixture_context
    context.request.headers["Host"] = "my-bucket.s3.us-east-1.amazonaws.com"

    AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)

    context.request.headers["Host"].should eq("my-bucket.s3.us-east-1.amazonaws.com")
  end

  it "sets the Host header from the endpoint" do
    context = fixture_context
    context.request.headers["Host"]?.should be_nil

    AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)

    context.request.headers["Host"]?.should eq("example.amazonaws.com")
  end

  it "invokes the next call" do
    called = false
    next_call : AWS::Middleware::Context -> HTTP::Client::Response = ->(_ctx : AWS::Middleware::Context) {
      called = true
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    }

    AWS::SigningMiddleware.new(fixture_signer).call(fixture_context, next_call)
    called.should be_true
  end

  it "short-circuits signing when the client's credentials provider is anonymous" do
    # Anonymous credentials make every dispatch of the client unsigned (public
    # buckets, anonymous LocalStack), independent of the op's `@auth` trait.
    ctx = AWS::Middleware::Context.new(
      request: HTTP::Request.new("GET", "/"),
      endpoint: URI.parse("https://example.amazonaws.com"),
      service: "s3",
      region: "us-east-1",
      operation: "GetObject",
      traits: AWS::Middleware::OperationTraits.new,
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::Auth::AnonymousCredentials.new,
      ),
    )
    ctx.request.headers["Authorization"] = "AWS4-HMAC-SHA256 stale=from-a-prior-attempt"
    ctx.request.headers["X-Amz-Date"] = "20200101T000000Z"

    AWS::SigningMiddleware.new(fixture_signer).call(ctx, ->(_ctx : AWS::Middleware::Context) {
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    })

    ctx.request.headers["Authorization"]?.should be_nil
    ctx.request.headers["X-Amz-Date"]?.should be_nil
    ctx.request.headers["X-Amz-Content-Sha256"]?.should be_nil
  end

  it "preserves a caller-supplied X-Amz-Content-Sha256 across the anonymous-provider purge" do
    # Some services model a member onto `X-Amz-Content-Sha256` (CodeArtifact
    # `assetSHA256`, Glacier tree hash); the unsigned-path header purge must
    # restore it.
    ctx = AWS::Middleware::Context.new(
      request: HTTP::Request.new("PUT", "/"),
      endpoint: URI.parse("https://example.amazonaws.com"),
      service: "codeartifact",
      region: "us-east-1",
      operation: "PublishPackageVersion",
      traits: AWS::Middleware::OperationTraits.new,
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::Auth::AnonymousCredentials.new,
      ),
    )
    ctx.request.headers["X-Amz-Content-Sha256"] = "asset-sha-abc"
    ctx.request.headers["Authorization"] = "AWS4-HMAC-SHA256 stale"

    AWS::SigningMiddleware.new(fixture_signer).call(ctx, ->(_ctx : AWS::Middleware::Context) {
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    })

    ctx.request.headers["Authorization"]?.should be_nil
    ctx.request.headers["X-Amz-Content-Sha256"]?.should eq("asset-sha-abc")
  end

  it "preserves a caller-supplied X-Amz-Content-Sha256 across the @unsigned purge" do
    # As above, for the op-level `@auth: []` opt-out.
    ctx = AWS::Middleware::Context.new(
      request: HTTP::Request.new("PUT", "/"),
      endpoint: URI.parse("https://example.amazonaws.com"),
      service: "codeartifact",
      region: "us-east-1",
      operation: "PublishPackageVersion",
      traits: AWS::Middleware::OperationTraits.new(unsigned: true),
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
      ),
    )
    ctx.request.headers["X-Amz-Content-Sha256"] = "asset-sha-xyz"

    AWS::SigningMiddleware.new(fixture_signer).call(ctx, ->(_ctx : AWS::Middleware::Context) {
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    })

    ctx.request.headers["X-Amz-Content-Sha256"]?.should eq("asset-sha-xyz")
    ctx.request.headers["Authorization"]?.should be_nil
  end

  it "clears X-Amz-Security-Token when re-signing with non-session credentials" do
    # `SigV4Signer#sign` sets `X-Amz-Security-Token` for session credentials but
    # never clears it, so the middleware purges it before every sign. Otherwise
    # rotating to non-session credentials between attempts would send a stale
    # token.
    rotating = RotatingCredentialProvider.new(
      AWS::Auth::Credentials.new("AKIA_SESS", "secret-sess", session_token: "session-token-abc"),
    )
    signer = AWS::Core::SigV4Signer.new("execute-api", "us-east-1", rotating)

    context = fixture_context
    AWS::SigningMiddleware.new(signer).call(context, noop_next)
    context.request.headers["X-Amz-Security-Token"]?.should eq("session-token-abc")

    rotating.set(AWS::Auth::Credentials.new("AKIA_PLAIN", "secret-plain", session_token: nil))
    AWS::SigningMiddleware.new(signer).call(context, noop_next)
    context.request.headers["X-Amz-Security-Token"]?.should be_nil
  end

  # File bodies on ops without `@unsignedPayload` (e.g. CloudSearchDomain
  # `UploadDocuments`) are hashed and rewound, as Go does, so the payload hash
  # is real.
  it "hashes a File-backed streaming body via hash-and-rewind (no @unsignedPayload)" do
    path = ::File.tempname("sigv4-file-body-", "")
    ::File.write(path, "streaming-file-payload")
    begin
      ::File.open(path, "r") do |file|
        starting_pos = file.pos
        context = fixture_context(request_streaming: true, body: file)
        AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
        context.request.headers["X-Amz-Content-Sha256"].should eq(::Digest::SHA256.hexdigest("streaming-file-payload"))
        file.pos.should eq(starting_pos)
        file.gets_to_end.should eq("streaming-file-payload")
      end
    ensure
      ::File.delete(path) rescue nil
    end
  end

  it "raises for streaming requests with NON-seekable bodies unless the op opted into UNSIGNED-PAYLOAD" do
    # Without `aws.auth#unsignedPayload` the real payload hash is required, and
    # a non-rewindable body cannot be hashed and sent; the caller must buffer
    # or spool to a File.
    body = NonReplayableIO.new("dont-consume-me")
    context = fixture_context(request_streaming: true, body: body)
    expect_raises(AWS::UnsignedStreamingNotPermittedError, /streaming request body/) do
      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
    end
  end

  it "classifies pipe file descriptors as non-seekable (typed UnsignedStreamingNotPermittedError, not raw ESPIPE)" do
    # `IO::FileDescriptor` also covers pipes and sockets, which cannot seek;
    # `info.type` is checked so they get the typed error instead of ESPIPE.
    reader, writer = ::IO.pipe
    begin
      writer.print("bytes-that-cant-be-rewound")
      writer.close
      context = fixture_context(request_streaming: true, body: reader)
      expect_raises(AWS::UnsignedStreamingNotPermittedError, /streaming request body/) do
        AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
      end
    ensure
      reader.close rescue nil
      writer.close rescue nil
    end
  end

  it "sets X-Amz-Content-Sha256: UNSIGNED-PAYLOAD for unsigned_payload ops even with replayable bodies" do
    # `aws.auth#unsignedPayload` (EBS PutSnapshotBlock, S3
    # WriteGetObjectResponse) means UNSIGNED-PAYLOAD even for a buffered body.
    body = IO::Memory.new("body-bytes-here")
    context = fixture_context(unsigned_payload: true, body: body)
    AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
    context.request.headers["X-Amz-Content-Sha256"].should eq("UNSIGNED-PAYLOAD")
  end

  it "trailing_checksum_mode beats unsigned_payload (more specific sentinel)" do
    # The trailer variant is the more specific sentinel; the trailer's presence
    # is signed via `x-amz-trailer`.
    body = NonReplayableIO.new("body-bytes")
    context = fixture_context(unsigned_payload: true, request_streaming: true, body: body)
    context.trailing_checksum_mode = true
    AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
    context.request.headers["X-Amz-Content-Sha256"].should eq("STREAMING-UNSIGNED-PAYLOAD-TRAILER")
  end

  it "sets X-Amz-Content-Sha256: STREAMING-UNSIGNED-PAYLOAD-TRAILER when trailing-checksum mode is on" do
    # Set by `RequestChecksumMiddleware`: body unsigned, trailer promised. The
    # trailer's value is unsigned (TLS covers it).
    body = NonReplayableIO.new("body-bytes")
    context = fixture_context(request_streaming: true, body: body)
    context.trailing_checksum_mode = true
    AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
    context.request.headers["X-Amz-Content-Sha256"].should eq("STREAMING-UNSIGNED-PAYLOAD-TRAILER")
  end

  it "hashes the body for streaming ops when the body IS replayable" do
    # IO::Memory has `pos=`, so the body is hashed, not sent unsigned.
    body = ::IO::Memory.new("hello")
    context = fixture_context(request_streaming: true, body: body)
    AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
    context.request.headers["X-Amz-Content-Sha256"].should_not eq("UNSIGNED-PAYLOAD")
    context.request.headers["X-Amz-Content-Sha256"].should eq(
      "2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824"
    )
  end

  it "warns when emitting UNSIGNED-PAYLOAD over plaintext HTTP (for opted-in streaming ops)" do
    # Without TLS nothing protects an unsigned payload, so it is logged at warn.
    body = NonReplayableIO.new("body")
    context = fixture_context(unsigned_payload: true, request_streaming: true, body: body, endpoint: "http://localhost:4566")
    ::Log.capture("aws", level: ::Log::Severity::Warn) do |entries|
      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
      entries.check(:warn, /plaintext HTTP/)
    end
    context.request.headers["X-Amz-Content-Sha256"].should eq("UNSIGNED-PAYLOAD")
  end

  it "does NOT warn for replayable bodies over plaintext HTTP" do
    body = ::IO::Memory.new("hello")
    context = fixture_context(request_streaming: true, body: body, endpoint: "http://localhost:4566")
    ::Log.capture("aws", level: ::Log::Severity::Warn) do |entries|
      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
      expect_raises(::Spec::AssertionFailed) do
        entries.check(:warn, /plaintext/)
      end
    end
  end

  it "does NOT warn for UNSIGNED-PAYLOAD over HTTPS" do
    body = NonReplayableIO.new("body")
    context = fixture_context(unsigned_payload: true, request_streaming: true, body: body, endpoint: "https://example.amazonaws.com")
    ::Log.capture("aws", level: ::Log::Severity::Warn) do |entries|
      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
      expect_raises(::Spec::AssertionFailed) do
        entries.check(:warn, /plaintext/)
      end
    end
  end

  # The middleware sets X-Amz-Content-Sha256 for non-streaming bodies too; the
  # signer then uses that header instead of hashing the body itself.
  describe "payload-hash pre-setting for non-streaming requests" do
    it "sets X-Amz-Content-Sha256 to the body's SHA256 before invoking the signer" do
      body = ::IO::Memory.new(%({"k":"v"}))
      context = fixture_context(request_streaming: false, body: body)
      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
      context.request.headers["X-Amz-Content-Sha256"].should eq(
        "666c1aa02e8068c6d5cc1d3295009432c16790bec28ec8ce119d0d1a18d61319"
      )
    end

    it "sets X-Amz-Content-Sha256 to EMPTY_PAYLOAD_HASH for a nil body" do
      context = fixture_context(request_streaming: false, body: nil)
      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
      context.request.headers["X-Amz-Content-Sha256"].should eq(
        AWS::Core::SigV4Signer::EMPTY_PAYLOAD_HASH
      )
    end

    # A modeled member bound to `x-amz-content-sha256` (set by `make_headers`
    # before signing) is kept as the payload hash.
    it "preserves a caller-supplied X-Amz-Content-Sha256 over the body hash on a streaming body" do
      modeled_value = "cafef00dcafef00dcafef00dcafef00dcafef00dcafef00dcafef00dcafef00d"
      body = NonReplayableIO.new("non-replayable")
      context = fixture_context(request_streaming: true, body: body)
      context.request.headers["X-Amz-Content-Sha256"] = modeled_value

      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)

      context.request.headers["X-Amz-Content-Sha256"].should eq(modeled_value)
    end

    it "preserves a caller-supplied X-Amz-Content-Sha256 over compute_body_hash on a buffered body" do
      modeled_value = "deadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef"
      body = ::IO::Memory.new("buffered-payload")
      context = fixture_context(request_streaming: false, body: body)
      context.request.headers["X-Amz-Content-Sha256"] = modeled_value

      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)

      context.request.headers["X-Amz-Content-Sha256"].should eq(modeled_value)
    end

    it "preserves the caller-supplied value across retry attempts" do
      modeled_value = "1234567890abcdef1234567890abcdef1234567890abcdef1234567890abcdef"
      body = ::IO::Memory.new("retry-body")
      context = fixture_context(request_streaming: false, body: body)
      context.request.headers["X-Amz-Content-Sha256"] = modeled_value

      mw = AWS::SigningMiddleware.new(fixture_signer)
      mw.call(context, noop_next)
      context.request.headers["X-Amz-Content-Sha256"].should eq(modeled_value)

      # Retry: the stashed caller value is applied again.
      context.attempt = 1
      mw.call(context, noop_next)
      context.request.headers["X-Amz-Content-Sha256"].should eq(modeled_value)
    end

    it "leaves IO::Memory body bytes intact (zero-copy via to_slice)" do
      # Hashed from `to_slice`, so `pos` does not move.
      body = ::IO::Memory.new("payload-bytes")
      context = fixture_context(request_streaming: false, body: body)
      AWS::SigningMiddleware.new(fixture_signer).call(context, noop_next)
      body.pos.should eq(0)
      body.gets_to_end.should eq("payload-bytes")
    end
  end

  it "passes signing_name_override + signing_region_override to sign()" do
    captured_auth = nil.as(String?)
    fake_signer = AWS::Core::SigV4Signer.new(
      "s3",
      "us-east-1",
      AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    )
    context = AWS::Middleware::Context.new(
      request: ::HTTP::Request.new("GET", "/", ::HTTP::Headers.new),
      endpoint: URI.parse("https://example.amazonaws.com"),
      service: "s3",
      region: "us-east-1",
      operation: "Test",
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
      ),
      signing_name_override: "s3-object-lambda",
      signing_region_override: "eu-west-2",
    )
    AWS::SigningMiddleware.new(fake_signer).call(context, ->(_ctx : AWS::Middleware::Context) {
      captured_auth = _ctx.request.headers["Authorization"]?
      ::HTTP::Client::Response.new(200, body: "")
    })
    captured_auth.not_nil!.should contain("/eu-west-2/s3-object-lambda/aws4_request")
  end

  # A skew error code records the server Date offset on the signer and Config;
  # it persists, so later requests sign at the corrected time.
  describe "clock-skew capture" do
    it "records the offset on RequestTimeTooSkewed with a JSON __type body" do
      signer = fixture_signer
      signer.clock_skew.should eq(Time::Span.zero)
      future_time = ::Time.utc + 10.minutes
      date_header = Time::Format::HTTP_DATE.format(future_time)
      response_next = ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status.new(403),
          headers: HTTP::Headers{"Date" => date_header},
          body: %({"__type":"RequestTimeTooSkewed","message":"clock drift"}),
        )
      }
      context = fixture_context
      AWS::SigningMiddleware.new(signer).call(context, response_next)
      signer.clock_skew.total_seconds.should be_close(600.0, 5.0)
      # Other signers (e.g. S3 Express CreateSession) read it from Config.
      context.config.clock_skew.total_seconds.should be_close(600.0, 5.0)
    end

    it "records the offset when only the x-amzn-errortype header names the skew" do
      signer = fixture_signer
      headers = HTTP::Headers{
        "Date"             => Time::Format::HTTP_DATE.format(::Time.utc + 7.minutes),
        "x-amzn-errortype" => "RequestTimeTooSkewed:http://internal.amazon.com/coral/",
      }
      AWS::SigningMiddleware.new(signer).call(fixture_context, ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(403), headers: headers, body: "")
      })
      signer.clock_skew.total_seconds.should be_close(420.0, 5.0)
    end

    it "signs SigV4a with the offset it recorded" do
      signer = fixture_signer
      date_header = Time::Format::HTTP_DATE.format(::Time.utc + 10.minutes)
      skewed = ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(HTTP::Status.new(403), headers: HTTP::Headers{"Date" => date_header},
          body: %({"__type":"RequestTimeTooSkewed","message":"clock drift"}))
      }
      middleware = AWS::SigningMiddleware.new(signer)
      middleware.call(fixture_context, skewed)
      context = fixture_context
      context.auth_scheme_override = "sigv4a"
      middleware.call(context, noop_next)
      context.request.headers["Authorization"].should start_with("AWS4-ECDSA-P256-SHA256 ")
      signed_at = Time.parse_utc(context.request.headers["X-Amz-Date"], "%Y%m%dT%H%M%SZ")
      (signed_at - ::Time.utc).total_seconds.should be_close(600.0, 5.0)
    end

    it "does NOT record on a non-skew 4xx (untrusted Date header)" do
      # Only skew error codes make the Date header trustworthy (as botocore and
      # Go v2); a middlebox with a wrong clock must not set the offset.
      signer = fixture_signer
      future_time = ::Time.utc + 20.minutes
      date_header = Time::Format::HTTP_DATE.format(future_time)
      response_next = ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status.new(400),
          headers: HTTP::Headers{"Date" => date_header},
          body: %({"__type":"ThrottlingException","message":"slow down"}),
        )
      }
      AWS::SigningMiddleware.new(signer).call(fixture_context, response_next)
      signer.clock_skew.should eq(Time::Span.zero)
    end

    it "skips a sub-threshold offset to avoid thrashing on noise" do
      signer = fixture_signer
      # A small difference is latency, not drift; the threshold is 1 minute.
      near_time = ::Time.utc + 10.seconds
      date_header = Time::Format::HTTP_DATE.format(near_time)
      response_next = ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status.new(403),
          headers: HTTP::Headers{"Date" => date_header},
          body: %({"__type":"RequestTimeTooSkewed"}),
        )
      }
      AWS::SigningMiddleware.new(signer).call(fixture_context, response_next)
      signer.clock_skew.should eq(Time::Span.zero)
    end

    it "does NOT record on a 2xx (untrusted Date header outside of a skew error)" do
      # The body may contain a skew code as data, e.g. in an object listing.
      signer = fixture_signer
      future_time = ::Time.utc + 30.minutes
      date_header = Time::Format::HTTP_DATE.format(future_time)
      response_next = ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status.new(200),
          headers: HTTP::Headers{"Date" => date_header},
          body: "<Key>logs/RequestExpired.txt</Key>",
        )
      }
      AWS::SigningMiddleware.new(signer).call(fixture_context, response_next)
      signer.clock_skew.should eq(Time::Span.zero)
    end

    it "back-heals to a smaller offset on a subsequent skew-error response with a smaller drift" do
      # A later skew error with a smaller drift replaces the offset.
      signer = fixture_signer
      first_date = Time::Format::HTTP_DATE.format(::Time.utc + 30.minutes)
      first_next = ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status.new(403),
          headers: HTTP::Headers{"Date" => first_date},
          body: %({"__type":"RequestTimeTooSkewed"}),
        )
      }
      AWS::SigningMiddleware.new(signer).call(fixture_context, first_next)
      signer.clock_skew.total_seconds.should be_close(1800.0, 5.0)

      second_date = Time::Format::HTTP_DATE.format(::Time.utc + 90.seconds)
      second_next = ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status.new(403),
          headers: HTTP::Headers{"Date" => second_date},
          body: %({"__type":"RequestTimeTooSkewed"}),
        )
      }
      AWS::SigningMiddleware.new(signer).call(fixture_context, second_next)
      signer.clock_skew.total_seconds.should be_close(90.0, 5.0)
    end

    it "back-heals to zero when a skew-error response's Date header is within threshold" do
      signer = fixture_signer
      signer.clock_skew = 10.minutes
      context = fixture_context
      context.config.clock_skew = 10.minutes
      response_next = ->(_ctx : AWS::Middleware::Context) {
        HTTP::Client::Response.new(
          HTTP::Status.new(403),
          headers: HTTP::Headers{"Date" => Time::Format::HTTP_DATE.format(::Time.utc)},
          body: %({"__type":"RequestTimeTooSkewed"}),
        )
      }
      AWS::SigningMiddleware.new(signer).call(context, response_next)
      signer.clock_skew.should eq(Time::Span.zero)
      context.config.clock_skew.should eq(Time::Span.zero)
    end
  end
end
