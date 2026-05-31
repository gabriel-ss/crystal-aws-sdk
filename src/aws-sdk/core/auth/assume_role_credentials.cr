require "uuid"
# The STS entry point, not `STS/client`: it also requires shapes and endpoint rules.
require "../../sts"

module AWS::Auth
  # Credentials from STS AssumeRole, called through `AWS::STS::Client` signed
  # with the source provider. `policy` is a session-policy JSON string.
  class AssumeRoleCredentials
    include CredentialProviderWithRefresh

    @credentials : Credentials?
    @sts_client : ::AWS::STS::Client?

    # Writable so a `before_refresh` callback can change them between refreshes.
    property role_session_name : String?
    property duration : Time::Span?
    property policy : String?
    property external_id : String?
    property mfa_token_code : String?

    # No background refresh with an MFA device: `before_refresh` may prompt
    # for an OTP, which must happen on a request's fiber. Other
    # `before_refresh` uses are non-interactive and keep background refresh.
    def async_refresh? : Bool
      @mfa_serial.nil?
    end

    def initialize(
      @region : String,
      @source_credential_provider : CredentialProvider,
      @role_arn : String,
      @role_session_name : String? = nil,
      @duration : Time::Span? = nil,
      @policy : String? = nil,
      # Required when the role's trust policy demands an `ExternalId`.
      @external_id : String? = nil,
      # MFA device ARN and OTP; STS needs both. OTPs expire in about 30s, so
      # long-lived sessions need a `before_refresh` that sets a fresh code.
      @mfa_serial : String? = nil,
      @mfa_token_code : String? = nil,
      # Called with `self` before every refresh, including the first, to
      # update the writable fields above (as Ruby's `before_refresh`).
      # Exceptions propagate.
      @before_refresh : Proc(AssumeRoleCredentials, Nil)? = nil,
      # The remaining options configure the STS client, from the profile.
      @use_fips : Bool? = nil,
      @use_dualstack : Bool? = nil,
      @sts_regional_endpoints : ::AWS::Config::RegionalEndpointMode = ::AWS::Config::RegionalEndpointMode::Regional,
      @sts_endpoint_url : String? = nil,
      @profile_ignore_configured_endpoint_urls : Bool = false,
      @ca_bundle : String? = nil,
    )
    end

    def refresh
      @credentials = assume_role
    end

    # Built on first refresh and reused, keeping its pooled connections.
    private def sts_client : ::AWS::STS::Client
      @sts_client ||= ::AWS::STS::Client.new(
        ::AWS::Auth.build_sts_refresh_config(
          credentials_provider: @source_credential_provider,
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

    # Random so concurrent refreshes never share a session name.
    private def default_role_session_name : String
      "aws-crystal-session-#{UUID.random}"
    end

    private def assume_role : Credentials
      @before_refresh.try(&.call(self))
      # STS's own error for a missing token code is opaque; fail early as Go does.
      if @mfa_serial && @mfa_token_code.nil? && @before_refresh.nil?
        raise ::AWS::Error.new(
          "AssumeRole with mfa_serial=#{@mfa_serial.inspect} requires a token source: pass `mfa_token_code:` at construction, or set `before_refresh:` to rotate the code on each refresh. STS would reject this request with an unactionable `SerialNumber ... is required` error."
        )
      end
      input = ::AWS::STS::AssumeRoleRequest.new(
        role_arn: @role_arn,
        role_session_name: @role_session_name || default_role_session_name,
        duration_seconds: @duration.try(&.total_seconds.to_i32),
        policy: @policy,
        external_id: @external_id,
        serial_number: @mfa_serial,
        token_code: @mfa_token_code,
      )
      response = sts_client.assume_role(input)
      ::AWS::Auth.credentials_from_sts_response(
        credentials: response.credentials,
        assumed_role_user_arn: response.assumed_role_user.try(&.arn),
        operation: "AssumeRole",
      )
    rescue ex : ::AWS::STS::ServiceError
      raise STSAuthenticationError.wrap("AssumeRole", ex)
    end
  end
end
