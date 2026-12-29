require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SSOOIDC
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `access_denied`.
    member error : ::String, "error"

    # A string that uniquely identifies a reason for the error.
    member reason : (AWS::SSOOIDC::AccessDeniedExceptionReason | ::String), "reason", converter: AWS::SSOOIDC::Converters::AccessDeniedExceptionReason

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOOIDC::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {KmsAccessDenied, "KMS_AccessDeniedException", ""},
  )

  struct AuthorizationPendingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `authorization_pending`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that a request to authorize a client with an access user
  # session token is pending.
  class AuthorizationPendingException < ServiceError
    json_error AuthorizationPendingExceptionPayload
  end

  # This structure contains Amazon Web Services-specific parameter
  # extensions and the [identity
  # context](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-overview.html).
  class AwsAdditionalDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The trusted context assertion is signed and encrypted by STS. It
    # provides access to `sts:identity_context` claim in the `idToken`
    # without JWT parsing
    #
    # Identity context comprises information that Amazon Web Services
    # services use to make authorization decisions when they receive
    # requests.
    member identity_context : ::String, "identityContext"

    define_shape_methods
  end

  class CreateTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier string for the client or application. This value
    # comes from the result of the RegisterClient API.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # A secret string generated for the client. This value should come from
    # the persisted result of the RegisterClient API.
    member client_secret : ::String, "clientSecret", required: true

    # **Required.**
    # Supports the following OAuth grant types: Authorization Code, Device
    # Code, and Refresh Token. Specify one of the following values,
    # depending on the grant type that you want:
    #
    # * Authorization Code - `authorization_code`
    #
    # * Device Code - `urn:ietf:params:oauth:grant-type:device_code`
    #
    # * Refresh Token - `refresh_token`
    member grant_type : ::String, "grantType", required: true

    # Used only when calling this API for the Device Code grant type. This
    # short-lived code is used to identify this authorization request. This
    # comes from the result of the StartDeviceAuthorization API.
    member device_code : ::String, "deviceCode"

    # Used only when calling this API for the Authorization Code grant type.
    # The short-lived code is used to identify this authorization request.
    member code : ::String, "code"

    # Used only when calling this API for the Refresh Token grant type. This
    # token is used to refresh short-lived tokens, such as the access token,
    # that might expire.
    #
    # For more information about the features and limitations of the current
    # IAM Identity Center OIDC implementation, see *Considerations for Using
    # this Guide* in the [IAM Identity Center OIDC API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/Welcome.html).
    member refresh_token : ::String, "refreshToken"

    # The list of scopes for which authorization is requested. This
    # parameter has no effect; the access token will always include all
    # scopes configured during client registration.
    member scope : ::Array(::String), "scope"

    # Used only when calling this API for the Authorization Code grant type.
    # This value specifies the location of the client or application that
    # has registered to receive the authorization code.
    member redirect_uri : ::String, "redirectUri"

    # Used only when calling this API for the Authorization Code grant type.
    # This value is generated by the client and presented to validate the
    # original code challenge value the client passed at authorization time.
    member code_verifier : ::String, "codeVerifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", device_code="
      @device_code.inspect(io)
      io << ", code="
      @code.inspect(io)
      io << ", refresh_token="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ", redirect_uri="
      @redirect_uri.inspect(io)
      io << ", code_verifier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A bearer token to access Amazon Web Services accounts and applications
    # assigned to a user.
    member access_token : ::String, "accessToken"

    # Used to notify the client that the returned token is an access token.
    # The supported token type is `Bearer`.
    member token_type : ::String, "tokenType"

    # Indicates the time in seconds when an access token will expire.
    member expires_in : ::Int32, "expiresIn", default: 0

    # A token that, if present, can be used to refresh a previously issued
    # access token that might have expired.
    #
    # For more information about the features and limitations of the current
    # IAM Identity Center OIDC implementation, see *Considerations for Using
    # this Guide* in the [IAM Identity Center OIDC API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/Welcome.html).
    member refresh_token : ::String, "refreshToken"

    # The `idToken` is not implemented or supported. For more information
    # about the features and limitations of the current IAM Identity Center
    # OIDC implementation, see *Considerations for Using this Guide* in the
    # [IAM Identity Center OIDC API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/Welcome.html).
    #
    # A JSON Web Token (JWT) that identifies who is associated with the
    # issued access token.
    member id_token : ::String, "idToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", token_type="
      @token_type.inspect(io)
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ", refresh_token="
      io << "[REDACTED]"
      io << ", id_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateTokenWithIAMRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier string for the client or application. This value
    # is an application ARN that has OAuth grants configured.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # Supports the following OAuth grant types: Authorization Code, Refresh
    # Token, JWT Bearer, and Token Exchange. Specify one of the following
    # values, depending on the grant type that you want:
    #
    # * Authorization Code - `authorization_code`
    #
    # * Refresh Token - `refresh_token`
    #
    # * JWT Bearer - `urn:ietf:params:oauth:grant-type:jwt-bearer`
    #
    # * Token Exchange - `urn:ietf:params:oauth:grant-type:token-exchange`
    member grant_type : ::String, "grantType", required: true

    # Used only when calling this API for the Authorization Code grant type.
    # This short-lived code is used to identify this authorization request.
    # The code is obtained through a redirect from IAM Identity Center to a
    # redirect URI persisted in the Authorization Code GrantOptions for the
    # application.
    member code : ::String, "code"

    # Used only when calling this API for the Refresh Token grant type. This
    # token is used to refresh short-lived tokens, such as the access token,
    # that might expire.
    #
    # For more information about the features and limitations of the current
    # IAM Identity Center OIDC implementation, see *Considerations for Using
    # this Guide* in the [IAM Identity Center OIDC API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/Welcome.html).
    member refresh_token : ::String, "refreshToken"

    # Used only when calling this API for the JWT Bearer grant type. This
    # value specifies the JSON Web Token (JWT) issued by a trusted token
    # issuer. To authorize a trusted token issuer, configure the JWT Bearer
    # GrantOptions for the application.
    member assertion : ::String, "assertion"

    # The list of scopes for which authorization is requested. The access
    # token that is issued is limited to the scopes that are granted. If the
    # value is not specified, IAM Identity Center authorizes all scopes
    # configured for the application, including the following default
    # scopes: `openid`, `aws`, `sts:identity_context`.
    member scope : ::Array(::String), "scope"

    # Used only when calling this API for the Authorization Code grant type.
    # This value specifies the location of the client or application that
    # has registered to receive the authorization code.
    member redirect_uri : ::String, "redirectUri"

    # Used only when calling this API for the Token Exchange grant type.
    # This value specifies the subject of the exchange. The value of the
    # subject token must be an access token issued by IAM Identity Center to
    # a different client or application. The access token must have
    # authorized scopes that indicate the requested application as a target
    # audience.
    member subject_token : ::String, "subjectToken"

    # Used only when calling this API for the Token Exchange grant type.
    # This value specifies the type of token that is passed as the subject
    # of the exchange. The following value is supported:
    #
    # * Access Token - `urn:ietf:params:oauth:token-type:access_token`
    member subject_token_type : ::String, "subjectTokenType"

    # Used only when calling this API for the Token Exchange grant type.
    # This value specifies the type of token that the requester can receive.
    # The following values are supported:
    #
    # * Access Token - `urn:ietf:params:oauth:token-type:access_token`
    #
    # * Refresh Token - `urn:ietf:params:oauth:token-type:refresh_token`
    member requested_token_type : ::String, "requestedTokenType"

    # Used only when calling this API for the Authorization Code grant type.
    # This value is generated by the client and presented to validate the
    # original code challenge value the client passed at authorization time.
    member code_verifier : ::String, "codeVerifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", code="
      @code.inspect(io)
      io << ", refresh_token="
      io << "[REDACTED]"
      io << ", assertion="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ", redirect_uri="
      @redirect_uri.inspect(io)
      io << ", subject_token="
      io << "[REDACTED]"
      io << ", subject_token_type="
      @subject_token_type.inspect(io)
      io << ", requested_token_type="
      @requested_token_type.inspect(io)
      io << ", code_verifier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateTokenWithIAMResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A bearer token to access Amazon Web Services accounts and applications
    # assigned to a user.
    member access_token : ::String, "accessToken"

    # Used to notify the requester that the returned token is an access
    # token. The supported token type is `Bearer`.
    member token_type : ::String, "tokenType"

    # Indicates the time in seconds when an access token will expire.
    member expires_in : ::Int32, "expiresIn", default: 0

    # A token that, if present, can be used to refresh a previously issued
    # access token that might have expired.
    #
    # For more information about the features and limitations of the current
    # IAM Identity Center OIDC implementation, see *Considerations for Using
    # this Guide* in the [IAM Identity Center OIDC API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/Welcome.html).
    member refresh_token : ::String, "refreshToken"

    # A JSON Web Token (JWT) that identifies the user associated with the
    # issued access token.
    member id_token : ::String, "idToken"

    # Indicates the type of tokens that are issued by IAM Identity Center.
    # The following values are supported:
    #
    # * Access Token - `urn:ietf:params:oauth:token-type:access_token`
    #
    # * Refresh Token - `urn:ietf:params:oauth:token-type:refresh_token`
    member issued_token_type : ::String, "issuedTokenType"

    # The list of scopes for which authorization is granted. The access
    # token that is issued is limited to the scopes that are granted.
    member scope : ::Array(::String), "scope"

    # A structure containing information from IAM Identity Center managed
    # user and group information.
    member aws_additional_details : AWS::SSOOIDC::AwsAdditionalDetails, "awsAdditionalDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", token_type="
      @token_type.inspect(io)
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ", refresh_token="
      io << "[REDACTED]"
      io << ", id_token="
      io << "[REDACTED]"
      io << ", issued_token_type="
      @issued_token_type.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ", aws_additional_details="
      @aws_additional_details.inspect(io)
      io << ">"
    end
  end

  struct ExpiredTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `expired_token`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that the token issued by the service is expired and is no
  # longer valid.
  class ExpiredTokenException < ServiceError
    json_error ExpiredTokenExceptionPayload
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `server_error`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that an error from the service occurred while trying to
  # process a request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload
  end

  struct InvalidClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `invalid_client`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that the `clientId` or `clientSecret` in the request is
  # invalid. For example, this can occur when a client sends an incorrect
  # `clientId` or an expired `clientSecret`.
  class InvalidClientException < ServiceError
    json_error InvalidClientExceptionPayload
  end

  struct InvalidClientMetadataExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `invalid_client_metadata`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that the client information sent in the request during
  # registration is invalid.
  class InvalidClientMetadataException < ServiceError
    json_error InvalidClientMetadataExceptionPayload
  end

  struct InvalidGrantExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `invalid_grant`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that a request contains an invalid grant. This can occur if a
  # client makes a CreateToken request with an invalid grant type.
  class InvalidGrantException < ServiceError
    json_error InvalidGrantExceptionPayload
  end

  struct InvalidRedirectUriExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `invalid_redirect_uri`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that one or more redirect URI in the request is not supported
  # for this operation.
  class InvalidRedirectUriException < ServiceError
    json_error InvalidRedirectUriExceptionPayload
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `invalid_request`.
    member error : ::String, "error"

    # A string that uniquely identifies a reason for the error.
    member reason : (AWS::SSOOIDC::InvalidRequestExceptionReason | ::String), "reason", converter: AWS::SSOOIDC::Converters::InvalidRequestExceptionReason

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that something is wrong with the input to the request. For
  # example, a required parameter might be missing or out of range.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOOIDC::InvalidRequestExceptionReason, InvalidRequestExceptionReason,
    {KmsKeyNotFound, "KMS_NotFoundException", ""},
    {KmsInvalidKeyUsage, "KMS_InvalidKeyUsageException", ""},
    {KmsInvalidState, "KMS_InvalidStateException", ""},
    {KmsDisabledKey, "KMS_DisabledException", ""},
  )

  struct InvalidRequestRegionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `invalid_request`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    # Indicates the IAM Identity Center endpoint which the requester may
    # call with this token.
    member endpoint : ::String, "endpoint"

    # Indicates the region which the requester may call with this token.
    member region : ::String, "region"

    define_shape_methods
  end

  # Indicates that a token provided as input to the request was issued by
  # and is only usable by calling IAM Identity Center endpoints in another
  # region.
  class InvalidRequestRegionException < ServiceError
    json_error InvalidRequestRegionExceptionPayload
  end

  struct InvalidScopeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `invalid_scope`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that the scope provided in the request is invalid.
  class InvalidScopeException < ServiceError
    json_error InvalidScopeExceptionPayload
  end

  class RegisterClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The friendly name of the client.
    member client_name : ::String, "clientName", required: true

    # **Required.**
    # The type of client. The service supports only `public` as a client
    # type. Anything other than public will be rejected by the service.
    member client_type : ::String, "clientType", required: true

    # The list of scopes that are defined by the client. Upon authorization,
    # this list is used to restrict permissions when granting an access
    # token.
    member scopes : ::Array(::String), "scopes"

    # The list of redirect URI that are defined by the client. At completion
    # of authorization, this list is used to restrict what locations the
    # user agent can be redirected back to.
    member redirect_uris : ::Array(::String), "redirectUris"

    # The list of OAuth 2.0 grant types that are defined by the client. This
    # list is used to restrict the token granting flows available to the
    # client. Supports the following OAuth 2.0 grant types: Authorization
    # Code, Device Code, and Refresh Token.
    #
    # * Authorization Code - `authorization_code`
    #
    # * Device Code - `urn:ietf:params:oauth:grant-type:device_code`
    #
    # * Refresh Token - `refresh_token`
    member grant_types : ::Array(::String), "grantTypes"

    # The IAM Identity Center Issuer URL associated with an instance of IAM
    # Identity Center. This value is needed for user access to resources
    # through the client.
    member issuer_url : ::String, "issuerUrl"

    # This IAM Identity Center application ARN is used to define
    # administrator-managed configuration for public client access to
    # resources. At authorization, the scopes, grants, and redirect URI
    # available to this client will be restricted by this application
    # resource.
    member entitled_application_arn : ::String, "entitledApplicationArn"

    define_shape_methods
  end

  class RegisterClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier string for each client. This client uses this
    # identifier to get authenticated by the service in subsequent calls.
    member client_id : ::String, "clientId"

    # A secret string generated for the client. The client will use this
    # string to get authenticated by the service in subsequent calls.
    member client_secret : ::String, "clientSecret"

    # Indicates the time at which the `clientId` and `clientSecret` were
    # issued.
    member client_id_issued_at : ::Int64, "clientIdIssuedAt", default: 0_i64

    # Indicates the time at which the `clientId` and `clientSecret` will
    # become invalid.
    member client_secret_expires_at : ::Int64, "clientSecretExpiresAt", default: 0_i64

    # An endpoint that the client can use to request authorization.
    member authorization_endpoint : ::String, "authorizationEndpoint"

    # An endpoint that the client can use to create tokens.
    member token_endpoint : ::String, "tokenEndpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", client_id_issued_at="
      @client_id_issued_at.inspect(io)
      io << ", client_secret_expires_at="
      @client_secret_expires_at.inspect(io)
      io << ", authorization_endpoint="
      @authorization_endpoint.inspect(io)
      io << ", token_endpoint="
      @token_endpoint.inspect(io)
      io << ">"
    end
  end

  struct SlowDownExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be `slow_down`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that the client is making the request too frequently and is
  # more than the service can handle.
  class SlowDownException < ServiceError
    json_error SlowDownExceptionPayload
  end

  class StartDeviceAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier string for the client that is registered with
    # IAM Identity Center. This value should come from the persisted result
    # of the RegisterClient API operation.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # A secret string that is generated for the client. This value should
    # come from the persisted result of the RegisterClient API operation.
    member client_secret : ::String, "clientSecret", required: true

    # **Required.**
    # The URL for the Amazon Web Services access portal. For more
    # information, see [Using the Amazon Web Services access
    # portal](https://docs.aws.amazon.com/singlesignon/latest/userguide/using-the-portal.html)
    # in the *IAM Identity Center User Guide*.
    member start_url : ::String, "startUrl", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", start_url="
      @start_url.inspect(io)
      io << ">"
    end
  end

  class StartDeviceAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short-lived code that is used by the device when polling for a
    # session token.
    member device_code : ::String, "deviceCode"

    # A one-time user verification code. This is needed to authorize an
    # in-use device.
    member user_code : ::String, "userCode"

    # The URI of the verification page that takes the `userCode` to
    # authorize the device.
    member verification_uri : ::String, "verificationUri"

    # An alternate URL that the client can use to automatically launch a
    # browser. This process skips the manual step in which the user visits
    # the verification page and enters their code.
    member verification_uri_complete : ::String, "verificationUriComplete"

    # Indicates the number of seconds in which the verification code will
    # become invalid.
    member expires_in : ::Int32, "expiresIn", default: 0

    # Indicates the number of seconds the client must wait between attempts
    # when polling for a session.
    member interval : ::Int32, "interval", default: 0

    define_shape_methods
  end

  struct UnauthorizedClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `unauthorized_client`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that the client is not currently authorized to make the
  # request. This can happen when a `clientId` is not issued for a public
  # client.
  class UnauthorizedClientException < ServiceError
    json_error UnauthorizedClientExceptionPayload
  end

  struct UnsupportedGrantTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single error code. For this exception the value will be
    # `unsupported_grant_type`.
    member error : ::String, "error"

    # Human-readable text providing additional information, used to assist
    # the client developer in understanding the error that occurred.
    member error_description : ::String, "error_description"

    define_shape_methods
  end

  # Indicates that the grant type in the request is not supported by the
  # service.
  class UnsupportedGrantTypeException < ServiceError
    json_error UnsupportedGrantTypeExceptionPayload
  end
end
