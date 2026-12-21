require "digest/sha256"
require "openssl/hmac"
require "uri"
require "http/request"
require "./retryable_file_body"
# `auth/common` subclasses `AWS::ServiceError`; this file is also loaded
# directly by the middleware, so errors are required explicitly.
require "./errors"
require "./auth/common"

module AWS::Core
  # AWS Signature Version 4 signer.
  #
  # https://docs.aws.amazon.com/general/latest/gr/sigv4_signing.html
  #
  # Used by `AWS::SigningMiddleware` and by the auth providers' direct STS
  # calls. Holds a `CredentialProvider` and reads credentials on each
  # `sign`, so a long-lived signer picks up rotated credentials.
  #
  # Steps: `canonical_request`, then `string_to_sign`, then `signature`;
  # `sign` runs all three and sets the headers.
  #
  # The signer writes `X-Amz-Date`, `Authorization`, `X-Amz-Content-Sha256`
  # (unless already set), and the session-token header when the
  # credentials carry one. Before re-signing a retry, delete
  # `SIGV4_HEADERS` so a stale date or token doesn't survive.
  class SigV4Signer
    ALGORITHM = "AWS4-HMAC-SHA256"
    # Hex SHA-256 of the empty string.
    EMPTY_PAYLOAD_HASH = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"

    # Headers a signer may write, deleted before re-signing a retry.
    SIGV4_HEADERS = {
      "X-Amz-Date",
      "X-Amz-Content-Sha256",
      "X-Amz-Security-Token",
      # S3 Express's session-token header, for a retry that switches between
      # SigV4 and Express signing.
      "x-amz-s3session-token",
      # SigV4a's region set, for a retry re-signed with SigV4.
      "X-Amz-Region-Set",
      "Authorization",
    }

    getter service : String
    getter region : String
    getter credentials_provider : Auth::CredentialProvider

    # The algorithm named in the string to sign and the
    # `Authorization` header; `SigV4aSigner` overrides it.
    protected def algorithm : String
      ALGORITHM
    end

    # Query parameters a presigned URL carries beyond the SigV4 ones;
    # `SigV4aSigner` adds its region set.
    protected def presign_extra_params(region : String) : Array({String, String})
      [] of {String, String}
    end

    # Leaves out the signing-key cache, which holds the secret key.
    def inspect(io : ::IO) : Nil
      io << "#<" << self.class.name << " service=" << @service.inspect << " region=" << @region.inspect << '>'
    end

    # Clock skew (server minus local time), set by `SigningMiddleware` on
    # `RequestTimeTooSkewed` / `RequestExpired` and applied to the default
    # `at:` of `sign` and `presigned_url`. Atomic; last writer wins.
    @clock_skew_ns = Atomic(Int64).new(0_i64)

    def clock_skew : Time::Span
      Time::Span.new(nanoseconds: @clock_skew_ns.get)
    end

    def clock_skew=(offset : Time::Span) : Time::Span
      @clock_skew_ns.set(offset.total_nanoseconds.to_i64)
      offset
    end

    def initialize(
      @service : String,
      @region : String,
      @credentials_provider : Auth::CredentialProvider,
    )
    end

    # SigV4's payload-hash sentinel for a body that isn't signed (presigned
    # URLs, unsigned streaming uploads).
    UNSIGNED_PAYLOAD = "UNSIGNED-PAYLOAD"

    # Signs `request` in place, setting the headers listed on the class.
    # Usable as a `before_request` hook:
    #
    # ```
    # client.before_request { |req| signer.sign(req) }
    # ```
    #
    # `at` defaults to `Time.utc + clock_skew`; an explicit `at` skips the
    # skew adjustment. `service`, `region`, and `credentials` override the
    # signer's own for this call (endpoint auth-scheme overrides, S3 Express
    # session credentials). `session_token_header` renames the token header
    # (S3 Express uses `x-amz-s3session-token`).
    #
    # When `X-Amz-Content-Sha256` is unset, the body is hashed without being
    # consumed: `IO::Memory` from its current position, file bodies by
    # hash-and-rewind. Pre-set the header to skip hashing, e.g. to
    # `UNSIGNED-PAYLOAD` or a precomputed hex digest:
    #
    # ```
    # request.headers["X-Amz-Content-Sha256"] = "UNSIGNED-PAYLOAD"
    # signer.sign(request)
    # ```
    def sign(
      request : ::HTTP::Request,
      at : ::Time = ::Time.utc + clock_skew,
      *,
      service : String? = nil,
      region : String? = nil,
      credentials : Auth::Credentials? = nil,
      session_token_header : String? = nil,
    ) : Nil
      effective_service = service || @service
      effective_region = region || @region
      credentials = credentials || @credentials_provider.credentials

      request.headers["X-Amz-Date"] = format_amz_date(at)
      token_header_name = session_token_header || "X-Amz-Security-Token"
      if token = credentials.session_token
        request.headers[token_header_name] = token
      end

      # Headers are collected and sorted once, for both the canonical request
      # and `SignedHeaders`.
      request.headers["X-Amz-Content-Sha256"] ||= SigV4Signer.compute_body_hash(request)
      grouped = collect_headers(request)
      sorted_keys = grouped.keys.sort!
      signed_headers = sorted_keys.join(';')
      cr = build_canonical_request(request, grouped, sorted_keys, signed_headers, service: effective_service)
      sts = string_to_sign(cr, at, service: effective_service, region: effective_region)
      sig = signature(sts, at, credentials, service: effective_service, region: effective_region)

      scope = credential_scope(at, service: effective_service, region: effective_region)
      request.headers["Authorization"] =
        "#{algorithm} Credential=#{credentials.access_key_id}/#{scope}, SignedHeaders=#{signed_headers}, Signature=#{sig}"
    end

    # Step 1: the canonical request:
    #   <METHOD>\n
    #   <CanonicalURI>\n
    #   <CanonicalQueryString>\n
    #   <CanonicalHeaders + trailing \n>\n
    #   <SignedHeaders>\n
    #   <HashedPayload>
    #
    # Sets `X-Amz-Content-Sha256` first unless already set (S3 requires the
    # header), so it is signed and matches the hashed payload.
    def canonical_request(request : ::HTTP::Request) : String
      request.headers["X-Amz-Content-Sha256"] ||= SigV4Signer.compute_body_hash(request)
      grouped = collect_headers(request)
      sorted_keys = grouped.keys.sort!
      build_canonical_request(request, grouped, sorted_keys, sorted_keys.join(';'))
    end

    # Takes headers already collected and sorted by the caller.
    private def build_canonical_request(request : ::HTTP::Request, grouped : Hash(String, Array(String)), sorted_keys : Array(String), signed_headers : String, *, service : String = @service) : String
      headers_section = String.build { |io| render_canonical_headers(grouped, sorted_keys, io) }
      assemble_canonical_request(
        method: request.method,
        canonical_path: canonical_uri(request, service: service),
        canonical_query: canonical_query_string(request),
        headers_section: headers_section,
        signed_headers: signed_headers,
        payload_hash: payload_hash(request),
      )
    end

    # Shared by the header-signing and presigned paths. `headers_section`
    # ends with its own newline; the blank line after it is added here.
    private def assemble_canonical_request(
      method : String,
      canonical_path : String,
      canonical_query : String,
      headers_section : String,
      signed_headers : String,
      payload_hash : String,
    ) : String
      String.build do |io|
        io << method << '\n'
        io << canonical_path << '\n'
        io << canonical_query << '\n'
        io << headers_section
        io << '\n'
        io << signed_headers << '\n'
        io << payload_hash
      end
    end

    # Step 2: the string to sign, ending with the canonical request's hash.
    def string_to_sign(canonical_request : String, at : ::Time, *, service : String = @service, region : String = @region) : String
      String.build do |io|
        io << algorithm << '\n'
        io << format_amz_date(at) << '\n'
        io << credential_scope(at, service: service, region: region) << '\n'
        io << sha256_hex(canonical_request)
      end
    end

    # SigV4's cap on `X-Amz-Expires`: 7 days.
    MAX_PRESIGNED_URL_EXPIRY_SECONDS = 604_800

    # The presign envelope's query keys, dropped from an incoming URL's query
    # when re-presigning so they aren't duplicated. Other `x-amz-*` query
    # keys are caller intent and are signed.
    PRESIGN_ENVELOPE_KEYS = {
      "x-amz-algorithm",
      "x-amz-credential",
      "x-amz-date",
      "x-amz-expires",
      "x-amz-signedheaders",
      "x-amz-signature",
      "x-amz-security-token",
      # SigV4a's region set.
      "x-amz-region-set",
      # S3 Express's session token.
      "x-amz-s3session-token",
    }

    # A SigV4 query-string-signed URL that a third party can use without
    # further auth (S3 GET/PUT links, RDS IAM tokens).
    #
    # https://docs.aws.amazon.com/AmazonS3/latest/API/sigv4-query-string-auth.html
    #
    # Unlike `sign`:
    # - The SigV4 parameters go in the query string, not `Authorization`.
    # - `payload_hash` defaults to `EMPTY_PAYLOAD_HASH`, as Go's and Ruby's
    #   generic presigners; S3 passes `UNSIGNED_PAYLOAD`. Using the S3
    #   sentinel elsewhere fails with `SignatureDoesNotMatch`.
    # - `expires_in` must be 1 second to 7 days, and is clamped to the
    #   credentials' expiration.
    #
    # `host` is always signed; `headers` adds more signed headers.
    def presigned_url(
      method : String,
      uri : ::URI,
      expires_in : ::Time::Span,
      at : ::Time = ::Time.utc + clock_skew,
      *,
      credentials : Auth::Credentials? = nil,
      service : String? = nil,
      region : String? = nil,
      headers : ::HTTP::Headers? = nil,
      session_token_header : String = "x-amz-security-token",
      payload_hash : String = EMPTY_PAYLOAD_HASH,
    ) : ::URI
      if expires_in.total_seconds > MAX_PRESIGNED_URL_EXPIRY_SECONDS
        raise ::AWS::Error.new("presigned URL expires_in #{expires_in} exceeds the AWS-side cap of 7 days (#{MAX_PRESIGNED_URL_EXPIRY_SECONDS} seconds)")
      end
      # `X-Amz-Expires` is integer seconds; a sub-second span would be 0.
      if expires_in < 1.second
        raise ::AWS::Error.new("presigned URL expires_in #{expires_in} must be at least 1 second (X-Amz-Expires ships as integer seconds; a sub-second span truncates to 0 and the URL is dead-on-arrival)")
      end

      effective_service = service || @service
      effective_region = region || @region
      credentials = credentials || @credentials_provider.credentials
      # A URL can't outlive its credentials, so the window is clamped to their
      # expiration (as Ruby's and Rust's SDKs do); already-expired credentials
      # raise rather than yield a dead URL.
      if cred_expires_at = credentials.expiration
        cred_window = cred_expires_at - at
        if cred_window < 1.second
          raise ::AWS::Error.new("cannot presign a URL: credentials expire at #{cred_expires_at} (within 1s of signing time #{at}). Refresh the credentials before signing or use longer-lived ones.")
        end
        expires_in = cred_window if cred_window < expires_in
      end
      amz_date = format_amz_date(at)
      scope = credential_scope(at, service: effective_service, region: effective_region)
      method = method.upcase
      host_value = SigV4Signer.canonical_host(uri)

      # `X-Amz-Signature` is appended after signing.
      sigv4_params = [] of {String, String}
      sigv4_params << {"X-Amz-Algorithm", algorithm}
      sigv4_params << {"X-Amz-Credential", "#{credentials.access_key_id}/#{scope}"}
      sigv4_params << {"X-Amz-Date", amz_date}
      sigv4_params << {"X-Amz-Expires", expires_in.total_seconds.to_i.to_s}
      sigv4_params.concat(presign_extra_params(effective_region))
      # Named after `session_token_header` (S3 Express: `X-Amz-S3session-Token`).
      if token = credentials.session_token
        sigv4_params << {SigV4Signer.session_token_query_param(session_token_header), token}
      end
      # Every signed header must appear in both `X-Amz-SignedHeaders` and the
      # canonical headers.
      grouped_headers = {"host" => [host_value]} of String => Array(String)
      if extra = headers
        extra.each do |name, values|
          key = name.downcase
          next if UNSIGNED_HEADERS.includes?(key)
          # `host` comes from the URI.
          next if key == "host"
          # Leftover envelope headers from an earlier signing.
          next if key.starts_with?("x-amz-") && (key == "x-amz-date" || key == "x-amz-security-token" || key == "x-amz-s3session-token" || key == "x-amz-content-sha256")
          grouped_headers[key] ||= [] of String
          grouped_headers[key].concat(values)
        end
      end
      sorted_header_keys = grouped_headers.keys.sort!
      signed_headers_value = sorted_header_keys.join(';')
      sigv4_params << {"X-Amz-SignedHeaders", signed_headers_value}

      # A nil value is a bare key (`?analytics`), which S3 routes on literally
      # and the URL keeps; the canonical query signs it as `analytics=`.
      all_params = [] of {String, String?}
      if existing_query = uri.query
        # Decoded with `URI.decode`, where `+` is literal (as the JS SDK), to
        # match `canonical_query_string`. Envelope keys from an earlier
        # presign are dropped, case-insensitively.
        existing_query.split('&').each do |pair|
          next if pair.empty?
          eq = pair.index('=')
          key = ::URI.decode(eq.nil? ? pair : pair[0...eq])
          next if PRESIGN_ENVELOPE_KEYS.includes?(key.downcase)
          if eq.nil?
            all_params << {key, nil}
          else
            all_params << {key, ::URI.decode(pair[(eq + 1)..])}
          end
        end
      end
      sigv4_params.each { |k, v| all_params << {k, v.as(String?)} }

      canonical_query = encode_and_sort_query_canonical(all_params)
      url_query = encode_and_sort_query_url(all_params)

      canonical_headers_section = String.build do |io|
        render_canonical_headers(grouped_headers, sorted_header_keys, io)
      end
      canonical = assemble_canonical_request(
        method: method,
        # The effective service, so per-call S3-family overrides sign the path
        # single-encoded.
        canonical_path: canonical_path(uri.path, service: effective_service),
        canonical_query: canonical_query,
        headers_section: canonical_headers_section,
        signed_headers: signed_headers_value,
        payload_hash: payload_hash,
      )

      sts = string_to_sign(canonical, at, service: effective_service, region: effective_region)
      sig = signature(sts, at, credentials, service: effective_service, region: effective_region)

      result = uri.dup
      result.query = "#{url_query}&X-Amz-Signature=#{sig}"
      result
    end

    # Encodes then sorts; a bare key is signed as `key=`.
    private def encode_and_sort_query_canonical(pairs : Array({String, String?})) : String
      encoded = pairs.map { |k, v| {encode_strict(k), encode_strict(v || "")} }
      encoded.sort_by! { |k, v| {k, v} }
      encoded.map { |k, v| "#{k}=#{v}" }.join('&')
    end

    # Encodes then sorts, keeping bare keys bare (`?analytics`): S3 routes on
    # the literal key, and Smithy allows query keys without values.
    private def encode_and_sort_query_url(pairs : Array({String, String?})) : String
      encoded = pairs.map { |k, v| {encode_strict(k), v.nil? ? nil : encode_strict(v)} }
      encoded.sort_by! { |k, v| {k, v || ""} }
      encoded.map { |k, v| v.nil? ? k : "#{k}=#{v}" }.join('&')
    end

    # Step 3: the lowercase hex HMAC of the string to sign under the signing
    # key derived from `credentials`.
    def signature(string_to_sign : String, at : ::Time, credentials : Auth::Credentials, *, service : String = @service, region : String = @region) : String
      hex(::OpenSSL::HMAC.digest(:sha256, signing_key(at, credentials, service: service, region: region), string_to_sign))
    end

    # ─── Canonical request components ────────────────────────────

    # Canonical URI path; empty becomes `/`.
    #
    # Per SigV4, S3-family services sign the wire path (already encoded once)
    # as-is, as Go's SDK does with `DisableURIPathEscaping`; re-encoding would
    # turn `%20` into `%2520`. Other services get RFC 3986 dot-segment
    # normalization and a second encoding.
    def canonical_path(path : String, *, service : String = @service) : String
      return "/" if path.empty?
      return path if single_encode_path?(service)
      # Caller-supplied `..` or `//` would otherwise sign a different path
      # than the one sent.
      ::URI.encode_path(SigV4Signer.rfc3986_normalize_path(path))
    end

    # RFC 3986 §5.2.4 remove-dot-segments, also collapsing repeated slashes.
    # Returns an absolute path. Also used by the endpoint rules' `parseURL`
    # for `normalizedPath`.
    def self.rfc3986_normalize_path(path : String) : String
      return path unless path.includes?("./") || path.includes?("//") || path.ends_with?(".")
      out = [] of String
      path.split('/').each_with_index do |segment, i|
        case segment
        when "."
          # Discard.
        when ".."
          # `..` never pops the root marker: `/../../x` is `/x`.
          out.pop unless out.empty? || (out.size == 1 && out.first.empty?)
        when ""
          # Kept only as the leading `/`.
          out << "" if i == 0
        else
          out << segment
        end
      end
      # A trailing slash follows a final `.` / `..` segment or `/`, but not a
      # filename like `/a..`.
      trailing = path.ends_with?('/') ||
                 path.ends_with?("/.") || path == "." ||
                 path.ends_with?("/..") || path == ".."
      result = out.join('/')
      result = "/" if result.empty?
      result += "/" if trailing && !result.ends_with?("/")
      result
    end

    # Signing names whose paths are signed single-encoded. Exact names, not
    # an `s3` prefix: `s3tables` uses the generic double encoding.
    S3_SINGLE_ENCODE_NAMES = {"s3", "s3express", "s3-outposts", "s3-object-lambda"}

    private def single_encode_path?(service : String = @service) : Bool
      S3_SINGLE_ENCODE_NAMES.includes?(service)
    end

    private def canonical_uri(request : ::HTTP::Request, *, service : String = @service) : String
      canonical_path(request.path, service: service)
    end

    # Query pairs, strictly percent-encoded and sorted by name then value.
    # Empty values keep the `=`.
    private def canonical_query_string(request : ::HTTP::Request) : String
      query = request.query
      return "" if query.nil? || query.empty?

      # Decoded with `URI.decode`, not form decoding: SigV4 treats `+` as a
      # literal. Empty pairs (`?a=1&`) are dropped so they don't sign as `=`.
      pairs = query.split('&').compact_map do |pair|
        next if pair.empty?
        key, sep, value = pair.partition('=')
        decoded_key = ::URI.decode(key)
        decoded_value = sep.empty? ? "" : ::URI.decode(value)
        {decoded_key, decoded_value}
      end

      encode_and_sort_query(pairs)
    end

    # Encodes every key and value once, then sorts by the encoded form.
    private def encode_and_sort_query(pairs : Array({String, String})) : String
      encoded = pairs.map { |k, v| {encode_strict(k), encode_strict(v)} }
      encoded.sort_by! { |k, v| {k, v} }
      encoded.map { |k, v| "#{k}=#{v}" }.join('&')
    end

    # The query-parameter form of a session-token header name, capitalizing
    # each dash-separated segment: `x-amz-s3session-token` becomes
    # `X-Amz-S3session-Token`, the form AWS publishes.
    def self.session_token_query_param(header_name : String) : String
      header_name.split('-').map(&.capitalize).join('-')
    end

    # The host, lowercased, with the port when it isn't the scheme's default
    # (RFC 9112 §3.2). Used for the presigned `host` line and the `Host`
    # header `SigningMiddleware` sets, so both paths agree.
    def self.canonical_host(uri : ::URI) : String
      # Hosts are case-insensitive and `HTTP::Client` sends them lowercased.
      host = (uri.host || "").downcase
      port = uri.port
      return host if port.nil?
      default = ::URI.default_port(uri.scheme || "https")
      port == default ? host : "#{host}:#{port}"
    end

    # `name:value\n` lines in `sorted_keys` order; repeated headers join
    # their values with `,` in send order.
    private def render_canonical_headers(grouped : Hash(String, Array(String)), sorted_keys : Array(String), io : IO) : Nil
      sorted_keys.each do |name|
        io << name << ':' << grouped[name].map { |v| normalize_value(v) }.join(',') << '\n'
      end
    end

    # Headers left out of the signature because proxies commonly rewrite
    # them.
    UNSIGNED_HEADERS = {
      "authorization",
      "user-agent",
      "x-amzn-trace-id",
      "expect",
      "transfer-encoding",
      # Hop-by-hop (RFC 9110 §7.6.1). `PooledClient` may set `Connection: close`
      # after signing, so a re-signed retry would otherwise sign it.
      "connection",
    }

    # Headers keyed by lowercased name, values in send order, excluding
    # `UNSIGNED_HEADERS`.
    private def collect_headers(request : ::HTTP::Request) : Hash(String, Array(String))
      grouped = {} of String => Array(String)
      request.headers.each do |name, values|
        key = name.downcase
        next if UNSIGNED_HEADERS.includes?(key)
        grouped[key] ||= [] of String
        grouped[key].concat(values)
      end
      grouped
    end

    # Trims and collapses internal whitespace runs. Quoted strings aren't
    # special-cased.
    private def normalize_value(value : String) : String
      value.strip.gsub(/\s+/, " ")
    end

    # The `X-Amz-Content-Sha256` header, which every caller sets first.
    # Raises rather than falling back, which would sign a wrong body hash.
    private def payload_hash(request : ::HTTP::Request) : String
      request.headers["X-Amz-Content-Sha256"]? || raise(::AWS::Error.new(
        "internal: X-Amz-Content-Sha256 unset at payload_hash; sign()/canonical_request() invariant broken"
      ))
    end

    # Hex SHA-256 of the request body, without consuming it. Public so
    # `SigningMiddleware` and callers can pre-fill `X-Amz-Content-Sha256`.
    #
    # - `nil` or empty: `EMPTY_PAYLOAD_HASH`.
    # - `IO::Memory`: hashes from the current position without moving it.
    # - `IO::FileDescriptor` / `RetryableFileBody`: hashes from the current
    #   position, then seeks back, so streaming operations without
    #   `unsignedPayload` can sign the real payload.
    # - Anything else raises: draining and replacing the body would break the
    #   retry middleware's position restore. Buffer it into `IO::Memory`.
    def self.compute_body_hash(request : ::HTTP::Request) : String
      body_io = request.body
      return EMPTY_PAYLOAD_HASH if body_io.nil?
      if body_io.is_a?(::IO::Memory)
        # `to_slice` is the whole buffer; hash only what will be sent. `pos`
        # isn't advanced, so the retry middleware's restore stays valid.
        bytes = body_io.to_slice[body_io.pos..]
        return EMPTY_PAYLOAD_HASH if bytes.empty?
        return ::Digest::SHA256.hexdigest(bytes)
      end
      if body_io.is_a?(::IO::FileDescriptor) || body_io.is_a?(::AWS::Core::RetryableFileBody)
        starting_pos = body_io.pos rescue nil
        if starting_pos
          digest = ::Digest::SHA256.new
          buffer = Bytes.new(64 * 1024)
          loop do
            n = body_io.read(buffer)
            break if n == 0
            digest.update(buffer[0, n])
          end
          body_io.pos = starting_pos
          return digest.hexfinal
        end
      end
      ::AWS.raise_unsupported_body_io("SigV4Signer.compute_body_hash", body_io)
    end

    # ─── Signing key derivation ──────────────────────────────────

    # `kSigning`:
    #   kDate    = HMAC(SHA256, "AWS4" + secret, date)
    #   kRegion  = HMAC(SHA256, kDate, region)
    #   kService = HMAC(SHA256, kRegion, service)
    #   kSigning = HMAC(SHA256, kService, "aws4_request")
    #
    # A one-entry cache keyed by date, access key, secret, service and
    # region, so steady-state signing skips the four HMACs. The secret is in
    # the key because a custom provider may rotate it under the same access
    # key. Mutex-guarded so concurrent fibers can't read a torn tuple.
    @signing_key_cache : Tuple(String, String, String, String, String, Bytes)?
    @signing_key_mutex = ::Mutex.new

    private def signing_key(at : ::Time, credentials : Auth::Credentials, *, service : String = @service, region : String = @region) : Bytes
      date = format_date(at)
      @signing_key_mutex.synchronize do
        if (cached = @signing_key_cache) &&
           cached[0] == date &&
           cached[1] == credentials.access_key_id &&
           cached[2] == credentials.secret_access_key &&
           cached[3] == service &&
           cached[4] == region
          return cached[5]
        end
        k_date = ::OpenSSL::HMAC.digest(:sha256, "AWS4#{credentials.secret_access_key}", date)
        k_region = ::OpenSSL::HMAC.digest(:sha256, k_date, region)
        k_service = ::OpenSSL::HMAC.digest(:sha256, k_region, service)
        k_signing = ::OpenSSL::HMAC.digest(:sha256, k_service, "aws4_request")
        @signing_key_cache = {date, credentials.access_key_id, credentials.secret_access_key, service, region, k_signing}
        k_signing
      end
    end

    private def credential_scope(at : ::Time, *, service : String = @service, region : String = @region) : String
      "#{format_date(at)}/#{region}/#{service}/aws4_request"
    end

    # ─── Formatting helpers ──────────────────────────────────────

    private def format_amz_date(at : ::Time) : String
      at.to_utc.to_s("%Y%m%dT%H%M%SZ")
    end

    private def format_date(at : ::Time) : String
      at.to_utc.to_s("%Y%m%d")
    end

    # Uppercase, as SigV4 requires for `%HH` escapes.
    HEX = "0123456789ABCDEF".bytes

    # Strict RFC 3986 percent-encoding for query keys and values: everything
    # outside `A-Z a-z 0-9 - _ . ~` is escaped. A table lookup is about twice
    # as fast as `printf("%%%02X")` here.
    private def encode_strict(input : String) : String
      String.build(input.bytesize) do |io|
        input.each_byte do |b|
          if unreserved?(b)
            io.write_byte(b)
          else
            io.write_byte('%'.ord.to_u8)
            io.write_byte(HEX[b >> 4])
            io.write_byte(HEX[b & 0x0F])
          end
        end
      end
    end

    private def unreserved?(byte : UInt8) : Bool
      # A-Z, a-z, 0-9, '-', '_', '.', '~'.
      byte.unsafe_chr.ascii_alphanumeric? || byte.in?(0x2D_u8, 0x5F_u8, 0x2E_u8, 0x7E_u8)
    end

    private def sha256_hex(input : String) : String
      hex(::Digest::SHA256.digest(input))
    end

    private def hex(bytes : Bytes) : String
      bytes.hexstring
    end
  end
end
