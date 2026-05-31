require "uuid"
require "../../sts"

module AWS::Auth
  # Raised when `AWS_WEB_IDENTITY_TOKEN_FILE` is set without `AWS_ROLE_ARN`,
  # as in Go's `assumeWebIdentity`.
  class WebIdentityMissingRoleArnError < ::AWS::Error
    def initialize
      super(
        "Web-identity credentials are partially configured: " \
        "AWS_WEB_IDENTITY_TOKEN_FILE is set but AWS_ROLE_ARN is absent. " \
        "Either set both env vars, or clear AWS_WEB_IDENTITY_TOKEN_FILE " \
        "to fall back to the default credential chain."
      )
    end
  end

  # Credentials from an unsigned STS AssumeRoleWithWebIdentity call using the
  # OIDC token in `AWS_WEB_IDENTITY_TOKEN_FILE` (IRSA, GitHub Actions, etc.).
  #
  # https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_oidc.html
  class WebIdentityCredentials
    include CredentialProviderWithRefresh

    @credentials : Credentials?
    @sts_client : ::AWS::STS::Client?

    def async_refresh? : Bool
      true
    end

    # Attempts on `InvalidIdentityToken`, which STS returns while a new token
    # has not yet propagated to the IdP. The model does not mark it retryable;
    # Go's `WebIdentityRoleProvider` retries it too.
    IDENTITY_TOKEN_MAX_ATTEMPTS = 3
    # Settable so tests can make it zero.
    class_property identity_token_retry_delay : Time::Span = 1.second

    def self.resolve : CredentialProvider?
      # Empty values count as unset.
      token_file = ENV["AWS_WEB_IDENTITY_TOKEN_FILE"]?.presence
      role_arn = ENV["AWS_ROLE_ARN"]?.presence
      # As in Go: a token file alone raises (falling through would substitute
      # another identity); a role ARN alone is ignored, since tools export it
      # alongside other credentials.
      if token_file && !role_arn
        raise WebIdentityMissingRoleArnError.new
      end
      return unless token_file && role_arn
      # Settings not given in the environment come from the active profile, as
      # in Go and Ruby.
      profile_name = ENV["AWS_PROFILE"]?.presence || ENV["AWS_DEFAULT_PROFILE"]?.presence || "default"
      profile_data = ::AWS::SharedConfig.load_profile(profile_name)
      new(
        **::AWS::Auth.sts_provider_options(profile_data, role_arn, ::AWS::Auth.resolve_ca_bundle(profile_data)),
        token_file: token_file,
        role_session_name: ENV["AWS_ROLE_SESSION_NAME"]?.presence,
      )
    end

    def initialize(
      @token_file : String,
      @role_arn : String,
      @role_session_name : String? = nil,
      region : String? = nil,
      @use_fips : Bool? = nil,
      @use_dualstack : Bool? = nil,
      @sts_regional_endpoints : ::AWS::Config::RegionalEndpointMode = ::AWS::Config::RegionalEndpointMode::Regional,
      @sts_endpoint_url : String? = nil,
      @profile_ignore_configured_endpoint_urls : Bool = false,
      @ca_bundle : String? = nil,
    )
      # Without a region, use a default region in the role ARN's partition.
      @region = region || ::AWS::Auth.partition_default_region(role_arn) || "us-east-1"
    end

    def refresh
      @credentials = assume_role_with_web_identity
    end

    # Unsigned: the OIDC token is the authentication.
    private def sts_client : ::AWS::STS::Client
      @sts_client ||= ::AWS::STS::Client.new(
        ::AWS::Auth.build_sts_refresh_config(
          credentials_provider: AnonymousCredentials.new,
          region: @region,
          sts_regional_endpoints: @sts_regional_endpoints,
          use_fips: @use_fips,
          use_dualstack: @use_dualstack,
          endpoint_url: @sts_endpoint_url,
          profile_ignore_configured_endpoint_urls: @profile_ignore_configured_endpoint_urls,
          ca_bundle: @ca_bundle,
        )
      )
    end

    private def default_role_session_name : String
      # Random so concurrent refreshes never share a session name.
      "aws-crystal-web-identity-#{UUID.random}"
    end

    private def assume_role_with_web_identity : Credentials
      attempts = 0
      loop do
        attempts += 1
        # Re-read per attempt in case the token file was rotated.
        token = ::File.read(@token_file).strip
        input = ::AWS::STS::AssumeRoleWithWebIdentityRequest.new(
          role_arn: @role_arn,
          role_session_name: @role_session_name || default_role_session_name,
          web_identity_token: token,
        )
        begin
          response = sts_client.assume_role_with_web_identity(input)
          return ::AWS::Auth.credentials_from_sts_response(
            credentials: response.credentials,
            assumed_role_user_arn: response.assumed_role_user.try(&.arn),
            operation: "AssumeRoleWithWebIdentity",
          )
        rescue ex : ::AWS::STS::InvalidIdentityTokenException
          if attempts < IDENTITY_TOKEN_MAX_ATTEMPTS
            ::AWS::Auth.cancellable_sleep(self.class.identity_token_retry_delay)
            next
          end
          raise STSAuthenticationError.wrap("AssumeRoleWithWebIdentity", ex)
        rescue ex : ::AWS::STS::ServiceError
          raise STSAuthenticationError.wrap("AssumeRoleWithWebIdentity", ex)
        end
      end
    end
  end
end
