require "./bearer_token"
require "./sso_credentials"

module AWS::Auth
  # Bearer token from the SSO token cache the AWS CLI writes on `aws sso login`
  # (`~/.aws/sso/cache/<sha1(session name or start URL)>.json`), refreshed
  # through SSO OIDC when the cache holds a refresh token. Like
  # `SSOCredentials`, but returns the token instead of exchanging it for
  # role credentials.
  #
  # Refreshes are serialized per cache file within the process. Other
  # processes are not locked out; the cache is re-read before refreshing.
  class SSOBearerToken
    include BearerTokenProvider

    # Reads `sso_start_url` and `sso_region` from `[sso-session <name>]`.
    def self.for_sso_session(name : String, *, ca_bundle : String? = nil) : SSOBearerToken
      start_url, region = SSOCredentials.session_settings(name)
      new(session_name: name, start_url: start_url, region: region, ca_bundle: ca_bundle)
    end

    # `ca_bundle` is the CA bundle for the OIDC token refresh
    # (`Config::HTTP#ca_bundle`).
    def initialize(*, session_name : String? = nil, start_url : String? = nil, @region : String = "us-east-1", @ca_bundle : String? = nil)
      @cache_key = session_name || start_url || raise ArgumentError.new("SSOBearerToken requires session_name: or start_url:")
    end

    def token : BearerToken
      cache = SSOCredentials::CacheFile.resolve(@cache_key, @region, @ca_bundle)
      BearerToken.new(cache.access_token, cache.expires_at)
    end
  end
end
