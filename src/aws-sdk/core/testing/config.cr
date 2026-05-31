require "../config"
require "../credentials_resolver"

module AWS::Testing
  # An `AWS::Config` with static test credentials that reads nothing from
  # the environment, the filesystem or IMDS.
  def self.config(
    region : String = "us-east-1",
    access_key : String = "test-access-key",
    secret_key : String = "test-secret-key",
    session_token : String? = nil,
    endpoint_url : String? = nil,
    bearer_token : String? = nil,
  ) : AWS::Config
    # For bearer-only services (CodeCatalyst).
    bearer_provider = bearer_token.try { |t| AWS::Auth::StaticBearerToken.new(t) }
    AWS::Config.new(
      region: region,
      credentials_provider: CredentialsResolver.static(access_key, secret_key, session_token),
      endpoint_url: endpoint_url,
      bearer_token_provider: bearer_provider,
    )
  end
end
