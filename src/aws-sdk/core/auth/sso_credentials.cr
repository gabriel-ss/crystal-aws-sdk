require "digest/sha1"
require "file_utils"

module AWS::Auth
  # IAM Identity Center (SSO) role credentials. The profile names the account
  # and role, plus either an `sso_session` (whose section holds the start URL
  # and region) or, in the legacy form, the start URL and region directly.
  # The access token cached by `aws sso login` is exchanged at the SSO portal
  # for role credentials.
  #
  # Near expiry, an access token is refreshed through SSO OIDC when the cache
  # holds a refresh token (`sso_session` logins), and the cache file is
  # rewritten, as the AWS CLI does. Otherwise an expired token raises
  # `SSOTokenExpiredError`.
  #
  # https://docs.aws.amazon.com/sdkref/latest/guide/feature-sso-credentials.html
  class SSOCredentials
    include CredentialProviderWithRefresh

    @credentials : Credentials?
    @session_name : String?
    @start_url : String
    @region : String
    @account_id : String
    @role_name : String

    def async_refresh? : Bool
      true
    end

    class SSOTokenNotFoundError < ::AWS::Error
      def initialize(cache_path : String)
        # Usually the profile spells the start URL differently from the login.
        super(
          "SSO cache file not found at #{cache_path}. Run `aws sso login` to refresh. " \
          "If the AWS CLI was used to log in but this lookup still fails, the start-URL " \
          "spelling in this profile may not match the CLI's (trailing slash, scheme, etc.) — " \
          "the SDK and CLI hash the start URL verbatim, so any difference produces a " \
          "different cache file path."
        )
      end
    end

    # Raised when a profile names an `sso_session` missing from `~/.aws/config`.
    class SSOSessionNotFoundError < ::AWS::Error
      getter session_name : String
      getter config_file : String | ::Path

      def initialize(@session_name : String, @config_file : String | ::Path)
        super(
          "SSO session #{@session_name.inspect} not found in #{@config_file}. " \
          "Check `~/.aws/config` for a matching [sso-session #{@session_name}] section."
        )
      end
    end

    class SSOTokenExpiredError < ::AWS::Error
      def initialize(detail : String? = nil)
        msg = "Cached SSO access token has expired. Run `aws sso login` to refresh."
        msg += " (#{detail})" unless detail.nil?
        super(msg)
      end
    end

    # An access token this close to expiry is refreshed, as in botocore's
    # `SSOTokenProvider`. If refresh fails it is used until it expires.
    SOFT_EXPIRY_WINDOW = 15.minutes

    # One mutex per cache file, shared by `SSOCredentials` and `SSOBearerToken`,
    # so two providers never spend the same refresh token. Other processes
    # are not locked out; the cache is re-read under the lock instead.
    @@cache_path_mutexes = {} of String => Mutex
    @@cache_path_mutexes_lock = Mutex.new

    def self.cache_path_mutex(path : String) : Mutex
      @@cache_path_mutexes_lock.synchronize do
        @@cache_path_mutexes[path] ||= Mutex.new
      end
    end

    # `AWS_SDK_SSO_CACHE_DIR`, else `~/.aws/sso/cache`; read on each call.
    def self.sso_cache_dir : ::Path
      if override = ENV["AWS_SDK_SSO_CACHE_DIR"]?.presence
        return ::Path[override]
      end
      ::Path[::AWS::SharedConfig.home_or_raise("AWS_SDK_SSO_CACHE_DIR"), ".aws", "sso", "cache"]
    end

    # `profile_name` is used in error messages. `ca_bundle` applies to the
    # portal and OIDC calls.
    def initialize(profile_name : String, profile_data : Hash(String, String), *, @ca_bundle : String? = nil)
      # Missing fields raise here rather than at the first signed request.
      @role_name = profile_data["sso_role_name"]? ||
                   raise ProfileMissingFieldError.new("sso_role_name", profile_name)
      @account_id = profile_data["sso_account_id"]? ||
                    raise ProfileMissingFieldError.new("sso_account_id", profile_name)
      @session_name = profile_data["sso_session"]?

      if session_name = @session_name
        @start_url, @region = SSOCredentials.session_settings(session_name)
      else
        @start_url = profile_data["sso_start_url"]? ||
                     raise ProfileMissingFieldError.new("sso_start_url", profile_name)
        @region = profile_data["sso_region"]? ||
                  raise ProfileMissingFieldError.new("sso_region", profile_name)
      end
    end

    # Both role and bearer profiles must have a complete session section.
    def self.session_settings(name : String) : {String, String}
      section = "sso-session #{name}"
      data = ::AWS::SharedConfig.load_config_section(section) ||
             raise SSOSessionNotFoundError.new(name, ::AWS::SharedConfig.config_file_path)
      start_url = data["sso_start_url"]? || raise ProfileMissingFieldError.new("sso_start_url", section)
      region = data["sso_region"]? || raise ProfileMissingFieldError.new("sso_region", section)
      {start_url, region}
    end

    # The token cache file written by `aws sso login`. Only `sso_session`
    # logins include the refresh-token fields. Also used by `SSOBearerToken`.
    class CacheFile
      include ::JSON::Serializable
      # Keeps fields written by other tools when the file is rewritten, as Go
      # and Ruby do.
      include ::JSON::Serializable::Unmapped

      @[::JSON::Field(key: "accessToken")]
      property access_token : String
      @[::JSON::Field(key: "expiresAt")]
      property expires_at : Time
      @[::JSON::Field(key: "refreshToken")]
      property refresh_token : String?
      @[::JSON::Field(key: "clientId")]
      property client_id : String?
      @[::JSON::Field(key: "clientSecret")]
      property client_secret : String?
      @[::JSON::Field(key: "registrationExpiresAt")]
      property registration_expires_at : Time?
      @[::JSON::Field(key: "region")]
      property region : String?
      @[::JSON::Field(key: "startUrl")]
      property start_url : String?

      # Without the tokens and client secret, or the unmapped fields.
      def inspect(io : ::IO) : Nil
        io << "#<" << self.class.name << " start_url=" << start_url.inspect << " expires_at=" << expires_at << '>'
      end

      # Needs the client ID, secret and refresh token, and an unexpired
      # registration.
      def can_refresh?(now : Time) : Bool
        return false if client_id.nil? || client_secret.nil? || refresh_token.nil?
        if expiry = registration_expires_at
          return false if expiry <= now
        end
        true
      end

      # The CLI keys files by the verbatim session name or legacy start URL.
      # Each read returns a fresh object, keeping a token and its expiry paired.
      def self.resolve(key : String, region : String, ca_bundle : String?) : CacheFile
        path = (SSOCredentials.sso_cache_dir / "#{::Digest::SHA1.hexdigest(key)}.json").to_s
        SSOCredentials.cache_path_mutex(path).synchronize do
          cache = load_cache(path)
          now = Time.utc
          return cache if cache.expires_at >= now + SOFT_EXPIRY_WINDOW

          if cache.can_refresh?(now)
            # Another process may have rotated this single-use refresh token.
            cache = load_cache(path)
            return cache if cache.expires_at >= now + SOFT_EXPIRY_WINDOW
            if cache.can_refresh?(now)
              # As for role credentials, a cancelled caller starts no refresh,
              # and one under way finishes for the others.
              ::AWS::CancellationContext.guard!
              refreshed = ::AWS::CancellationContext.detached { refresh_via_oidc(cache, path, region, ca_bundle) }
              return refreshed if refreshed
            end
          end

          # A transient failure can use the cached token until hard expiry.
          raise SSOTokenExpiredError.new if cache.expires_at <= now
          cache
        end
      end

      private def self.load_cache(path : String) : CacheFile
        raw = begin
          ::File.read(path)
        rescue ::File::NotFoundError
          raise SSOTokenNotFoundError.new(path)
        end
        CacheFile.from_json(raw)
      end

      private def self.refresh_via_oidc(cache : CacheFile, path : String, region : String, ca_bundle : String?) : CacheFile?
        client = SSOOIDCClient.new(region, ca_bundle)
        response = client.refresh_token(
          cache.client_id.not_nil!,
          cache.client_secret.not_nil!,
          cache.refresh_token.not_nil!,
        )
        # Refresh tokens are single-use: store the new one, if any.
        cache.access_token = response.access_token
        cache.expires_at = Time.utc + response.expires_in.seconds
        cache.refresh_token = response.refresh_token if response.refresh_token
        write_cache_atomically(path, cache)
        cache
      rescue ex : SSOTokenExpiredError
        # Another process may have refreshed first, spending the refresh token;
        # use its token if the cache now holds a newer valid one.
        fresh = load_cache(path) rescue nil
        if fresh && fresh.access_token != cache.access_token && fresh.expires_at > Time.utc
          return fresh
        end
        raise ex
      rescue ex : ::IO::Error | ::OpenSSL::SSL::Error | SSOAuthenticationError
        # The caller falls back to the not-yet-expired token.
        ::AWS::Log.debug { "SSO OIDC refresh failed transiently: #{ex.class}: #{ex.message}" }
        nil
      end

      # Writes a 0600 temp file in the same directory, then renames it over the
      # cache file, so readers never see a partial file. The temp name is
      # unique per process and write.
      private def self.write_cache_atomically(path : String, cache : CacheFile) : Nil
        dir = ::File.dirname(path)
        ::FileUtils.mkdir_p(dir)
        nonce = SSOCredentials.next_cache_temp_nonce
        tmp_path = "#{path}.tmp-#{Process.pid}-#{nonce}"
        ::File.open(tmp_path, "w", perm: ::File::Permissions.new(0o600)) do |f|
          f.print cache.to_json
        end
        ::File.rename(tmp_path, path)
      end
    end

    # SSO OIDC `CreateToken` for the refresh-token grant only. The call is
    # unsigned; the client secret in the body authenticates it.
    struct SSOOIDCClient
      def initialize(@region : String, @ca_bundle : String? = nil)
      end

      # DNS suffix from the region's partition.
      def endpoint_uri : ::URI
        partition = ::AWS::Endpoints::Partitions.for(@region)
        ::URI.parse("https://oidc.#{@region}.#{partition.dns_suffix}")
      end

      # Raises `SSOTokenExpiredError` when the refresh token or client is no
      # longer valid, and `SSOAuthenticationError` for other failures.
      def refresh_token(client_id : String, client_secret : String, refresh_token : String) : CreateTokenResponse
        body = {
          "clientId"     => client_id,
          "clientSecret" => client_secret,
          "grantType"    => "refresh_token",
          "refreshToken" => refresh_token,
        }.to_json
        headers = ::HTTP::Headers{
          "Content-Type" => "application/json",
          "User-Agent"   => AWS::Core::USER_AGENT,
        }
        uri = endpoint_uri
        response = ::AWS::Auth.with_retry_and_http_client(uri, ca_bundle: @ca_bundle) do |client|
          client.post("/token", headers: headers, body: body)
        end

        if response.success?
          # Raised as `SSOAuthenticationError` so the caller's fallback applies.
          return begin
            CreateTokenResponse.from_json(response.body)
          rescue ex : ::JSON::ParseException | ::JSON::SerializableError
            raise SSOAuthenticationError.new(
              "CreateToken returned HTTP 200 with an unparseable body (#{::AWS::Auth.truncate(response.body, 200).inspect}): #{ex.message}",
              cause: ex,
            )
          end
        end

        # `invalid_grant` / `invalid_client` mean the user must log in again.
        err = OIDCError.from_json(response.body) rescue nil
        if err && {"invalid_grant", "invalid_client"}.includes?(err.error_code)
          raise SSOTokenExpiredError.new(err.detail || err.error_code)
        end
        raise SSOAuthenticationError.from_response("CreateToken", response)
      end

      struct CreateTokenResponse
        include ::JSON::Serializable
        @[::JSON::Field(key: "accessToken")]
        getter access_token : String
        @[::JSON::Field(key: "expiresIn")]
        getter expires_in : Int32
        @[::JSON::Field(key: "refreshToken")]
        getter refresh_token : String?
      end

      private struct OIDCError
        include ::JSON::Serializable
        @[::JSON::Field(key: "error")]
        getter error_code : String
        @[::JSON::Field(key: "error_description")]
        getter detail : String?
      end
    end

    private struct CredentialsResponse
      include ::JSON::Serializable

      @[::JSON::Field(key: "roleCredentials")]
      getter role_credentials : RoleCredentials

      struct RoleCredentials
        include ::JSON::Serializable

        @[::JSON::Field(key: "accessKeyId")]
        getter access_key_id : String
        @[::JSON::Field(key: "secretAccessKey")]
        getter secret_access_key : String
        @[::JSON::Field(key: "sessionToken")]
        getter session_token : String
        # AWS sends epoch-milliseconds here.
        getter expiration : Int64
      end
    end

    def refresh
      cache = CacheFile.resolve(@session_name || @start_url, @region, @ca_bundle)

      params = ::URI::Params.build do |p|
        p.add("account_id", @account_id)
        p.add("role_name", @role_name)
      end
      headers = ::HTTP::Headers{"x-amz-sso_bearer_token" => cache.access_token}
      portal_suffix = ::AWS::Endpoints::Partitions.for(@region).dns_suffix
      base = ::URI.parse("https://portal.sso.#{@region}.#{portal_suffix}")
      response = ::AWS::Auth.with_retry_and_http_client(base, ca_bundle: @ca_bundle) do |client|
        client.get("/federation/credentials?#{params}", headers: headers)
      end

      raise SSOAuthenticationError.from_response("GetRoleCredentials", response) unless response.success?

      parsed =
        begin
          CredentialsResponse.from_json(response.body)
        rescue ex : ::JSON::ParseException | ::JSON::SerializableError
          raise SSOAuthenticationError.new(
            "GetRoleCredentials returned HTTP 200 with an unparseable body (#{::AWS::Auth.truncate(response.body, 200).inspect}): #{ex.message}",
            cause: ex,
          )
        end
      @credentials = Credentials.new(
        access_key_id: parsed.role_credentials.access_key_id,
        secret_access_key: parsed.role_credentials.secret_access_key,
        session_token: parsed.role_credentials.session_token,
        expiration: Time.unix_ms(parsed.role_credentials.expiration),
        account_id: @account_id,
      )
    end

    @@cache_temp_nonce = ::Atomic(UInt64).new(0u64)

    # Process-wide counter for temp file names, starting at 1. Not a stable API.
    def self.next_cache_temp_nonce : UInt64
      @@cache_temp_nonce.add(1u64) + 1u64
    end
  end
end
