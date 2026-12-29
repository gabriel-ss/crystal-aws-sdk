require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CognitoIdentity
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSCognitoIdentityService", "cognito-identity", "1.1", config, sdk_id: "Cognito Identity")
    end

    # Creates a new identity pool. The identity pool is a store of user
    # identity information that is specific to your Amazon Web Services
    # account. The keys for `SupportedLoginProviders` are as follows:
    #
    # - Facebook: `graph.facebook.com`
    # - Google: `accounts.google.com`
    # - Sign in With Apple: `appleid.apple.com`
    # - Amazon: `www.amazon.com`
    # - Twitter: `api.twitter.com`
    # - Digits: `www.digits.com`
    #
    # **Important:**
    #
    # If you don't provide a value for a parameter, Amazon Cognito sets it
    # to its default value.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation create_identity_pool, "CreateIdentityPool", ::AWS::CognitoIdentity::CreateIdentityPoolRequest, ::AWS::CognitoIdentity::IdentityPool,
      errors: [InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, ResourceConflictException, TooManyRequestsException]

    # Deletes identities from an identity pool. You can specify a list of
    # 1-60 identities that you want to delete.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation delete_identities, "DeleteIdentities", ::AWS::CognitoIdentity::DeleteIdentitiesRequest, ::AWS::CognitoIdentity::DeleteIdentitiesResponse,
      errors: [InternalErrorException, InvalidParameterException, TooManyRequestsException]

    # Deletes an identity pool. Once a pool is deleted, users will not be
    # able to authenticate with the pool.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation delete_identity_pool, "DeleteIdentityPool", ::AWS::CognitoIdentity::DeleteIdentityPoolRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Returns metadata related to the given identity, including when the
    # identity was created and any associated linked logins.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation describe_identity, "DescribeIdentity", ::AWS::CognitoIdentity::DescribeIdentityRequest, ::AWS::CognitoIdentity::IdentityDescription,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Gets details about a particular identity pool, including the pool
    # name, ID description, creation date, and current number of users.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation describe_identity_pool, "DescribeIdentityPool", ::AWS::CognitoIdentity::DescribeIdentityPoolRequest, ::AWS::CognitoIdentity::IdentityPool,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Returns credentials for the provided identity ID. Any provided logins
    # will be validated against supported login providers. If the token is
    # for `cognito-identity.amazonaws.com`, it will be passed through to
    # Security Token Service with the appropriate role for the token.
    #
    # This is a public API. You do not need any credentials to call this
    # API.
    json_operation get_credentials_for_identity, "GetCredentialsForIdentity", ::AWS::CognitoIdentity::GetCredentialsForIdentityRequest, ::AWS::CognitoIdentity::GetCredentialsForIdentityResponse,
      errors: [ExternalServiceException, InternalErrorException, InvalidIdentityPoolConfigurationException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Generates (or retrieves) IdentityID. Supplying multiple logins will
    # create an implicit linked account.
    #
    # This is a public API. You do not need any credentials to call this
    # API.
    json_operation get_id, "GetId", ::AWS::CognitoIdentity::GetIdRequest, ::AWS::CognitoIdentity::GetIdResponse,
      errors: [ExternalServiceException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException],
      traits: {unsigned: true}

    # Gets the roles for an identity pool.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation get_identity_pool_roles, "GetIdentityPoolRoles", ::AWS::CognitoIdentity::GetIdentityPoolRolesRequest, ::AWS::CognitoIdentity::GetIdentityPoolRolesResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException]

    # Gets an OpenID token, using a known Cognito ID. This known Cognito ID
    # is returned by GetId. You can optionally add additional logins for the
    # identity. Supplying multiple logins creates an implicit link.
    #
    # The OpenID token is valid for 10 minutes.
    #
    # This is a public API. You do not need any credentials to call this
    # API.
    json_operation get_open_id_token, "GetOpenIdToken", ::AWS::CognitoIdentity::GetOpenIdTokenRequest, ::AWS::CognitoIdentity::GetOpenIdTokenResponse,
      errors: [ExternalServiceException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Registers (or retrieves) a Cognito `IdentityId` and an OpenID Connect
    # token for a user authenticated by your backend authentication process.
    # Supplying multiple logins will create an implicit linked account. You
    # can only specify one developer provider as part of the `Logins` map,
    # which is linked to the identity pool. The developer provider is the
    # "domain" by which Cognito will refer to your users.
    #
    # You can use `GetOpenIdTokenForDeveloperIdentity` to create a new
    # identity and to link new logins (that is, user credentials issued by a
    # public provider or developer provider) to an existing identity. When
    # you want to create a new identity, the `IdentityId` should be null.
    # When you want to associate a new login with an existing
    # authenticated/unauthenticated identity, you can do so by providing the
    # existing `IdentityId`. This API will create the identity in the
    # specified `IdentityPoolId`.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation get_open_id_token_for_developer_identity, "GetOpenIdTokenForDeveloperIdentity", ::AWS::CognitoIdentity::GetOpenIdTokenForDeveloperIdentityRequest, ::AWS::CognitoIdentity::GetOpenIdTokenForDeveloperIdentityResponse,
      errors: [DeveloperUserAlreadyRegisteredException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Use `GetPrincipalTagAttributeMap` to list all mappings between
    # `PrincipalTags` and user attributes.
    json_operation get_principal_tag_attribute_map, "GetPrincipalTagAttributeMap", ::AWS::CognitoIdentity::GetPrincipalTagAttributeMapRequest, ::AWS::CognitoIdentity::GetPrincipalTagAttributeMapResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Lists the identities in an identity pool.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation list_identities, "ListIdentities", ::AWS::CognitoIdentity::ListIdentitiesRequest, ::AWS::CognitoIdentity::ListIdentitiesResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Lists all of the Cognito identity pools registered for your account.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation list_identity_pools, "ListIdentityPools", ::AWS::CognitoIdentity::ListIdentityPoolsRequest, ::AWS::CognitoIdentity::ListIdentityPoolsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Lists the tags that are assigned to an Amazon Cognito identity pool.
    #
    # A tag is a label that you can apply to identity pools to categorize
    # and manage them in different ways, such as by purpose, owner,
    # environment, or other criteria.
    #
    # You can use this action up to 10 times per second, per account.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CognitoIdentity::ListTagsForResourceRequest, ::AWS::CognitoIdentity::ListTagsForResourceResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Retrieves the `IdentityID` associated with a `DeveloperUserIdentifier`
    # or the list of `DeveloperUserIdentifier` values associated with an
    # `IdentityId` for an existing identity. Either `IdentityID` or
    # `DeveloperUserIdentifier` must not be null. If you supply only one of
    # these values, the other value will be searched in the database and
    # returned as a part of the response. If you supply both,
    # `DeveloperUserIdentifier` will be matched against `IdentityID`. If the
    # values are verified against the database, the response returns both
    # values and is the same as the request. Otherwise, a
    # `ResourceConflictException` is thrown.
    #
    # `LookupDeveloperIdentity` is intended for low-throughput control plane
    # operations: for example, to enable customer service to locate an
    # identity ID by username. If you are using it for higher-volume
    # operations such as user authentication, your requests are likely to be
    # throttled. GetOpenIdTokenForDeveloperIdentity is a better option for
    # higher-volume operations for user authentication.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation lookup_developer_identity, "LookupDeveloperIdentity", ::AWS::CognitoIdentity::LookupDeveloperIdentityRequest, ::AWS::CognitoIdentity::LookupDeveloperIdentityResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException]

    # Merges two users having different `IdentityId`s, existing in the same
    # identity pool, and identified by the same developer provider. You can
    # use this action to request that discrete users be merged and
    # identified as a single user in the Cognito environment. Cognito
    # associates the given source user (`SourceUserIdentifier`) with the
    # `IdentityId` of the `DestinationUserIdentifier`. Only
    # developer-authenticated users can be merged. If the users to be merged
    # are associated with the same public provider, but as two different
    # users, an exception will be thrown.
    #
    # The number of linked logins is limited to 20. So, the number of linked
    # logins for the source user, `SourceUserIdentifier`, and the
    # destination user, `DestinationUserIdentifier`, together should not be
    # larger than 20. Otherwise, an exception will be thrown.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation merge_developer_identities, "MergeDeveloperIdentities", ::AWS::CognitoIdentity::MergeDeveloperIdentitiesRequest, ::AWS::CognitoIdentity::MergeDeveloperIdentitiesResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException]

    # Sets the roles for an identity pool. These roles are used when making
    # calls to GetCredentialsForIdentity action.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation set_identity_pool_roles, "SetIdentityPoolRoles", ::AWS::CognitoIdentity::SetIdentityPoolRolesRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException]

    # You can use this operation to use default (username and clientID)
    # attribute or custom attribute mappings.
    json_operation set_principal_tag_attribute_map, "SetPrincipalTagAttributeMap", ::AWS::CognitoIdentity::SetPrincipalTagAttributeMapRequest, ::AWS::CognitoIdentity::SetPrincipalTagAttributeMapResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Assigns a set of tags to the specified Amazon Cognito identity pool. A
    # tag is a label that you can use to categorize and manage identity
    # pools in different ways, such as by purpose, owner, environment, or
    # other criteria.
    #
    # Each tag consists of a key and value, both of which you define. A key
    # is a general category for more specific values. For example, if you
    # have two versions of an identity pool, one for testing and another for
    # production, you might assign an `Environment` tag key to both identity
    # pools. The value of this key might be `Test` for one identity pool and
    # `Production` for the other.
    #
    # Tags are useful for cost tracking and access control. You can activate
    # your tags so that they appear on the Billing and Cost Management
    # console, where you can track the costs associated with your identity
    # pools. In an IAM policy, you can constrain permissions for identity
    # pools based on specific tags or tag values.
    #
    # You can use this action up to 5 times per second, per account. An
    # identity pool can have as many as 50 tags.
    json_operation tag_resource, "TagResource", ::AWS::CognitoIdentity::TagResourceRequest, ::AWS::CognitoIdentity::TagResourceResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Unlinks a `DeveloperUserIdentifier` from an existing identity.
    # Unlinked developer users will be considered new identities next time
    # they are seen. If, for a given Cognito identity, you remove all
    # federated identities as well as the developer user identifier, the
    # Cognito identity becomes inaccessible.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation unlink_developer_identity, "UnlinkDeveloperIdentity", ::AWS::CognitoIdentity::UnlinkDeveloperIdentityRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException]

    # Unlinks a federated identity from an existing account. Unlinked logins
    # will be considered new identities next time they are seen. Removing
    # the last linked login will make this identity inaccessible.
    #
    # This is a public API. You do not need any credentials to call this
    # API.
    json_operation unlink_identity, "UnlinkIdentity", ::AWS::CognitoIdentity::UnlinkIdentityRequest, nil, return_type: Nil,
      errors: [ExternalServiceException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException],
      traits: {unsigned: true}

    # Removes the specified tags from the specified Amazon Cognito identity
    # pool. You can use this action up to 5 times per second, per account
    json_operation untag_resource, "UntagResource", ::AWS::CognitoIdentity::UntagResourceRequest, ::AWS::CognitoIdentity::UntagResourceResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Updates the configuration of an identity pool.
    #
    # **Important:**
    #
    # If you don't provide a value for a parameter, Amazon Cognito sets it
    # to its default value.
    #
    # You must use Amazon Web Services developer credentials to call this
    # operation.
    json_operation update_identity_pool, "UpdateIdentityPool", ::AWS::CognitoIdentity::IdentityPool, ::AWS::CognitoIdentity::IdentityPool,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException]

    def list_identity_pools_pages(input : ListIdentityPoolsRequest) : ::Iterator(ListIdentityPoolsResponse)
      Paginators::ListIdentityPools.new(self, input)
    end

    define_kwargs_overload(:list_identity_pools_pages, ListIdentityPoolsRequest, ::Iterator(ListIdentityPoolsResponse))

    def list_identity_pools_each_item(input : ListIdentityPoolsRequest) : ::Iterator(IdentityPoolShortDescription)
      list_identity_pools_pages(input).flat_map do |page|
        page.identity_pools || ::Array(IdentityPoolShortDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_identity_pools_each_item, ListIdentityPoolsRequest, ::Iterator(IdentityPoolShortDescription))
    OPERATIONS = {
      {name: :create_identity_pool, input: CreateIdentityPoolRequest, output: IdentityPool, kind: :request},
      {name: :delete_identities, input: DeleteIdentitiesRequest, output: DeleteIdentitiesResponse, kind: :request},
      {name: :delete_identity_pool, input: DeleteIdentityPoolRequest, output: Nil, kind: :request},
      {name: :describe_identity, input: DescribeIdentityRequest, output: IdentityDescription, kind: :request},
      {name: :describe_identity_pool, input: DescribeIdentityPoolRequest, output: IdentityPool, kind: :request},
      {name: :get_credentials_for_identity, input: GetCredentialsForIdentityRequest, output: GetCredentialsForIdentityResponse, kind: :request},
      {name: :get_id, input: GetIdRequest, output: GetIdResponse, kind: :request},
      {name: :get_identity_pool_roles, input: GetIdentityPoolRolesRequest, output: GetIdentityPoolRolesResponse, kind: :request},
      {name: :get_open_id_token, input: GetOpenIdTokenRequest, output: GetOpenIdTokenResponse, kind: :request},
      {name: :get_open_id_token_for_developer_identity, input: GetOpenIdTokenForDeveloperIdentityRequest, output: GetOpenIdTokenForDeveloperIdentityResponse, kind: :request},
      {name: :get_principal_tag_attribute_map, input: GetPrincipalTagAttributeMapRequest, output: GetPrincipalTagAttributeMapResponse, kind: :request},
      {name: :list_identities, input: ListIdentitiesRequest, output: ListIdentitiesResponse, kind: :request},
      {name: :list_identity_pools, input: ListIdentityPoolsRequest, output: ListIdentityPoolsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :lookup_developer_identity, input: LookupDeveloperIdentityRequest, output: LookupDeveloperIdentityResponse, kind: :request},
      {name: :merge_developer_identities, input: MergeDeveloperIdentitiesRequest, output: MergeDeveloperIdentitiesResponse, kind: :request},
      {name: :set_identity_pool_roles, input: SetIdentityPoolRolesRequest, output: Nil, kind: :request},
      {name: :set_principal_tag_attribute_map, input: SetPrincipalTagAttributeMapRequest, output: SetPrincipalTagAttributeMapResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :unlink_developer_identity, input: UnlinkDeveloperIdentityRequest, output: Nil, kind: :request},
      {name: :unlink_identity, input: UnlinkIdentityRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_identity_pool, input: IdentityPool, output: IdentityPool, kind: :request},
    }
  end
end
