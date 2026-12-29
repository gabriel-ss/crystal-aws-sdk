require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SSOOIDC
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("oidc", config, signing_name: "sso-oauth", sdk_id: "SSO OIDC")
    end

    # Creates and returns access and refresh tokens for clients that are
    # authenticated using client secrets. The access token can be used to
    # fetch short-lived credentials for the assigned AWS accounts or to
    # access application APIs using `bearer` authentication.
    rest_operation create_token, "CreateToken", ::AWS::SSOOIDC::CreateTokenRequest, ::AWS::SSOOIDC::CreateTokenResponse, "POST", "/token",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AuthorizationPendingException, ExpiredTokenException, InternalServerException, InvalidClientException, InvalidGrantException, InvalidRequestException, InvalidScopeException, SlowDownException, UnauthorizedClientException, UnsupportedGrantTypeException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Creates and returns access and refresh tokens for authorized client
    # applications that are authenticated using any IAM entity, such as a
    # service role or user. These tokens might contain defined scopes that
    # specify permissions such as `read:profile` or `write:data`. Through
    # downscoping, you can use the scopes parameter to request tokens with
    # reduced permissions compared to the original client application's
    # permissions or, if applicable, the refresh token's scopes. The access
    # token can be used to fetch short-lived credentials for the assigned
    # Amazon Web Services accounts or to access application APIs using
    # `bearer` authentication.
    #
    # **Note:**
    #
    # This API is used with Signature Version 4. For more information, see
    # [Amazon Web Services Signature Version 4 for API
    # Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_sigv.html).
    rest_operation create_token_with_iam, "CreateTokenWithIAM", ::AWS::SSOOIDC::CreateTokenWithIAMRequest, ::AWS::SSOOIDC::CreateTokenWithIAMResponse, "POST", "/token?aws_iam=t",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AuthorizationPendingException, ExpiredTokenException, InternalServerException, InvalidClientException, InvalidGrantException, InvalidRequestException, InvalidRequestRegionException, InvalidScopeException, SlowDownException, UnauthorizedClientException, UnsupportedGrantTypeException],
      traits: {response_contains_sensitive: true}

    # Registers a public client with IAM Identity Center. This allows
    # clients to perform authorization using the authorization
    # code grant with Proof Key for Code Exchange (PKCE) or the device
    # code grant.
    rest_operation register_client, "RegisterClient", ::AWS::SSOOIDC::RegisterClientRequest, ::AWS::SSOOIDC::RegisterClientResponse, "POST", "/client/register",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidClientMetadataException, InvalidRedirectUriException, InvalidRequestException, InvalidScopeException, SlowDownException, UnsupportedGrantTypeException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Initiates device authorization by requesting a pair of verification
    # codes from the authorization service.
    rest_operation start_device_authorization, "StartDeviceAuthorization", ::AWS::SSOOIDC::StartDeviceAuthorizationRequest, ::AWS::SSOOIDC::StartDeviceAuthorizationResponse, "POST", "/device_authorization",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidClientException, InvalidRequestException, SlowDownException, UnauthorizedClientException],
      traits: {unsigned: true}

    OPERATIONS = {
      {name: :create_token, input: CreateTokenRequest, output: CreateTokenResponse, kind: :request},
      {name: :create_token_with_iam, input: CreateTokenWithIAMRequest, output: CreateTokenWithIAMResponse, kind: :request},
      {name: :register_client, input: RegisterClientRequest, output: RegisterClientResponse, kind: :request},
      {name: :start_device_authorization, input: StartDeviceAuthorizationRequest, output: StartDeviceAuthorizationResponse, kind: :request},
    }
  end
end
