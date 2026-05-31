module AWS::Auth
  # Credentials from `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` (legacy
  # aliases `AWS_ACCESS_KEY` / `AWS_SECRET_KEY`) and optional
  # `AWS_SESSION_TOKEN`. First entry in `CredentialsResolver.default_chain`.
  class EnvCredentials
    include CredentialProvider

    @credentials : Credentials
    # Serializes the re-resolve path across fibers.
    @mutex = Mutex.new

    # A provider when both keys are set and non-empty, else nil so the chain
    # falls through (CI jobs often clear credentials by exporting "").
    # Each key falls back to its legacy name independently, as in Go.
    def self.resolve : CredentialProvider?
      access = ENV["AWS_ACCESS_KEY_ID"]?.presence || ENV["AWS_ACCESS_KEY"]?.presence
      secret = ENV["AWS_SECRET_ACCESS_KEY"]?.presence || ENV["AWS_SECRET_KEY"]?.presence
      access && secret ? new : nil
    end

    def initialize
      # Empty values count as absent; missing keys raise `AWS::Error`.
      access_key = ENV["AWS_ACCESS_KEY_ID"]?.presence || ENV["AWS_ACCESS_KEY"]?.presence
      secret_key = ENV["AWS_SECRET_ACCESS_KEY"]?.presence || ENV["AWS_SECRET_KEY"]?.presence
      if access_key.nil? || secret_key.nil?
        missing = [] of String
        missing << "AWS_ACCESS_KEY_ID (or legacy AWS_ACCESS_KEY)" if access_key.nil?
        missing << "AWS_SECRET_ACCESS_KEY (or legacy AWS_SECRET_KEY)" if secret_key.nil?
        raise ::AWS::Error.new(
          "EnvCredentials: missing required env var(s) #{missing.join(", ")}. " \
          "Set them in the environment, or use a different `credential_source` / credentials provider."
        )
      end
      @credentials = build_credentials(access_key, secret_key)
    end

    # Re-reads the environment on each call when `AWS_CREDENTIAL_EXPIRATION`
    # (ISO 8601 UTC) is set now or was set at the last read, so keys written
    # by an external rotator are picked up. Without an expiration, returns
    # the cached credentials.
    def credentials : Credentials
      cached = @credentials
      current_expiration = ENV["AWS_CREDENTIAL_EXPIRATION"]?.presence
      return cached if cached.expiration.nil? && current_expiration.nil?
      @mutex.synchronize do
        cached = @credentials
        access_key = ENV["AWS_ACCESS_KEY_ID"]?.presence || ENV["AWS_ACCESS_KEY"]?.presence
        secret_key = ENV["AWS_SECRET_ACCESS_KEY"]?.presence || ENV["AWS_SECRET_KEY"]?.presence
        if access_key.nil? || secret_key.nil?
          # Keys cleared mid-rotation: serve the cached copy until it expires.
          expiration = cached.expiration
          if expiration && expiration <= Time.utc
            raise CredentialsExpiredError.new(expiration)
          end
          return cached
        end
        fresh = build_credentials(access_key, secret_key)
        # The rotator has not replaced keys past their stated expiration.
        fresh_expiration = fresh.expiration
        if fresh_expiration && fresh_expiration <= Time.utc
          raise CredentialsExpiredError.new(fresh_expiration)
        end
        @credentials = fresh
      end
    end

    private def build_credentials(access_key : String, secret_key : String) : Credentials
      Credentials.new(
        access_key_id: access_key,
        secret_access_key: secret_key,
        # An empty token is dropped, not signed. The legacy
        # `AWS_SECURITY_TOKEN` alias is not read (only botocore honors it).
        session_token: ENV["AWS_SESSION_TOKEN"]?.presence,
        expiration: parse_expiration(ENV["AWS_CREDENTIAL_EXPIRATION"]?.presence),
      )
    end

    # ISO 8601 UTC; a malformed value is treated as absent.
    private def parse_expiration(raw : String?) : Time?
      return if raw.nil?
      Time.parse_iso8601(raw)
    rescue Time::Format::Error
      nil
    end
  end
end
