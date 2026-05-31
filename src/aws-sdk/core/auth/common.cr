require "../codecs/error_code_extractor"
require "../cancellation_context"
require "../patched_http_client"
require "../tls"

module AWS::Auth
  # Endpoint URL override for STS credential calls: `AWS_ENDPOINT_URL_STS`,
  # `AWS_ENDPOINT_URL`, the profile's STS-specific URL, then its `endpoint_url`;
  # nil leaves it to the STS rule set. `ignore_configured_endpoint_urls`
  # (env first, then profile) disables all of them, as on the data plane.
  def self.resolve_sts_endpoint_override(data : Hash(String, String)?) : String?
    ignore_env = ENV["AWS_IGNORE_CONFIGURED_ENDPOINT_URLS"]?.presence.try(&.strip.downcase)
    ignore = case ignore_env
             when "true"  then true
             when "false" then false
             else              data.try(&.["ignore_configured_endpoint_urls"]?.presence.try(&.strip.downcase)) == "true"
             end
    return if ignore

    if service_env = ENV["AWS_ENDPOINT_URL_STS"]?.presence
      return service_env
    end
    if generic_env = ENV["AWS_ENDPOINT_URL"]?.presence
      return generic_env
    end
    # Same precedence as `Config.profile_service_endpoint_urls`: a nested
    # `sts.endpoint_url` in the profile, then the `services` section it names.
    if (profile_data = data) && (sts_url = profile_data["sts.endpoint_url"]?.presence)
      return sts_url.strip.presence
    end
    if (profile_data = data) && (services_name = profile_data["services"]?.presence)
      if section = SharedConfig.load_config_section("services #{services_name}")
        if sts_url = section["sts.endpoint_url"]?.presence
          return sts_url.strip.presence
        end
      end
    end
    data.try &.["endpoint_url"]?.presence
  end

  # Both AssumeRole and web identity use the active profile's STS settings.
  # A source_profile can supply a region only if the environment and the
  # target profile omit it. The selected profile's CA bundle follows all hops.
  def self.sts_provider_options(
    data : Hash(String, String)?,
    role_arn : String,
    ca_bundle : String?,
    source_region : String? = nil,
  )
    region = ENV["AWS_REGION"]?.presence || ENV["AWS_DEFAULT_REGION"]?.presence ||
             data.try(&.["region"]?.presence) || source_region.presence ||
             partition_default_region(role_arn) || "us-east-1"
    {
      region:                                  region,
      role_arn:                                role_arn,
      use_fips:                                resolve_endpoint_flag?("AWS_USE_FIPS_ENDPOINT", data, "use_fips_endpoint"),
      use_dualstack:                           resolve_endpoint_flag?("AWS_USE_DUALSTACK_ENDPOINT", data, "use_dualstack_endpoint"),
      sts_regional_endpoints:                  resolve_sts_regional_endpoints(data),
      sts_endpoint_url:                        resolve_sts_endpoint_override(data),
      profile_ignore_configured_endpoint_urls: profile_ignore_configured_endpoint_urls(data),
      ca_bundle:                               ca_bundle,
    }
  end

  # A fresh `Config` for the STS client of an assume-role or web-identity
  # provider. It shares no retry, rate-limit, or connection state with the
  # data-plane client, and uses the short auth timeouts so a blackholed STS
  # host cannot hold the refresh mutex for a minute.
  #
  # nil `use_fips` / `use_dualstack` fall back to `AWS_USE_FIPS_ENDPOINT` /
  # `AWS_USE_DUALSTACK_ENDPOINT`. Both are forced off when an endpoint
  # override applies: the STS rule set rejects FIPS with a custom endpoint.
  def self.build_sts_refresh_config(
    *,
    credentials_provider : CredentialProvider,
    region : String,
    sts_regional_endpoints : ::AWS::Config::RegionalEndpointMode = ::AWS::Config::RegionalEndpointMode::Regional,
    use_fips : Bool? = nil,
    use_dualstack : Bool? = nil,
    endpoint_url : String? = nil,
    profile_ignore_configured_endpoint_urls : Bool = false,
    ca_bundle : String? = nil,
  ) : ::AWS::Config
    resolved_fips = use_fips.nil? ? (ENV["AWS_USE_FIPS_ENDPOINT"]?.presence.try(&.strip.downcase) == "true") : use_fips
    resolved_dualstack = use_dualstack.nil? ? (ENV["AWS_USE_DUALSTACK_ENDPOINT"]?.presence.try(&.strip.downcase) == "true") : use_dualstack
    # The STS client's resolver also applies env overrides, so check for one
    # here, honoring the same ignore flag that resolver will see.
    sniff_data = profile_ignore_configured_endpoint_urls ? {"ignore_configured_endpoint_urls" => "true"} of String => String : nil
    env_sourced_override = endpoint_url.nil? ? resolve_sts_endpoint_override(sniff_data) : nil
    override_set = !(endpoint_url.nil? || endpoint_url.empty?) ||
                   !(env_sourced_override.nil? || env_sourced_override.empty?)
    if override_set && (resolved_fips || resolved_dualstack)
      ::AWS::Log.debug do
        "STS refresh: endpoint_url override active; suppressing use_fips=#{resolved_fips} / use_dualstack=#{resolved_dualstack} for the nested STS Config (rule set forbids the combination)"
      end
      resolved_fips = false
      resolved_dualstack = false
    end
    ::AWS::Config.new(
      region: region,
      credentials_provider: credentials_provider,
      endpoint_url: endpoint_url,
      use_fips: resolved_fips,
      use_dualstack: resolved_dualstack,
      sts_regional_endpoints: sts_regional_endpoints,
      profile_ignore_configured_endpoint_urls: profile_ignore_configured_endpoint_urls,
      http: ::AWS::Config::HTTP.new(
        connect_timeout: DEFAULT_AUTH_CONNECT_TIMEOUT,
        read_timeout: DEFAULT_AUTH_READ_TIMEOUT,
        ca_bundle: ca_bundle,
      ),
    )
  end

  CANCELLABLE_SLEEP_SLICE = 100.milliseconds

  # Sleeps in `CANCELLABLE_SLEEP_SLICE` steps, raising `RequestCancelledError`
  # within one step of the surrounding operation being cancelled.

  def self.cancellable_sleep(duration : Time::Span) : Nil
    ::AWS::CancellationContext.guard!
    remaining = duration
    while remaining > Time::Span.zero
      slice = remaining < CANCELLABLE_SLEEP_SLICE ? remaining : CANCELLABLE_SLEEP_SLICE
      sleep slice
      ::AWS::CancellationContext.guard!
      remaining -= slice
    end
  end

  # A default region in the role ARN's partition, so a cn/gov/iso role is not
  # assumed against the commercial partition. nil for unknown or malformed ARNs.
  def self.partition_default_region(role_arn : String?) : String?
    return if role_arn.nil? || role_arn.empty?
    parts = role_arn.split(':', 3)
    return if parts.size < 2
    case parts[1].downcase
    when "aws"        then "us-east-1"
    when "aws-cn"     then "cn-north-1"
    when "aws-us-gov" then "us-gov-west-1"
    when "aws-iso"    then "us-iso-east-1"
    when "aws-iso-b"  then "us-isob-east-1"
    when "aws-iso-e"  then "eu-isoe-west-1"
    when "aws-iso-f"  then "us-isof-south-1"
    when "aws-eusc"   then "eusc-de-east-1"
    end
  end

  # "true" / "false" from the env var, else from the profile, else nil.
  # Here rather than on `Config` because providers are built before `Config`.
  def self.resolve_endpoint_flag?(env_var : String, profile_data : Hash(String, String)?, profile_key : String) : Bool?
    raw = ENV[env_var]?.presence.try(&.strip.downcase)
    case raw
    when "true"  then return true
    when "false" then return false
    end
    return if profile_data.nil?
    raw = profile_data[profile_key]?.try(&.strip.downcase)
    case raw
    when "true"  then true
    when "false" then false
    end
  end

  # `AWS_STS_REGIONAL_ENDPOINTS`, then the profile's `sts_regional_endpoints`,
  # else regional. Unrecognized values are skipped.
  def self.resolve_sts_regional_endpoints(profile_data : Hash(String, String)?) : ::AWS::Config::RegionalEndpointMode
    ::AWS::Config::RegionalEndpointMode.parse?(ENV["AWS_STS_REGIONAL_ENDPOINTS"]?.presence) ||
      ::AWS::Config::RegionalEndpointMode.parse?(profile_data.try(&.["sts_regional_endpoints"]?.presence)) ||
      ::AWS::Config::RegionalEndpointMode::Regional
  end

  # The profile's `ignore_configured_endpoint_urls` flag.
  def self.profile_ignore_configured_endpoint_urls(profile_data : Hash(String, String)?) : Bool
    return false if profile_data.nil?
    profile_data["ignore_configured_endpoint_urls"]?.try(&.strip.downcase) == "true"
  end

  # `AWS_CA_BUNDLE`, then the profile's `ca_bundle`, as Go, Ruby and botocore
  # read them. The path is used as written, without `~` expansion.
  def self.resolve_ca_bundle(profile_data : Hash(String, String)?) : String?
    ENV["AWS_CA_BUNDLE"]?.presence || profile_data.try(&.["ca_bundle"]?.presence)
  end

  # Clips a server error body for use in an exception message.
  def self.truncate(s : String, limit : Int32) : String
    s.size <= limit ? s : "#{s[0, limit]}…"
  end

  # Raised when `SharedCredentials.for_profile(profile)` can't locate the named
  # profile in either `~/.aws/credentials` or `~/.aws/config`.
  class ProfileNotFoundError < ::AWS::Error
    getter profile : String

    def initialize(@profile : String)
      super("AWS profile #{@profile.inspect} was not found in ~/.aws/credentials or ~/.aws/config")
    end
  end

  # Raised at signing time (from `UnresolvedCredentials#credentials`) when
  # no provider in the default chain produced credentials.
  class CredentialsNotFoundError < ::AWS::Error
    DEFAULT_MESSAGE = "No AWS credentials could be resolved from the environment, ~/.aws/{credentials,config}, web-identity token files, SSO cache, ECS container metadata, or EC2 instance metadata"

    def initialize(message : String = DEFAULT_MESSAGE, cause : ::Exception? = nil)
      super(message, cause)
    end
  end

  # A provider's `refresh` returned without assigning credentials: a bug in
  # that provider. Not retried, since the next `refresh` would do the same.
  class CredentialsRefreshIncompleteError < ::AWS::Error
    getter provider : String

    def initialize(@provider : String)
      super(
        "#{@provider}#refresh returned without assigning credentials. " \
        "A provider including `CredentialProviderWithRefresh` must either " \
        "raise or leave `@credentials` populated when `refresh` returns."
      )
    end
  end

  # Raised when the only available credentials are past their expiration
  # (e.g. environment credentials whose rotator stopped updating them).
  class CredentialsExpiredError < ::AWS::Error
    getter expiration : Time

    def initialize(@expiration : Time)
      super("AWS credentials expired at #{@expiration} and could not be refreshed (env vars cleared mid-rotation or rotator stopped publishing updates)")
    end
  end

  # Builds an `error_class` instance for a failed credential fetch, with the
  # message `<op> failed (HTTP <status>): <message or truncated body>`.
  protected def self.assemble_auth_error(
    error_class : T.class,
    operation : String,
    response : ::HTTP::Client::Response,
    *,
    code : String? = nil,
    type : String? = nil,
    message : String? = nil,
    request_id : String? = nil,
  ) : T forall T
    raised_message = message || ::AWS::Auth.truncate(response.body, 512)
    error_class.new(
      "#{operation} failed (HTTP #{response.status_code}): #{raised_message}",
      aws_error_code: code,
      aws_error_type: type,
      aws_request_id: request_id,
      http_status_code: response.status_code,
    )
  end

  # An AssumeRole / AssumeRoleWithWebIdentity failure. The typed
  # `AWS::STS::ServiceError` it wraps is its `#cause`.
  class STSAuthenticationError < AWS::ServiceError
    # Copies the error code, type, request IDs, and status from `inner`.
    def self.wrap(operation : String, inner : ::AWS::STS::ServiceError) : self
      raised = new(
        "#{operation} failed (HTTP #{inner.http_status_code}): #{inner.message}",
        aws_error_code: inner.aws_error_code,
        aws_error_type: inner.aws_error_type,
        aws_request_id: inner.aws_request_id,
        aws_extended_request_id: inner.aws_extended_request_id,
        http_status_code: inner.http_status_code,
        cause: inner,
      )
      raised
    end
  end

  # Timeouts for credential-fetch HTTP calls, as other AWS SDKs use for IMDS / ECS.
  DEFAULT_AUTH_CONNECT_TIMEOUT = 5.seconds
  DEFAULT_AUTH_READ_TIMEOUT    = 10.seconds

  # Yields a one-shot HTTP client with the credential-fetch timeouts, closed
  # when the block returns.
  def self.with_aws_http_client(
    uri : ::URI,
    *,
    connect_timeout : Time::Span = DEFAULT_AUTH_CONNECT_TIMEOUT,
    read_timeout : Time::Span = DEFAULT_AUTH_READ_TIMEOUT,
    config_http : ::AWS::Config::HTTP? = nil,
    ca_bundle : String? = nil,
    & : ::HTTP::Client -> T
  ) : T forall T
    # `config_http` (from a client's `Config`) supplies timeouts and TLS
    # settings; providers built by the credential chain pass `ca_bundle` instead.
    if config_http
      effective_connect_timeout = config_http.connect_timeout || connect_timeout
      effective_read_timeout = config_http.read_timeout || read_timeout
      effective_write_timeout = config_http.write_timeout
      tls_context = ::AWS::Core::TLS.context_for(uri, config_http.tls, config_http.ca_bundle || ca_bundle)
    else
      effective_connect_timeout = connect_timeout
      effective_read_timeout = read_timeout
      effective_write_timeout = nil
      tls_context = ::AWS::Core::TLS.context_for(uri, nil, ca_bundle)
    end
    # An already-cancelled caller does not open a socket.
    ::AWS::CancellationContext.guard!
    # `PatchedHTTPClient` has no hidden retry-once on IO errors; `with_retry`
    # does the retrying. The caller's cancellation is deliberately not
    # attached to this client: other callers waiting on the refresh mutex
    # need the result, and the read timeout already bounds the fetch.
    ::AWS::PatchedHTTPClient.new(uri, tls: tls_context) do |client|
      client.connect_timeout = effective_connect_timeout
      client.read_timeout = effective_read_timeout
      client.write_timeout = effective_write_timeout if effective_write_timeout
      yield client
    end
  end

  # `with_aws_http_client` inside `with_retry`.
  def self.with_retry_and_http_client(
    uri : ::URI,
    *,
    max_attempts : Int32 = DEFAULT_MAX_ATTEMPTS,
    base_backoff : Time::Span = DEFAULT_BASE_BACKOFF,
    connect_timeout : Time::Span = DEFAULT_AUTH_CONNECT_TIMEOUT,
    read_timeout : Time::Span = DEFAULT_AUTH_READ_TIMEOUT,
    config_http : ::AWS::Config::HTTP? = nil,
    ca_bundle : String? = nil,
    extra_retryable_codes : Enumerable(String) = ([] of String),
    & : ::HTTP::Client -> ::HTTP::Client::Response
  ) : ::HTTP::Client::Response
    with_retry(max_attempts: max_attempts, base_backoff: base_backoff, extra_retryable_codes: extra_retryable_codes) do
      with_aws_http_client(uri, connect_timeout: connect_timeout, read_timeout: read_timeout, config_http: config_http, ca_bundle: ca_bundle) do |client|
        yield client
      end
    end
  end

  # `Credentials` from an STS AssumeRole* response. The account ID comes from
  # `assumed_role_user_arn`, as in Go's `stscreds`. A missing required field
  # raises `STSAuthenticationError` naming `operation`.
  def self.credentials_from_sts_response(
    *,
    credentials : ::AWS::STS::Credentials?,
    assumed_role_user_arn : String?,
    operation : String,
  ) : Credentials
    creds = credentials || raise malformed_sts_success_error(operation, "Credentials")
    access_key_id = require_field(creds.access_key_id, "AccessKeyId", operation)
    secret_access_key = require_field(creds.secret_access_key, "SecretAccessKey", operation)
    session_token = require_field(creds.session_token, "SessionToken", operation)
    expiration = creds.expiration || raise malformed_sts_success_error(operation, "Expiration")

    Credentials.new(
      access_key_id: access_key_id,
      secret_access_key: secret_access_key,
      session_token: session_token,
      expiration: expiration,
      account_id: account_id_from_assumed_role_arn(assumed_role_user_arn),
    )
  end

  # An `STSAuthenticationError`, so `rescue STSAuthenticationError` covers it.
  private def self.malformed_sts_success_error(operation : String, field : String) : STSAuthenticationError
    STSAuthenticationError.new(
      "#{operation} response omitted required field `#{field}` — STS returned success but the field is empty",
      http_status_code: 200,
    )
  end

  private def self.require_field(value : String?, field : String, operation : String) : String
    return value if value && !value.empty?
    raise malformed_sts_success_error(operation, field)
  end

  # The 12-digit account ID in `arn:aws:sts::<account>:assumed-role/...`,
  # or nil when absent or malformed.
  private def self.account_id_from_assumed_role_arn(arn : String?) : String?
    return if arn.nil? || arn.empty?
    parts = arn.split(':')
    return unless parts.size >= 5
    account_id = parts[4]
    return unless account_id.size == 12 && account_id.each_char.all?(&.ascii_number?)
    account_id
  end

  # SSO portal (`GetRoleCredentials`) failure, parsed from its JSON error body.
  class SSOAuthenticationError < AWS::ServiceError
    def self.from_response(operation : String, response : ::HTTP::Client::Response) : self
      code = nil
      message = nil
      request_id = response.headers["x-amzn-requestid"]?

      begin
        parsed = ::JSON.parse(response.body)
        # Normalized to the bare shape name (no namespace or URN suffix).
        raw_code = parsed["__type"]?.try(&.as_s?) || parsed["code"]?.try(&.as_s?)
        code = raw_code.try { |c| AWS::Core::ErrorCodeExtractor.normalize(c) }
        message = parsed["message"]?.try(&.as_s?) || parsed["Message"]?.try(&.as_s?)
      rescue ::JSON::ParseException
      end

      ::AWS::Auth.assemble_auth_error(self, operation, response, code: code, message: message, request_id: request_id)
    end
  end

  # A cycle of `source_profile` references.
  class ProfileChainCycleError < ::AWS::Error
    getter profile : String
    getter visited : Array(String)

    def initialize(@profile : String, @visited : Array(String))
      super(
        "Credential-profile cycle detected — chain re-entered " \
        "#{@profile.inspect} after visiting #{@visited.inspect}. " \
        "Check `~/.aws/credentials` and `~/.aws/config` for a " \
        "`source_profile` reference that loops back to itself."
      )
    end
  end

  # ECS credentials were selected but neither container credentials URI is set.
  class ECSCredentialsConfigurationError < ::AWS::Error
    def initialize(message : String = "ECS credentials selected but neither AWS_CONTAINER_CREDENTIALS_RELATIVE_URI nor AWS_CONTAINER_CREDENTIALS_FULL_URI is set")
      super(message)
    end
  end

  # `AWS_CONTAINER_CREDENTIALS_FULL_URI` names an untrusted host: plain http
  # is allowed only for loopback and the ECS / EKS link-local addresses.
  class ECSCredentialsFullURIInvalidError < ::AWS::Error
    getter raw_uri : String

    def initialize(@raw_uri : String, reason : String)
      super(
        "AWS_CONTAINER_CREDENTIALS_FULL_URI=#{@raw_uri.inspect} rejected: #{reason}. " \
        "See https://aws.amazon.com/blogs/security/announcing-the-amazon-ecs-credential-provider-security-update/ " \
        "for the rationale."
      )
    end
  end

  # The IMDSv2 token request failed. The message gives advice specific to
  # the status code.
  class IMDSv2UnavailableError < ::AWS::Error
    getter status_code : Int32

    def initialize(@status_code : Int32, body : String)
      super(
        "EC2 IMDSv2 token request returned HTTP #{@status_code}. " \
        "#{IMDSv2UnavailableError.remediation_for(@status_code)} " \
        "Response body (truncated): #{::AWS::Auth.truncate(body, 200).inspect}"
      )
    end

    def self.remediation_for(status_code : Int32) : String
      case status_code
      when 401, 403
        "Common cause: hop-limit-1 EC2 instance running a containerized client — bump the instance metadata hop-limit via `modify-instance-metadata-options --http-put-response-hop-limit 2`. Alternatively, the instance may have IMDSv2 disabled or the caller set `AWS_EC2_METADATA_V1_DISABLED=true` in an environment that doesn't support V2."
      when 400
        "IMDS rejected the token request as malformed. This isn't the hop-limit shape (which returns 401/403); it usually means an emulator, proxy, or middlebox sits in front of IMDS and doesn't accept the `X-aws-ec2-metadata-token-ttl-seconds` header. Inspect the metadata request path."
      when 429
        "IMDS throttled the token request. Reduce credential-fetch cadence: share one credentials provider across all clients in the process (the SDK does this by default when Config values are reused), or increase per-fiber caching."
      when 500..599
        "IMDS answered with a server-side error. This is the metadata agent itself failing, not a network or hop-limit issue: check the instance's `cloud-init` / `amazon-ecs-init` state, or (on EKS) the node's IMDS proxy pod."
      else
        "Unexpected status class. Inspect the response body and the instance's metadata-service configuration."
      end
    end
  end

  # An EC2 IMDS or ECS credentials fetch returned a non-success status.
  class CredentialMetadataFetchError < ::AWS::Error
    getter status_code : Int32

    def initialize(source : String, @status_code : Int32, body : String)
      super(
        "#{source} credentials fetch returned HTTP #{@status_code}. " \
        "Response body (truncated): #{::AWS::Auth.truncate(body, 200).inspect}"
      )
    end
  end

  # A failed `[sso-session <name>]` load, held on `Config` until a client
  # needs a bearer token from it.
  struct SSOSessionLoadFailure
    getter session_name : String
    getter cause : ::Exception

    def initialize(@session_name : String, @cause : ::Exception)
    end
  end

  # Raised when a client needs a bearer token from the profile's
  # `sso_session` and that section failed to load; the load error is the
  # `cause`. Deferred to this point so SigV4-only use of the profile works.
  class SSOSessionUnavailableError < ::AWS::Error
    getter session_name : String

    def initialize(@session_name : String, cause : ::Exception)
      super("sso_session #{@session_name.inspect} failed to load: #{cause.message}", cause)
    end
  end

  class Credentials
    getter access_key_id, secret_access_key, session_token, expiration, account_id

    def initialize(
      @access_key_id : String,
      @secret_access_key : String,
      @session_token : String? = nil,
      @expiration : Time? = nil,
      # Set by providers that know the account; used for account-based
      # endpoints when `Config#account_id` is unset (Go's `AccountID`).
      @account_id : String? = nil,
    )
    end

    # Redacts the secret and session token; shows the access key's first 4 chars.
    def inspect(io : ::IO) : Nil
      io << "AWS::Auth::Credentials("
      io << "access_key_id: " << masked(@access_key_id)
      io << ", secret_access_key: [REDACTED]"
      io << ", session_token: " << (@session_token.nil? ? "nil" : "[REDACTED]")
      io << ", expiration: " << (@expiration.try(&.to_s) || "nil")
      io << ")"
    end

    def to_s(io : ::IO) : Nil
      inspect(io)
    end

    private def masked(value : String) : String
      return "[empty]" if value.empty?
      value.size <= 4 ? "[REDACTED]" : "#{value[0, 4]}…"
    end
  end

  module CredentialProvider
    abstract def credentials : Credentials

    # True when requests should go unsigned; `SigningMiddleware` then never
    # calls `credentials`.
    def anonymous? : Bool
      false
    end

    # Drops cached credentials so the next `#credentials` call re-fetches them,
    # e.g. after a key was revoked before its expiration. A no-op for
    # providers without a cache.
    def invalidate! : Nil
    end
  end

  # Makes every request from the client unsigned (e.g. public S3 buckets).
  # `credentials` raises: callers must check `anonymous?` first.
  class AnonymousCredentials
    include CredentialProvider

    def credentials : Credentials
      raise ::AWS::Error.new(
        "AWS::Auth::AnonymousCredentials#credentials called; the anonymous provider signals unsigned dispatch — callers must gate on `credentials_provider.anonymous?` before requesting credentials"
      )
    end

    def anonymous? : Bool
      true
    end
  end

  # Provider for a profile with `sso_session` but no `sso_account_id` /
  # `sso_role_name`: it has a bearer token but no SigV4 credentials.
  # `credentials` raises an error explaining how to select bearer auth or add
  # role settings. A service supporting both schemes still uses SigV4, as Go does.
  class BearerOnlyProfileCredentials
    include CredentialProvider

    getter profile_name : String

    def initialize(@profile_name : String)
    end

    def credentials : Credentials
      raise ::AWS::Error.new(
        "profile #{@profile_name.inspect} is a bearer-only SSO profile (`sso_session` with no `sso_account_id` / `sso_role_name`) — it carries a bearer session and no role material, so there are no SigV4 credentials to sign this request with.\n" \
        "To use this profile's bearer token on a service that supports both (Bedrock and friends), select bearer explicitly: set `auth_scheme_preference: [\"httpBearerAuth\"]` on the Config, or export `AWS_BEARER_TOKEN_<SERVICE>`. Either promotes bearer ahead of SigV4 in the scheme walk.\n" \
        "To use SigV4 from this profile instead, add `sso_account_id` + `sso_role_name` (SigV4-via-SSO) or pin static `aws_access_key_id` / `aws_secret_access_key`.\n" \
        "Bearer-only services (CodeCatalyst) need no change — they consume the profile's bearer token directly."
      )
    end
  end

  # Returned by `CredentialsResolver.default_chain` when no provider produced
  # credentials. `#credentials` raises `CredentialsNotFoundError`, so clients
  # still build for unsigned or bearer-only use (as in Ruby). Not anonymous:
  # signed requests must fail here, not go out unsigned.
  class UnresolvedCredentials
    include CredentialProvider

    # Errors from configured providers that failed, in chain order. Empty when
    # no provider was configured at all.
    getter failures : Array(::Exception)

    def initialize(@failures : Array(::Exception) = [] of ::Exception)
    end

    def credentials : Credentials
      first = @failures.first?
      raise CredentialsNotFoundError.new if first.nil?

      detail = @failures.map { |ex| "#{ex.class.name}: #{ex.message}" }.join("; ")
      raise CredentialsNotFoundError.new(
        "#{CredentialsNotFoundError::DEFAULT_MESSAGE}. One or more providers were configured but did not produce credentials — #{detail}",
        first,
      )
    end
  end

  module CredentialProviderWithRefresh
    include CredentialProvider

    # Fetches credentials and assigns `@credentials`, or raises. Returning
    # without assigning raises `CredentialsRefreshIncompleteError`.
    abstract def refresh

    # Within this long of expiration, callers block on a refresh.
    EXPIRATION_LIMIT = Time::Span.new(minutes: 5)

    # For `async_refresh?` providers, between this and `EXPIRATION_LIMIT` the
    # refresh runs in a background fiber while callers get the cached set,
    # so rotation is not a latency spike. Ruby uses the same 300s / 600s split.
    ASYNC_EXPIRATION_LIMIT = Time::Span.new(minutes: 10)

    # When non-nil and a refresh fails with credentials expired less than this
    # long ago, the expiration is extended by the window and the credentials
    # served (Go's `ec2rolecreds.HandleFailToRefresh`). Only metadata-endpoint
    # providers opt in; STS- and SSO-issued expirations must be honored.
    def static_stability_window : Time::Span?
      nil
    end

    # Opts in to background refresh (see `ASYNC_EXPIRATION_LIMIT`). Worth it
    # for remote round-trips (STS, SSO), not for local metadata endpoints or
    # subprocesses; Ruby splits providers the same way.
    def async_refresh? : Bool
      false
    end

    # Upper bound of the per-instance random offset added to the refresh
    # windows, so a fleet does not refresh in lockstep.
    REFRESH_JITTER = Time::Span.new(seconds: 30)

    @mutex = Mutex.new
    # Evaluated per instance; must not become a constant or class variable.
    # Never zero.
    @refresh_jitter : Time::Span = Time::Span.new(seconds: rand(1..REFRESH_JITTER.total_seconds.to_i))

    # After a failed refresh, `refresh` is not called again for this long, so
    # a failing interactive helper is not re-run on every request.
    REFRESH_FAILURE_COOLDOWN = Time::Span.new(seconds: 30)

    # Publish the deadline and error together for the unlocked background check.
    private class RefreshFailure
      getter error : Exception
      getter retry_at : Time

      def initialize(@error : Exception)
        @retry_at = Time.utc + REFRESH_FAILURE_COOLDOWN
      end
    end

    @refresh_failure : RefreshFailure?

    private def cooldown_error : Exception?
      failure = @refresh_failure
      failure.error if failure && Time.utc < failure.retry_at
    end

    # At most one background refresh fiber per provider (set by compare-and-set).
    @async_refresh_in_flight = Atomic(Int32).new(0)

    # Also clears the failure cooldown, so the next call really refreshes.
    def invalidate! : Nil
      @mutex.synchronize do
        @credentials = nil
        @refresh_failure = nil
      end
    end

    def should_refresh?
      within_refresh_window?(EXPIRATION_LIMIT)
    end

    # Checked only after `should_refresh?` is false.
    def should_refresh_async? : Bool
      within_refresh_window?(ASYNC_EXPIRATION_LIMIT)
    end

    # Reads `@credentials` once; a concurrent refresh may replace it.
    private def within_refresh_window?(window : Time::Span) : Bool
      credentials = @credentials
      return true if credentials.nil?
      expiration = credentials.expiration
      return false if expiration.nil?

      expiration - Time.utc < window + @refresh_jitter
    end

    # Returns immediately; the caller uses the cached credentials.
    private def spawn_background_refresh : Nil
      # Unlocked read to keep the request path cheap. A stale value at worst
      # spawns one extra fiber, which re-checks under the lock.
      return if cooldown_error
      _, acquired = @async_refresh_in_flight.compare_and_set(0, 1)
      return unless acquired

      spawn do
        @mutex.synchronize { refresh_in_background }
      ensure
        # Release only after the cooldown has been recorded under the lock.
        @async_refresh_in_flight.set(0)
      end
    end

    private def refresh_in_background : Nil
      return unless should_refresh_async?
      refresh
      @refresh_failure = nil
    rescue ex
      @refresh_failure = RefreshFailure.new(ex)
      ::AWS::Log.warn { "background credential refresh failed (#{ex.class.name}: #{ex.message}); continuing to serve cached credentials" }
    end

    def credentials : Credentials
      loop do
        if should_refresh?
          return @mutex.synchronize do
            refresh_if_needed
            # Under the lock, nil can only mean the provider broke its contract.
            @credentials || raise CredentialsRefreshIncompleteError.new(self.class.name)
          end
        end

        spawn_background_refresh if async_refresh? && should_refresh_async?
        # Outside the lock a concurrent invalidate! may have cleared the cache.
        resolved = @credentials
        return resolved if resolved
      end
    end

    # Recheck after acquiring the mutex: another caller may have refreshed.
    private def refresh_if_needed : Nil
      return unless should_refresh?
      if error = cooldown_error
        expiration = @credentials.try(&.expiration)
        return if expiration && expiration > Time.utc
        raise error
      end

      # Outside the rescue: a cancelled caller must not start a cooldown.
      ::AWS::CancellationContext.guard!
      begin
        # Once started, the refresh outlives its caller's timeout, as in Go.
        # Otherwise, with every timeout shorter than the fetch, none would finish.
        ::AWS::CancellationContext.detached { refresh }
        @refresh_failure = nil
      rescue ex
        @refresh_failure = RefreshFailure.new(ex)
        recover_cached_credentials(ex)
      end
    end

    # Serve unexpired credentials after a failed refresh. Only metadata
    # providers may extend recently expired credentials for static stability.
    private def recover_cached_credentials(ex : Exception) : Nil
      cached = @credentials || raise ex
      expiration = cached.expiration || raise ex
      now = Time.utc
      if expiration > now
        ::AWS::Log.warn { "credential refresh failed (#{ex.class.name}: #{ex.message}); serving cached credentials that expire at #{expiration} (#{(expiration - now).total_seconds.to_i}s remaining)" }
        return
      end

      window = static_stability_window
      raise ex unless window && now - expiration < window
      extended = now + window
      ::AWS::Log.warn { "credential refresh failed (#{ex.class.name}: #{ex.message}); extending expired credentials until #{extended} (static stability, #{window.total_seconds.to_i}s window)" }
      @credentials = Credentials.new(
        access_key_id: cached.access_key_id,
        secret_access_key: cached.secret_access_key,
        session_token: cached.session_token,
        expiration: extended,
        account_id: cached.account_id,
      )
    end
  end
end
