require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CredentialBrokerControl
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("credentialbroker-control", config, signing_name: "credentialbroker", sdk_id: "CredentialBroker Control")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECREDENTIALPROVIDERPOOL  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECREDENTIALPROVIDERPOOL = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCREDENTIALPROVIDERPOOL     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCREDENTIALPROVIDERPOOL    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECREDENTIALPROVIDERPOOL  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECREDENTIALPROVIDERPOOL = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECREDENTIALPROVIDERPOOL  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECREDENTIALPROVIDERPOOL = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCREDENTIALPROVIDERPOOLS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCREDENTIALPROVIDERPOOLS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECREDENTIALPROVIDER      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECREDENTIALPROVIDER     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCREDENTIALPROVIDER         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCREDENTIALPROVIDER        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECREDENTIALPROVIDER      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECREDENTIALPROVIDER     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECREDENTIALPROVIDER      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECREDENTIALPROVIDER     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCREDENTIALPROVIDERS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCREDENTIALPROVIDERS      = ::Set(::String){"ThrottlingException"}
    # Lists the tags attached to a credential provider pool or a credential
    # provider. Returns an empty map when the resource has no tags.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CredentialBrokerControl::ListTagsForResourceRequest, ::AWS::CredentialBrokerControl::ListTagsForResourceResponse, "POST", "/ListTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds or replaces tags on a credential provider pool or a credential
    # provider. A key that is already present on the resource has its value
    # overwritten; keys that are not named are left alone. Takes effect
    # immediately.
    #
    # The operation is idempotent.
    rest_operation tag_resource, "TagResource", ::AWS::CredentialBrokerControl::TagResourceRequest, ::AWS::CredentialBrokerControl::TagResourceResponse, "POST", "/TagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a credential provider pool or a credential provider.
    # Keys that are not present on the resource are ignored, so removing the
    # same keys twice succeeds. Takes effect immediately.
    #
    # The operation is idempotent.
    rest_operation untag_resource, "UntagResource", ::AWS::CredentialBrokerControl::UntagResourceRequest, ::AWS::CredentialBrokerControl::UntagResourceResponse, "POST", "/UntagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a CredentialProviderPool. The customer provides the pool name;
    # the service generates the pool id and ARN.
    #
    # Creation is asynchronous. The operation returns the pool with a
    # transitional `status`, and the pool reaches `READY` or `FAILED` on its
    # own; poll `GetCredentialProviderPool` to observe the transition.
    #
    # The encryption configuration you set here governs every credential
    # provider in the pool: a provider encrypts the credentials it caches
    # under the pool's configuration unless it overrides that with a
    # customer managed key of its own. A provider that inherits follows the
    # pool, so setting or changing the pool's key later moves those
    # providers onto the new key, while a provider that set its own key is
    # unaffected.
    #
    # **Required permissions:** this operation needs additional permissions
    # depending on how you configure the pool. If you associate an IAM
    # Identity Center instance, you also need `sso:CreateApplication`,
    # `sso:PutApplicationAuthenticationMethod`, `sso:PutApplicationGrant`,
    # and `sso:PutApplicationAssignmentConfiguration`. If you encrypt with a
    # customer managed KMS key, you also need `kms:CreateGrant` and
    # `kms:DescribeKey` on that key.
    rest_operation create_credential_provider_pool, "CreateCredentialProviderPool", ::AWS::CredentialBrokerControl::CreateCredentialProviderPoolRequest, ::AWS::CredentialBrokerControl::CreateCredentialProviderPoolResponse, "POST", "/CreateCredentialProviderPool",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECREDENTIALPROVIDERPOOL, throttling_error_codes: THROTTLING_ERRORS_CREATECREDENTIALPROVIDERPOOL},
      idempotency_token: true

    # Retrieves a CredentialProviderPool by identifier. The response does
    # not include the pool's tags; call `ListTagsForResource` for those.
    #
    # This is also the operation to poll while an asynchronous create,
    # update, or delete settles: `status` reports the transition. Once a
    # delete finishes the pool no longer exists, so this operation returns
    # `ResourceNotFoundException` rather than a deleted status.
    rest_operation get_credential_provider_pool, "GetCredentialProviderPool", ::AWS::CredentialBrokerControl::GetCredentialProviderPoolRequest, ::AWS::CredentialBrokerControl::GetCredentialProviderPoolResponse, "POST", "/GetCredentialProviderPool",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCREDENTIALPROVIDERPOOL, throttling_error_codes: THROTTLING_ERRORS_GETCREDENTIALPROVIDERPOOL}

    # Updates a CredentialProviderPool. Partial update, only provided fields
    # are modified; omitted fields are left unchanged.
    #
    # The update is applied asynchronously and the operation is idempotent.
    # The operation returns the pool with a transitional `status`; poll
    # `GetCredentialProviderPool` to observe the transition.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs these actions on your behalf, each
    # only when the request calls for it: `sso:CreateApplication`,
    # `sso:PutApplicationAuthenticationMethod`, `sso:PutApplicationGrant`,
    # and `sso:PutApplicationAssignmentConfiguration` when the request
    # associates an IAM Identity Center instance; `sso:DeleteApplication`
    # when it disassociates one; and `kms:CreateGrant`, `kms:DescribeKey`,
    # `kms:GenerateDataKeyWithoutPlaintext`, `kms:ReEncryptFrom`,
    # `kms:ReEncryptTo`, `kms:Encrypt`, and `kms:Decrypt` when it sets or
    # changes a customer managed KMS key, which re-encrypts the pool's
    # stored credentials under that key.
    rest_operation update_credential_provider_pool, "UpdateCredentialProviderPool", ::AWS::CredentialBrokerControl::UpdateCredentialProviderPoolRequest, ::AWS::CredentialBrokerControl::UpdateCredentialProviderPoolResponse, "POST", "/UpdateCredentialProviderPool",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECREDENTIALPROVIDERPOOL, throttling_error_codes: THROTTLING_ERRORS_UPDATECREDENTIALPROVIDERPOOL}

    # Deletes a CredentialProviderPool. Deletion is asynchronous; the pool
    # transitions to DELETING.
    #
    # The operation is idempotent. Poll `GetCredentialProviderPool` until it
    # returns a resource-not-found error to observe that deletion has
    # finished.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs `sso:DeleteApplication` on your
    # behalf, but only when the pool is associated with an IAM Identity
    # Center instance.
    rest_operation delete_credential_provider_pool, "DeleteCredentialProviderPool", ::AWS::CredentialBrokerControl::DeleteCredentialProviderPoolRequest, ::AWS::CredentialBrokerControl::DeleteCredentialProviderPoolResponse, "POST", "/DeleteCredentialProviderPool",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECREDENTIALPROVIDERPOOL, throttling_error_codes: THROTTLING_ERRORS_DELETECREDENTIALPROVIDERPOOL}

    # Lists the CredentialProviderPools in your account, optionally filtered
    # by name substring. Each entry is a summary that omits the pool's
    # encryption and IAM Identity Center configuration; call
    # `GetCredentialProviderPool` for a single pool's full detail.
    rest_operation list_credential_provider_pools, "ListCredentialProviderPools", ::AWS::CredentialBrokerControl::ListCredentialProviderPoolsRequest, ::AWS::CredentialBrokerControl::ListCredentialProviderPoolsResponse, "POST", "/ListCredentialProviderPools",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCREDENTIALPROVIDERPOOLS, throttling_error_codes: THROTTLING_ERRORS_LISTCREDENTIALPROVIDERPOOLS}

    # Creates a CredentialProvider under a parent CredentialProviderPool.
    # The provider type is determined by which member of
    # `providerConfigurationInput` you set: `oauthConfiguration` creates an
    # `OAUTH` provider, `apiKeyConfiguration` an `API_KEY` provider. Set
    # exactly one. The operation always returns 202 Accepted.
    #
    # Creation is asynchronous. The provider is returned with a transitional
    # `status` and reaches `READY` or `FAILED` on its own; poll
    # `GetCredentialProvider` to observe the transition.
    #
    # Credentials this provider caches are encrypted under the parent pool's
    # encryption configuration unless the provider overrides it. Within
    # `oauthConfiguration`, set `providerEncryptionConfiguration` to a
    # customer managed key to use that key in place of the pool's, or to
    # `inheritFromPool` to follow the pool. A provider cannot select
    # service-managed encryption on its own, the only way to use the
    # service-owned key is to inherit it from a pool configured that way. An
    # OAuth provider's response reports which applies in `encryptionSource`,
    # as `INHERITED` or `PROVIDER_OVERRIDE`, alongside the resolved
    # `encryptionConfiguration`.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs these actions on your behalf, each
    # only when the request calls for it: `secretsmanager:GetSecretValue`
    # and `secretsmanager:DescribeSecret` when the provider references a
    # secret you own; `secretsmanager:CreateSecret` when you supply the
    # credential value instead, so that the service stores it in a secret it
    # creates; and `kms:CreateGrant`, `kms:DescribeKey`,
    # `kms:GenerateDataKeyWithoutPlaintext`, `kms:ReEncryptFrom`,
    # `kms:ReEncryptTo`, `kms:Encrypt`, and `kms:Decrypt` when a customer
    # managed KMS key is in use.
    rest_operation create_credential_provider, "CreateCredentialProvider", ::AWS::CredentialBrokerControl::CreateCredentialProviderRequest, ::AWS::CredentialBrokerControl::CreateCredentialProviderResponse, "POST", "/CreateCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECREDENTIALPROVIDER, throttling_error_codes: THROTTLING_ERRORS_CREATECREDENTIALPROVIDER},
      idempotency_token: true

    # Retrieves a CredentialProvider of any provider type. Credential
    # material is never returned: the response reports the Amazon Resource
    # Name of the secret holding each credential, not its value. Nor does
    # the response include the provider's tags; call `ListTagsForResource`
    # for those.
    #
    # This is also the operation to poll while an asynchronous create,
    # update, or delete settles: `status` reports the transition. Once a
    # delete finishes the provider no longer exists, so this operation
    # returns `ResourceNotFoundException` rather than a deleted status.
    rest_operation get_credential_provider, "GetCredentialProvider", ::AWS::CredentialBrokerControl::GetCredentialProviderRequest, ::AWS::CredentialBrokerControl::GetCredentialProviderResponse, "POST", "/GetCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCREDENTIALPROVIDER, throttling_error_codes: THROTTLING_ERRORS_GETCREDENTIALPROVIDER}

    # Updates a CredentialProvider asynchronously. Supply only the fields to
    # change; omitted fields are left unchanged (partial update). The
    # configuration member you set must match the provider's existing type
    # — an update cannot change the provider type.
    #
    # The operation is idempotent. It returns the provider with a
    # transitional `status`; poll `GetCredentialProvider` to observe the
    # transition.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs these actions on your behalf, each
    # only when the request calls for it: `secretsmanager:GetSecretValue`
    # and `secretsmanager:DescribeSecret` when the provider references a
    # secret you own; `secretsmanager:CreateSecret` and
    # `secretsmanager:PutSecretValue` when you supply the credential value
    # instead, so that the service stores it in a secret it creates or
    # updates; `secretsmanager:DeleteSecret` when an update leaves a
    # service-created secret no longer needed; and `kms:CreateGrant`,
    # `kms:DescribeKey`, `kms:GenerateDataKeyWithoutPlaintext`,
    # `kms:ReEncryptFrom`, `kms:ReEncryptTo`, `kms:Encrypt`, and
    # `kms:Decrypt` when a customer managed KMS key is in use.
    rest_operation update_credential_provider, "UpdateCredentialProvider", ::AWS::CredentialBrokerControl::UpdateCredentialProviderRequest, ::AWS::CredentialBrokerControl::UpdateCredentialProviderResponse, "POST", "/UpdateCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECREDENTIALPROVIDER, throttling_error_codes: THROTTLING_ERRORS_UPDATECREDENTIALPROVIDER}

    # Accepts an asynchronous request to delete a CredentialProvider of any
    # provider type.
    #
    # The operation is idempotent. Poll `GetCredentialProvider` until it
    # returns a resource-not-found error to observe that deletion has
    # finished.
    #
    # **Required permissions:** in addition to permission for this
    # operation, the service performs `secretsmanager:DeleteSecret` on your
    # behalf, but only when the provider's credential is held in a secret
    # the service created. A provider that references a secret you own
    # leaves that secret untouched.
    rest_operation delete_credential_provider, "DeleteCredentialProvider", ::AWS::CredentialBrokerControl::DeleteCredentialProviderRequest, ::AWS::CredentialBrokerControl::DeleteCredentialProviderResponse, "POST", "/DeleteCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECREDENTIALPROVIDER, throttling_error_codes: THROTTLING_ERRORS_DELETECREDENTIALPROVIDER}

    # Lists the CredentialProviders in a pool, optionally filtered by name
    # substring and provider type. Each entry is a summary that omits the
    # provider's type-specific configuration; call `GetCredentialProvider`
    # for a single provider's full detail.
    #
    # Results are returned in no particular order, and the order may change
    # between calls. Do not rely on it.
    rest_operation list_credential_providers, "ListCredentialProviders", ::AWS::CredentialBrokerControl::ListCredentialProvidersRequest, ::AWS::CredentialBrokerControl::ListCredentialProvidersResponse, "POST", "/ListCredentialProviders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCREDENTIALPROVIDERS, throttling_error_codes: THROTTLING_ERRORS_LISTCREDENTIALPROVIDERS}

    def list_credential_provider_pools_pages(input : ListCredentialProviderPoolsRequest) : ::Iterator(ListCredentialProviderPoolsResponse)
      Paginators::ListCredentialProviderPools.new(self, input)
    end

    define_kwargs_overload(:list_credential_provider_pools_pages, ListCredentialProviderPoolsRequest, ::Iterator(ListCredentialProviderPoolsResponse))

    def list_credential_provider_pools_each_item(input : ListCredentialProviderPoolsRequest) : ::Iterator(CredentialProviderPoolSummary)
      list_credential_provider_pools_pages(input).flat_map do |page|
        page.items || ::Array(CredentialProviderPoolSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_credential_provider_pools_each_item, ListCredentialProviderPoolsRequest, ::Iterator(CredentialProviderPoolSummary))

    def list_credential_providers_pages(input : ListCredentialProvidersRequest) : ::Iterator(ListCredentialProvidersResponse)
      Paginators::ListCredentialProviders.new(self, input)
    end

    define_kwargs_overload(:list_credential_providers_pages, ListCredentialProvidersRequest, ::Iterator(ListCredentialProvidersResponse))

    def list_credential_providers_each_item(input : ListCredentialProvidersRequest) : ::Iterator(CredentialProviderSummary)
      list_credential_providers_pages(input).flat_map do |page|
        page.items || ::Array(CredentialProviderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_credential_providers_each_item, ListCredentialProvidersRequest, ::Iterator(CredentialProviderSummary))

    # Poll until an async create or update reaches a terminal lifecycle
    # state.
    def wait_until_credential_provider_pool_ready(input : GetCredentialProviderPoolRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCredentialProviderPoolResponse
      AWS::Waiters.poll(
        waiter_name: "CredentialProviderPoolReady",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetCredentialProviderPoolResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_credential_provider_pool(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "READY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetCredentialProviderPoolResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_credential_provider_pool_ready, GetCredentialProviderPoolRequest, GetCredentialProviderPoolResponse)

    # Poll until an async delete removes the pool.
    def wait_until_credential_provider_pool_deleted(input : GetCredentialProviderPoolRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "CredentialProviderPoolDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetCredentialProviderPoolResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_credential_provider_pool(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_credential_provider_pool_deleted, GetCredentialProviderPoolRequest, ::Nil)

    # Poll until an async create or update reaches a terminal lifecycle
    # state.
    def wait_until_credential_provider_ready(input : GetCredentialProviderRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCredentialProviderResponse
      AWS::Waiters.poll(
        waiter_name: "CredentialProviderReady",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetCredentialProviderResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_credential_provider(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "READY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetCredentialProviderResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_credential_provider_ready, GetCredentialProviderRequest, GetCredentialProviderResponse)

    # Poll until an async delete removes the provider.
    def wait_until_credential_provider_deleted(input : GetCredentialProviderRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "CredentialProviderDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetCredentialProviderResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_credential_provider(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_credential_provider_deleted, GetCredentialProviderRequest, ::Nil)
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_credential_provider_pool, input: CreateCredentialProviderPoolRequest, output: CreateCredentialProviderPoolResponse, kind: :request},
      {name: :get_credential_provider_pool, input: GetCredentialProviderPoolRequest, output: GetCredentialProviderPoolResponse, kind: :request},
      {name: :update_credential_provider_pool, input: UpdateCredentialProviderPoolRequest, output: UpdateCredentialProviderPoolResponse, kind: :request},
      {name: :delete_credential_provider_pool, input: DeleteCredentialProviderPoolRequest, output: DeleteCredentialProviderPoolResponse, kind: :request},
      {name: :list_credential_provider_pools, input: ListCredentialProviderPoolsRequest, output: ListCredentialProviderPoolsResponse, kind: :request},
      {name: :create_credential_provider, input: CreateCredentialProviderRequest, output: CreateCredentialProviderResponse, kind: :request},
      {name: :get_credential_provider, input: GetCredentialProviderRequest, output: GetCredentialProviderResponse, kind: :request},
      {name: :update_credential_provider, input: UpdateCredentialProviderRequest, output: UpdateCredentialProviderResponse, kind: :request},
      {name: :delete_credential_provider, input: DeleteCredentialProviderRequest, output: DeleteCredentialProviderResponse, kind: :request},
      {name: :list_credential_providers, input: ListCredentialProvidersRequest, output: ListCredentialProvidersResponse, kind: :request},
    }
  end
end
