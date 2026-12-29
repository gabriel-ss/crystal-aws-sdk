require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::VerifiedPermissions
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("VerifiedPermissions", "verifiedpermissions", "1.0", config, sdk_id: "VerifiedPermissions")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPOLICYSTORE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPOLICYSTORE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPOLICYSTORE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPOLICYSTORE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPOLICYSTORE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPOLICYSTORE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPOLICYSTORE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPOLICYSTORE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOLICYSTORES            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPOLICYSTORES           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHISAUTHORIZED           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHISAUTHORIZED          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHISAUTHORIZEDWITHTOKEN  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHISAUTHORIZEDWITHTOKEN = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSCHEMA                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSCHEMA                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ISAUTHORIZED                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ISAUTHORIZED               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ISAUTHORIZEDWITHTOKEN       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ISAUTHORIZEDWITHTOKEN      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTSCHEMA                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTSCHEMA                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETPOLICY              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETPOLICY             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEIDENTITYSOURCE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEIDENTITYSOURCE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETIDENTITYSOURCE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETIDENTITYSOURCE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEIDENTITYSOURCE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEIDENTITYSOURCE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEIDENTITYSOURCE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEIDENTITYSOURCE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTIDENTITYSOURCES         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTIDENTITYSOURCES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPOLICY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPOLICY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPOLICY                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPOLICY                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPOLICY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPOLICY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPOLICY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPOLICY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOLICIES                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPOLICIES               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPOLICYTEMPLATE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPOLICYTEMPLATE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPOLICYTEMPLATE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPOLICYTEMPLATE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPOLICYTEMPLATE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPOLICYTEMPLATE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPOLICYTEMPLATE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPOLICYTEMPLATE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOLICYTEMPLATES         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPOLICYTEMPLATES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPOLICYSTOREALIAS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPOLICYSTOREALIAS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPOLICYSTOREALIAS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPOLICYSTOREALIAS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPOLICYSTOREALIAS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPOLICYSTOREALIAS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOLICYSTOREALIASES      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPOLICYSTOREALIASES     = ::Set(::String){"ThrottlingException"}
    # Returns the tags associated with the specified Amazon Verified
    # Permissions resource. In Verified Permissions, policy stores can be
    # tagged.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::VerifiedPermissions::ListTagsForResourceRequest, ::AWS::VerifiedPermissions::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Assigns one or more tags (key-value pairs) to the specified Amazon
    # Verified Permissions resource. Tags can help you organize and
    # categorize your resources. You can also use them to scope user
    # permissions by granting a user permission to access or change only
    # resources with certain tag values. In Verified Permissions, policy
    # stores can be tagged.
    #
    # Tags don't have any semantic meaning to Amazon Web Services and are
    # interpreted strictly as strings of characters.
    #
    # You can use the TagResource action with a resource that already has
    # tags. If you specify a new tag key, this tag is appended to the list
    # of tags associated with the resource. If you specify a tag key that is
    # already associated with the resource, the new tag value that you
    # specify replaces the previous value for that tag.
    #
    # You can associate as many as 50 tags with a resource.
    json_operation tag_resource, "TagResource", ::AWS::VerifiedPermissions::TagResourceRequest, ::AWS::VerifiedPermissions::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes one or more tags from the specified Amazon Verified
    # Permissions resource. In Verified Permissions, policy stores can be
    # tagged.
    json_operation untag_resource, "UntagResource", ::AWS::VerifiedPermissions::UntagResourceRequest, ::AWS::VerifiedPermissions::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a policy store. A policy store is a container for policy
    # resources.
    #
    # **Note:**
    #
    # As of May 2026, Verified Permissions has aligned with Cedar and now
    # supports multiple namespaces.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation create_policy_store, "CreatePolicyStore", ::AWS::VerifiedPermissions::CreatePolicyStoreRequest, ::AWS::VerifiedPermissions::CreatePolicyStoreResponse,
      errors: [ConflictException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPOLICYSTORE, throttling_error_codes: THROTTLING_ERRORS_CREATEPOLICYSTORE},
      idempotency_token: true

    # Retrieves details about a policy store.
    json_operation get_policy_store, "GetPolicyStore", ::AWS::VerifiedPermissions::GetPolicyStoreRequest, ::AWS::VerifiedPermissions::GetPolicyStoreResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPOLICYSTORE, throttling_error_codes: THROTTLING_ERRORS_GETPOLICYSTORE}

    # Modifies the validation setting for a policy store.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation update_policy_store, "UpdatePolicyStore", ::AWS::VerifiedPermissions::UpdatePolicyStoreRequest, ::AWS::VerifiedPermissions::UpdatePolicyStoreResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPOLICYSTORE, throttling_error_codes: THROTTLING_ERRORS_UPDATEPOLICYSTORE}

    # Deletes the specified policy store.
    #
    # This operation is idempotent. If you specify a policy store that does
    # not exist, the request response will still return a successful HTTP
    # 200 status code.
    json_operation delete_policy_store, "DeletePolicyStore", ::AWS::VerifiedPermissions::DeletePolicyStoreRequest, ::AWS::VerifiedPermissions::DeletePolicyStoreResponse,
      errors: [InvalidStateException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPOLICYSTORE, throttling_error_codes: THROTTLING_ERRORS_DELETEPOLICYSTORE}

    # Returns a paginated list of all policy stores in the calling Amazon
    # Web Services account.
    json_operation list_policy_stores, "ListPolicyStores", ::AWS::VerifiedPermissions::ListPolicyStoresRequest, ::AWS::VerifiedPermissions::ListPolicyStoresResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICYSTORES, throttling_error_codes: THROTTLING_ERRORS_LISTPOLICYSTORES}

    # Makes a series of decisions about multiple authorization requests for
    # one principal or resource. Each request contains the equivalent
    # content of an `IsAuthorized` request: principal, action, resource, and
    # context. Either the `principal` or the `resource` parameter must be
    # identical across all requests. For example, Verified Permissions won't
    # evaluate a pair of requests where `bob` views `photo1` and `alice`
    # views `photo2`. Authorization of `bob` to view `photo1` and `photo2`,
    # or `bob` and `alice` to view `photo1`, are valid batches.
    #
    # The request is evaluated against all policies in the specified policy
    # store that match the entities that you declare. The result of the
    # decisions is a series of `Allow` or `Deny` responses, along with the
    # IDs of the policies that produced each decision.
    #
    # The `entities` of a `BatchIsAuthorized` API request can contain up to
    # 100 principals and up to 100 resources. The `requests` of a
    # `BatchIsAuthorized` API request can contain up to 30 requests.
    #
    # **Note:**
    #
    # The `BatchIsAuthorized` operation doesn't have its own IAM permission.
    # To authorize this operation for Amazon Web Services principals,
    # include the permission `verifiedpermissions:IsAuthorized` in their IAM
    # policies.
    json_operation batch_is_authorized, "BatchIsAuthorized", ::AWS::VerifiedPermissions::BatchIsAuthorizedRequest, ::AWS::VerifiedPermissions::BatchIsAuthorizedResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHISAUTHORIZED, throttling_error_codes: THROTTLING_ERRORS_BATCHISAUTHORIZED}

    # Makes a series of decisions about multiple authorization requests for
    # one token. The principal in this request comes from an external
    # identity source in the form of an identity or access token, formatted
    # as a [JSON web token
    # (JWT)](https://wikipedia.org/wiki/JSON_Web_Token). The information in
    # the parameters can also define additional context that Verified
    # Permissions can include in the evaluations.
    #
    # The request is evaluated against all policies in the specified policy
    # store that match the entities that you provide in the entities
    # declaration and in the token. The result of the decisions is a series
    # of `Allow` or `Deny` responses, along with the IDs of the policies
    # that produced each decision.
    #
    # The `entities` of a `BatchIsAuthorizedWithToken` API request can
    # contain up to 100 resources and up to 99 user groups. The `requests`
    # of a `BatchIsAuthorizedWithToken` API request can contain up to 30
    # requests.
    #
    # **Note:**
    #
    # The `BatchIsAuthorizedWithToken` operation doesn't have its own IAM
    # permission. To authorize this operation for Amazon Web Services
    # principals, include the permission
    # `verifiedpermissions:IsAuthorizedWithToken` in their IAM policies.
    json_operation batch_is_authorized_with_token, "BatchIsAuthorizedWithToken", ::AWS::VerifiedPermissions::BatchIsAuthorizedWithTokenRequest, ::AWS::VerifiedPermissions::BatchIsAuthorizedWithTokenResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHISAUTHORIZEDWITHTOKEN, throttling_error_codes: THROTTLING_ERRORS_BATCHISAUTHORIZEDWITHTOKEN}

    # Retrieve the details for the specified schema in the specified policy
    # store.
    json_operation get_schema, "GetSchema", ::AWS::VerifiedPermissions::GetSchemaRequest, ::AWS::VerifiedPermissions::GetSchemaResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSCHEMA, throttling_error_codes: THROTTLING_ERRORS_GETSCHEMA}

    # Makes an authorization decision about a service request described in
    # the parameters. The information in the parameters can also define
    # additional context that Verified Permissions can include in the
    # evaluation. The request is evaluated against all matching policies in
    # the specified policy store. The result of the decision is either
    # `Allow` or `Deny`, along with a list of the policies that resulted in
    # the decision.
    json_operation is_authorized, "IsAuthorized", ::AWS::VerifiedPermissions::IsAuthorizedRequest, ::AWS::VerifiedPermissions::IsAuthorizedResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ISAUTHORIZED, throttling_error_codes: THROTTLING_ERRORS_ISAUTHORIZED}

    # Makes an authorization decision about a service request described in
    # the parameters. The principal in this request comes from an external
    # identity source in the form of an identity token formatted as a [JSON
    # web token (JWT)](https://wikipedia.org/wiki/JSON_Web_Token). The
    # information in the parameters can also define additional context that
    # Verified Permissions can include in the evaluation. The request is
    # evaluated against all matching policies in the specified policy store.
    # The result of the decision is either `Allow` or `Deny`, along with a
    # list of the policies that resulted in the decision.
    #
    # Verified Permissions validates each token that is specified in a
    # request by checking its expiration date and its signature.
    #
    # **Important:**
    #
    # Tokens from an identity source user continue to be usable until they
    # expire. Token revocation and resource deletion have no effect on the
    # validity of a token in your policy store
    json_operation is_authorized_with_token, "IsAuthorizedWithToken", ::AWS::VerifiedPermissions::IsAuthorizedWithTokenRequest, ::AWS::VerifiedPermissions::IsAuthorizedWithTokenResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ISAUTHORIZEDWITHTOKEN, throttling_error_codes: THROTTLING_ERRORS_ISAUTHORIZEDWITHTOKEN}

    # Creates or updates the policy schema in the specified policy store.
    # The schema is used to validate any Cedar policies and policy templates
    # submitted to the policy store. Any changes to the schema validate only
    # policies and templates submitted after the schema change. Existing
    # policies and templates are not re-evaluated against the changed
    # schema. If you later update a policy, then it is evaluated against the
    # new schema at that time.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation put_schema, "PutSchema", ::AWS::VerifiedPermissions::PutSchemaRequest, ::AWS::VerifiedPermissions::PutSchemaResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTSCHEMA, throttling_error_codes: THROTTLING_ERRORS_PUTSCHEMA}

    # Retrieves information about a group (batch) of policies.
    #
    # **Note:**
    #
    # The `BatchGetPolicy` operation doesn't have its own IAM permission. To
    # authorize this operation for Amazon Web Services principals, include
    # the permission `verifiedpermissions:GetPolicy` in their IAM policies.
    json_operation batch_get_policy, "BatchGetPolicy", ::AWS::VerifiedPermissions::BatchGetPolicyRequest, ::AWS::VerifiedPermissions::BatchGetPolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETPOLICY, throttling_error_codes: THROTTLING_ERRORS_BATCHGETPOLICY}

    # Adds an identity source to a policy store–an Amazon Cognito user
    # pool or OpenID Connect (OIDC) identity provider (IdP).
    #
    # After you create an identity source, you can use the identities
    # provided by the IdP as proxies for the principal in authorization
    # queries that use the
    # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html)
    # or
    # [BatchIsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorizedWithToken.html)
    # API operations. These identities take the form of tokens that contain
    # claims about the user, such as IDs, attributes and group memberships.
    # Identity sources provide identity (ID) tokens and access tokens.
    # Verified Permissions derives information about your user and session
    # from token claims. Access tokens provide action `context` to your
    # policies, and ID tokens provide principal `Attributes`.
    #
    # **Important:**
    #
    # Tokens from an identity source user continue to be usable until they
    # expire. Token revocation and resource deletion have no effect on the
    # validity of a token in your policy store
    #
    # **Note:**
    #
    # To reference a user from this identity source in your Cedar policies,
    # refer to the following syntax examples.
    #
    # - Amazon Cognito user pool: `Namespace::[Entity type]::[User pool
    #   ID]|[user principal attribute]`, for example
    #   `MyCorp::User::us-east-1_EXAMPLE|a1b2c3d4-5678-90ab-cdef-EXAMPLE11111`.
    # - OpenID Connect (OIDC) provider: `Namespace::[Entity
    #   type]::[entityIdPrefix]|[user principal attribute]`, for example
    #   `MyCorp::User::MyOIDCProvider|a1b2c3d4-5678-90ab-cdef-EXAMPLE22222`.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation create_identity_source, "CreateIdentitySource", ::AWS::VerifiedPermissions::CreateIdentitySourceRequest, ::AWS::VerifiedPermissions::CreateIdentitySourceResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEIDENTITYSOURCE, throttling_error_codes: THROTTLING_ERRORS_CREATEIDENTITYSOURCE},
      idempotency_token: true

    # Retrieves the details about the specified identity source.
    json_operation get_identity_source, "GetIdentitySource", ::AWS::VerifiedPermissions::GetIdentitySourceRequest, ::AWS::VerifiedPermissions::GetIdentitySourceResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETIDENTITYSOURCE, throttling_error_codes: THROTTLING_ERRORS_GETIDENTITYSOURCE}

    # Updates the specified identity source to use a new identity provider
    # (IdP), or to change the mapping of identities from the IdP to a
    # different principal entity type.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation update_identity_source, "UpdateIdentitySource", ::AWS::VerifiedPermissions::UpdateIdentitySourceRequest, ::AWS::VerifiedPermissions::UpdateIdentitySourceResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEIDENTITYSOURCE, throttling_error_codes: THROTTLING_ERRORS_UPDATEIDENTITYSOURCE}

    # Deletes an identity source that references an identity provider (IdP)
    # such as Amazon Cognito. After you delete the identity source, you can
    # no longer use tokens for identities from that identity source to
    # represent principals in authorization queries made using
    # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html).
    # operations.
    json_operation delete_identity_source, "DeleteIdentitySource", ::AWS::VerifiedPermissions::DeleteIdentitySourceRequest, ::AWS::VerifiedPermissions::DeleteIdentitySourceResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEIDENTITYSOURCE, throttling_error_codes: THROTTLING_ERRORS_DELETEIDENTITYSOURCE}

    # Returns a paginated list of all of the identity sources defined in the
    # specified policy store.
    json_operation list_identity_sources, "ListIdentitySources", ::AWS::VerifiedPermissions::ListIdentitySourcesRequest, ::AWS::VerifiedPermissions::ListIdentitySourcesResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTIDENTITYSOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTIDENTITYSOURCES}

    # Creates a Cedar policy and saves it in the specified policy store. You
    # can create either a static policy or a policy linked to a policy
    # template.
    #
    # - To create a static policy, provide the Cedar policy text in the
    #   `StaticPolicy` section of the `PolicyDefinition`.
    # - To create a policy that is dynamically linked to a policy template,
    #   specify the policy template ID and the principal and resource to
    #   associate with this policy in the `templateLinked` section of the
    #   `PolicyDefinition`. If the policy template is ever updated, any
    #   policies linked to the policy template automatically use the updated
    #   template.
    #
    # **Note:**
    #
    # Creating a policy causes it to be validated against the schema in the
    # policy store. If the policy doesn't pass validation, the operation
    # fails and the policy isn't stored.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation create_policy, "CreatePolicy", ::AWS::VerifiedPermissions::CreatePolicyRequest, ::AWS::VerifiedPermissions::CreatePolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPOLICY, throttling_error_codes: THROTTLING_ERRORS_CREATEPOLICY},
      idempotency_token: true

    # Retrieves information about the specified policy.
    json_operation get_policy, "GetPolicy", ::AWS::VerifiedPermissions::GetPolicyRequest, ::AWS::VerifiedPermissions::GetPolicyResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETPOLICY}

    # Modifies a Cedar static policy in the specified policy store. You can
    # change only certain elements of the
    # [UpdatePolicyDefinition](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyInput.html#amazonverifiedpermissions-UpdatePolicy-request-UpdatePolicyDefinition)
    # parameter. You can directly update only static policies. To change a
    # template-linked policy, you must update the template instead, using
    # [UpdatePolicyTemplate](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyTemplate.html).
    #
    # **Note:**
    #
    # - If policy validation is enabled in the policy store, then updating a
    #   static policy causes Verified Permissions to validate the policy
    #   against the schema in the policy store. If the updated static policy
    #   doesn't pass validation, the operation fails and the update isn't
    #   stored.
    # - When you edit a static policy, you can change only certain elements
    #   of a static policy: The action referenced by the policy.
    # - A condition clause, such as when and unless.
    #
    # You can't change these elements of a static policy:
    #
    # - Changing a policy from a static policy to a template-linked policy.
    # - Changing the effect of a static policy from permit or forbid.
    # - The principal referenced by a static policy.
    # - The resource referenced by a static policy.
    #
    # To update a template-linked policy, you must update the template
    # instead.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation update_policy, "UpdatePolicy", ::AWS::VerifiedPermissions::UpdatePolicyRequest, ::AWS::VerifiedPermissions::UpdatePolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPOLICY, throttling_error_codes: THROTTLING_ERRORS_UPDATEPOLICY}

    # Deletes the specified policy from the policy store.
    #
    # This operation is idempotent; if you specify a policy that doesn't
    # exist, the request response returns a successful `HTTP 200` status
    # code.
    json_operation delete_policy, "DeletePolicy", ::AWS::VerifiedPermissions::DeletePolicyRequest, ::AWS::VerifiedPermissions::DeletePolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETEPOLICY}

    # Returns a paginated list of all policies stored in the specified
    # policy store.
    json_operation list_policies, "ListPolicies", ::AWS::VerifiedPermissions::ListPoliciesRequest, ::AWS::VerifiedPermissions::ListPoliciesResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICIES, throttling_error_codes: THROTTLING_ERRORS_LISTPOLICIES}

    # Creates a policy template. A template can use placeholders for the
    # principal and resource. A template must be instantiated into a policy
    # by associating it with specific principals and resources to use for
    # the placeholders. That instantiated policy can then be considered in
    # authorization decisions. The instantiated policy works identically to
    # any other policy, except that it is dynamically linked to the
    # template. If the template changes, then any policies that are linked
    # to that template are immediately updated as well.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation create_policy_template, "CreatePolicyTemplate", ::AWS::VerifiedPermissions::CreatePolicyTemplateRequest, ::AWS::VerifiedPermissions::CreatePolicyTemplateResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPOLICYTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_CREATEPOLICYTEMPLATE},
      idempotency_token: true

    # Retrieve the details for the specified policy template in the
    # specified policy store.
    json_operation get_policy_template, "GetPolicyTemplate", ::AWS::VerifiedPermissions::GetPolicyTemplateRequest, ::AWS::VerifiedPermissions::GetPolicyTemplateResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPOLICYTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_GETPOLICYTEMPLATE}

    # Updates the specified policy template. You can update only the
    # description and the some elements of the
    # [policyBody](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyTemplate.html#amazonverifiedpermissions-UpdatePolicyTemplate-request-policyBody).
    #
    # **Important:**
    #
    # Changes you make to the policy template content are immediately
    # (within the constraints of eventual consistency) reflected in
    # authorization decisions that involve all template-linked policies
    # instantiated from this template.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation update_policy_template, "UpdatePolicyTemplate", ::AWS::VerifiedPermissions::UpdatePolicyTemplateRequest, ::AWS::VerifiedPermissions::UpdatePolicyTemplateResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPOLICYTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_UPDATEPOLICYTEMPLATE}

    # Deletes the specified policy template from the policy store.
    #
    # **Important:**
    #
    # This operation also deletes any policies that were created from the
    # specified policy template. Those policies are immediately removed from
    # all future API responses, and are asynchronously deleted from the
    # policy store.
    json_operation delete_policy_template, "DeletePolicyTemplate", ::AWS::VerifiedPermissions::DeletePolicyTemplateRequest, ::AWS::VerifiedPermissions::DeletePolicyTemplateResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPOLICYTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_DELETEPOLICYTEMPLATE}

    # Returns a paginated list of all policy templates in the specified
    # policy store.
    json_operation list_policy_templates, "ListPolicyTemplates", ::AWS::VerifiedPermissions::ListPolicyTemplatesRequest, ::AWS::VerifiedPermissions::ListPolicyTemplatesResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICYTEMPLATES, throttling_error_codes: THROTTLING_ERRORS_LISTPOLICYTEMPLATES}

    # Retrieves details about the specified policy store alias.
    json_operation get_policy_store_alias, "GetPolicyStoreAlias", ::AWS::VerifiedPermissions::GetPolicyStoreAliasRequest, ::AWS::VerifiedPermissions::GetPolicyStoreAliasResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPOLICYSTOREALIAS, throttling_error_codes: THROTTLING_ERRORS_GETPOLICYSTOREALIAS}

    # Deletes the specified policy store alias.
    #
    # This operation is idempotent. If you specify a policy store alias that
    # does not exist, the request response will still return a successful
    # HTTP 200 status code.
    #
    # By default, when a policy store alias is deleted, it enters the
    # `PendingDeletion` state. When a policy store alias is in the
    # `PendingDeletion` state, new policy store aliases cannot be created
    # with the same name. If the policy store alias is used in an API that
    # has a `policyStoreId` field, the operation will fail with a
    # `ResourceNotFound` exception.
    #
    # To immediately delete a policy store alias and bypass the
    # `PendingDeletion` state, set the `deletionMode` parameter to
    # `HardDelete`.
    #
    # **Important:**
    #
    # Verified Permissions is eventually consistent. If you hard delete a
    # policy store alias and then immediately recreate it to be associated
    # with a different policy store, requests that reference this alias may
    # continue to be evaluated against the previously associated policy
    # store for a short period of time.
    json_operation delete_policy_store_alias, "DeletePolicyStoreAlias", ::AWS::VerifiedPermissions::DeletePolicyStoreAliasRequest, ::AWS::VerifiedPermissions::DeletePolicyStoreAliasResponse,
      errors: [InvalidStateException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPOLICYSTOREALIAS, throttling_error_codes: THROTTLING_ERRORS_DELETEPOLICYSTOREALIAS}

    # Creates a policy store alias for the specified policy store. A policy
    # store alias is an alternative identifier that you can use to reference
    # a policy store in API operations.
    #
    # This operation is idempotent. If multiple CreatePolicyStoreAlias
    # requests are made where the `aliasName` and `policyStoreId` fields are
    # the same between the requests, subsequent requests will be ignored.
    # For each duplicate CreatePolicyStoreAlias request, a Success response
    # will be returned and a new policy store alias will not be created.
    #
    # **Note:**
    #
    # Verified Permissions is *[eventually
    # consistent](https://wikipedia.org/wiki/Eventual_consistency)*. It can
    # take a few seconds for a new or changed element to propagate through
    # the service and be visible in the results of other Verified
    # Permissions operations.
    json_operation create_policy_store_alias, "CreatePolicyStoreAlias", ::AWS::VerifiedPermissions::CreatePolicyStoreAliasRequest, ::AWS::VerifiedPermissions::CreatePolicyStoreAliasResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPOLICYSTOREALIAS, throttling_error_codes: THROTTLING_ERRORS_CREATEPOLICYSTOREALIAS}

    # Returns a paginated list of all policy store aliases in the calling
    # Amazon Web Services account.
    json_operation list_policy_store_aliases, "ListPolicyStoreAliases", ::AWS::VerifiedPermissions::ListPolicyStoreAliasesRequest, ::AWS::VerifiedPermissions::ListPolicyStoreAliasesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICYSTOREALIASES, throttling_error_codes: THROTTLING_ERRORS_LISTPOLICYSTOREALIASES}

    def list_policy_stores_pages(input : ListPolicyStoresRequest) : ::Iterator(ListPolicyStoresResponse)
      Paginators::ListPolicyStores.new(self, input)
    end

    define_kwargs_overload(:list_policy_stores_pages, ListPolicyStoresRequest, ::Iterator(ListPolicyStoresResponse))

    def list_policy_stores_each_item(input : ListPolicyStoresRequest) : ::Iterator(PolicyStoreItem)
      list_policy_stores_pages(input).flat_map do |page|
        page.policy_stores || ::Array(PolicyStoreItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_stores_each_item, ListPolicyStoresRequest, ::Iterator(PolicyStoreItem))

    def list_identity_sources_pages(input : ListIdentitySourcesRequest) : ::Iterator(ListIdentitySourcesResponse)
      Paginators::ListIdentitySources.new(self, input)
    end

    define_kwargs_overload(:list_identity_sources_pages, ListIdentitySourcesRequest, ::Iterator(ListIdentitySourcesResponse))

    def list_identity_sources_each_item(input : ListIdentitySourcesRequest) : ::Iterator(IdentitySourceItem)
      list_identity_sources_pages(input).flat_map do |page|
        page.identity_sources || ::Array(IdentitySourceItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_identity_sources_each_item, ListIdentitySourcesRequest, ::Iterator(IdentitySourceItem))

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(PolicyItem)
      list_policies_pages(input).flat_map do |page|
        page.policies || ::Array(PolicyItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(PolicyItem))

    def list_policy_templates_pages(input : ListPolicyTemplatesRequest) : ::Iterator(ListPolicyTemplatesResponse)
      Paginators::ListPolicyTemplates.new(self, input)
    end

    define_kwargs_overload(:list_policy_templates_pages, ListPolicyTemplatesRequest, ::Iterator(ListPolicyTemplatesResponse))

    def list_policy_templates_each_item(input : ListPolicyTemplatesRequest) : ::Iterator(PolicyTemplateItem)
      list_policy_templates_pages(input).flat_map do |page|
        page.policy_templates || ::Array(PolicyTemplateItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_templates_each_item, ListPolicyTemplatesRequest, ::Iterator(PolicyTemplateItem))

    def list_policy_store_aliases_pages(input : ListPolicyStoreAliasesRequest) : ::Iterator(ListPolicyStoreAliasesResponse)
      Paginators::ListPolicyStoreAliases.new(self, input)
    end

    define_kwargs_overload(:list_policy_store_aliases_pages, ListPolicyStoreAliasesRequest, ::Iterator(ListPolicyStoreAliasesResponse))

    def list_policy_store_aliases_each_item(input : ListPolicyStoreAliasesRequest) : ::Iterator(PolicyStoreAliasItem)
      list_policy_store_aliases_pages(input).flat_map do |page|
        page.policy_store_aliases || ::Array(PolicyStoreAliasItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_store_aliases_each_item, ListPolicyStoreAliasesRequest, ::Iterator(PolicyStoreAliasItem))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_policy_store, input: CreatePolicyStoreRequest, output: CreatePolicyStoreResponse, kind: :request},
      {name: :get_policy_store, input: GetPolicyStoreRequest, output: GetPolicyStoreResponse, kind: :request},
      {name: :update_policy_store, input: UpdatePolicyStoreRequest, output: UpdatePolicyStoreResponse, kind: :request},
      {name: :delete_policy_store, input: DeletePolicyStoreRequest, output: DeletePolicyStoreResponse, kind: :request},
      {name: :list_policy_stores, input: ListPolicyStoresRequest, output: ListPolicyStoresResponse, kind: :request},
      {name: :batch_is_authorized, input: BatchIsAuthorizedRequest, output: BatchIsAuthorizedResponse, kind: :request},
      {name: :batch_is_authorized_with_token, input: BatchIsAuthorizedWithTokenRequest, output: BatchIsAuthorizedWithTokenResponse, kind: :request},
      {name: :get_schema, input: GetSchemaRequest, output: GetSchemaResponse, kind: :request},
      {name: :is_authorized, input: IsAuthorizedRequest, output: IsAuthorizedResponse, kind: :request},
      {name: :is_authorized_with_token, input: IsAuthorizedWithTokenRequest, output: IsAuthorizedWithTokenResponse, kind: :request},
      {name: :put_schema, input: PutSchemaRequest, output: PutSchemaResponse, kind: :request},
      {name: :batch_get_policy, input: BatchGetPolicyRequest, output: BatchGetPolicyResponse, kind: :request},
      {name: :create_identity_source, input: CreateIdentitySourceRequest, output: CreateIdentitySourceResponse, kind: :request},
      {name: :get_identity_source, input: GetIdentitySourceRequest, output: GetIdentitySourceResponse, kind: :request},
      {name: :update_identity_source, input: UpdateIdentitySourceRequest, output: UpdateIdentitySourceResponse, kind: :request},
      {name: :delete_identity_source, input: DeleteIdentitySourceRequest, output: DeleteIdentitySourceResponse, kind: :request},
      {name: :list_identity_sources, input: ListIdentitySourcesRequest, output: ListIdentitySourcesResponse, kind: :request},
      {name: :create_policy, input: CreatePolicyRequest, output: CreatePolicyResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :update_policy, input: UpdatePolicyRequest, output: UpdatePolicyResponse, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: DeletePolicyResponse, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :create_policy_template, input: CreatePolicyTemplateRequest, output: CreatePolicyTemplateResponse, kind: :request},
      {name: :get_policy_template, input: GetPolicyTemplateRequest, output: GetPolicyTemplateResponse, kind: :request},
      {name: :update_policy_template, input: UpdatePolicyTemplateRequest, output: UpdatePolicyTemplateResponse, kind: :request},
      {name: :delete_policy_template, input: DeletePolicyTemplateRequest, output: DeletePolicyTemplateResponse, kind: :request},
      {name: :list_policy_templates, input: ListPolicyTemplatesRequest, output: ListPolicyTemplatesResponse, kind: :request},
      {name: :get_policy_store_alias, input: GetPolicyStoreAliasRequest, output: GetPolicyStoreAliasResponse, kind: :request},
      {name: :delete_policy_store_alias, input: DeletePolicyStoreAliasRequest, output: DeletePolicyStoreAliasResponse, kind: :request},
      {name: :create_policy_store_alias, input: CreatePolicyStoreAliasRequest, output: CreatePolicyStoreAliasResponse, kind: :request},
      {name: :list_policy_store_aliases, input: ListPolicyStoreAliasesRequest, output: ListPolicyStoreAliasesResponse, kind: :request},
    }
  end
end
