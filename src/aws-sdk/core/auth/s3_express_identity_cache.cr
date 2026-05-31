require "http/client"
require "openssl/hmac"
require "xml"
require "../sigv4_signer"
require "./common"

# Cache of S3 Express session credentials per bucket and source identity.
#
# Directory-bucket requests are signed with short-lived credentials from
# `CreateSession`, which is itself signed with the caller's credentials. Both
# use the `s3express` signing scope.
#
# Keyed by bucket name, source access key ID, and an HMAC of the source secret
# and session token. Concurrent misses for one key share a single
# `CreateSession`; different keys fetch in parallel, as in Go's provider.
class AWS::Auth::S3ExpressIdentityCache
  # Refresh this long before expiration (sessions last about 5 minutes).
  SOFT_EXPIRY_WINDOW = 1.minute

  # `(bucket, access_key_id, identity_fingerprint)`. The fingerprint keeps
  # identities that share an access key ID apart without storing the secret.
  alias Key = ::Tuple(::String, ::String, ::String)

  # Credential rotation creates new keys, so the cache is bounded (LRU),
  # with Go's `s3ExpressCacheCap`.
  MAX_ENTRIES = 100

  @mutex : ::Mutex
  # Insertion-ordered; least recently used first (see `touch`).
  @entries : ::Hash(Key, ::AWS::Auth::Credentials)
  # In-flight fetches; waiters block on the channel until the fetcher closes it.
  @inflight : ::Hash(Key, ::Channel(::Nil))

  def initialize
    @mutex = ::Mutex.new
    @entries = {} of Key => ::AWS::Auth::Credentials
    @inflight = {} of Key => ::Channel(::Nil)
  end

  # Session credentials for `bucket`, from the cache or `CreateSession`.
  # `endpoint` is the bucket's data-plane endpoint; `signer` signs the
  # `CreateSession` call and its credentials determine the cache key.
  def credentials_for(
    bucket : String,
    endpoint : ::URI,
    signer : ::AWS::Core::SigV4Signer,
    config_http : ::AWS::Config::HTTP? = nil,
    clock_skew : ::Time::Span = ::Time::Span.zero,
  ) : ::AWS::Auth::Credentials
    creds = signer.credentials_provider.credentials
    key = {bucket, creds.access_key_id, identity_fingerprint(creds)}
    # The lock is never held across a fetch, so one slow bucket does not
    # block others.
    cached = @mutex.synchronize do
      c = @entries[key]?
      touch(key) if c
      c
    end
    if cached
      return cached unless needs_refresh?(cached, clock_skew: clock_skew)
    end
    followers_channel : ::Channel(::Nil)? = nil
    already_fresh : ::AWS::Auth::Credentials? = nil
    own_channel : ::Channel(::Nil)? = nil
    @mutex.synchronize do
      already = @entries[key]?
      if already && !needs_refresh?(already, clock_skew: clock_skew)
        touch(key)
        already_fresh = already
      elsif in_flight = @inflight[key]?
        followers_channel = in_flight
      else
        own_channel = ::Channel(::Nil).new(1)
        @inflight[key] = own_channel.as(::Channel(::Nil))
      end
    end
    return already_fresh.as(::AWS::Auth::Credentials) unless already_fresh.nil?

    if own = own_channel
      # Close even on failure so waiters wake up.
      begin
        fresh = fetch(bucket, endpoint, signer, config_http)
        @mutex.synchronize { insert(key, fresh) }
        fresh
      ensure
        @mutex.synchronize { @inflight.delete(key) }
        own.close
      end
    else
      # Wait for the fetcher; if it failed, fetch directly.
      followers_channel.not_nil!.receive?
      cached_after = @mutex.synchronize { @entries[key]? }
      return cached_after if cached_after && !needs_refresh?(cached_after, clock_skew: clock_skew)
      fresh = fetch(bucket, endpoint, signer, config_http)
      @mutex.synchronize { insert(key, fresh) }
      fresh
    end
  end

  # Marks `key` most recently used by re-inserting it at the end.
  private def touch(key : Key) : Nil
    value = @entries.delete(key)
    @entries[key] = value if value
  end

  # Evicts least recently used entries to stay within `MAX_ENTRIES`.
  private def insert(key : Key, value : ::AWS::Auth::Credentials) : Nil
    @entries.delete(key)
    while @entries.size >= MAX_ENTRIES
      oldest = @entries.first_key?
      break if oldest.nil?
      @entries.delete(oldest)
    end
    @entries[key] = value
  end

  # Drops every entry for `bucket`, for all identities.
  def invalidate(bucket : String) : Nil
    @mutex.synchronize { @entries.reject! { |key, _| key[0] == bucket } }
  end

  # HMAC-SHA256 of the secret key and session token under a fixed tag.
  private def identity_fingerprint(creds : ::AWS::Auth::Credentials) : String
    material = "#{creds.secret_access_key}\n#{creds.session_token}"
    ::OpenSSL::HMAC.hexdigest(:sha256, "aws-sdk-crystal:s3express-cache-key", material)
  end

  # Drops every entry. For tests: the cache is shared by all `S3::Client`s.
  def clear : Nil
    @mutex.synchronize { @entries.clear }
  end

  # `clock_skew` (server time minus local time, as measured by
  # `SigningMiddleware`) makes expiry follow the server's clock.
  def needs_refresh?(creds : ::AWS::Auth::Credentials, *, clock_skew : ::Time::Span = ::Time::Span.zero) : Bool
    expiration = creds.expiration
    return true if expiration.nil?
    expiration - SOFT_EXPIRY_WINDOW <= Time.utc + clock_skew
  end

  private def fetch(
    bucket : String,
    endpoint : ::URI,
    signer : ::AWS::Core::SigV4Signer,
    config_http : ::AWS::Config::HTTP? = nil,
  ) : ::AWS::Auth::Credentials
    # `GET <endpoint path>?session` creates a ReadWrite session. The
    # endpoint's path prefix (custom endpoints) is kept.
    uri = endpoint.dup
    uri.query = "session"
    request_path = uri.path.empty? ? "/" : uri.path
    request = ::HTTP::Request.new("GET", "#{request_path}?session")
    # Includes a non-default port (RFC 9112 §3.2), as sent on the wire.
    request.headers["Host"] = ::AWS::Core::SigV4Signer.canonical_host(uri)

    # The S3 rule set gives `s3express` as the signing name for every
    # S3 Express endpoint; `s3` fails with `SignatureDoesNotMatch`.
    signer.sign(request, service: "s3express")

    # Uses the S3 client's timeouts and TLS settings.
    response = ::AWS::Auth.with_retry_and_http_client(uri, config_http: config_http) do |client|
      client.exec(request)
    end

    unless response.success?
      raise S3ExpressCreateSessionError.new(response.status_code, response.body)
    end

    parse_response(response.body)
  end

  # Parses `<CreateSessionResult><Credentials>…</Credentials></CreateSessionResult>`.
  # Error messages never include the body, which may hold the secret key.
  private def parse_response(body : ::String) : ::AWS::Auth::Credentials
    document = begin
      ::XML.parse(body)
    rescue ex : ::XML::Error
      # Raised for an empty body; most other malformed input is recovered.
      raise S3ExpressCreateSessionError.parse_error("response body is not parseable XML (#{ex.message})")
    end
    creds_node = document.xpath_node("//*[local-name()='Credentials']")
    raise S3ExpressCreateSessionError.parse_error("missing <Credentials> element") if creds_node.nil?

    # Empty elements count as missing.
    access_key_id = creds_node.xpath_node("./*[local-name()='AccessKeyId']").try &.text.presence
    secret_access_key = creds_node.xpath_node("./*[local-name()='SecretAccessKey']").try &.text.presence
    session_token = creds_node.xpath_node("./*[local-name()='SessionToken']").try &.text.presence
    expiration_raw = creds_node.xpath_node("./*[local-name()='Expiration']").try &.text.presence

    if access_key_id.nil? || secret_access_key.nil? || session_token.nil?
      raise S3ExpressCreateSessionError.parse_error("<Credentials> block missing or empty one of AccessKeyId / SecretAccessKey / SessionToken")
    end

    expiration = expiration_raw.try do |raw|
      ::Time.parse_iso8601(raw)
    rescue ::Time::Format::Error | ::ArgumentError | ::Time::Location::InvalidTimezoneOffsetError
      # The three ways `parse_iso8601` fails. Neither the input nor the
      # message is included: libxml's recovery can fold a sibling
      # `<SecretAccessKey>` into this element's text.
      raise S3ExpressCreateSessionError.parse_error("<Expiration> is not a parseable ISO-8601 timestamp")
    end
    ::AWS::Auth::Credentials.new(
      access_key_id: access_key_id,
      secret_access_key: secret_access_key,
      session_token: session_token,
      expiration: expiration,
    )
  end
end

# `CreateSession` failed. `.new` (error status) includes the truncated error
# body; `.parse_error` (malformed success response) must not include the body,
# which may hold credentials.
class AWS::Auth::S3ExpressCreateSessionError < ::AWS::Error
  getter status_code : Int32

  def initialize(@status_code : Int32, body : ::String)
    super(
      "S3 Express CreateSession failed (HTTP #{@status_code}). " \
      "Response (truncated): #{::AWS::Auth.truncate(body, 256).inspect}"
    )
  end

  def self.parse_error(reason : ::String) : self
    err = new("S3 Express CreateSession returned an unparseable success envelope: #{reason}")
    err
  end

  private def initialize(message : ::String)
    @status_code = 0
    super(message)
  end
end
