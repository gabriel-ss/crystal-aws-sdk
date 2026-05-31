module AWS::Auth
  class EC2Credentials
    include CredentialProviderWithRefresh

    private struct CredentialResponse
      include ::JSON::Serializable

      @[::JSON::Field(key: "AccessKeyId")]
      getter access_key_id : String
      @[::JSON::Field(key: "Expiration")]
      getter expiration : Time?
      @[::JSON::Field(key: "SecretAccessKey")]
      getter secret_access_key : String
      @[::JSON::Field(key: "Token")]
      getter token : String
    end

    # Serves expired credentials for up to this long while IMDS is failing,
    # as Go's `ec2rolecreds.HandleFailToRefresh` does.
    STATIC_STABILITY_WINDOW = 15.minutes

    def static_stability_window : Time::Span?
      STATIC_STABILITY_WINDOW
    end

    # https://docs.aws.amazon.com/sdkref/latest/guide/feature-ec2-instance-metadata.html
    DEFAULT_LINK_LOCAL_HOST = "169.254.169.254"
    # IMDS over IPv6 (`fd00:ec2::23` is the ECS / EKS container endpoint).
    DEFAULT_LINK_LOCAL_HOST_IPV6 = "fd00:ec2::254"
    SECURITY_CREDENTIALS_PATH    = "/latest/meta-data/iam/security-credentials"
    IMDS_TOKEN_PATH              = "/latest/api/token"
    IMDS_TOKEN_TTL_SECONDS       = 21600
    IMDS_TOKEN_REFRESH_BEFORE    = 5.minutes

    # Scheme, host and port only; paths are appended per request.
    @imds_base : URI

    # `AWS_EC2_METADATA_SERVICE_ENDPOINT` if set, else the IPv4 or IPv6
    # link-local address per `AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE`
    # (each also readable from the profile).
    def self.resolve_imds_base(profile : String? = nil) : URI
      if override = imds_config_string("AWS_EC2_METADATA_SERVICE_ENDPOINT", "ec2_metadata_service_endpoint", profile)
        parsed = URI.parse(override)
        scheme = parsed.scheme.try(&.downcase)
        unless scheme == "http" || scheme == "https"
          raise ::AWS::Error.new(
            "AWS_EC2_METADATA_SERVICE_ENDPOINT=#{override.inspect}: scheme must be `http` or `https`, got #{scheme.inspect}"
          )
        end
        return parsed
      end
      mode = imds_config_string("AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE", "ec2_metadata_service_endpoint_mode", profile).try(&.downcase)
      case mode
      when nil, "ipv4"
        URI.new("http", DEFAULT_LINK_LOCAL_HOST)
      when "ipv6"
        # `URI` adds the brackets an IPv6 host needs.
        URI.new("http", DEFAULT_LINK_LOCAL_HOST_IPV6)
      else
        raise ::AWS::Error.new(
          "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE=#{mode.inspect}: must be `ipv4` or `ipv6`"
        )
      end
    end

    # Immutable, and replaced as a whole, so a lock-free reader never sees
    # one token with another's expiration.
    private class TokenCache
      getter token : String
      getter expiration : Time?
      # TTL granted by IMDS (or the requested one if not reported); sizes
      # the early-refresh margin.
      getter granted_ttl : Time::Span

      def initialize(@token : String, @expiration : Time?, @granted_ttl : Time::Span)
      end

      # Without the token.
      def inspect(io : ::IO) : Nil
        to_s(io)
      end
    end

    @imds_token_cache : TokenCache? = nil
    # Set by the first `refresh`, or at construction with `probe_on_init`.
    @role_name : String?
    # Limits token-recovery on 401/403 to once per `refresh`; a second
    # 401/403 with a fresh token is reported.
    @imds_token_invalidated_this_refresh = false
    # Set when the token PUT fails and IMDSv1 is allowed: requests then omit
    # the token, as in Go's token provider.
    @imds_v1_fallback = false
    # Serializes token fetches; reads of a fresh token take no lock.
    @imds_token_mutex = Mutex.new

    # Probes IMDS and returns nil when it is unreachable or disabled. A
    # reachable but failing IMDS is appended to `failures` for the chain's
    # error message. `profile` is where IMDS settings are read when not
    # set in the environment.
    def self.resolve(failures : Array(::Exception)? = nil, profile : String? = nil) : CredentialProvider?
      return if ENV["AWS_EC2_METADATA_DISABLED"]?.try(&.downcase) == "true"

      new(profile: profile, probe_on_init: true)
    rescue IO::Error | OpenSSL::SSL::Error
      # Not on EC2. Not recorded: this is the ordinary off-EC2 outcome.
      nil
    rescue ex : IMDSv2UnavailableError | CredentialMetadataFetchError
      # IMDS answered with an error status. Returning nil is safe only while
      # IMDS is the last provider in `default_chain`: a later provider would
      # substitute a different identity.
      failures.try &.<< ex
      nil
    end

    # Used unless `AWS_METADATA_SERVICE_TIMEOUT` / `metadata_service_timeout`
    # (seconds, at least 0.1) is set; that one value sets both timeouts.
    DEFAULT_IMDS_CONNECT_TIMEOUT = 1.seconds
    DEFAULT_IMDS_READ_TIMEOUT    = 5.seconds

    # An IMDS setting from `env_var`, else `profile_key` in `profile` (default:
    # `AWS_PROFILE`, `AWS_DEFAULT_PROFILE`, then "default").
    def self.imds_config_string(env_var : String, profile_key : String, profile : String? = nil) : String?
      if raw = ENV[env_var]?.presence
        return raw
      end
      resolved_profile = profile || ENV["AWS_PROFILE"]?.presence || ENV["AWS_DEFAULT_PROFILE"]?.presence || "default"
      ::AWS::SharedConfig.load_profile(resolved_profile).try &.[profile_key]?.presence
    end

    def self.imds_timeout(profile : String? = nil) : Time::Span
      override = imds_config_string("AWS_METADATA_SERVICE_TIMEOUT", "metadata_service_timeout", profile)
      if override && (parsed = override.to_f?) && parsed >= 0.1
        parsed.seconds
      else
        DEFAULT_IMDS_READ_TIMEOUT
      end
    end

    def self.imds_connect_timeout(profile : String? = nil) : Time::Span
      override = imds_config_string("AWS_METADATA_SERVICE_TIMEOUT", "metadata_service_timeout", profile)
      if override && (parsed = override.to_f?) && parsed >= 0.1
        parsed.seconds
      else
        DEFAULT_IMDS_CONNECT_TIMEOUT
      end
    end

    # Total attempts per IMDS request, overridable via
    # `AWS_METADATA_SERVICE_NUM_ATTEMPTS` / `metadata_service_num_attempts`.
    # One, so off-EC2 hosts fall through the chain quickly.
    DEFAULT_IMDS_MAX_ATTEMPTS = 1

    def self.imds_max_attempts(profile : String? = nil) : Int32
      override = imds_config_string("AWS_METADATA_SERVICE_NUM_ATTEMPTS", "metadata_service_num_attempts", profile)
      if override && (parsed = override.to_i?) && parsed > 0
        parsed
      else
        DEFAULT_IMDS_MAX_ATTEMPTS
      end
    end

    # A new client per request, closed afterwards; IMDS traffic is too sparse
    # to pool. `PatchedHTTPClient` has no hidden retry-once on IO errors.
    private def with_imds_client(& : HTTP::Client -> T) : T forall T
      client = AWS::PatchedHTTPClient.new(@imds_base)
      client.connect_timeout = EC2Credentials.imds_connect_timeout(@profile)
      client.read_timeout = EC2Credentials.imds_timeout(@profile)
      begin
        yield client
      ensure
        client.close
      end
    end

    # The IMDSv2 token, or nil in IMDSv1 fallback mode.
    private def imds_token : String?
      snapshot = @imds_token_cache
      return snapshot.token if snapshot && !imds_token_stale?(snapshot.token, snapshot.expiration, snapshot.granted_ttl)
      return if @imds_v1_fallback

      @imds_token_mutex.synchronize do
        snapshot = @imds_token_cache
        return snapshot.token if snapshot && !imds_token_stale?(snapshot.token, snapshot.expiration, snapshot.granted_ttl)
        return if @imds_v1_fallback

        headers = HTTP::Headers{"X-aws-ec2-metadata-token-ttl-seconds" => IMDS_TOKEN_TTL_SECONDS.to_s}
        with_imds_client do |client|
          response = begin
            client.exec("PUT", IMDS_TOKEN_PATH, headers)
          rescue ex : ::IO::Error
            # No response, as when a container's extra network hop drops it:
            # fall back to IMDSv1 as Go does. If V1 is disabled, re-raise so
            # `.resolve` treats it as not being on EC2.
            if EC2Credentials.v1_fallback_allowed?(@profile)
              @imds_v1_fallback = true
              return
            end
            raise ex
          end
          # Status check BEFORE stashing the body.
          unless response.success?
            # 403/404/405 (as in Go) and 401 (some emulators) allow IMDSv1
            # fallback; anything else is reported.
            fallback_shape = case response.status_code
                             when 401, 403, 404, 405 then true
                             else                         false
                             end
            if fallback_shape && EC2Credentials.v1_fallback_allowed?(@profile)
              @imds_v1_fallback = true
              return
            end
            raise IMDSv2UnavailableError.new(response.status_code, response.body)
          end
          # An empty token must not be cached.
          if response.body.empty?
            if EC2Credentials.v1_fallback_allowed?(@profile)
              @imds_v1_fallback = true
              return
            end
            raise IMDSv2UnavailableError.new(response.status_code, "(empty body — IMDS returned 200 but no token text)")
          end
          # The granted TTL can be shorter than requested (e.g. behind a proxy).
          ttl_seconds = response.headers["X-aws-ec2-metadata-token-ttl-seconds"]?.try(&.to_i?) || IMDS_TOKEN_TTL_SECONDS
          granted_ttl = ttl_seconds.seconds
          @imds_token_cache = TokenCache.new(response.body, Time.utc + granted_ttl, granted_ttl)
        end
        @imds_token_cache.try &.token
      end
    end

    # False only when `AWS_EC2_METADATA_V1_DISABLED` / `ec2_metadata_v1_disabled`
    # is "true" (case-insensitive).
    def self.v1_fallback_allowed?(profile : String? = nil) : Bool
      imds_config_string("AWS_EC2_METADATA_V1_DISABLED", "ec2_metadata_v1_disabled", profile).try(&.strip.downcase) != "true"
    end

    # The token header, omitted (not empty) in IMDSv1 fallback mode.
    private def imds_headers : HTTP::Headers
      token = imds_token
      token ? HTTP::Headers{"X-aws-ec2-metadata-token" => token} : HTTP::Headers.new
    end

    private def imds_token_stale?(cached : String?, expiration : Time?, granted_ttl : Time::Span? = nil) : Bool
      return true if cached.nil? || expiration.nil?
      # Half the TTL for short grants, so a short lease is not stale on arrival.
      margin =
        if granted_ttl && granted_ttl < IMDS_TOKEN_REFRESH_BEFORE * 2
          granted_ttl / 2
        else
          IMDS_TOKEN_REFRESH_BEFORE
        end
      (expiration - Time.utc) < margin
    end

    # The instance's region from IMDS, for `RegionResolver`. nil when IMDS is
    # disabled, unreachable, or returns an error or empty body.
    def self.fetch_region(profile : String? = nil) : String?
      return if ENV["AWS_EC2_METADATA_DISABLED"]?.try(&.downcase) == "true"
      provider = new(profile: profile)
      response = provider.fetch_imds_metadata_string("/latest/meta-data/placement/region")
      response.try(&.strip.presence)
    rescue IO::Error | OpenSSL::SSL::Error | IMDSv2UnavailableError | CredentialMetadataFetchError
      nil
    end

    # Body of an IMDS GET, or nil on a non-success status.
    def fetch_imds_metadata_string(path : String) : String?
      response = imds_get_with_token_recovery(path)
      return unless response.success?
      response.body
    end

    # Fetched on every refresh so a role swap on the instance is picked up.
    private def fetch_role_name : String
      response = imds_get_with_token_recovery(SECURITY_CREDENTIALS_PATH)
      unless response.success?
        raise CredentialMetadataFetchError.new("EC2", response.status_code, response.body)
      end
      if response.body.empty?
        raise CredentialMetadataFetchError.new("EC2", response.status_code, "(empty role-name body — IMDS returned 200 but no role text)")
      end
      # The body is a newline-separated listing; Go and Ruby use the first line.
      first = response.body.each_line.first?.try(&.strip)
      if first.nil? || first.empty?
        raise CredentialMetadataFetchError.new("EC2", response.status_code, "(role-name body was all whitespace after strip)")
      end
      first
    end

    # On 401/403, drops the cached token (which IMDS may have revoked) and
    # retries once with a new one, as Go does. `refresh` resets the once-only
    # flag.
    private def imds_get_with_token_recovery(path : String) : ::HTTP::Client::Response
      response = AWS::Auth.with_retry(max_attempts: EC2Credentials.imds_max_attempts(@profile)) do
        with_imds_client(&.get(path, imds_headers))
      end
      return response if @imds_token_invalidated_this_refresh || !response.status_code.in?(401, 403)
      @imds_token_invalidated_this_refresh = true
      @imds_token_mutex.synchronize { @imds_token_cache = nil }
      # Leave IMDSv1 fallback: the 401/403 may mean IMDSv2 is now required.
      # Go likewise re-enables its token provider.
      @imds_v1_fallback = false
      AWS::Auth.with_retry(max_attempts: EC2Credentials.imds_max_attempts(@profile)) do
        with_imds_client(&.get(path, imds_headers))
      end
    end

    # Makes no IMDS request unless `probe_on_init` (used by `.resolve`).
    # `profile` is where IMDS settings are read when not set in the environment.
    def initialize(*, profile : String? = nil, probe_on_init : Bool = false)
      @profile = profile
      @imds_base = EC2Credentials.resolve_imds_base(profile)
      @role_name = fetch_role_name if probe_on_init
    end

    @profile : String?

    def refresh
      # Reset first, so a failed previous refresh cannot leave it set.
      @imds_token_invalidated_this_refresh = false
      role_name = fetch_role_name
      @role_name = role_name
      response = imds_get_with_token_recovery("#{SECURITY_CREDENTIALS_PATH}/#{role_name}")
      unless response.success?
        raise CredentialMetadataFetchError.new("EC2", response.status_code, response.body)
      end
      # The body is left out of the error: it may contain the secret key.
      parsed = begin
        CredentialResponse.from_json(response.body)
      rescue ex : ::JSON::SerializableError | ::JSON::ParseException
        raise CredentialMetadataFetchError.new(
          "EC2",
          response.status_code,
          "credentials body failed to parse (#{ex.class.name}: #{ex.message})"
        )
      end
      @credentials = Credentials.new(
        access_key_id: parsed.access_key_id,
        secret_access_key: parsed.secret_access_key,
        session_token: parsed.token,
        expiration: parsed.expiration,
      )
    end
  end
end
