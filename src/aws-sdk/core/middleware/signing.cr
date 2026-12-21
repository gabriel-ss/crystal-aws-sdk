require "../sigv4_signer"
require "../sigv4a_signer"
require "../retryable_file_body"
require "log"
require "./pipeline"

# Signs each request with SigV4 (or SigV4a when the auth scheme says so).
# Runs inside the retry loop, so every attempt is re-signed with a fresh
# timestamp and freshly resolved credentials.
class AWS::SigningMiddleware < AWS::Middleware::Base
  alias Signer = ::AWS::Core::SigV4Signer

  # For requests whose auth scheme is `sigv4a`.
  @sigv4a_signer : ::AWS::Core::SigV4aSigner

  def initialize(@signer : Signer)
    @sigv4a_signer = ::AWS::Core::SigV4aSigner.new(@signer.service, @signer.region, @signer.credentials_provider)
  end

  private def sigv4a_signer : ::AWS::Core::SigV4aSigner
    @sigv4a_signer.clock_skew = @signer.clock_skew
    @sigv4a_signer
  end

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    # The signer needs the Host the wire will carry; `canonical_host` includes
    # non-default ports (RFC 9112 §3.2). `||=` keeps a Host set upstream (e.g.
    # by endpoint discovery). Host is not purged between attempts, so an
    # endpoint change between retries would leave a stale Host.
    context.request.headers["Host"] ||= ::AWS::Core::SigV4Signer.canonical_host(context.endpoint)
    # Smithy `auth: []` (e.g. STS `AssumeRoleWithWebIdentity`): no credential
    # resolution and no signature. Host is still required by HTTP.
    if context.traits.unsigned?
      # Clear SigV4 headers a previous attempt or the caller set, but keep a
      # caller's `X-Amz-Content-Sha256`: some services bind it to a modeled
      # member (CodeArtifact `PublishPackageVersion.assetSHA256`).
      purge_and_restore_sigv4_headers(context) { next_call.call(context) }
    elsif context.config.credentials_provider.anonymous?
      # An anonymous credentials provider sends every operation unsigned.
      purge_and_restore_sigv4_headers(context) { next_call.call(context) }
    else
      sign_and_dispatch(context, next_call)
    end
  end

  private def purge_and_restore_sigv4_headers(context : AWS::Middleware::Context, &)
    caller_content_sha256 = context.request.headers["X-Amz-Content-Sha256"]?
    ::AWS::Core::SigV4Signer::SIGV4_HEADERS.each { |name| context.request.headers.delete(name) }
    if caller_content_sha256
      context.request.headers["X-Amz-Content-Sha256"] = caller_content_sha256
    end
    yield
  end

  private def sign_and_dispatch(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    # Capture a caller-set `X-Amz-Content-Sha256` (modeled on CodeArtifact
    # and Glacier) on the first attempt; later attempts see the SDK's own value.
    if context.attempt == 0
      context.caller_supplied_content_sha256 = context.request.headers["X-Amz-Content-Sha256"]?
    end
    # Clear the previous attempt's signature headers; the signer would add a
    # second `Authorization` and keep a stale `X-Amz-Date`.
    ::AWS::Core::SigV4Signer::SIGV4_HEADERS.each { |name| context.request.headers.delete(name) }

    # The middleware decides the payload hash; the signer's own `||=` fallback
    # only serves callers that use it directly.
    context.request.headers["X-Amz-Content-Sha256"] =
      if preset = context.caller_supplied_content_sha256
        # Modeled `@httpHeader("x-amz-content-sha256")` value: signed as given.
        preset
      elsif context.trailing_checksum_mode?
        # Body unsigned; `x-amz-trailer` (set by `RequestChecksumMiddleware`) is
        # signed, the trailer value is not.
        "STREAMING-UNSIGNED-PAYLOAD-TRAILER"
      elsif context.traits.unsigned_payload?
        # `aws.auth#unsignedPayload` (e.g. S3 `PutObject`): only TLS protects
        # the body, so warn on plaintext HTTP.
        if context.endpoint.scheme == "http"
          ::AWS::Log.warn do
            "Operation #{context.operation.inspect} models aws.auth#unsignedPayload but is being dispatched over plaintext HTTP to #{context.endpoint.host}. " \
            "Body integrity isn't protected — TLS would normally cover this. Confirm the endpoint is intentional " \
            "(LocalStack / test fixture) or switch to https://."
          end
        end
        "UNSIGNED-PAYLOAD"
      elsif context.traits.request_streaming? && !seekable_body?(context.request.body)
        # The model doesn't allow `UNSIGNED-PAYLOAD` here and the body can't be
        # hashed and rewound, so refuse; substituting the sentinel gets
        # signature mismatches (e.g. CloudSearchDomain `UploadDocuments`).
        raise ::AWS::UnsignedStreamingNotPermittedError.new(
          context.operation,
          context.request.body.class.name,
        )
      else
        # Seekable body: hash it and rewind.
        ::AWS::Core::SigV4Signer.compute_body_hash(context.request)
      end

    # Endpoint rule-set overrides; nil falls back to the signer's service and
    # region. `S3ExpressMiddleware` supplies session credentials and the
    # `x-amz-s3session-token` header name.
    if context.auth_scheme_override == "sigv4a"
      # `signing_region_override` holds the endpoint's region set.
      sigv4a_signer.sign(
        context.request,
        service: context.signing_name_override,
        region: ::AWS::Core::SigV4aSigner.region_set(context.config, context.signing_region_override),
        credentials: context.credentials_override,
      )
    else
      @signer.sign(
        context.request,
        service: context.signing_name_override,
        region: context.signing_region_override,
        credentials: context.credentials_override,
        session_token_header: context.session_token_header_override,
      )
    end

    response = next_call.call(context)
    # Learn the clock offset only from clock-skew error responses: sampling every
    # `Date` header would trust a proxy with a wrong clock. `RetryMiddleware`
    # retries these codes, and the next attempt signs with the new offset.
    record_clock_skew(response, context) if clock_skew_error?(response)
    response
  end

  # Clock-skew error codes, as in Ruby's `ErrorInspector::CLOCK_SKEW_ERRORS`.
  # Matched on any non-success status: they arrive as 400, 401 and 403.
  CLOCK_SKEW_ERROR_CODES = {
    "RequestTimeTooSkewed",
    "RequestExpired",
    "SignatureDoesNotMatch",
    "InvalidSignatureException",
    "AuthFailure",
    "RequestInTheFuture",
  }

  private def clock_skew_error?(response : ::HTTP::Client::Response) : Bool
    return false if response.success?
    # `x-amzn-errortype` on restJson1, otherwise a substring of the first 1 KiB
    # of the body (error envelopes name the code early).
    header_code = response.headers["x-amzn-errortype"]?
    if header_code
      # Drop a `:<shape URI>` suffix.
      bare = header_code.partition(':')[0]
      return true if CLOCK_SKEW_ERROR_CODES.includes?(bare)
    end
    body = response.body
    return false if body.nil?
    scan = body.byte_slice(0, {body.bytesize, 1024}.min)
    CLOCK_SKEW_ERROR_CODES.any? { |code| scan.includes?(code) }
  end

  # Smaller offsets are treated as latency noise. AWS tolerates 15 minutes.
  CLOCK_SKEW_THRESHOLD = 1.minute

  # Records the server-vs-local offset, or resets it to zero once the local
  # clock is back within the threshold, so a stale offset can't skew the
  # other way.
  private def record_clock_skew(response : ::HTTP::Client::Response, context : AWS::Middleware::Context) : Nil
    server_date = parse_date_header(response.headers["Date"]?)
    return if server_date.nil?
    offset = server_date - ::Time.utc
    previous = @signer.clock_skew
    if offset.abs < CLOCK_SKEW_THRESHOLD
      if previous != Time::Span.zero
        @signer.clock_skew = Time::Span.zero
        context.config.clock_skew = Time::Span.zero
        ::AWS::Log.warn do
          "SigV4 clock skew back-healed to zero on #{@signer.service}/#{@signer.region}. " \
          "Previous offset was #{previous.total_seconds.round(1)}s; current is now below the #{CLOCK_SKEW_THRESHOLD.total_seconds.to_i}s threshold."
        end
      end
      return
    end
    @signer.clock_skew = offset
    # Shared via Config so per-call signers (S3 Express, presigning) use it too.
    context.config.clock_skew = offset
    # Log on first detection and on sign changes, not on every response.
    if previous == Time::Span.zero || previous.positive? != offset.positive?
      ::AWS::Log.warn do
        "Detected SigV4 clock skew of #{offset.total_seconds.round(1)}s vs AWS. " \
        "Recording offset on signer for #{@signer.service}/#{@signer.region}; subsequent requests will sign at the corrected timestamp."
      end
    end
  end

  private def parse_date_header(raw : String?) : Time?
    return if raw.nil? || raw.empty?
    Time::Format::HTTP_DATE.parse(raw)
  rescue Time::Format::Error
    nil
  end

  # Bodies the signer can hash and rewind: nil, `IO::Memory`,
  # `RetryableFileBody`, and file descriptors for regular files or block
  # devices. Pipes, sockets and the like would fail seeking with `ESPIPE`.
  private def seekable_body?(body) : Bool
    case body
    when Nil, ::IO::Memory, ::AWS::Core::RetryableFileBody
      true
    when ::IO::FileDescriptor
      # `info` raises for a closed fd; treat it as non-seekable.
      begin
        type = body.info.type
        type.file? || type.block_device?
      rescue ::IO::Error
        false
      end
    else
      false
    end
  end
end
