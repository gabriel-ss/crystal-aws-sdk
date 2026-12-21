require "http/client"
require "uuid"
require "log"
require "./tls"
require "./auth"
require "./region_resolver"
require "./credentials_resolver"
require "./observability"
require "./macros/with_copy"

module AWS
  Log = ::Log.for(self)

  # Client configuration: a plain value. Environment and profile reads
  # happen only in `Config.default`, `Config.for_profile` and the
  # resolver helpers (`RegionResolver`, `CredentialsResolver`).
  #
  # Three common ways to construct:
  #
  # ```
  # # Env / profile / IMDS credential chain; region from env or profile.
  # client = AWS::DynamoDB::Client.new(AWS::Config.default)
  #
  # # Named profile.
  # client = AWS::DynamoDB::Client.new(AWS::Config.for_profile("prod"))
  #
  # # Explicit composition.
  # client = AWS::DynamoDB::Client.new(AWS::Config.new(
  #   region: "us-east-1",
  #   credentials_provider: AWS::CredentialsResolver.static("AKIA…", "secret"),
  #   endpoint_url: "http://localhost:4566",
  # ))
  # ```
  struct Config
    getter region : String
    getter credentials_provider : Auth::CredentialProvider
    # Bearer token provider (RFC 6750); nil for SigV4-only use. On a
    # service that models both bearer and SigV4, SigV4 (declared first)
    # still wins unless bearer is preferred: `auth_scheme_preference:
    # ["httpBearerAuth"]`, an `AWS_BEARER_TOKEN_<SERVICE_ID>` env var, or
    # an anonymous `credentials_provider`. A SigV4 side that can't produce
    # credentials still selects SigV4 and raises at signing.
    getter bearer_token_provider : Auth::BearerTokenProvider?

    # Preferred auth schemes (`sigv4`, `sigv4a`, `httpBearerAuth`,
    # `noAuth`), moved ahead of the model's `@auth` order; unlisted schemes
    # keep the model's order. Code beats `AWS_AUTH_SCHEME_PREFERENCE`,
    # which beats the profile's `auth_scheme_preference`
    # (comma-separated, whitespace tolerated, as Go parses it).
    getter auth_scheme_preference : Array(String)?

    # Regions a SigV4a signature is valid in (`*` for all), overriding
    # the endpoint's `signingRegionSet`; unset, SigV4a uses the
    # endpoint's set, then this config's region (see
    # `AWS::Core::SigV4aSigner.region_set`). Sourced from
    # `AWS_SIGV4A_SIGNING_REGION_SET` (env) > profile
    # `sigv4a_signing_region_set`, comma-separated, as in botocore.
    getter sigv4a_signing_region_set : Array(String)?

    # A profile's `sso_session` that failed to load (missing section or
    # key). Held instead of raised, so clients that never use bearer auth
    # are unaffected; raised as `SSOSessionUnavailableError` when a bearer
    # client finds no token.
    getter sso_session_load_failure : Auth::SSOSessionLoadFailure?
    # Endpoint override from code; outranks every env and profile source.
    # The profile's `endpoint_url` goes to `profile_endpoint_url` instead.
    getter endpoint_url : String?
    # The profile's `endpoint_url`: the lowest-priority override, skipped
    # when `ignore_configured_endpoint_urls` is set (env or profile).
    getter profile_endpoint_url : String?
    # The profile's `ca_bundle`, used after `http.ca_bundle` and
    # `AWS_CA_BUNDLE` (see `effective_http`). Kept outside `http` so
    # replacing `http` doesn't drop it.
    getter profile_ca_bundle : String?
    # Per-service endpoint URLs from the profile, keyed by normalized SDK
    # ID (lowercase, spaces as `_`, as Go's `normalizeShared`). Loaded from
    # a `services = <name>` pointer to a `[services <name>]` section, or
    # from legacy nested `s3 = / endpoint_url = X` keys. Checked between
    # `AWS_ENDPOINT_URL` and `profile_endpoint_url`.
    getter profile_service_endpoint_urls : Hash(String, String)
    # The profile's `ignore_configured_endpoint_urls`: like the env var,
    # makes the override walk skip every env and profile source.
    getter? profile_ignore_configured_endpoint_urls : Bool
    getter http : HTTP
    getter? use_fips : Bool
    getter? use_dualstack : Bool
    # S3 only: path-style (`/<bucket>/<key>`) instead of virtual-hosted
    # addressing, for buckets whose names aren't DNS-safe and path-style-only
    # servers.
    getter? force_path_style : Bool
    # S3 Transfer Acceleration (`<bucket>.s3-accelerate.amazonaws.com`).
    # Applies to bucket-scoped operations in virtual-hosted mode only.
    getter? use_accelerate : Bool

    # S3 only: whether an ARN's region may differ from the client's. `nil`
    # uses the rule set's default (allowed); `false` makes a mismatch an
    # error. Ruby's `s3_use_arn_region`.
    getter use_arn_region : Bool?

    # S3 only: `true` rejects Multi-Region Access Point ARNs (which need
    # SigV4a). `nil` uses the rule set's default (allowed).
    getter disable_multi_region_access_points : Bool?

    # S3 only: `true` signs S3 Express directory-bucket requests with the
    # caller's own credentials instead of a `CreateSession` session.
    # `nil` uses the rule set's default.
    getter disable_s3_express_session_auth : Bool?

    # Skips the modeled `@endpoint(hostPrefix:)` subdomain, for proxies and
    # emulators that serve everything under one hostname.
    getter? disable_host_prefix_injection : Bool

    # Per-attempt hooks (see `AWS::Observability`), layered over the
    # process-global ones: `nil` runs only the global hooks, an empty
    # array runs none, otherwise global hooks run first, then these.
    getter on_request : Array(Observability::RequestHook)?
    getter on_response : Array(Observability::ResponseHook)?
    getter on_error : Array(Observability::ErrorHook)?

    # Deadline for one attempt, which `read_timeout` (reset by every byte
    # received) can't enforce against a slow trickle. Raises a retryable
    # `OperationTimeoutError(level: :attempt)`. `nil` disables it.
    getter api_call_attempt_timeout : Time::Span?

    # Deadline for the whole operation, retries and backoff included.
    # Raises `OperationTimeoutError(level: :operation)`, not retried.
    # `nil` disables it.
    getter api_call_timeout : Time::Span?

    # Checks `@required` members before sending (raising
    # `MissingRequiredFieldError`); generated inputs store them as nilable.
    # On by default, as in other AWS SDKs.
    getter? validate_input : Bool

    # HTTP transport settings.
    struct HTTP
      getter connect_timeout : Time::Span?
      getter read_timeout : Time::Span?
      # Bound on a stalled body write (a peer that stops reading). `nil`
      # disables it.
      getter write_timeout : Time::Span?
      # Maximum number of connections held in the pool (idle + in-use).
      # `0` means no maximum. Per host: a client that reaches several hosts
      # (S3 virtual-hosted buckets, access points) has a pool per host.
      getter pool_size : Int32
      # Maximum number of idle connections retained between requests.
      getter idle_pool_size : Int32
      # How long a request waits for a connection when the pool is full
      # before raising `AWS::PoolCheckoutTimeoutError`.
      getter checkout_timeout : Time::Span
      # Idle connections older than this are closed instead of reused.
      # Servers drop idle keep-alives (S3 after ~20s, ALBs at 60s), and
      # reusing a dead one costs a retry. `nil` disables expiry.
      getter idle_timeout : Time::Span?
      getter tls : ::HTTP::Client::TLSContext
      # PEM file of CA certificates used instead of the system trust store
      # (TLS-intercepting proxies, private endpoints, emulators). Unset,
      # `AWS_CA_BUNDLE` then the profile's `ca_bundle` apply (see
      # `Config#effective_http`). A custom `tls` context takes precedence;
      # ignored for http:// endpoints.
      getter ca_bundle : String?

      def initialize(
        @connect_timeout : Time::Span? = 60.seconds,
        @read_timeout : Time::Span? = 60.seconds,
        @pool_size : Int32 = 10,
        @idle_pool_size : Int32 = 10,
        @checkout_timeout : Time::Span = 5.seconds,
        @idle_timeout : Time::Span? = 12.seconds,
        @tls : ::HTTP::Client::TLSContext = nil,
        @write_timeout : Time::Span? = 60.seconds,
        @ca_bundle : String? = nil,
      )
      end

      define_with_copy
    end

    # `max_attempts` / `retry_mode` are stored by source so `PooledClient`
    # can apply code > env > profile: `@max_attempts` / `@retry_mode` from
    # the constructor, `profile_*` from the profile. The public getters
    # merge code and profile only; env is applied at client build time.
    getter profile_max_attempts : Int32?
    getter profile_retry_mode : RetryMode?

    # The constructor's value only (nil unless passed to `.new`).
    def code_max_attempts : Int32?
      @max_attempts
    end

    def code_retry_mode : RetryMode?
      @retry_mode
    end

    def max_attempts : Int32?
      @max_attempts || @profile_max_attempts
    end

    def retry_mode : RetryMode?
      @retry_mode || @profile_retry_mode
    end

    # `http` with `ca_bundle` resolved: `http.ca_bundle` > `AWS_CA_BUNDLE`
    # > `profile_ca_bundle`, as Go, Ruby and botocore order them. Read when
    # a client builds its connections, so `Config.new` honors the env var.
    def effective_http : HTTP
      return @http if @http.ca_bundle
      bundle = ENV["AWS_CA_BUNDLE"]?.presence || @profile_ca_bundle
      bundle ? @http.with(ca_bundle: bundle) : @http
    end

    # Feeds the `AWS::Auth::AccountId` endpoint built-in (account-based
    # hosts such as `{account-id}.ddb.{region}.amazonaws.com`).
    # `Config.default` / `Config.for_profile` load `AWS_ACCOUNT_ID`, then
    # the profile's `aws_account_id`. When nil, resolvers fall back to the
    # credentials' `account_id`, which only some providers set.
    getter account_id : String?
    # `preferred` (use the account ID when known), `disabled` or `required`
    # (fail without one). `Config.default` / `Config.for_profile` default
    # to `preferred`; `nil` leaves it unset, so rule sets route regionally
    # (as Go does for a hand-built `aws.Config`).
    getter account_id_endpoint_mode : AccountIdEndpointMode?

    # Smithy `httpChecksum` policy. `when_supported` (default) computes /
    # validates whenever the operation models the trait; `when_required`
    # only when the trait requires it or the request opts in
    # (`ChecksumMode: ENABLED`, which always forces validation).
    # Env `AWS_REQUEST_CHECKSUM_CALCULATION` / `AWS_RESPONSE_CHECKSUM_VALIDATION`,
    # profile `request_checksum_calculation` / `response_checksum_validation`.
    getter request_checksum_calculation : ChecksumPolicy
    getter response_checksum_validation : ChecksumPolicy

    # S3 in us-east-1 only: `regional` (default, `s3.us-east-1.amazonaws.com`)
    # or `legacy` (`s3.amazonaws.com`). Feeds `AWS::S3::UseGlobalEndpoint`.
    # Env `AWS_S3_US_EAST_1_REGIONAL_ENDPOINT`, profile
    # `s3_us_east_1_regional_endpoint`.
    getter s3_us_east_1_regional_endpoint : RegionalEndpointMode

    # STS only: `regional` (default, `sts.<region>.amazonaws.com`) or
    # `legacy` (the global `sts.amazonaws.com`). Feeds
    # `AWS::STS::UseGlobalEndpoint`, independently of the S3 setting.
    # Env `AWS_STS_REGIONAL_ENDPOINTS`, profile `sts_regional_endpoints`.
    getter sts_regional_endpoints : RegionalEndpointMode

    # Endpoint discovery (`aws.api#clientEndpointDiscovery`). `nil`
    # (default): only operations that require it discover; `true`: optional
    # ones too; `false`: none, even required ones (as in Go and JS). Env
    # `AWS_ENABLE_ENDPOINT_DISCOVERY`, profile `endpoint_discovery_enabled`.
    getter endpoint_discovery_enabled : Bool?

    # Disables Smithy `@requestCompression`. `nil` defers to env
    # `AWS_DISABLE_REQUEST_COMPRESSION`, then profile
    # `disable_request_compression`, then false; an explicit `false` beats
    # the env (as Go's `*bool`).
    getter disable_request_compression : Bool?
    # Bodies smaller than this aren't compressed. Range 0..10_485_760.
    # `nil` uses the operation's default (10240). Env
    # `AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES`, profile
    # `request_min_compression_size_bytes`.
    getter request_min_compression_size_bytes : Int32?

    # Clock offset from AWS, learned by `SigningMiddleware` from skew
    # errors and read by other signers (S3 Express, presigning). A
    # reference type, so every copy of this struct shares it.
    getter clock_skew_slot : SharedClockSkew

    def clock_skew : Time::Span
      @clock_skew_slot.get
    end

    def clock_skew=(offset : Time::Span) : Time::Span
      @clock_skew_slot.set(offset)
      offset
    end

    class SharedClockSkew
      @ns : Atomic(Int64) = Atomic(Int64).new(0_i64)

      def get : Time::Span
        Time::Span.new(nanoseconds: @ns.get)
      end

      def set(offset : Time::Span) : Nil
        @ns.set(offset.total_nanoseconds.to_i64)
      end
    end

    # No `legacy` mode: the SDK doesn't implement one, so the value is
    # rejected rather than silently treated as another mode.
    enum RetryMode
      Standard
      Adaptive

      # The `AWS_RETRY_MODE` spelling.
      def to_wire : String
        case self
        in Standard then "standard"
        in Adaptive then "adaptive"
        end
      end

      # Case-insensitive; raises naming `source` on an unknown value.
      def self.parse(raw : String, source : Symbol = :retry_mode) : self
        case raw.strip.downcase
        when "standard" then Standard
        when "adaptive" then Adaptive
        else
          raise ::AWS::Error.new(
            "Invalid #{source} #{raw.inspect} — must be \"standard\" or \"adaptive\" " \
            "(the SDK does not implement a distinct \"legacy\" strategy; use \"standard\")."
          )
        end
      end
    end

    # Smithy `httpChecksum` computation / validation policy. Used for
    # both `request_checksum_calculation` and `response_checksum_validation`.
    enum ChecksumPolicy
      WhenSupported
      WhenRequired

      def to_wire : String
        case self
        in WhenSupported then "when_supported"
        in WhenRequired  then "when_required"
        end
      end

      # Raises naming `source` on an unknown value.
      def self.parse(raw : String, source : Symbol) : self
        case raw.strip.downcase
        when "when_supported" then WhenSupported
        when "when_required"  then WhenRequired
        else
          raise ::AWS::Error.new(
            "Invalid #{source} #{raw.inspect} — must be \"when_supported\" or \"when_required\" " \
            "(per smithy.io/2.0/aws/aws-core.html#aws-protocols-httpchecksum-trait)."
          )
        end
      end

      # For env / profile values: an unknown value is nil, so the default
      # applies (as in boto3, Java v2 and Go v2).
      def self.parse?(raw : String?) : self?
        return if raw.nil?
        case raw.strip.downcase
        when "when_supported" then WhenSupported
        when "when_required"  then WhenRequired
        end
      end
    end

    # Smithy `AWS::Auth::AccountIdEndpointMode`.
    enum AccountIdEndpointMode
      Preferred
      Disabled
      Required

      def to_wire : String
        case self
        in Preferred then "preferred"
        in Disabled  then "disabled"
        in Required  then "required"
        end
      end

      def self.parse(raw : String, source : Symbol = :account_id_endpoint_mode) : self
        case raw.strip.downcase
        when "preferred" then Preferred
        when "disabled"  then Disabled
        when "required"  then Required
        else
          raise ::AWS::Error.new(
            "Invalid #{source} #{raw.inspect} — must be one of preferred / disabled / required " \
            "(per Smithy AWS::Auth::AccountIdEndpointMode)."
          )
        end
      end
    end

    # For `s3_us_east_1_regional_endpoint` and `sts_regional_endpoints`.
    enum RegionalEndpointMode
      Regional
      Legacy

      def to_wire : String
        case self
        in Regional then "regional"
        in Legacy   then "legacy"
        end
      end

      def self.parse(raw : String, source : Symbol) : self
        case raw.strip.downcase
        when "regional" then Regional
        when "legacy"   then Legacy
        else
          raise ::AWS::Error.new(
            "Invalid #{source} #{raw.inspect} — must be \"regional\" or \"legacy\"."
          )
        end
      end

      # For env / profile values: an unknown value is nil (default applies).
      def self.parse?(raw : String?) : self?
        return if raw.nil?
        case raw.strip.downcase
        when "regional" then Regional
        when "legacy"   then Legacy
        end
      end
    end

    def initialize(
      @region : String,
      @credentials_provider : Auth::CredentialProvider,
      @endpoint_url : String? = nil,
      @http : HTTP = HTTP.new,
      @profile_endpoint_url : String? = nil,
      @profile_ca_bundle : String? = nil,
      @use_fips : Bool = false,
      @use_dualstack : Bool = false,
      @force_path_style : Bool = false,
      @use_accelerate : Bool = false,
      @use_arn_region : Bool? = nil,
      @disable_multi_region_access_points : Bool? = nil,
      @disable_s3_express_session_auth : Bool? = nil,
      @disable_host_prefix_injection : Bool = false,
      on_request : (Observability::RequestHook | Array(Observability::RequestHook))? = nil,
      on_response : (Observability::ResponseHook | Array(Observability::ResponseHook))? = nil,
      on_error : (Observability::ErrorHook | Array(Observability::ErrorHook))? = nil,
      @api_call_attempt_timeout : Time::Span? = nil,
      @api_call_timeout : Time::Span? = nil,
      @validate_input : Bool = true,
      @max_attempts : Int32? = nil,
      @retry_mode : RetryMode? = nil,
      @profile_max_attempts : Int32? = nil,
      @profile_retry_mode : RetryMode? = nil,
      @account_id : String? = nil,
      @account_id_endpoint_mode : AccountIdEndpointMode? = AccountIdEndpointMode::Preferred,
      @request_checksum_calculation : ChecksumPolicy = ChecksumPolicy::WhenSupported,
      @response_checksum_validation : ChecksumPolicy = ChecksumPolicy::WhenSupported,
      @s3_us_east_1_regional_endpoint : RegionalEndpointMode = RegionalEndpointMode::Regional,
      @sts_regional_endpoints : RegionalEndpointMode = RegionalEndpointMode::Regional,
      @endpoint_discovery_enabled : Bool? = nil,
      @disable_request_compression : Bool? = nil,
      @request_min_compression_size_bytes : Int32? = nil,
      @profile_service_endpoint_urls : Hash(String, String) = {} of String => String,
      @profile_ignore_configured_endpoint_urls : Bool = false,
      @bearer_token_provider : Auth::BearerTokenProvider? = nil,
      @auth_scheme_preference : Array(String)? = nil,
      @sigv4a_signing_region_set : Array(String)? = nil,
      @sso_session_load_failure : Auth::SSOSessionLoadFailure? = nil,
      # `with` passes the existing slot so copies share the offset.
      @clock_skew_slot : SharedClockSkew = SharedClockSkew.new,
    )
      validate_max_attempts!(:max_attempts, @max_attempts)
      validate_max_attempts!(:profile_max_attempts, @profile_max_attempts)
      # Copied so the caller can't mutate a live config through the
      # collections it passed. Providers and hooks are shared on purpose.
      @profile_service_endpoint_urls = @profile_service_endpoint_urls.dup
      @auth_scheme_preference = @auth_scheme_preference.try(&.dup)
      # Trimmed, without empty entries, nil when none is left: an empty
      # set would sign `X-Amz-Region-Set: ""`.
      @sigv4a_signing_region_set = @sigv4a_signing_region_set.try do |set|
        regions = set.map(&.strip).reject(&.empty?)
        regions.empty? ? nil : regions
      end
      # A single hook or an array; `nil` stays nil (use the global hooks),
      # unlike an empty array.
      @on_request = normalize_hooks(on_request)
      @on_response = normalize_hooks(on_response)
      @on_error = normalize_hooks(on_error)
    end

    # Written `(Array(T) | T)?`, T is inferred as `Nil` for an array.
    private def normalize_hooks(hooks : Array(T) | T | Nil) : Array(T)? forall T # ameba:disable Style/VerboseNilType
      case hooks
      when Array then hooks.dup
      when nil   then nil
      else            [hooks]
      end
    end

    # Attempts include the initial call, so `1` means no retries.
    private def validate_max_attempts!(name : Symbol, value : Int32?) : Nil
      return if value.nil?
      return if value >= 1
      raise ::AWS::Error.new(
        "Invalid #{name} #{value} — must be >= 1 (attempts INCLUDES the initial call; " \
        "the retry middleware takes `attempts - 1` retries)."
      )
    end

    # Region from env or profile (see `RegionResolver`), credentials from
    # `CredentialsResolver.default_chain`, plus every env / profile
    # setting. `profile: nil` uses `AWS_PROFILE`, then `"default"`; an
    # explicit profile skips the env-driven credential providers.
    def self.default(profile : String? = nil, fallback_region : String? = nil, before_refresh : Proc(Auth::AssumeRoleCredentials, Nil)? = nil) : Config
      # `""` means no profile, for region and credentials alike.
      profile = nil if profile == ""
      profile_data = SharedConfig.load_profile(profile || ENV["AWS_PROFILE"]?.presence || ENV["AWS_DEFAULT_PROFILE"]?.presence || "default")
      # Used only when env and profile give no region.
      resolved_region = begin
        RegionResolver.from_environment(profile)
      rescue ex : ::AWS::RegionResolver::RegionNotFoundError
        fallback_region || raise ex
      end
      build_config(
        profile_data,
        profile_sso_bearer_result(profile_data),
        region: resolved_region,
        credentials_provider: CredentialsResolver.default_chain(profile, before_refresh: before_refresh),
      )
    end

    # Like `.default`, but region and credentials come from the named
    # profile (which must exist).
    def self.for_profile(name : String, before_refresh : Proc(Auth::AssumeRoleCredentials, Nil)? = nil) : Config
      profile_data = SharedConfig.load_profile(name)
      build_config(
        profile_data,
        profile_sso_bearer_result(profile_data),
        region: RegionResolver.from_environment(name),
        credentials_provider: CredentialsResolver.profile(name, before_refresh: before_refresh),
      )
    end

    private alias SSOBearerResult = {Auth::BearerTokenProvider?, Auth::SSOSessionLoadFailure?}

    private def self.build_config(
      profile_data : Hash(String, String)?,
      sso : SSOBearerResult,
      *,
      region : String,
      credentials_provider : Auth::CredentialProvider,
    ) : Config
      bearer_provider, sso_failure = sso
      new(
        region: region,
        credentials_provider: credentials_provider,
        profile_endpoint_url: profile_endpoint_url(profile_data),
        use_fips: Auth.resolve_endpoint_flag?("AWS_USE_FIPS_ENDPOINT", profile_data, "use_fips_endpoint") || false,
        use_dualstack: Auth.resolve_endpoint_flag?("AWS_USE_DUALSTACK_ENDPOINT", profile_data, "use_dualstack_endpoint") || false,
        profile_max_attempts: profile_max_attempts(profile_data),
        profile_retry_mode: profile_retry_mode(profile_data),
        request_checksum_calculation: checksum_mode(
          "AWS_REQUEST_CHECKSUM_CALCULATION", profile_data, "request_checksum_calculation"),
        response_checksum_validation: checksum_mode(
          "AWS_RESPONSE_CHECKSUM_VALIDATION", profile_data, "response_checksum_validation"),
        s3_us_east_1_regional_endpoint: s3_regional_endpoint_mode(profile_data),
        sts_regional_endpoints: Auth.resolve_sts_regional_endpoints(profile_data),
        use_arn_region: Auth.resolve_endpoint_flag?("AWS_S3_USE_ARN_REGION", profile_data, "s3_use_arn_region"),
        disable_multi_region_access_points: Auth.resolve_endpoint_flag?("AWS_S3_DISABLE_MULTIREGION_ACCESS_POINTS", profile_data, "s3_disable_multiregion_access_points"),
        disable_s3_express_session_auth: Auth.resolve_endpoint_flag?("AWS_S3_DISABLE_EXPRESS_SESSION_AUTH", profile_data, "s3_disable_express_session_auth"),
        account_id: profile_account_id(profile_data),
        account_id_endpoint_mode: account_id_endpoint_mode(profile_data),
        endpoint_discovery_enabled: Auth.resolve_endpoint_flag?("AWS_ENABLE_ENDPOINT_DISCOVERY", profile_data, "endpoint_discovery_enabled"),
        disable_request_compression: Auth.resolve_endpoint_flag?("AWS_DISABLE_REQUEST_COMPRESSION", profile_data, "disable_request_compression"),
        request_min_compression_size_bytes: request_min_compression_size_bytes(profile_data),
        profile_service_endpoint_urls: profile_service_endpoint_urls(profile_data),
        profile_ignore_configured_endpoint_urls: Auth.profile_ignore_configured_endpoint_urls(profile_data),
        bearer_token_provider: bearer_provider,
        auth_scheme_preference: comma_separated_list("AWS_AUTH_SCHEME_PREFERENCE", profile_data, "auth_scheme_preference"),
        sigv4a_signing_region_set: comma_separated_list("AWS_SIGV4A_SIGNING_REGION_SET", profile_data, "sigv4a_signing_region_set"),
        sso_session_load_failure: sso_failure,
        profile_ca_bundle: profile_data.try(&.["ca_bundle"]?.presence),
      )
    end

    # Upper bound for `request_min_compression_size_bytes` (10 MiB, as in
    # the Smithy spec, Go and Ruby). Out-of-range values raise.
    MAX_REQUEST_MIN_COMPRESSION_SIZE_BYTES = 10_485_760

    # Env `AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES`, then the profile's
    # `request_min_compression_size_bytes`. Non-integers and values
    # outside `0..MAX_REQUEST_MIN_COMPRESSION_SIZE_BYTES` raise `AWS::Error`.
    private def self.request_min_compression_size_bytes(data : Hash(String, String)?) : Int32?
      if raw = ENV["AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES"]?.presence
        return validate_min_compression_size(raw, "AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES")
      end
      if data && (raw = data["request_min_compression_size_bytes"]?.presence)
        return validate_min_compression_size(raw, "profile key request_min_compression_size_bytes")
      end
      nil
    end

    private def self.validate_min_compression_size(raw : String, source : String) : Int32
      value = raw.strip.to_i32?
      if value.nil?
        raise ::AWS::Error.new(
          "#{source} = #{raw.inspect} is not an integer (Smithy @requestCompression accepts a byte count only)."
        )
      end
      if value < 0 || value > MAX_REQUEST_MIN_COMPRESSION_SIZE_BYTES
        raise ::AWS::Error.new(
          "#{source} = #{value} out of range — must be in [0, #{MAX_REQUEST_MIN_COMPRESSION_SIZE_BYTES}] per the Smithy @requestCompression spec cap of 10 MiB."
        )
      end
      value
    end

    # Env `AWS_ACCOUNT_ID`, then the profile's `aws_account_id`; empty
    # values count as unset.
    private def self.profile_account_id(data : Hash(String, String)?) : String?
      ENV["AWS_ACCOUNT_ID"]?.presence || data.try(&.["aws_account_id"]?.presence)
    end

    # An `SSOBearerToken` for the profile's `sso_session`, as Go and JS
    # discover one. If the `[sso-session]` section fails to load, returns
    # the failure instead of raising (see `sso_session_load_failure`).
    # Only the config section is parsed; the token cache is read later.
    private def self.profile_sso_bearer_result(data : Hash(String, String)?) : SSOBearerResult
      return {nil, nil} if data.nil?
      session_name = data["sso_session"]?.presence
      return {nil, nil} if session_name.nil?
      begin
        {Auth::SSOBearerToken.for_sso_session(session_name, ca_bundle: Auth.resolve_ca_bundle(data)), nil}
      rescue ex : ::AWS::Error
        {nil, Auth::SSOSessionLoadFailure.new(session_name, ex)}
      end
    end

    # Env, then profile. Trim each item and discard empty entries.
    private def self.comma_separated_list(env_var : String, data : Hash(String, String)?, profile_key : String) : Array(String)?
      raw = ENV[env_var]?.presence || data.try(&.[profile_key]?.presence)
      return unless raw
      parsed = raw.split(',').map(&.strip).reject(&.empty?)
      parsed.empty? ? nil : parsed
    end

    # Env `AWS_ACCOUNT_ID_ENDPOINT_MODE`, then the profile's
    # `account_id_endpoint_mode`, else `preferred`. Unknown values raise
    # (as in Go): a typo must not silently weaken `required`.
    private def self.account_id_endpoint_mode(data : Hash(String, String)?) : AccountIdEndpointMode
      if raw = ENV["AWS_ACCOUNT_ID_ENDPOINT_MODE"]?.presence
        return AccountIdEndpointMode.parse(raw, :AWS_ACCOUNT_ID_ENDPOINT_MODE)
      end
      if data && (raw = data["account_id_endpoint_mode"]?.presence)
        return AccountIdEndpointMode.parse(raw, :"profile account_id_endpoint_mode")
      end
      AccountIdEndpointMode::Preferred
    end

    # Env, then profile, else `Regional`; unknown values are ignored (as
    # in the AWS CLI and Go).
    private def self.s3_regional_endpoint_mode(data : Hash(String, String)?) : RegionalEndpointMode
      RegionalEndpointMode.parse?(ENV["AWS_S3_US_EAST_1_REGIONAL_ENDPOINT"]?.presence) ||
        RegionalEndpointMode.parse?(data.try(&.["s3_us_east_1_regional_endpoint"]?.presence)) ||
        RegionalEndpointMode::Regional
    end

    # The profile's `max_attempts` (total attempts, initial included); nil
    # when absent or empty. Non-numeric or non-positive values raise.
    private def self.profile_max_attempts(data : Hash(String, String)?) : Int32?
      return if data.nil?
      raw = data["max_attempts"]?.try(&.strip)
      return if raw.nil? || raw.empty?
      parsed = raw.to_i?
      if parsed.nil? || parsed < 1
        raise ::AWS::Error.new(
          "Invalid profile max_attempts=#{raw.inspect} — must be a positive integer (attempts INCLUDES the initial call)."
        )
      end
      parsed
    end

    # The profile's `retry_mode`; `legacy` and unknown values raise.
    private def self.profile_retry_mode(data : Hash(String, String)?) : RetryMode?
      return if data.nil?
      raw = data["retry_mode"]?.try(&.strip)
      return if raw.nil? || raw.empty?
      RetryMode.parse(raw, :"profile retry_mode")
    end

    # Per-service endpoint URLs from the profile, in two shapes:
    #
    #   1. Nested on the profile:      2. Via a services section:
    #        [default]                      [default]
    #        s3 =                           services = prod
    #          endpoint_url = URL           [services prod]
    #                                       s3 =
    #                                         endpoint_url = URL
    #
    # The parser stores nested keys as `s3.endpoint_url`. Shape 1 wins
    # when both name a service; empty values are skipped.
    private def self.profile_service_endpoint_urls(data : Hash(String, String)?) : Hash(String, String)
      result = {} of String => String
      return result unless data

      each_service_endpoint(data) { |service, url| result[service] = url }
      if services_name = data["services"]?.presence
        if services = SharedConfig.load_config_section("services #{services_name}")
          each_service_endpoint(services) { |service, url| result[service] ||= url }
        end
      end
      result
    end

    private def self.each_service_endpoint(data : Hash(String, String), & : String, String ->) : Nil
      data.each do |key, value|
        next unless key.ends_with?(".endpoint_url")
        service = key.rchop(".endpoint_url")
        next if service.empty?
        url = value.strip
        yield normalize_service_id(service), url unless url.empty?
      end
    end

    # Lowercase, spaces to `_` (Go's `normalizeShared`), so `Elastic
    # Beanstalk =` in a config file matches that sdkId.
    def self.normalize_service_id(id : String) : String
      id.downcase.gsub(' ', '_')
    end

    # The profile's `endpoint_url`, the lowest-priority override.
    private def self.profile_endpoint_url(data : Hash(String, String)?) : String?
      return if data.nil?
      raw = data["endpoint_url"]?.try(&.strip)
      return if raw.nil? || raw.empty?
      raw
    end

    # Env, then profile, else `when_supported`; unknown values are ignored.
    private def self.checksum_mode(env_var : String, data : Hash(String, String)?, profile_key : String) : ChecksumPolicy
      ChecksumPolicy.parse?(ENV[env_var]?.presence) ||
        ChecksumPolicy.parse?(data.try(&.[profile_key]?.presence)) ||
        ChecksumPolicy::WhenSupported
    end

    # `with(**fields)`: a copy with the given fields replaced, e.g.
    # `AWS::Config.default.with(endpoint_url: "...")`. Generated from
    # `initialize`'s parameters.
    define_with_copy

    # Current credentials from the provider (refreshed as needed).
    def credentials : Auth::Credentials
      @credentials_provider.credentials
    end

    # Drops the provider's cached credentials so the next request fetches
    # fresh ones, e.g. after a role was revoked or a key rotated. A no-op
    # for providers without a cache.
    def invalidate_credentials! : Nil
      @credentials_provider.invalidate!
    end
  end
end
