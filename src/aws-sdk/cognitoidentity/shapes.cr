require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CognitoIdentity
  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentity::AmbiguousRoleResolutionType, AmbiguousRoleResolutionType,
    {AuthenticatedRole, "AuthenticatedRole", ""},
    {Deny, "Deny", ""},
  )

  # A provider representing an Amazon Cognito user pool and its client ID.
  class CognitoIdentityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The provider name for an Amazon Cognito user pool. For example,
    # `cognito-idp.us-east-1.amazonaws.com/us-east-1_123456789`.
    member provider_name : ::String, "ProviderName"

    # The client ID for the Amazon Cognito user pool.
    member client_id : ::String, "ClientId"

    # TRUE if server-side token validation is enabled for the identity
    # provider’s token.
    #
    # Once you set `ServerSideTokenCheck` to TRUE for an identity pool, that
    # identity pool will check with the integrated user pools to make sure
    # that the user has not been globally signed out or deleted before the
    # identity pool provides an OIDC token or Amazon Web Services
    # credentials for the user.
    #
    # If the user is signed out or deleted, the identity pool will return a
    # 400 Not Authorized error.
    member server_side_token_check : ::Bool, "ServerSideTokenCheck"

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned by a ConcurrentModificationException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown if there are parallel requests to modify a resource.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  # Input to the CreateIdentityPool action.
  class CreateIdentityPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string that you provide.
    member identity_pool_name : ::String, "IdentityPoolName", required: true

    # **Required.**
    # TRUE if the identity pool supports unauthenticated logins.
    member allow_unauthenticated_identities : ::Bool, "AllowUnauthenticatedIdentities", required: true

    # Enables or disables the Basic (Classic) authentication flow. For more
    # information, see [Identity Pools (Federated Identities) Authentication
    # Flow](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flow.html)
    # in the *Amazon Cognito Developer Guide*.
    member allow_classic_flow : ::Bool, "AllowClassicFlow"

    # Optional key:value pairs mapping provider names to provider app IDs.
    member supported_login_providers : ::Hash(::String, ::String), "SupportedLoginProviders"

    # The "domain" by which Cognito will refer to your users. This name acts
    # as a placeholder that allows your backend and the Cognito service to
    # communicate about the developer provider. For the
    # `DeveloperProviderName`, you can use letters as well as period (`.`),
    # underscore (`_`), and dash (`-`).
    #
    # Once you have set a developer provider name, you cannot change it.
    # Please take care in setting this parameter.
    member developer_provider_name : ::String, "DeveloperProviderName"

    # The Amazon Resource Names (ARN) of the OpenID Connect providers.
    member open_id_connect_provider_ar_ns : ::Array(::String), "OpenIdConnectProviderARNs"

    # An array of Amazon Cognito user pools and their client IDs.
    member cognito_identity_providers : ::Array(AWS::CognitoIdentity::CognitoIdentityProvider), "CognitoIdentityProviders"

    # An array of Amazon Resource Names (ARNs) of the SAML provider for your
    # identity pool.
    member saml_provider_ar_ns : ::Array(::String), "SamlProviderARNs"

    # Tags to assign to the identity pool. A tag is a label that you can
    # apply to identity pools to categorize and manage them in different
    # ways, such as by purpose, owner, environment, or other criteria.
    member identity_pool_tags : ::Hash(::String, ::String), "IdentityPoolTags"

    define_shape_methods
  end

  # Credentials for the provided identity ID.
  class Credentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Access Key portion of the credentials.
    member access_key_id : ::String, "AccessKeyId"

    # The Secret Access Key portion of the credentials
    member secret_key : ::String, "SecretKey"

    # The Session Token portion of the credentials
    member session_token : ::String, "SessionToken"

    # The date at which these credentials will expire.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      @access_key_id.inspect(io)
      io << ", secret_key="
      io << "[REDACTED]"
      io << ", session_token="
      @session_token.inspect(io)
      io << ", expiration="
      @expiration.inspect(io)
      io << ">"
    end
  end

  # Input to the `DeleteIdentities` action.
  class DeleteIdentitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of 1-60 identities that you want to delete.
    member identity_ids_to_delete : ::Array(::String), "IdentityIdsToDelete", required: true

    define_shape_methods
  end

  # Returned in response to a successful `DeleteIdentities` operation.
  class DeleteIdentitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of UnprocessedIdentityId objects, each of which contains an
    # ErrorCode and IdentityId.
    member unprocessed_identity_ids : ::Array(AWS::CognitoIdentity::UnprocessedIdentityId), "UnprocessedIdentityIds"

    define_shape_methods
  end

  # Input to the DeleteIdentityPool action.
  class DeleteIdentityPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    define_shape_methods
  end

  # Input to the `DescribeIdentity` action.
  class DescribeIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId", required: true

    define_shape_methods
  end

  # Input to the DescribeIdentityPool action.
  class DescribeIdentityPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    define_shape_methods
  end

  struct DeveloperUserAlreadyRegisteredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This developer user identifier is already registered with Cognito.
    member message : ::String, "message"

    define_shape_methods
  end

  # The provided developer user identifier is already registered with
  # Cognito under a different identity ID.
  class DeveloperUserAlreadyRegisteredException < ServiceError
    json_error DeveloperUserAlreadyRegisteredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentity::ErrorCode, ErrorCode,
    {AccessDenied, "AccessDenied", ""},
    {InternalServerError, "InternalServerError", ""},
  )

  struct ExternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned by an ExternalServiceException
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception thrown when a dependent service such as Facebook or Twitter
  # is not responding
  class ExternalServiceException < ServiceError
    json_error ExternalServiceExceptionPayload, message: message, message_key: "message"
  end

  # Input to the `GetCredentialsForIdentity` action.
  class GetCredentialsForIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId", required: true

    # A set of optional name-value pairs that map provider names to provider
    # tokens. The name-value pair will follow the syntax "provider_name":
    # "provider_user_identifier".
    #
    # Logins should not be specified when trying to get credentials for an
    # unauthenticated identity.
    #
    # The Logins parameter is required when using identities associated with
    # external identity providers such as Facebook. For examples of `Logins`
    # maps, see the code examples in the [External Identity
    # Providers](https://docs.aws.amazon.com/cognito/latest/developerguide/external-identity-providers.html)
    # section of the Amazon Cognito Developer Guide.
    member logins : ::Hash(::String, ::String), "Logins"

    # The Amazon Resource Name (ARN) of the role to be assumed when multiple
    # roles were received in the token from the identity provider. For
    # example, a SAML-based identity provider. This parameter is optional
    # for identity providers that do not support role customization.
    member custom_role_arn : ::String, "CustomRoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_id="
      @identity_id.inspect(io)
      io << ", logins="
      io << "[REDACTED]"
      io << ", custom_role_arn="
      @custom_role_arn.inspect(io)
      io << ">"
    end
  end

  # Returned in response to a successful `GetCredentialsForIdentity`
  # operation.
  class GetCredentialsForIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    # Credentials for the provided identity ID.
    member credentials : AWS::CognitoIdentity::Credentials, "Credentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_id="
      @identity_id.inspect(io)
      io << ", credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input to the GetId action.
  class GetIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A standard Amazon Web Services account ID (9+ digits).
    member account_id : ::String, "AccountId"

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # A set of optional name-value pairs that map provider names to provider
    # tokens. The available provider names for `Logins` are as follows:
    #
    # - Facebook: `graph.facebook.com`
    # - Amazon Cognito user pool: `cognito-idp..amazonaws.com/`, for
    #   example, `cognito-idp.us-east-1.amazonaws.com/us-east-1_123456789`.
    # - Google: `accounts.google.com`
    # - Amazon: `www.amazon.com`
    # - Twitter: `api.twitter.com`
    # - Digits: `www.digits.com`
    member logins : ::Hash(::String, ::String), "Logins"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", identity_pool_id="
      @identity_pool_id.inspect(io)
      io << ", logins="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Returned in response to a GetId request.
  class GetIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    define_shape_methods
  end

  # Input to the `GetIdentityPoolRoles` action.
  class GetIdentityPoolRolesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    define_shape_methods
  end

  # Returned in response to a successful `GetIdentityPoolRoles` operation.
  class GetIdentityPoolRolesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId"

    # The map of roles associated with this pool. Currently only
    # authenticated and unauthenticated roles are supported.
    member roles : ::Hash(::String, ::String), "Roles"

    # How users for a specific identity provider are to mapped to roles.
    # This is a String-to-RoleMapping object map. The string identifies the
    # identity provider, for example, `graph.facebook.com` or
    # `cognito-idp.us-east-1.amazonaws.com/us-east-1_abcdefghi:app_client_id`.
    member role_mappings : ::Hash(::String, AWS::CognitoIdentity::RoleMapping), "RoleMappings"

    define_shape_methods
  end

  # Input to the `GetOpenIdTokenForDeveloperIdentity` action.
  class GetOpenIdTokenForDeveloperIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    # **Required.**
    # A set of optional name-value pairs that map provider names to provider
    # tokens. Each name-value pair represents a user from a public provider
    # or developer provider. If the user is from a developer provider, the
    # name-value pair will follow the syntax `"developer_provider_name":
    # "developer_user_identifier"`. The developer provider is the "domain"
    # by which Cognito will refer to your users; you provided this domain
    # while creating/updating the identity pool. The developer user
    # identifier is an identifier from your backend that uniquely identifies
    # a user. When you create an identity pool, you can specify the
    # supported logins.
    member logins : ::Hash(::String, ::String), "Logins", required: true

    # Use this operation to configure attribute mappings for custom
    # providers.
    member principal_tags : ::Hash(::String, ::String), "PrincipalTags"

    # The expiration time of the token, in seconds. You can specify a custom
    # expiration time for the token so that you can cache it. If you don't
    # provide an expiration time, the token is valid for 15 minutes. You can
    # exchange the token with Amazon STS for temporary Amazon Web Services
    # credentials, which are valid for a maximum of one hour. The maximum
    # token duration you can set is 24 hours. You should take care in
    # setting the expiration time for a token, as there are significant
    # security implications: an attacker could use a leaked token to access
    # your Amazon Web Services resources for the token's duration.
    #
    # **Note:**
    #
    # Please provide for a small grace period, usually no more than 5
    # minutes, to account for clock skew.
    member token_duration : ::Int64, "TokenDuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_pool_id="
      @identity_pool_id.inspect(io)
      io << ", identity_id="
      @identity_id.inspect(io)
      io << ", logins="
      io << "[REDACTED]"
      io << ", principal_tags="
      @principal_tags.inspect(io)
      io << ", token_duration="
      @token_duration.inspect(io)
      io << ">"
    end
  end

  # Returned in response to a successful
  # `GetOpenIdTokenForDeveloperIdentity` request.
  class GetOpenIdTokenForDeveloperIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    # An OpenID token.
    member token : ::String, "Token"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_id="
      @identity_id.inspect(io)
      io << ", token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input to the GetOpenIdToken action.
  class GetOpenIdTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId", required: true

    # A set of optional name-value pairs that map provider names to provider
    # tokens. When using graph.facebook.com and www.amazon.com, supply the
    # access_token returned from the provider's authflow. For
    # accounts.google.com, an Amazon Cognito user pool provider, or any
    # other OpenID Connect provider, always include the `id_token`.
    member logins : ::Hash(::String, ::String), "Logins"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_id="
      @identity_id.inspect(io)
      io << ", logins="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Returned in response to a successful GetOpenIdToken request.
  class GetOpenIdTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier in the format REGION:GUID. Note that the
    # IdentityId returned may not match the one passed on input.
    member identity_id : ::String, "IdentityId"

    # An OpenID token, valid for 10 minutes.
    member token : ::String, "Token"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_id="
      @identity_id.inspect(io)
      io << ", token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPrincipalTagAttributeMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # You can use this operation to get the ID of the Identity Pool you
    # setup attribute mappings for.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # **Required.**
    # You can use this operation to get the provider name.
    member identity_provider_name : ::String, "IdentityProviderName", required: true

    define_shape_methods
  end

  class GetPrincipalTagAttributeMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # You can use this operation to get the ID of the Identity Pool you
    # setup attribute mappings for.
    member identity_pool_id : ::String, "IdentityPoolId"

    # You can use this operation to get the provider name.
    member identity_provider_name : ::String, "IdentityProviderName"

    # You can use this operation to list
    member use_defaults : ::Bool, "UseDefaults"

    # You can use this operation to add principal tags. The
    # `PrincipalTags`operation enables you to reference user attributes in
    # your IAM permissions policy.
    member principal_tags : ::Hash(::String, ::String), "PrincipalTags"

    define_shape_methods
  end

  # A description of the identity.
  class IdentityDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    # The provider names.
    member logins : ::Array(::String), "Logins"

    # Date on which the identity was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # Date on which the identity was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object representing an Amazon Cognito identity pool.
  class IdentityPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # **Required.**
    # A string that you provide.
    member identity_pool_name : ::String, "IdentityPoolName", required: true

    # **Required.**
    # TRUE if the identity pool supports unauthenticated logins.
    member allow_unauthenticated_identities : ::Bool, "AllowUnauthenticatedIdentities", required: true

    # Enables or disables the Basic (Classic) authentication flow. For more
    # information, see [Identity Pools (Federated Identities) Authentication
    # Flow](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flow.html)
    # in the *Amazon Cognito Developer Guide*.
    member allow_classic_flow : ::Bool, "AllowClassicFlow"

    # Optional key:value pairs mapping provider names to provider app IDs.
    member supported_login_providers : ::Hash(::String, ::String), "SupportedLoginProviders"

    # The "domain" by which Cognito will refer to your users.
    member developer_provider_name : ::String, "DeveloperProviderName"

    # The ARNs of the OpenID Connect providers.
    member open_id_connect_provider_ar_ns : ::Array(::String), "OpenIdConnectProviderARNs"

    # A list representing an Amazon Cognito user pool and its client ID.
    member cognito_identity_providers : ::Array(AWS::CognitoIdentity::CognitoIdentityProvider), "CognitoIdentityProviders"

    # An array of Amazon Resource Names (ARNs) of the SAML provider for your
    # identity pool.
    member saml_provider_ar_ns : ::Array(::String), "SamlProviderARNs"

    # The tags that are assigned to the identity pool. A tag is a label that
    # you can apply to identity pools to categorize and manage them in
    # different ways, such as by purpose, owner, environment, or other
    # criteria.
    member identity_pool_tags : ::Hash(::String, ::String), "IdentityPoolTags"

    define_shape_methods
  end

  # A description of the identity pool.
  class IdentityPoolShortDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId"

    # A string that you provide.
    member identity_pool_name : ::String, "IdentityPoolName"

    define_shape_methods
  end

  struct InternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned by an InternalErrorException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when the service encounters an error during processing the
  # request.
  class InternalErrorException < ServiceError
    json_error InternalErrorExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidIdentityPoolConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned for an
    # `InvalidIdentityPoolConfigurationException`
    member message : ::String, "message"

    define_shape_methods
  end

  # If you provided authentication information in the request, the identity
  # pool has no authenticated role configured, or STS returned an error
  # response to the request to assume the authenticated role from the
  # identity pool. If you provided no authentication information in the
  # request, the identity pool has no unauthenticated role configured, or
  # STS returned an error response to the request to assume the
  # unauthenticated role from the identity pool.
  #
  # Your role trust policy must grant `AssumeRoleWithWebIdentity`
  # permissions to `cognito-identity.amazonaws.com`.
  class InvalidIdentityPoolConfigurationException < ServiceError
    json_error InvalidIdentityPoolConfigurationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned by an InvalidParameterException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown for missing or bad input parameter(s).
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned by a LimitExceededException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when the total number of user pools has exceeded a preset limit.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Input to the ListIdentities action.
  class ListIdentitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # **Required.**
    # The maximum number of identities to return.
    member max_results : ::Int32, "MaxResults", required: true

    # A pagination token.
    member next_token : ::String, "NextToken"

    # An optional boolean parameter that allows you to hide disabled
    # identities. If omitted, the ListIdentities API will include disabled
    # identities in the response.
    member hide_disabled : ::Bool, "HideDisabled"

    define_shape_methods
  end

  # The response to a ListIdentities request.
  class ListIdentitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId"

    # An object containing a set of identities and associated mappings.
    member identities : ::Array(AWS::CognitoIdentity::IdentityDescription), "Identities"

    # A pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input to the ListIdentityPools action.
  class ListIdentityPoolsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum number of identities to return.
    member max_results : ::Int32, "MaxResults", required: true

    # A pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The result of a successful ListIdentityPools action.
  class ListIdentityPoolsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identity pools returned by the ListIdentityPools action.
    member identity_pools : ::Array(AWS::CognitoIdentity::IdentityPoolShortDescription), "IdentityPools"

    # A pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the identity pool that the tags are
    # assigned to.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags that are assigned to the identity pool.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Input to the `LookupDeveloperIdentityInput` action.
  class LookupDeveloperIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    # A unique ID used by your backend authentication process to identify a
    # user. Typically, a developer identity provider would issue many
    # developer user identifiers, in keeping with the number of users.
    member developer_user_identifier : ::String, "DeveloperUserIdentifier"

    # The maximum number of identities to return.
    member max_results : ::Int32, "MaxResults"

    # A pagination token. The first call you make will have `NextToken` set
    # to null. After that the service will return `NextToken` values as
    # needed. For example, let's say you make a request with `MaxResults`
    # set to 10, and there are 20 matches in the database. The service will
    # return a pagination token as a part of the response. This token can be
    # used to call the API again and get results starting from the 11th
    # match.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returned in response to a successful `LookupDeveloperIdentity` action.
  class LookupDeveloperIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    # This is the list of developer user identifiers associated with an
    # identity ID. Cognito supports the association of multiple developer
    # user identifiers with an identity ID.
    member developer_user_identifier_list : ::Array(::String), "DeveloperUserIdentifierList"

    # A pagination token. The first call you make will have `NextToken` set
    # to null. After that the service will return `NextToken` values as
    # needed. For example, let's say you make a request with `MaxResults`
    # set to 10, and there are 20 matches in the database. The service will
    # return a pagination token as a part of the response. This token can be
    # used to call the API again and get results starting from the 11th
    # match.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A rule that maps a claim name, a claim value, and a match type to a role
  # ARN.
  class MappingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The claim name that must be present in the token, for example,
    # "isAdmin" or "paid".
    member claim : ::String, "Claim", required: true

    # **Required.**
    # The match condition that specifies how closely the claim value in the
    # IdP token must match `Value`.
    member match_type : (AWS::CognitoIdentity::MappingRuleMatchType | ::String), "MatchType", converter: AWS::CognitoIdentity::Converters::MappingRuleMatchType, required: true

    # **Required.**
    # A brief string that the claim must match, for example, "paid" or
    # "yes".
    member value : ::String, "Value", required: true

    # **Required.**
    # The role ARN.
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentity::MappingRuleMatchType, MappingRuleMatchType,
    {Equals, "Equals", ""},
    {Contains, "Contains", ""},
    {StartsWith, "StartsWith", ""},
    {NotEqual, "NotEqual", ""},
  )

  # Input to the `MergeDeveloperIdentities` action.
  class MergeDeveloperIdentitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # User identifier for the source user. The value should be a
    # `DeveloperUserIdentifier`.
    member source_user_identifier : ::String, "SourceUserIdentifier", required: true

    # **Required.**
    # User identifier for the destination user. The value should be a
    # `DeveloperUserIdentifier`.
    member destination_user_identifier : ::String, "DestinationUserIdentifier", required: true

    # **Required.**
    # The "domain" by which Cognito will refer to your users. This is a
    # (pseudo) domain name that you provide while creating an identity pool.
    # This name acts as a placeholder that allows your backend and the
    # Cognito service to communicate about the developer provider. For the
    # `DeveloperProviderName`, you can use letters as well as period (.),
    # underscore (_), and dash (-).
    member developer_provider_name : ::String, "DeveloperProviderName", required: true

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    define_shape_methods
  end

  # Returned in response to a successful `MergeDeveloperIdentities` action.
  class MergeDeveloperIdentitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    define_shape_methods
  end

  struct NotAuthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned by a NotAuthorizedException
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when a user is not authorized to access the requested resource.
  class NotAuthorizedException < ServiceError
    json_error NotAuthorizedExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned by a ResourceConflictException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when a user tries to use a login which is already linked to
  # another account.
  class ResourceConflictException < ServiceError
    json_error ResourceConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned by a ResourceNotFoundException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when the requested resource (for example, a dataset or record)
  # does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A role mapping.
  class RoleMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The role mapping type. Token will use `cognito:roles` and
    # `cognito:preferred_role` claims from the Cognito identity provider
    # token to map groups to roles. Rules will attempt to match claims from
    # the token to map to a role.
    member type_ : (AWS::CognitoIdentity::RoleMappingType | ::String), "Type", converter: AWS::CognitoIdentity::Converters::RoleMappingType, required: true

    # If you specify Token or Rules as the `Type`, `AmbiguousRoleResolution`
    # is required.
    #
    # Specifies the action to be taken if either no rules match the claim
    # value for the `Rules` type, or there is no `cognito:preferred_role`
    # claim and there are multiple `cognito:roles` matches for the `Token`
    # type.
    member ambiguous_role_resolution : (AWS::CognitoIdentity::AmbiguousRoleResolutionType | ::String), "AmbiguousRoleResolution", converter: AWS::CognitoIdentity::Converters::AmbiguousRoleResolutionType

    # The rules to be used for mapping users to roles.
    #
    # If you specify Rules as the role mapping type, `RulesConfiguration` is
    # required.
    member rules_configuration : AWS::CognitoIdentity::RulesConfigurationType, "RulesConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentity::RoleMappingType, RoleMappingType,
    {Token, "Token", ""},
    {Rules, "Rules", ""},
  )

  # A container for rules.
  class RulesConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of rules. You can specify up to 25 rules per identity
    # provider.
    #
    # Rules are evaluated in order. The first one to match specifies the
    # role.
    member rules : ::Array(AWS::CognitoIdentity::MappingRule), "Rules", required: true

    define_shape_methods
  end

  # Input to the `SetIdentityPoolRoles` action.
  class SetIdentityPoolRolesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # **Required.**
    # The map of roles associated with this pool. For a given role, the key
    # will be either "authenticated" or "unauthenticated" and the value will
    # be the Role ARN.
    member roles : ::Hash(::String, ::String), "Roles", required: true

    # How users for a specific identity provider are to mapped to roles.
    # This is a string to RoleMapping object map. The string identifies the
    # identity provider, for example, `graph.facebook.com` or
    # `cognito-idp.us-east-1.amazonaws.com/us-east-1_abcdefghi:app_client_id`.
    #
    # Up to 25 rules can be specified per identity provider.
    member role_mappings : ::Hash(::String, AWS::CognitoIdentity::RoleMapping), "RoleMappings"

    define_shape_methods
  end

  class SetPrincipalTagAttributeMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Identity Pool you want to set attribute mappings for.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # **Required.**
    # The provider name you want to use for attribute mappings.
    member identity_provider_name : ::String, "IdentityProviderName", required: true

    # You can use this operation to use default (username and clientID)
    # attribute mappings.
    member use_defaults : ::Bool, "UseDefaults"

    # You can use this operation to add principal tags.
    member principal_tags : ::Hash(::String, ::String), "PrincipalTags"

    define_shape_methods
  end

  class SetPrincipalTagAttributeMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Identity Pool you want to set attribute mappings for.
    member identity_pool_id : ::String, "IdentityPoolId"

    # The provider name you want to use for attribute mappings.
    member identity_provider_name : ::String, "IdentityProviderName"

    # You can use this operation to select default (username and clientID)
    # attribute mappings.
    member use_defaults : ::Bool, "UseDefaults"

    # You can use this operation to add principal tags. The
    # `PrincipalTags`operation enables you to reference user attributes in
    # your IAM permissions policy.
    member principal_tags : ::Hash(::String, ::String), "PrincipalTags"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the identity pool.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to assign to the identity pool.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message returned by a TooManyRequestsException
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when a request is throttled.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  # Input to the `UnlinkDeveloperIdentity` action.
  class UnlinkDeveloperIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId", required: true

    # **Required.**
    # An identity pool ID in the format REGION:GUID.
    member identity_pool_id : ::String, "IdentityPoolId", required: true

    # **Required.**
    # The "domain" by which Cognito will refer to your users.
    member developer_provider_name : ::String, "DeveloperProviderName", required: true

    # **Required.**
    # A unique ID used by your backend authentication process to identify a
    # user.
    member developer_user_identifier : ::String, "DeveloperUserIdentifier", required: true

    define_shape_methods
  end

  # Input to the UnlinkIdentity action.
  class UnlinkIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId", required: true

    # **Required.**
    # A set of optional name-value pairs that map provider names to provider
    # tokens.
    member logins : ::Hash(::String, ::String), "Logins", required: true

    # **Required.**
    # Provider names to unlink from this identity.
    member logins_to_remove : ::Array(::String), "LoginsToRemove", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_id="
      @identity_id.inspect(io)
      io << ", logins="
      io << "[REDACTED]"
      io << ", logins_to_remove="
      @logins_to_remove.inspect(io)
      io << ">"
    end
  end

  # An array of UnprocessedIdentityId objects, each of which contains an
  # ErrorCode and IdentityId.
  class UnprocessedIdentityId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier in the format REGION:GUID.
    member identity_id : ::String, "IdentityId"

    # The error code indicating the type of error that occurred.
    member error_code : (AWS::CognitoIdentity::ErrorCode | ::String), "ErrorCode", converter: AWS::CognitoIdentity::Converters::ErrorCode

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the identity pool.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of the tags to remove from the user pool.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
