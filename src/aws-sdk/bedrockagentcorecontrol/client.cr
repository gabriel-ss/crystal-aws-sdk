require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BedrockAgentCoreControl
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("bedrock-agentcore-control", config, signing_name: "bedrock-agentcore", sdk_id: "Bedrock AgentCore Control")
    end

    private RETRYABLE_ERRORS_CREATECAPACITYPROVIDER = ::Set(::String){"RetryableConflictException"}
    private RETRYABLE_ERRORS_UPDATECAPACITYPROVIDER = ::Set(::String){"RetryableConflictException"}
    private RETRYABLE_ERRORS_DELETECAPACITYPROVIDER = ::Set(::String){"RetryableConflictException"}
    private RETRYABLE_ERRORS_CREATEMEMORY           = ::Set(::String){"ServiceException", "ThrottledException"}
    private RETRYABLE_ERRORS_GETMEMORY              = ::Set(::String){"ServiceException", "ThrottledException"}
    private RETRYABLE_ERRORS_UPDATEMEMORY           = ::Set(::String){"ServiceException", "ThrottledException"}
    private RETRYABLE_ERRORS_DELETEMEMORY           = ::Set(::String){"ServiceException", "ThrottledException"}
    private RETRYABLE_ERRORS_LISTMEMORIES           = ::Set(::String){"ServiceException", "ThrottledException"}
    # Deletes the resource-based policy for a specified resource.
    #
    # **Note:**
    #
    # This feature is currently available only for AgentCore Runtime and
    # Gateway.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::BedrockAgentCoreControl::DeleteResourcePolicyRequest, ::AWS::BedrockAgentCoreControl::DeleteResourcePolicyResponse, "DELETE", "/resourcepolicy/{resourceArn}", path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the resource-based policy for a specified resource.
    #
    # **Note:**
    #
    # This feature is currently available only for AgentCore Runtime and
    # Gateway.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::BedrockAgentCoreControl::GetResourcePolicyRequest, ::AWS::BedrockAgentCoreControl::GetResourcePolicyResponse, "GET", "/resourcepolicy/{resourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a token vault.
    rest_operation get_token_vault, "GetTokenVault", ::AWS::BedrockAgentCoreControl::GetTokenVaultRequest, ::AWS::BedrockAgentCoreControl::GetTokenVaultResponse, "POST", "/identities/get-token-vault",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists the tags associated with the specified resource.
    #
    # **Note:**
    #
    # This feature is currently available only for AgentCore Runtime,
    # Browser, Browser Profile, Code Interpreter tool, and Gateway.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BedrockAgentCoreControl::ListTagsForResourceRequest, ::AWS::BedrockAgentCoreControl::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates or updates a resource-based policy for a resource with the
    # specified resourceArn.
    #
    # **Note:**
    #
    # This feature is currently available only for AgentCore Runtime and
    # Gateway.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::BedrockAgentCoreControl::PutResourcePolicyRequest, ::AWS::BedrockAgentCoreControl::PutResourcePolicyResponse, "PUT", "/resourcepolicy/{resourceArn}", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Resets the key material for a token vault whose customer managed KMS
    # key has been deleted, and re-encrypts the token vault with an Amazon
    # Web Services managed key so that you can use the token vault again.
    #
    # **Important:**
    #
    # This operation can't be undone. The reset permanently deletes the
    # OAuth2 access tokens and refresh tokens stored in the token vault,
    # including tokens obtained through all supported flows. After the
    # reset, your agents must complete these flows again to get new tokens,
    # and for user-delegated flows your users must authorize access again.
    # The reset doesn't delete your credential providers or their
    # configuration.
    #
    # You can reset a token vault only if its customer managed key has been
    # deleted. If the key still exists, including when it's disabled or
    # scheduled for deletion, this operation returns a
    # `ValidationException`. To use the token vault again, enable the key or
    # cancel its scheduled deletion in KMS. To switch to a different key,
    # use `SetTokenVaultCMK`.
    rest_operation reset_token_vault_key_material, "ResetTokenVaultKeyMaterial", ::AWS::BedrockAgentCoreControl::ResetTokenVaultKeyMaterialRequest, ::AWS::BedrockAgentCoreControl::ResetTokenVaultKeyMaterialResponse, "POST", "/identities/reset-token-vault-key-material",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Sets the customer master key (CMK) for a token vault.
    rest_operation set_token_vault_cmk, "SetTokenVaultCMK", ::AWS::BedrockAgentCoreControl::SetTokenVaultCMKRequest, ::AWS::BedrockAgentCoreControl::SetTokenVaultCMKResponse, "POST", "/identities/set-token-vault-cmk",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Associates the specified tags to a resource with the specified
    # resourceArn. If existing tags on a resource are not specified in the
    # request parameters, they are not changed. When a resource is deleted,
    # the tags associated with that resource are also deleted.
    #
    # **Note:**
    #
    # This feature is currently available only for AgentCore Runtime,
    # Browser, Browser Profile, Code Interpreter tool, and Gateway.
    rest_operation tag_resource, "TagResource", ::AWS::BedrockAgentCoreControl::TagResourceRequest, ::AWS::BedrockAgentCoreControl::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes the specified tags from the specified resource.
    #
    # **Note:**
    #
    # This feature is currently available only for AgentCore Runtime,
    # Browser, Browser Profile, Code Interpreter tool, and Gateway.
    rest_operation untag_resource, "UntagResource", ::AWS::BedrockAgentCoreControl::UntagResourceRequest, ::AWS::BedrockAgentCoreControl::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an AgentCore Runtime endpoint.
    rest_operation create_agent_runtime_endpoint, "CreateAgentRuntimeEndpoint", ::AWS::BedrockAgentCoreControl::CreateAgentRuntimeEndpointRequest, ::AWS::BedrockAgentCoreControl::CreateAgentRuntimeEndpointResponse, "PUT", "/runtimes/{agentRuntimeId}/runtime-endpoints/", path_shape: "CreateAgentRuntimeEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Gets information about an Amazon Secure AgentEndpoint.
    rest_operation get_agent_runtime_endpoint, "GetAgentRuntimeEndpoint", ::AWS::BedrockAgentCoreControl::GetAgentRuntimeEndpointRequest, ::AWS::BedrockAgentCoreControl::GetAgentRuntimeEndpointResponse, "GET", "/runtimes/{agentRuntimeId}/runtime-endpoints/{endpointName}/", path_shape: "GetAgentRuntimeEndpointRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Amazon Bedrock AgentCore Runtime endpoint.
    rest_operation update_agent_runtime_endpoint, "UpdateAgentRuntimeEndpoint", ::AWS::BedrockAgentCoreControl::UpdateAgentRuntimeEndpointRequest, ::AWS::BedrockAgentCoreControl::UpdateAgentRuntimeEndpointResponse, "PUT", "/runtimes/{agentRuntimeId}/runtime-endpoints/{endpointName}/", path_shape: "UpdateAgentRuntimeEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an AgentCore Runtime endpoint.
    rest_operation delete_agent_runtime_endpoint, "DeleteAgentRuntimeEndpoint", ::AWS::BedrockAgentCoreControl::DeleteAgentRuntimeEndpointRequest, ::AWS::BedrockAgentCoreControl::DeleteAgentRuntimeEndpointResponse, "DELETE", "/runtimes/{agentRuntimeId}/runtime-endpoints/{endpointName}/", path_shape: "DeleteAgentRuntimeEndpointRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Lists all endpoints for a specific Amazon Secure Agent.
    rest_operation list_agent_runtime_endpoints, "ListAgentRuntimeEndpoints", ::AWS::BedrockAgentCoreControl::ListAgentRuntimeEndpointsRequest, ::AWS::BedrockAgentCoreControl::ListAgentRuntimeEndpointsResponse, "POST", "/runtimes/{agentRuntimeId}/runtime-endpoints/", path_shape: "ListAgentRuntimeEndpointsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the account's service-defined default Agent Insight Store. The
    # logical default exists for every enrolled account; its backing state
    # may be initialized on first access.
    rest_operation get_agent_insight_store, "GetAgentInsightStore", ::AWS::BedrockAgentCoreControl::GetAgentInsightStoreRequest, ::AWS::BedrockAgentCoreControl::GetAgentInsightStoreResponse, "GET", "/agent-insight-stores/{agentInsightStoreId}", path_shape: "GetAgentInsightStoreRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the enablement status or encryption configuration of an Agent
    # Insight Store.
    rest_operation update_agent_insight_store, "UpdateAgentInsightStore", ::AWS::BedrockAgentCoreControl::UpdateAgentInsightStoreRequest, ::AWS::BedrockAgentCoreControl::UpdateAgentInsightStoreResponse, "PUT", "/agent-insight-stores/{agentInsightStoreId}", path_shape: "UpdateAgentInsightStoreRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Lists the account's service-defined default Agent Insight Store. The
    # singleton backing state may be initialized on first access.
    rest_operation list_agent_insight_stores, "ListAgentInsightStores", ::AWS::BedrockAgentCoreControl::ListAgentInsightStoresRequest, ::AWS::BedrockAgentCoreControl::ListAgentInsightStoresResponse, "POST", "/agent-insight-stores",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates an Amazon Bedrock AgentCore Runtime.
    rest_operation create_agent_runtime, "CreateAgentRuntime", ::AWS::BedrockAgentCoreControl::CreateAgentRuntimeRequest, ::AWS::BedrockAgentCoreControl::CreateAgentRuntimeResponse, "PUT", "/runtimes/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets an Amazon Bedrock AgentCore Runtime.
    rest_operation get_agent_runtime, "GetAgentRuntime", ::AWS::BedrockAgentCoreControl::GetAgentRuntimeRequest, ::AWS::BedrockAgentCoreControl::GetAgentRuntimeResponse, "GET", "/runtimes/{agentRuntimeId}/", path_shape: "GetAgentRuntimeRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Amazon Secure Agent.
    rest_operation update_agent_runtime, "UpdateAgentRuntime", ::AWS::BedrockAgentCoreControl::UpdateAgentRuntimeRequest, ::AWS::BedrockAgentCoreControl::UpdateAgentRuntimeResponse, "PUT", "/runtimes/{agentRuntimeId}/", path_shape: "UpdateAgentRuntimeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an Amazon Bedrock AgentCore Runtime, or a single version of an
    # AgentCore Runtime when you provide the version qualifier.
    rest_operation delete_agent_runtime, "DeleteAgentRuntime", ::AWS::BedrockAgentCoreControl::DeleteAgentRuntimeRequest, ::AWS::BedrockAgentCoreControl::DeleteAgentRuntimeResponse, "DELETE", "/runtimes/{agentRuntimeId}/", path_shape: "DeleteAgentRuntimeRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Lists all Amazon Secure Agents in your account.
    rest_operation list_agent_runtimes, "ListAgentRuntimes", ::AWS::BedrockAgentCoreControl::ListAgentRuntimesRequest, ::AWS::BedrockAgentCoreControl::ListAgentRuntimesResponse, "POST", "/runtimes/",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all versions of a specific Amazon Secure Agent.
    rest_operation list_agent_runtime_versions, "ListAgentRuntimeVersions", ::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsRequest, ::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsResponse, "POST", "/runtimes/{agentRuntimeId}/versions/", path_shape: "ListAgentRuntimeVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about an API key credential provider.
    rest_operation get_api_key_credential_provider, "GetApiKeyCredentialProvider", ::AWS::BedrockAgentCoreControl::GetApiKeyCredentialProviderRequest, ::AWS::BedrockAgentCoreControl::GetApiKeyCredentialProviderResponse, "POST", "/identities/GetApiKeyCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DecryptionFailure, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Updates an existing API key credential provider.
    rest_operation update_api_key_credential_provider, "UpdateApiKeyCredentialProvider", ::AWS::BedrockAgentCoreControl::UpdateApiKeyCredentialProviderRequest, ::AWS::BedrockAgentCoreControl::UpdateApiKeyCredentialProviderResponse, "POST", "/identities/UpdateApiKeyCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DecryptionFailure, EncryptionFailure, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException]

    # Deletes an API key credential provider.
    rest_operation delete_api_key_credential_provider, "DeleteApiKeyCredentialProvider", ::AWS::BedrockAgentCoreControl::DeleteApiKeyCredentialProviderRequest, ::AWS::BedrockAgentCoreControl::DeleteApiKeyCredentialProviderResponse, "POST", "/identities/DeleteApiKeyCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates a new API key credential provider.
    rest_operation create_api_key_credential_provider, "CreateApiKeyCredentialProvider", ::AWS::BedrockAgentCoreControl::CreateApiKeyCredentialProviderRequest, ::AWS::BedrockAgentCoreControl::CreateApiKeyCredentialProviderResponse, "POST", "/identities/CreateApiKeyCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DecryptionFailure, EncryptionFailure, InternalServerException, ResourceLimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists all API key credential providers in your account.
    rest_operation list_api_key_credential_providers, "ListApiKeyCredentialProviders", ::AWS::BedrockAgentCoreControl::ListApiKeyCredentialProvidersRequest, ::AWS::BedrockAgentCoreControl::ListApiKeyCredentialProvidersResponse, "POST", "/identities/ListApiKeyCredentialProviders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates a browser profile in Amazon Bedrock AgentCore. A browser
    # profile stores persistent browser data such as cookies, local storage,
    # session storage, and browsing history that can be saved from browser
    # sessions and reused in subsequent sessions.
    rest_operation create_browser_profile, "CreateBrowserProfile", ::AWS::BedrockAgentCoreControl::CreateBrowserProfileRequest, ::AWS::BedrockAgentCoreControl::CreateBrowserProfileResponse, "PUT", "/browser-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about a browser profile.
    rest_operation get_browser_profile, "GetBrowserProfile", ::AWS::BedrockAgentCoreControl::GetBrowserProfileRequest, ::AWS::BedrockAgentCoreControl::GetBrowserProfileResponse, "GET", "/browser-profiles/{profileId}", path_shape: "GetBrowserProfileRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a browser profile.
    rest_operation delete_browser_profile, "DeleteBrowserProfile", ::AWS::BedrockAgentCoreControl::DeleteBrowserProfileRequest, ::AWS::BedrockAgentCoreControl::DeleteBrowserProfileResponse, "DELETE", "/browser-profiles/{profileId}", path_shape: "DeleteBrowserProfileRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Lists all browser profiles in your account.
    rest_operation list_browser_profiles, "ListBrowserProfiles", ::AWS::BedrockAgentCoreControl::ListBrowserProfilesRequest, ::AWS::BedrockAgentCoreControl::ListBrowserProfilesResponse, "POST", "/browser-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a custom browser.
    rest_operation create_browser, "CreateBrowser", ::AWS::BedrockAgentCoreControl::CreateBrowserRequest, ::AWS::BedrockAgentCoreControl::CreateBrowserResponse, "PUT", "/browsers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about a custom browser.
    rest_operation get_browser, "GetBrowser", ::AWS::BedrockAgentCoreControl::GetBrowserRequest, ::AWS::BedrockAgentCoreControl::GetBrowserResponse, "GET", "/browsers/{browserId}", path_shape: "GetBrowserRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Deletes a custom browser.
    rest_operation delete_browser, "DeleteBrowser", ::AWS::BedrockAgentCoreControl::DeleteBrowserRequest, ::AWS::BedrockAgentCoreControl::DeleteBrowserResponse, "DELETE", "/browsers/{browserId}", path_shape: "DeleteBrowserRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Lists all custom browsers in your account.
    rest_operation list_browsers, "ListBrowsers", ::AWS::BedrockAgentCoreControl::ListBrowsersRequest, ::AWS::BedrockAgentCoreControl::ListBrowsersResponse, "POST", "/browsers",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a capacity provider. A capacity provider defines the Amazon
    # EC2 infrastructure for AgentCore Runtime, including the operating
    # system, allowed instance types, networking, and storage. It also
    # specifies the IAM permissions that AgentCore uses to manage those
    # instances.
    #
    # The capacity provider name must be unique within your account. After
    # you create the capacity provider, it enters a `CREATING` state and
    # transitions to `READY` when it is available for use.
    rest_operation create_capacity_provider, "CreateCapacityProvider", ::AWS::BedrockAgentCoreControl::CreateCapacityProviderRequest, ::AWS::BedrockAgentCoreControl::CreateCapacityProviderResponse, "PUT", "/capacity-providers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, RetryableConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECAPACITYPROVIDER},
      idempotency_token: true

    # Retrieves information about a capacity provider, including its status,
    # permissions configuration, and compute configuration.
    rest_operation get_capacity_provider, "GetCapacityProvider", ::AWS::BedrockAgentCoreControl::GetCapacityProviderRequest, ::AWS::BedrockAgentCoreControl::GetCapacityProviderResponse, "GET", "/capacity-providers/{capacityProviderId}", path_shape: "GetCapacityProviderInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a capacity provider. Only the description can be changed. To
    # change other configuration, such as instance types, networking, or
    # storage, create a new capacity provider.
    rest_operation update_capacity_provider, "UpdateCapacityProvider", ::AWS::BedrockAgentCoreControl::UpdateCapacityProviderRequest, ::AWS::BedrockAgentCoreControl::UpdateCapacityProviderResponse, "PUT", "/capacity-providers/{capacityProviderId}", path_shape: "UpdateCapacityProviderInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, RetryableConflictException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAPACITYPROVIDER},
      idempotency_token: true

    # Deletes a capacity provider. Before you delete a capacity provider,
    # disassociate all agent runtimes and runtime versions that reference
    # it. If any references remain, the operation fails.
    rest_operation delete_capacity_provider, "DeleteCapacityProvider", ::AWS::BedrockAgentCoreControl::DeleteCapacityProviderRequest, ::AWS::BedrockAgentCoreControl::DeleteCapacityProviderResponse, "DELETE", "/capacity-providers/{capacityProviderId}", path_shape: "DeleteCapacityProviderInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, RetryableConflictException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAPACITYPROVIDER},
      idempotency_token: true

    # Lists the capacity providers in your account and returns summary
    # information for each one. To retrieve the full configuration for a
    # specific capacity provider, use `GetCapacityProvider`. Results are
    # paginated; use the `nextToken` parameter to retrieve additional
    # results.
    rest_operation list_capacity_providers, "ListCapacityProviders", ::AWS::BedrockAgentCoreControl::ListCapacityProvidersRequest, ::AWS::BedrockAgentCoreControl::ListCapacityProvidersResponse, "POST", "/capacity-providers",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the agent runtime versions that are associated with a capacity
    # provider. Use this operation to identify the runtimes you must
    # disassociate before you can delete the capacity provider. Results are
    # paginated; use the `nextToken` parameter to retrieve additional
    # results.
    rest_operation list_agent_runtime_versions_by_capacity_provider, "ListAgentRuntimeVersionsByCapacityProvider", ::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsByCapacityProviderRequest, ::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsByCapacityProviderResponse, "POST", "/capacity-providers/{capacityProviderId}/runtime-versions", path_shape: "ListAgentRuntimeVersionsByCapacityProviderInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a custom code interpreter.
    rest_operation create_code_interpreter, "CreateCodeInterpreter", ::AWS::BedrockAgentCoreControl::CreateCodeInterpreterRequest, ::AWS::BedrockAgentCoreControl::CreateCodeInterpreterResponse, "PUT", "/code-interpreters",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about a custom code interpreter.
    rest_operation get_code_interpreter, "GetCodeInterpreter", ::AWS::BedrockAgentCoreControl::GetCodeInterpreterRequest, ::AWS::BedrockAgentCoreControl::GetCodeInterpreterResponse, "GET", "/code-interpreters/{codeInterpreterId}", path_shape: "GetCodeInterpreterRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Deletes a custom code interpreter.
    rest_operation delete_code_interpreter, "DeleteCodeInterpreter", ::AWS::BedrockAgentCoreControl::DeleteCodeInterpreterRequest, ::AWS::BedrockAgentCoreControl::DeleteCodeInterpreterResponse, "DELETE", "/code-interpreters/{codeInterpreterId}", path_shape: "DeleteCodeInterpreterRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Lists all custom code interpreters in your account.
    rest_operation list_code_interpreters, "ListCodeInterpreters", ::AWS::BedrockAgentCoreControl::ListCodeInterpretersRequest, ::AWS::BedrockAgentCoreControl::ListCodeInterpretersResponse, "POST", "/code-interpreters",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a new configuration bundle resource. A configuration bundle
    # stores versioned component configurations for agent evaluation
    # workflows.
    rest_operation create_configuration_bundle, "CreateConfigurationBundle", ::AWS::BedrockAgentCoreControl::CreateConfigurationBundleRequest, ::AWS::BedrockAgentCoreControl::CreateConfigurationBundleResponse, "POST", "/configuration-bundles/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets the latest version of a configuration bundle. By default, returns
    # the latest version on the mainline branch. Use
    # `GetConfigurationBundleVersion` to retrieve a specific historical
    # version.
    rest_operation get_configuration_bundle, "GetConfigurationBundle", ::AWS::BedrockAgentCoreControl::GetConfigurationBundleRequest, ::AWS::BedrockAgentCoreControl::GetConfigurationBundleResponse, "GET", "/configuration-bundles/{bundleId}", path_shape: "GetConfigurationBundleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a configuration bundle by creating a new version with the
    # specified changes. Each update creates a new version in the version
    # history.
    rest_operation update_configuration_bundle, "UpdateConfigurationBundle", ::AWS::BedrockAgentCoreControl::UpdateConfigurationBundleRequest, ::AWS::BedrockAgentCoreControl::UpdateConfigurationBundleResponse, "PUT", "/configuration-bundles/{bundleId}", path_shape: "UpdateConfigurationBundleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a configuration bundle and all of its versions.
    rest_operation delete_configuration_bundle, "DeleteConfigurationBundle", ::AWS::BedrockAgentCoreControl::DeleteConfigurationBundleRequest, ::AWS::BedrockAgentCoreControl::DeleteConfigurationBundleResponse, "DELETE", "/configuration-bundles/{bundleId}", path_shape: "DeleteConfigurationBundleRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all configuration bundles in the account.
    rest_operation list_configuration_bundles, "ListConfigurationBundles", ::AWS::BedrockAgentCoreControl::ListConfigurationBundlesRequest, ::AWS::BedrockAgentCoreControl::ListConfigurationBundlesResponse, "POST", "/configuration-bundles",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets a specific version of a configuration bundle by its version
    # identifier.
    rest_operation get_configuration_bundle_version, "GetConfigurationBundleVersion", ::AWS::BedrockAgentCoreControl::GetConfigurationBundleVersionRequest, ::AWS::BedrockAgentCoreControl::GetConfigurationBundleVersionResponse, "GET", "/configuration-bundles/{bundleId}/versions/{versionId}", path_shape: "GetConfigurationBundleVersionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all versions of a configuration bundle, with optional filtering
    # by branch name or creation source.
    rest_operation list_configuration_bundle_versions, "ListConfigurationBundleVersions", ::AWS::BedrockAgentCoreControl::ListConfigurationBundleVersionsRequest, ::AWS::BedrockAgentCoreControl::ListConfigurationBundleVersionsResponse, "POST", "/configuration-bundles/{bundleId}/versions", path_shape: "ListConfigurationBundleVersionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new consent portal.
    rest_operation create_consent_portal, "CreateConsentPortal", ::AWS::BedrockAgentCoreControl::CreateConsentPortalRequest, ::AWS::BedrockAgentCoreControl::CreateConsentPortalResponse, "POST", "/identities/CreateConsentPortal",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException]

    # Retrieves information about a consent portal.
    rest_operation get_consent_portal, "GetConsentPortal", ::AWS::BedrockAgentCoreControl::GetConsentPortalRequest, ::AWS::BedrockAgentCoreControl::GetConsentPortalResponse, "POST", "/identities/GetConsentPortal",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Updates an existing consent portal.
    rest_operation update_consent_portal, "UpdateConsentPortal", ::AWS::BedrockAgentCoreControl::UpdateConsentPortalRequest, ::AWS::BedrockAgentCoreControl::UpdateConsentPortalResponse, "POST", "/identities/UpdateConsentPortal",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Deletes a consent portal.
    rest_operation delete_consent_portal, "DeleteConsentPortal", ::AWS::BedrockAgentCoreControl::DeleteConsentPortalRequest, ::AWS::BedrockAgentCoreControl::DeleteConsentPortalResponse, "POST", "/identities/DeleteConsentPortal",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists all of the consent portals in your account.
    rest_operation list_consent_portals, "ListConsentPortals", ::AWS::BedrockAgentCoreControl::ListConsentPortalsRequest, ::AWS::BedrockAgentCoreControl::ListConsentPortalsResponse, "POST", "/identities/ListConsentPortals",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates a new dataset resource asynchronously. Returns immediately
    # with status CREATING. Poll `GetDataset` until status transitions to
    # ACTIVE or CREATE_FAILED.
    rest_operation create_dataset, "CreateDataset", ::AWS::BedrockAgentCoreControl::CreateDatasetRequest, ::AWS::BedrockAgentCoreControl::CreateDatasetResponse, "POST", "/datasets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves dataset metadata. Use the `datasetVersion` query parameter
    # to retrieve a specific version's metadata. If absent, defaults to
    # DRAFT. For paginated example content, use `ListDatasetExamples`.
    rest_operation get_dataset, "GetDataset", ::AWS::BedrockAgentCoreControl::GetDatasetRequest, ::AWS::BedrockAgentCoreControl::GetDatasetResponse, "GET", "/datasets/{datasetId}", path_shape: "GetDatasetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a dataset's metadata. Synchronous operation. Only provided
    # fields are updated; omitted fields remain unchanged. To modify dataset
    # content, use `AddDatasetExamples`, `UpdateDatasetExamples`, or
    # `DeleteDatasetExamples`.
    rest_operation update_dataset, "UpdateDataset", ::AWS::BedrockAgentCoreControl::UpdateDatasetRequest, ::AWS::BedrockAgentCoreControl::UpdateDatasetResponse, "PUT", "/datasets/{datasetId}", path_shape: "UpdateDatasetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a dataset version or an entire dataset asynchronously. If
    # `datasetVersion` is absent, deletes all versions and the dataset
    # record itself. If provided, deletes only that specific version.
    rest_operation delete_dataset, "DeleteDataset", ::AWS::BedrockAgentCoreControl::DeleteDatasetRequest, ::AWS::BedrockAgentCoreControl::DeleteDatasetResponse, "DELETE", "/datasets/{datasetId}", path_shape: "DeleteDatasetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all datasets in the caller's account, paginated.
    rest_operation list_datasets, "ListDatasets", ::AWS::BedrockAgentCoreControl::ListDatasetsRequest, ::AWS::BedrockAgentCoreControl::ListDatasetsResponse, "POST", "/datasets/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Adds examples to the dataset's DRAFT. All examples are validated
    # against the dataset's schema type before any writes occur. If any
    # example fails validation, the entire batch is rejected (all-or-nothing
    # semantics).
    rest_operation add_dataset_examples, "AddDatasetExamples", ::AWS::BedrockAgentCoreControl::AddDatasetExamplesRequest, ::AWS::BedrockAgentCoreControl::AddDatasetExamplesResponse, "POST", "/datasets/{datasetId}/examples/add", path_shape: "AddDatasetExamplesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Publishes the current DRAFT as a new numbered version. The DRAFT is
    # preserved and remains editable after publishing. Returns immediately
    # with status UPDATING. Poll `GetDataset` until status transitions to
    # ACTIVE or UPDATE_FAILED.
    rest_operation create_dataset_version, "CreateDatasetVersion", ::AWS::BedrockAgentCoreControl::CreateDatasetVersionRequest, ::AWS::BedrockAgentCoreControl::CreateDatasetVersionResponse, "POST", "/datasets/{datasetId}/versions", path_shape: "CreateDatasetVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes specific examples by ID from DRAFT. All example IDs are
    # validated before any deletes occur. If any ID does not exist in DRAFT,
    # the entire batch is rejected (all-or-nothing semantics).
    rest_operation delete_dataset_examples, "DeleteDatasetExamples", ::AWS::BedrockAgentCoreControl::DeleteDatasetExamplesRequest, ::AWS::BedrockAgentCoreControl::DeleteDatasetExamplesResponse, "POST", "/datasets/{datasetId}/examples/delete", path_shape: "DeleteDatasetExamplesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Returns paginated examples from the dataset. The server embeds the
    # resolved version in the pagination token. Once pagination begins, all
    # subsequent pages are pinned to that version regardless of concurrent
    # mutations. A request with a pagination token can omit
    # `datasetVersion`. If it sets a version that differs from the token's
    # version, the request fails with a `ValidationException`.
    rest_operation list_dataset_examples, "ListDatasetExamples", ::AWS::BedrockAgentCoreControl::ListDatasetExamplesRequest, ::AWS::BedrockAgentCoreControl::ListDatasetExamplesResponse, "POST", "/datasets/{datasetId}/examples/list", path_shape: "ListDatasetExamplesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all published versions of a dataset, sorted by version number
    # descending (newest first). Does not include the DRAFT working copy.
    rest_operation list_dataset_versions, "ListDatasetVersions", ::AWS::BedrockAgentCoreControl::ListDatasetVersionsRequest, ::AWS::BedrockAgentCoreControl::ListDatasetVersionsResponse, "POST", "/datasets/{datasetId}/versions/list", path_shape: "ListDatasetVersionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates multiple existing examples in-place on DRAFT. All examples are
    # validated against the dataset's schema type before any writes occur.
    # If any example fails validation, the entire batch is rejected
    # (all-or-nothing semantics).
    rest_operation update_dataset_examples, "UpdateDatasetExamples", ::AWS::BedrockAgentCoreControl::UpdateDatasetExamplesRequest, ::AWS::BedrockAgentCoreControl::UpdateDatasetExamplesResponse, "POST", "/datasets/{datasetId}/examples/update", path_shape: "UpdateDatasetExamplesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a custom evaluator for agent quality assessment. Custom
    # evaluators can use either LLM-as-a-Judge configurations with
    # user-defined prompts, rating scales, and model settings, or code-based
    # configurations with customer-managed Lambda functions to evaluate
    # agent performance at tool call, trace, or session levels.
    rest_operation create_evaluator, "CreateEvaluator", ::AWS::BedrockAgentCoreControl::CreateEvaluatorRequest, ::AWS::BedrockAgentCoreControl::CreateEvaluatorResponse, "POST", "/evaluators/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves detailed information about an evaluator, including its
    # configuration, status, and metadata. Works with both built-in and
    # custom evaluators.
    rest_operation get_evaluator, "GetEvaluator", ::AWS::BedrockAgentCoreControl::GetEvaluatorRequest, ::AWS::BedrockAgentCoreControl::GetEvaluatorResponse, "GET", "/evaluators/{evaluatorId}", path_shape: "GetEvaluatorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a custom evaluator's configuration, description, or evaluation
    # level. Built-in evaluators cannot be updated. The evaluator must not
    # be locked for modification.
    rest_operation update_evaluator, "UpdateEvaluator", ::AWS::BedrockAgentCoreControl::UpdateEvaluatorRequest, ::AWS::BedrockAgentCoreControl::UpdateEvaluatorResponse, "PUT", "/evaluators/{evaluatorId}", path_shape: "UpdateEvaluatorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a custom evaluator. Builtin evaluators cannot be deleted. The
    # evaluator must not be referenced by any active online evaluation
    # configurations.
    rest_operation delete_evaluator, "DeleteEvaluator", ::AWS::BedrockAgentCoreControl::DeleteEvaluatorRequest, ::AWS::BedrockAgentCoreControl::DeleteEvaluatorResponse, "DELETE", "/evaluators/{evaluatorId}", path_shape: "DeleteEvaluatorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all available evaluators, including both builtin evaluators
    # provided by the service and custom evaluators created by the user.
    rest_operation list_evaluators, "ListEvaluators", ::AWS::BedrockAgentCoreControl::ListEvaluatorsRequest, ::AWS::BedrockAgentCoreControl::ListEvaluatorsResponse, "POST", "/evaluators",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Atomically creates or updates multiple rate limits for a gateway. The
    # operation updates existing limits with matching keys and creates new
    # limits for new keys. If the operation fails, the service applies no
    # changes. Retry the request after resolving the issue.
    rest_operation batch_put_gateway_rate_limits, "BatchPutGatewayRateLimits", ::AWS::BedrockAgentCoreControl::BatchPutGatewayRateLimitsRequest, ::AWS::BedrockAgentCoreControl::BatchPutGatewayRateLimitsResponse, "PUT", "/gateways/{gatewayIdentifier}/rate-limits/batch", path_shape: "BatchPutGatewayRateLimitsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a rate limit for a gateway. Rate limits define throttling
    # rules for each dimension that control request rates, token consumption
    # rates, and concurrent connections through the gateway.
    rest_operation create_gateway_rate_limit, "CreateGatewayRateLimit", ::AWS::BedrockAgentCoreControl::CreateGatewayRateLimitRequest, ::AWS::BedrockAgentCoreControl::CreateGatewayRateLimitResponse, "POST", "/gateways/{gatewayIdentifier}/rate-limits", path_shape: "CreateGatewayRateLimitRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a gateway rate limit.
    rest_operation delete_gateway_rate_limit, "DeleteGatewayRateLimit", ::AWS::BedrockAgentCoreControl::DeleteGatewayRateLimitRequest, ::AWS::BedrockAgentCoreControl::DeleteGatewayRateLimitResponse, "DELETE", "/gateways/{gatewayIdentifier}/rate-limits/{rateLimitId}", path_shape: "DeleteGatewayRateLimitRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a gateway rate limit.
    rest_operation get_gateway_rate_limit, "GetGatewayRateLimit", ::AWS::BedrockAgentCoreControl::GetGatewayRateLimitRequest, ::AWS::BedrockAgentCoreControl::GetGatewayRateLimitResponse, "GET", "/gateways/{gatewayIdentifier}/rate-limits/{rateLimitId}", path_shape: "GetGatewayRateLimitRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all rate limits for a gateway. Results are paginated. Use the
    # `nextToken` parameter to retrieve additional results.
    rest_operation list_gateway_rate_limits, "ListGatewayRateLimits", ::AWS::BedrockAgentCoreControl::ListGatewayRateLimitsRequest, ::AWS::BedrockAgentCoreControl::ListGatewayRateLimitsResponse, "GET", "/gateways/{gatewayIdentifier}/rate-limits", path_shape: "ListGatewayRateLimitsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the entries of a gateway rate limit. The dimension keys are
    # immutable after creation.
    rest_operation update_gateway_rate_limit, "UpdateGatewayRateLimit", ::AWS::BedrockAgentCoreControl::UpdateGatewayRateLimitRequest, ::AWS::BedrockAgentCoreControl::UpdateGatewayRateLimitResponse, "PATCH", "/gateways/{gatewayIdentifier}/rate-limits/{rateLimitId}", path_shape: "UpdateGatewayRateLimitRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a gateway for Amazon Bedrock Agent. A gateway serves as an
    # integration point between your agent and external services.
    #
    # If you specify `CUSTOM_JWT` as the `authorizerType`, you must provide
    # an `authorizerConfiguration`.
    rest_operation create_gateway, "CreateGateway", ::AWS::BedrockAgentCoreControl::CreateGatewayRequest, ::AWS::BedrockAgentCoreControl::CreateGatewayResponse, "POST", "/gateways/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes a gateway.
    rest_operation delete_gateway, "DeleteGateway", ::AWS::BedrockAgentCoreControl::DeleteGatewayRequest, ::AWS::BedrockAgentCoreControl::DeleteGatewayResponse, "DELETE", "/gateways/{gatewayIdentifier}/", path_shape: "DeleteGatewayRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a specific Gateway.
    rest_operation get_gateway, "GetGateway", ::AWS::BedrockAgentCoreControl::GetGatewayRequest, ::AWS::BedrockAgentCoreControl::GetGatewayResponse, "GET", "/gateways/{gatewayIdentifier}/", path_shape: "GetGatewayRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all gateways in the account.
    rest_operation list_gateways, "ListGateways", ::AWS::BedrockAgentCoreControl::ListGatewaysRequest, ::AWS::BedrockAgentCoreControl::ListGatewaysResponse, "GET", "/gateways/",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing gateway.
    #
    # Replaces the entire gateway configuration. Any optional field that you
    # omit, including fields in `protocolConfiguration`, is reset. For
    # information about retrieving the current configuration, see
    # [GetGateway](https://docs.aws.amazon.com/bedrock-agentcore-control/latest/APIReference/API_GetGateway.html).
    rest_operation update_gateway, "UpdateGateway", ::AWS::BedrockAgentCoreControl::UpdateGatewayRequest, ::AWS::BedrockAgentCoreControl::UpdateGatewayResponse, "PUT", "/gateways/{gatewayIdentifier}/", path_shape: "UpdateGatewayRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a rule for a gateway. Rules define conditions and actions that
    # control how requests are routed and processed through the gateway,
    # including principal-based access control and path-based routing.
    rest_operation create_gateway_rule, "CreateGatewayRule", ::AWS::BedrockAgentCoreControl::CreateGatewayRuleRequest, ::AWS::BedrockAgentCoreControl::CreateGatewayRuleResponse, "POST", "/gateways/{gatewayIdentifier}/rules", path_shape: "CreateGatewayRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes a gateway rule.
    rest_operation delete_gateway_rule, "DeleteGatewayRule", ::AWS::BedrockAgentCoreControl::DeleteGatewayRuleRequest, ::AWS::BedrockAgentCoreControl::DeleteGatewayRuleResponse, "DELETE", "/gateways/{gatewayIdentifier}/rules/{ruleId}", path_shape: "DeleteGatewayRuleRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific gateway rule.
    rest_operation get_gateway_rule, "GetGatewayRule", ::AWS::BedrockAgentCoreControl::GetGatewayRuleRequest, ::AWS::BedrockAgentCoreControl::GetGatewayRuleResponse, "GET", "/gateways/{gatewayIdentifier}/rules/{ruleId}", path_shape: "GetGatewayRuleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all rules for a gateway.
    rest_operation list_gateway_rules, "ListGatewayRules", ::AWS::BedrockAgentCoreControl::ListGatewayRulesRequest, ::AWS::BedrockAgentCoreControl::ListGatewayRulesResponse, "GET", "/gateways/{gatewayIdentifier}/rules", path_shape: "ListGatewayRulesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a gateway rule's priority, conditions, actions, or
    # description.
    rest_operation update_gateway_rule, "UpdateGatewayRule", ::AWS::BedrockAgentCoreControl::UpdateGatewayRuleRequest, ::AWS::BedrockAgentCoreControl::UpdateGatewayRuleResponse, "PATCH", "/gateways/{gatewayIdentifier}/rules/{ruleId}", path_shape: "UpdateGatewayRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a target for a gateway. A target defines an endpoint that the
    # gateway can connect to.
    rest_operation create_gateway_target, "CreateGatewayTarget", ::AWS::BedrockAgentCoreControl::CreateGatewayTargetRequest, ::AWS::BedrockAgentCoreControl::CreateGatewayTargetResponse, "POST", "/gateways/{gatewayIdentifier}/targets/", path_shape: "CreateGatewayTargetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes a gateway target.
    #
    # You cannot delete a target that is in a pending authorization state
    # (`CREATE_PENDING_AUTH`, `UPDATE_PENDING_AUTH`, or
    # `SYNCHRONIZE_PENDING_AUTH`). Wait for the authorization to complete or
    # fail before deleting the target.
    rest_operation delete_gateway_target, "DeleteGatewayTarget", ::AWS::BedrockAgentCoreControl::DeleteGatewayTargetRequest, ::AWS::BedrockAgentCoreControl::DeleteGatewayTargetResponse, "DELETE", "/gateways/{gatewayIdentifier}/targets/{targetId}/", path_shape: "DeleteGatewayTargetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a specific gateway target.
    rest_operation get_gateway_target, "GetGatewayTarget", ::AWS::BedrockAgentCoreControl::GetGatewayTargetRequest, ::AWS::BedrockAgentCoreControl::GetGatewayTargetResponse, "GET", "/gateways/{gatewayIdentifier}/targets/{targetId}/", path_shape: "GetGatewayTargetRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all targets for a specific gateway.
    rest_operation list_gateway_targets, "ListGatewayTargets", ::AWS::BedrockAgentCoreControl::ListGatewayTargetsRequest, ::AWS::BedrockAgentCoreControl::ListGatewayTargetsResponse, "GET", "/gateways/{gatewayIdentifier}/targets/", path_shape: "ListGatewayTargetsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Synchronizes the gateway targets by fetching the latest tool
    # definitions from the target endpoints.
    #
    # You cannot synchronize a target that is in a pending authorization
    # state (`CREATE_PENDING_AUTH`, `UPDATE_PENDING_AUTH`, or
    # `SYNCHRONIZE_PENDING_AUTH`). Wait for the authorization to complete or
    # fail before synchronizing.
    #
    # You cannot synchronize a target that has a static tool schema
    # (`mcpToolSchema`) configured. Remove the static schema through an
    # `UpdateGatewayTarget` call to enable dynamic tool synchronization.
    rest_operation synchronize_gateway_targets, "SynchronizeGatewayTargets", ::AWS::BedrockAgentCoreControl::SynchronizeGatewayTargetsRequest, ::AWS::BedrockAgentCoreControl::SynchronizeGatewayTargetsResponse, "PUT", "/gateways/{gatewayIdentifier}/synchronizeTargets", path_shape: "SynchronizeGatewayTargetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing gateway target.
    #
    # You cannot update a target that is in a pending authorization state
    # (`CREATE_PENDING_AUTH`, `UPDATE_PENDING_AUTH`, or
    # `SYNCHRONIZE_PENDING_AUTH`). Wait for the authorization to complete or
    # fail before updating the target.
    rest_operation update_gateway_target, "UpdateGatewayTarget", ::AWS::BedrockAgentCoreControl::UpdateGatewayTargetRequest, ::AWS::BedrockAgentCoreControl::UpdateGatewayTargetResponse, "PUT", "/gateways/{gatewayIdentifier}/targets/{targetId}/", path_shape: "UpdateGatewayTargetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Operation to create a harness endpoint.
    rest_operation create_harness_endpoint, "CreateHarnessEndpoint", ::AWS::BedrockAgentCoreControl::CreateHarnessEndpointRequest, ::AWS::BedrockAgentCoreControl::CreateHarnessEndpointResponse, "POST", "/harnesses/{harnessId}/endpoints", path_shape: "CreateHarnessEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Operation to delete a harness endpoint.
    rest_operation delete_harness_endpoint, "DeleteHarnessEndpoint", ::AWS::BedrockAgentCoreControl::DeleteHarnessEndpointRequest, ::AWS::BedrockAgentCoreControl::DeleteHarnessEndpointResponse, "DELETE", "/harnesses/{harnessId}/endpoints/{endpointName}", path_shape: "DeleteHarnessEndpointRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Operation to get a single harness endpoint.
    rest_operation get_harness_endpoint, "GetHarnessEndpoint", ::AWS::BedrockAgentCoreControl::GetHarnessEndpointRequest, ::AWS::BedrockAgentCoreControl::GetHarnessEndpointResponse, "GET", "/harnesses/{harnessId}/endpoints/{endpointName}", path_shape: "GetHarnessEndpointRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Operation to list the endpoints of a harness.
    rest_operation list_harness_endpoints, "ListHarnessEndpoints", ::AWS::BedrockAgentCoreControl::ListHarnessEndpointsRequest, ::AWS::BedrockAgentCoreControl::ListHarnessEndpointsResponse, "GET", "/harnesses/{harnessId}/endpoints", path_shape: "ListHarnessEndpointsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Operation to update a harness endpoint.
    rest_operation update_harness_endpoint, "UpdateHarnessEndpoint", ::AWS::BedrockAgentCoreControl::UpdateHarnessEndpointRequest, ::AWS::BedrockAgentCoreControl::UpdateHarnessEndpointResponse, "PATCH", "/harnesses/{harnessId}/endpoints/{endpointName}", path_shape: "UpdateHarnessEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Operation to create a harness.
    rest_operation create_harness, "CreateHarness", ::AWS::BedrockAgentCoreControl::CreateHarnessRequest, ::AWS::BedrockAgentCoreControl::CreateHarnessResponse, "POST", "/harnesses",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Operation to delete a Harness.
    rest_operation delete_harness, "DeleteHarness", ::AWS::BedrockAgentCoreControl::DeleteHarnessRequest, ::AWS::BedrockAgentCoreControl::DeleteHarnessResponse, "DELETE", "/harnesses/{harnessId}", path_shape: "DeleteHarnessRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Operation to get a single harness.
    rest_operation get_harness, "GetHarness", ::AWS::BedrockAgentCoreControl::GetHarnessRequest, ::AWS::BedrockAgentCoreControl::GetHarnessResponse, "GET", "/harnesses/{harnessId}", path_shape: "GetHarnessRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Operation to list harnesses.
    rest_operation list_harnesses, "ListHarnesses", ::AWS::BedrockAgentCoreControl::ListHarnessesRequest, ::AWS::BedrockAgentCoreControl::ListHarnessesResponse, "GET", "/harnesses",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Operation to list the versions of a Harness.
    rest_operation list_harness_versions, "ListHarnessVersions", ::AWS::BedrockAgentCoreControl::ListHarnessVersionsRequest, ::AWS::BedrockAgentCoreControl::ListHarnessVersionsResponse, "GET", "/harnesses/{harnessId}/versions", path_shape: "ListHarnessVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Operation to update a harness.
    rest_operation update_harness, "UpdateHarness", ::AWS::BedrockAgentCoreControl::UpdateHarnessRequest, ::AWS::BedrockAgentCoreControl::UpdateHarnessResponse, "PATCH", "/harnesses/{harnessId}", path_shape: "UpdateHarnessRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new Amazon Bedrock AgentCore Memory resource.
    rest_operation create_memory, "CreateMemory", ::AWS::BedrockAgentCoreControl::CreateMemoryRequest, ::AWS::BedrockAgentCoreControl::CreateMemoryResponse, "POST", "/memories/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEMEMORY},
      idempotency_token: true

    # Retrieve an existing Amazon Bedrock AgentCore Memory resource.
    rest_operation get_memory, "GetMemory", ::AWS::BedrockAgentCoreControl::GetMemoryRequest, ::AWS::BedrockAgentCoreControl::GetMemoryResponse, "GET", "/memories/{memoryId}/details", path_shape: "GetMemoryInput",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETMEMORY}

    # Update an Amazon Bedrock AgentCore Memory resource memory.
    rest_operation update_memory, "UpdateMemory", ::AWS::BedrockAgentCoreControl::UpdateMemoryRequest, ::AWS::BedrockAgentCoreControl::UpdateMemoryResponse, "PUT", "/memories/{memoryId}/update", path_shape: "UpdateMemoryInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEMEMORY},
      idempotency_token: true

    # Deletes an Amazon Bedrock AgentCore Memory resource. When you delete a
    # memory resource, it is permanently removed.
    rest_operation delete_memory, "DeleteMemory", ::AWS::BedrockAgentCoreControl::DeleteMemoryRequest, ::AWS::BedrockAgentCoreControl::DeleteMemoryResponse, "DELETE", "/memories/{memoryId}/delete", path_shape: "DeleteMemoryInput",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceException, ThrottledException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMEMORY},
      idempotency_token: true

    # Lists the available Amazon Bedrock AgentCore Memory resources in the
    # current Amazon Web Services Region.
    rest_operation list_memories, "ListMemories", ::AWS::BedrockAgentCoreControl::ListMemoriesRequest, ::AWS::BedrockAgentCoreControl::ListMemoriesResponse, "POST", "/memories/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceException, ThrottledException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMEMORIES}

    # Retrieves information about an OAuth2 credential provider.
    rest_operation get_oauth2_credential_provider, "GetOauth2CredentialProvider", ::AWS::BedrockAgentCoreControl::GetOauth2CredentialProviderRequest, ::AWS::BedrockAgentCoreControl::GetOauth2CredentialProviderResponse, "POST", "/identities/GetOauth2CredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DecryptionFailure, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing OAuth2 credential provider.
    rest_operation update_oauth2_credential_provider, "UpdateOauth2CredentialProvider", ::AWS::BedrockAgentCoreControl::UpdateOauth2CredentialProviderRequest, ::AWS::BedrockAgentCoreControl::UpdateOauth2CredentialProviderResponse, "POST", "/identities/UpdateOauth2CredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DecryptionFailure, EncryptionFailure, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an OAuth2 credential provider.
    rest_operation delete_oauth2_credential_provider, "DeleteOauth2CredentialProvider", ::AWS::BedrockAgentCoreControl::DeleteOauth2CredentialProviderRequest, ::AWS::BedrockAgentCoreControl::DeleteOauth2CredentialProviderResponse, "POST", "/identities/DeleteOauth2CredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates a new OAuth2 credential provider.
    rest_operation create_oauth2_credential_provider, "CreateOauth2CredentialProvider", ::AWS::BedrockAgentCoreControl::CreateOauth2CredentialProviderRequest, ::AWS::BedrockAgentCoreControl::CreateOauth2CredentialProviderResponse, "POST", "/identities/CreateOauth2CredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DecryptionFailure, EncryptionFailure, InternalServerException, ResourceLimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all OAuth2 credential providers in your account.
    rest_operation list_oauth2_credential_providers, "ListOauth2CredentialProviders", ::AWS::BedrockAgentCoreControl::ListOauth2CredentialProvidersRequest, ::AWS::BedrockAgentCoreControl::ListOauth2CredentialProvidersResponse, "POST", "/identities/ListOauth2CredentialProviders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates an online evaluation configuration for continuous monitoring
    # of agent performance. Online evaluation automatically samples live
    # traffic from CloudWatch logs at specified rates and applies evaluators
    # to assess agent quality in production.
    rest_operation create_online_evaluation_config, "CreateOnlineEvaluationConfig", ::AWS::BedrockAgentCoreControl::CreateOnlineEvaluationConfigRequest, ::AWS::BedrockAgentCoreControl::CreateOnlineEvaluationConfigResponse, "POST", "/online-evaluation-configs/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves detailed information about an online evaluation
    # configuration, including its rules, data sources, evaluators, and
    # execution status.
    rest_operation get_online_evaluation_config, "GetOnlineEvaluationConfig", ::AWS::BedrockAgentCoreControl::GetOnlineEvaluationConfigRequest, ::AWS::BedrockAgentCoreControl::GetOnlineEvaluationConfigResponse, "GET", "/online-evaluation-configs/{onlineEvaluationConfigId}", path_shape: "GetOnlineEvaluationConfigRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an online evaluation configuration's settings, including
    # rules, data sources, evaluators, and execution status. Changes take
    # effect immediately for ongoing evaluations.
    rest_operation update_online_evaluation_config, "UpdateOnlineEvaluationConfig", ::AWS::BedrockAgentCoreControl::UpdateOnlineEvaluationConfigRequest, ::AWS::BedrockAgentCoreControl::UpdateOnlineEvaluationConfigResponse, "PUT", "/online-evaluation-configs/{onlineEvaluationConfigId}", path_shape: "UpdateOnlineEvaluationConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an online evaluation configuration and stops any ongoing
    # evaluation processes associated with it.
    rest_operation delete_online_evaluation_config, "DeleteOnlineEvaluationConfig", ::AWS::BedrockAgentCoreControl::DeleteOnlineEvaluationConfigRequest, ::AWS::BedrockAgentCoreControl::DeleteOnlineEvaluationConfigResponse, "DELETE", "/online-evaluation-configs/{onlineEvaluationConfigId}", path_shape: "DeleteOnlineEvaluationConfigRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all online evaluation configurations in the account, providing
    # summary information about each configuration's status and settings.
    rest_operation list_online_evaluation_configs, "ListOnlineEvaluationConfigs", ::AWS::BedrockAgentCoreControl::ListOnlineEvaluationConfigsRequest, ::AWS::BedrockAgentCoreControl::ListOnlineEvaluationConfigsResponse, "POST", "/online-evaluation-configs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a specific payment credential provider.
    rest_operation get_payment_credential_provider, "GetPaymentCredentialProvider", ::AWS::BedrockAgentCoreControl::GetPaymentCredentialProviderRequest, ::AWS::BedrockAgentCoreControl::GetPaymentCredentialProviderResponse, "POST", "/identities/GetPaymentCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DecryptionFailure, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Updates an existing payment credential provider with new
    # authentication credentials.
    rest_operation update_payment_credential_provider, "UpdatePaymentCredentialProvider", ::AWS::BedrockAgentCoreControl::UpdatePaymentCredentialProviderRequest, ::AWS::BedrockAgentCoreControl::UpdatePaymentCredentialProviderResponse, "POST", "/identities/UpdatePaymentCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DecryptionFailure, EncryptionFailure, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException]

    # Deletes a payment credential provider and its associated stored
    # credentials.
    rest_operation delete_payment_credential_provider, "DeletePaymentCredentialProvider", ::AWS::BedrockAgentCoreControl::DeletePaymentCredentialProviderRequest, ::AWS::BedrockAgentCoreControl::DeletePaymentCredentialProviderResponse, "POST", "/identities/DeletePaymentCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates a new payment credential provider for storing authentication
    # credentials used by payment connectors to communicate with external
    # payment providers.
    rest_operation create_payment_credential_provider, "CreatePaymentCredentialProvider", ::AWS::BedrockAgentCoreControl::CreatePaymentCredentialProviderRequest, ::AWS::BedrockAgentCoreControl::CreatePaymentCredentialProviderResponse, "POST", "/identities/CreatePaymentCredentialProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DecryptionFailure, EncryptionFailure, InternalServerException, ResourceLimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists all payment credential providers in the account.
    rest_operation list_payment_credential_providers, "ListPaymentCredentialProviders", ::AWS::BedrockAgentCoreControl::ListPaymentCredentialProvidersRequest, ::AWS::BedrockAgentCoreControl::ListPaymentCredentialProvidersResponse, "POST", "/identities/ListPaymentCredentialProviders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates a new payment manager in your Amazon Web Services account. A
    # payment manager serves as the top-level resource for managing payment
    # processing capabilities, including payment connectors that integrate
    # with supported payment providers.
    #
    # If you specify `CUSTOM_JWT` as the `authorizerType`, you must provide
    # an `authorizerConfiguration`.
    rest_operation create_payment_manager, "CreatePaymentManager", ::AWS::BedrockAgentCoreControl::CreatePaymentManagerRequest, ::AWS::BedrockAgentCoreControl::CreatePaymentManagerResponse, "POST", "/payments/managers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves information about a specific payment manager.
    rest_operation get_payment_manager, "GetPaymentManager", ::AWS::BedrockAgentCoreControl::GetPaymentManagerRequest, ::AWS::BedrockAgentCoreControl::GetPaymentManagerResponse, "GET", "/payments/managers/{paymentManagerId}", path_shape: "GetPaymentManagerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing payment manager. This operation uses PATCH
    # semantics, so you only need to specify the fields you want to change.
    rest_operation update_payment_manager, "UpdatePaymentManager", ::AWS::BedrockAgentCoreControl::UpdatePaymentManagerRequest, ::AWS::BedrockAgentCoreControl::UpdatePaymentManagerResponse, "PATCH", "/payments/managers/{paymentManagerId}", path_shape: "UpdatePaymentManagerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a payment manager. All payment connectors associated with the
    # payment manager must be deleted before the payment manager can be
    # deleted. This operation initiates the deletion process asynchronously.
    rest_operation delete_payment_manager, "DeletePaymentManager", ::AWS::BedrockAgentCoreControl::DeletePaymentManagerRequest, ::AWS::BedrockAgentCoreControl::DeletePaymentManagerResponse, "DELETE", "/payments/managers/{paymentManagerId}", path_shape: "DeletePaymentManagerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Lists all payment managers in the account.
    rest_operation list_payment_managers, "ListPaymentManagers", ::AWS::BedrockAgentCoreControl::ListPaymentManagersRequest, ::AWS::BedrockAgentCoreControl::ListPaymentManagersResponse, "POST", "/payments/managers-list",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a new payment connector for a payment manager. A payment
    # connector integrates with a supported payment provider to enable
    # payment processing capabilities.
    rest_operation create_payment_connector, "CreatePaymentConnector", ::AWS::BedrockAgentCoreControl::CreatePaymentConnectorRequest, ::AWS::BedrockAgentCoreControl::CreatePaymentConnectorResponse, "POST", "/payments/managers/{paymentManagerId}/connectors", path_shape: "CreatePaymentConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, SubscriptionRequiredException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves information about a specific payment connector.
    rest_operation get_payment_connector, "GetPaymentConnector", ::AWS::BedrockAgentCoreControl::GetPaymentConnectorRequest, ::AWS::BedrockAgentCoreControl::GetPaymentConnectorResponse, "GET", "/payments/managers/{paymentManagerId}/connectors/{paymentConnectorId}", path_shape: "GetPaymentConnectorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing payment connector. This operation uses PATCH
    # semantics, so you only need to specify the fields you want to change.
    rest_operation update_payment_connector, "UpdatePaymentConnector", ::AWS::BedrockAgentCoreControl::UpdatePaymentConnectorRequest, ::AWS::BedrockAgentCoreControl::UpdatePaymentConnectorResponse, "PATCH", "/payments/managers/{paymentManagerId}/connectors/{paymentConnectorId}", path_shape: "UpdatePaymentConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, SubscriptionRequiredException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a payment connector.
    rest_operation delete_payment_connector, "DeletePaymentConnector", ::AWS::BedrockAgentCoreControl::DeletePaymentConnectorRequest, ::AWS::BedrockAgentCoreControl::DeletePaymentConnectorResponse, "DELETE", "/payments/managers/{paymentManagerId}/connectors/{paymentConnectorId}", path_shape: "DeletePaymentConnectorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Lists all payment connectors for a specified payment manager.
    rest_operation list_payment_connectors, "ListPaymentConnectors", ::AWS::BedrockAgentCoreControl::ListPaymentConnectorsRequest, ::AWS::BedrockAgentCoreControl::ListPaymentConnectorsResponse, "POST", "/payments/managers/{paymentManagerId}/connectors-list", path_shape: "ListPaymentConnectorsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Replaces the service-managed credentials of a payment connector with
    # newly issued credentials.
    #
    # Use this operation only for payment connectors with a `provisionMode`
    # of `QUICK_CREATE`. For payment connectors with a `provisionMode` of
    # `MANUAL`, call `UpdatePaymentCredentialProvider` instead after
    # rotating credentials with the payment provider directly.
    #
    # The rotation finishes before the response is returned, and only one
    # rotation runs at a time for a given payment connector. When it
    # succeeds, the new credential is in effect and the payment connector
    # stays in the `READY` state. When it fails, an error is returned, the
    # payment connector and its existing credential are left unchanged, and
    # you can retry the request.
    #
    # Rotation replaces the credential on the connector's credential
    # provider, so every payment connector that uses that provider is
    # affected. Replace any copy of the previous credential that you use
    # outside AgentCore.
    rest_operation rotate_payment_connector_credentials, "RotatePaymentConnectorCredentials", ::AWS::BedrockAgentCoreControl::RotatePaymentConnectorCredentialsRequest, ::AWS::BedrockAgentCoreControl::RotatePaymentConnectorCredentialsResponse, "POST", "/payments/managers/{paymentManagerId}/connectors/{paymentConnectorId}/rotate-credentials", path_shape: "RotatePaymentConnectorCredentialsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new policy engine within the AgentCore Policy system. A
    # policy engine is a collection of policies that evaluates and
    # authorizes agent tool calls. When associated with Gateways (each
    # Gateway can be associated with at most one policy engine, but multiple
    # Gateways can be associated with the same engine), the policy engine
    # intercepts all agent requests and determines whether to allow or deny
    # each action based on the defined policies. This is an asynchronous
    # operation. Use the
    # [GetPolicyEngine](https://docs.aws.amazon.com/bedrock-agentcore-control/latest/APIReference/API_GetPolicyEngine.html)
    # operation to poll the `status` field to track completion.
    rest_operation create_policy_engine, "CreatePolicyEngine", ::AWS::BedrockAgentCoreControl::CreatePolicyEngineRequest, ::AWS::BedrockAgentCoreControl::CreatePolicyEngineResponse, "POST", "/policy-engines",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves detailed information about a specific policy engine within
    # the AgentCore Policy system. This operation returns the complete
    # policy engine configuration, metadata, and current status, allowing
    # administrators to review and manage policy engine settings.
    rest_operation get_policy_engine, "GetPolicyEngine", ::AWS::BedrockAgentCoreControl::GetPolicyEngineRequest, ::AWS::BedrockAgentCoreControl::GetPolicyEngineResponse, "GET", "/policy-engines/{policyEngineId}", path_shape: "GetPolicyEngineRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing policy engine within the AgentCore Policy system.
    # This operation allows modification of the policy engine description
    # while maintaining its identity. This is an asynchronous operation. Use
    # the `GetPolicyEngine` operation to poll the `status` field to track
    # completion.
    rest_operation update_policy_engine, "UpdatePolicyEngine", ::AWS::BedrockAgentCoreControl::UpdatePolicyEngineRequest, ::AWS::BedrockAgentCoreControl::UpdatePolicyEngineResponse, "PATCH", "/policy-engines/{policyEngineId}", path_shape: "UpdatePolicyEngineRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an existing policy engine from the AgentCore Policy system.
    # The policy engine must not have any associated policies before
    # deletion. Once deleted, the policy engine and all its configurations
    # become unavailable for policy management and evaluation. This is an
    # asynchronous operation. Use the `GetPolicyEngine` operation to poll
    # the `status` field to track completion.
    rest_operation delete_policy_engine, "DeletePolicyEngine", ::AWS::BedrockAgentCoreControl::DeletePolicyEngineRequest, ::AWS::BedrockAgentCoreControl::DeletePolicyEngineResponse, "DELETE", "/policy-engines/{policyEngineId}", path_shape: "DeletePolicyEngineRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list of policy engines within the AgentCore Policy system.
    # This operation supports pagination to help administrators discover and
    # manage policy engines across their account. Each policy engine serves
    # as a container for related policies.
    rest_operation list_policy_engines, "ListPolicyEngines", ::AWS::BedrockAgentCoreControl::ListPolicyEnginesRequest, ::AWS::BedrockAgentCoreControl::ListPolicyEnginesResponse, "GET", "/policy-engines",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a metadata-only summary of a specific policy engine without
    # decrypting customer content. This lightweight read operation returns
    # resource identifiers, status, timestamps, and the encryption key ARN,
    # but does not include the description or status reasons. Because this
    # operation does not require access to the customer's KMS key, it is
    # suitable for resource discovery, inventory, and integration scenarios
    # where only metadata is needed.
    rest_operation get_policy_engine_summary, "GetPolicyEngineSummary", ::AWS::BedrockAgentCoreControl::GetPolicyEngineSummaryRequest, ::AWS::BedrockAgentCoreControl::GetPolicyEngineSummaryResponse, "GET", "/policy-engine-summaries/{policyEngineId}", path_shape: "GetPolicyEngineSummaryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of metadata-only policy engine summaries
    # without decrypting customer content. This lightweight read operation
    # returns resource identifiers, status, and timestamps for each policy
    # engine, but does not include descriptions or status reasons. Because
    # this operation does not require access to the customer's KMS key, it
    # is suitable for resource discovery, inventory, and integration
    # scenarios where only metadata is needed.
    rest_operation list_policy_engine_summaries, "ListPolicyEngineSummaries", ::AWS::BedrockAgentCoreControl::ListPolicyEngineSummariesRequest, ::AWS::BedrockAgentCoreControl::ListPolicyEngineSummariesResponse, "GET", "/policy-engine-summaries",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Initiates the AI-powered generation of Dogwood policies from natural
    # language descriptions within the AgentCore Policy system. This feature
    # enables both technical and non-technical users to create policies by
    # describing their authorization requirements in plain English, which is
    # then automatically translated into formal Dogwood policy statements.
    # The generation process analyzes the natural language input along with
    # the Gateway's tool context to produce validated policy options.
    # Generated policy assets are automatically deleted after 7 days, so you
    # should review and create policies from the generated assets within
    # this timeframe. Once created, policies are permanent and not subject
    # to this expiration. Generated policies should be reviewed and tested
    # in log-only mode before deploying to production. Use this when you
    # want to describe policy intent naturally rather than learning Dogwood
    # syntax, though generated policies may require refinement for complex
    # scenarios.
    rest_operation start_policy_generation, "StartPolicyGeneration", ::AWS::BedrockAgentCoreControl::StartPolicyGenerationRequest, ::AWS::BedrockAgentCoreControl::StartPolicyGenerationResponse, "POST", "/policy-engines/{policyEngineId}/policy-generations", path_shape: "StartPolicyGenerationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves information about a policy generation request within the
    # AgentCore Policy system. Policy generation converts natural language
    # descriptions into Dogwood policy statements using AI-powered
    # translation, enabling non-technical users to create policies.
    rest_operation get_policy_generation, "GetPolicyGeneration", ::AWS::BedrockAgentCoreControl::GetPolicyGenerationRequest, ::AWS::BedrockAgentCoreControl::GetPolicyGenerationResponse, "GET", "/policy-engines/{policyEngineId}/policy-generations/{policyGenerationId}", path_shape: "GetPolicyGenerationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of policy generation requests within the AgentCore
    # Policy system. This operation supports pagination and filtering to
    # help track and manage AI-powered policy generation operations.
    rest_operation list_policy_generations, "ListPolicyGenerations", ::AWS::BedrockAgentCoreControl::ListPolicyGenerationsRequest, ::AWS::BedrockAgentCoreControl::ListPolicyGenerationsResponse, "GET", "/policy-engines/{policyEngineId}/policy-generations", path_shape: "ListPolicyGenerationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a metadata-only summary of a specific policy generation
    # request without decrypting customer content. This lightweight read
    # operation returns resource identifiers, status, timestamps, and
    # findings, but does not include status reasons. Because this operation
    # does not require access to the customer's KMS key, it is suitable for
    # resource discovery, inventory, and integration scenarios where only
    # metadata is needed.
    rest_operation get_policy_generation_summary, "GetPolicyGenerationSummary", ::AWS::BedrockAgentCoreControl::GetPolicyGenerationSummaryRequest, ::AWS::BedrockAgentCoreControl::GetPolicyGenerationSummaryResponse, "GET", "/policy-engines/{policyEngineId}/policy-generation-summaries/{policyGenerationId}", path_shape: "GetPolicyGenerationSummaryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of generated policy assets from a policy generation
    # request within the AgentCore Policy system. This operation returns the
    # actual Dogwood policies and related artifacts produced by the
    # AI-powered policy generation process, allowing users to review and
    # select from multiple generated policy options.
    rest_operation list_policy_generation_assets, "ListPolicyGenerationAssets", ::AWS::BedrockAgentCoreControl::ListPolicyGenerationAssetsRequest, ::AWS::BedrockAgentCoreControl::ListPolicyGenerationAssetsResponse, "GET", "/policy-engines/{policyEngineId}/policy-generations/{policyGenerationId}/assets", path_shape: "ListPolicyGenerationAssetsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of metadata-only policy generation
    # summaries within a policy engine without decrypting customer content.
    # This lightweight read operation returns resource identifiers, status,
    # timestamps, and findings for each policy generation, but does not
    # include status reasons. Because this operation does not require access
    # to the customer's KMS key, it is suitable for resource discovery,
    # inventory, and integration scenarios where only metadata is needed.
    rest_operation list_policy_generation_summaries, "ListPolicyGenerationSummaries", ::AWS::BedrockAgentCoreControl::ListPolicyGenerationSummariesRequest, ::AWS::BedrockAgentCoreControl::ListPolicyGenerationSummariesResponse, "GET", "/policy-engines/{policyEngineId}/policy-generation-summaries", path_shape: "ListPolicyGenerationSummariesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a policy within the AgentCore Policy system. Policies provide
    # real-time, deterministic control over agentic interactions with
    # AgentCore Gateway. Using Cedar or Dogwood, you can define fine-grained
    # policies that specify which interactions with Gateway tools are
    # permitted based on input parameters and OAuth claims, ensuring agents
    # operate within defined boundaries and business rules. The policy is
    # validated during creation against the Cedar schema generated from the
    # Gateway's tools' input schemas, which defines the available tools,
    # their parameters, and expected data types. This is an asynchronous
    # operation. Use the
    # [GetPolicy](https://docs.aws.amazon.com/bedrock-agentcore-control/latest/APIReference/API_GetPolicy.html)
    # operation to poll the `status` field to track completion.
    #
    # If the new policy is a temporal policy, creating it invalidates the
    # policy engine's active temporal sessions. For more information about
    # temporal policy sessions, see [session-based temporal
    # policies](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/policy-session-based-temporal.html).
    # The policy engine returns an HTTP 409 `ConflictException` to in-flight
    # sessions. To resume, you must start a new session with a new session
    # ID.
    rest_operation create_policy, "CreatePolicy", ::AWS::BedrockAgentCoreControl::CreatePolicyRequest, ::AWS::BedrockAgentCoreControl::CreatePolicyResponse, "POST", "/policy-engines/{policyEngineId}/policies", path_shape: "CreatePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves detailed information about a specific policy within the
    # AgentCore Policy system. This operation returns the complete policy
    # definition, metadata, and current status, allowing administrators to
    # review and manage policy configurations.
    rest_operation get_policy, "GetPolicy", ::AWS::BedrockAgentCoreControl::GetPolicyRequest, ::AWS::BedrockAgentCoreControl::GetPolicyResponse, "GET", "/policy-engines/{policyEngineId}/policies/{policyId}", path_shape: "GetPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing policy within the AgentCore Policy system. This
    # operation allows modification of the policy description and definition
    # while maintaining the policy's identity. The updated policy is
    # validated against the Cedar schema before being applied. This is an
    # asynchronous operation. Use the `GetPolicy` operation to poll the
    # `status` field to track completion.
    #
    # If the updated policy is a temporal policy, the policy engine
    # invalidates all active temporal sessions. If the update adds or
    # removes temporal operators, the policy engine also invalidates active
    # temporal sessions. For more information about temporal policy
    # sessions, see [session-based temporal
    # policies](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/policy-session-based-temporal.html).
    # The policy engine returns an HTTP 409 `ConflictException` to in-flight
    # sessions. To resume, you must start a new session with a new session
    # ID.
    rest_operation update_policy, "UpdatePolicy", ::AWS::BedrockAgentCoreControl::UpdatePolicyRequest, ::AWS::BedrockAgentCoreControl::UpdatePolicyResponse, "PATCH", "/policy-engines/{policyEngineId}/policies/{policyId}", path_shape: "UpdatePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an existing policy from the AgentCore Policy system. Once
    # deleted, the policy can no longer be used for agent behavior control
    # and all references to it become invalid. This is an asynchronous
    # operation. Use the `GetPolicy` operation to poll the `status` field to
    # track completion.
    rest_operation delete_policy, "DeletePolicy", ::AWS::BedrockAgentCoreControl::DeletePolicyRequest, ::AWS::BedrockAgentCoreControl::DeletePolicyResponse, "DELETE", "/policy-engines/{policyEngineId}/policies/{policyId}", path_shape: "DeletePolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list of policies within the AgentCore Policy engine. This
    # operation supports pagination and filtering to help administrators
    # manage and discover policies across policy engines. Results can be
    # filtered by policy engine or resource associations.
    rest_operation list_policies, "ListPolicies", ::AWS::BedrockAgentCoreControl::ListPoliciesRequest, ::AWS::BedrockAgentCoreControl::ListPoliciesResponse, "GET", "/policy-engines/{policyEngineId}/policies", path_shape: "ListPoliciesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a metadata-only summary of a specific policy without
    # decrypting customer content. This lightweight read operation returns
    # resource identifiers, status, and timestamps, but does not include the
    # policy definition, description, or status reasons. Because this
    # operation does not require access to the customer's KMS key, it is
    # suitable for resource discovery, inventory, and integration scenarios
    # where only metadata is needed.
    rest_operation get_policy_summary, "GetPolicySummary", ::AWS::BedrockAgentCoreControl::GetPolicySummaryRequest, ::AWS::BedrockAgentCoreControl::GetPolicySummaryResponse, "GET", "/policy-engines/{policyEngineId}/policy-summaries/{policyId}", path_shape: "GetPolicySummaryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of metadata-only policy summaries within a
    # policy engine without decrypting customer content. This lightweight
    # read operation returns resource identifiers, status, and timestamps
    # for each policy, but does not include policy definitions,
    # descriptions, or status reasons. Because this operation does not
    # require access to the customer's KMS key, it is suitable for resource
    # discovery, inventory, and integration scenarios where only metadata is
    # needed.
    rest_operation list_policy_summaries, "ListPolicySummaries", ::AWS::BedrockAgentCoreControl::ListPolicySummariesRequest, ::AWS::BedrockAgentCoreControl::ListPolicySummariesResponse, "GET", "/policy-engines/{policyEngineId}/policy-summaries", path_shape: "ListPolicySummariesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Creates a new registry record within the specified registry. A
    # registry record represents an individual AI resource's metadata in the
    # registry. This could be an MCP server (and associated tools), A2A
    # agent, agent skill, or a custom resource with a custom schema.
    #
    # The record is processed asynchronously and returns HTTP 202 Accepted.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation create_registry_record, "CreateRegistryRecord", ::AWS::BedrockAgentCoreControl::CreateRegistryRecordRequest, ::AWS::BedrockAgentCoreControl::CreateRegistryRecordResponse, "POST", "/registries/{registryId}/records", path_shape: "CreateRegistryRecordRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Retrieves information about a specific registry record.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation get_registry_record, "GetRegistryRecord", ::AWS::BedrockAgentCoreControl::GetRegistryRecordRequest, ::AWS::BedrockAgentCoreControl::GetRegistryRecordResponse, "GET", "/registries/{registryId}/records/{recordId}", path_shape: "GetRegistryRecordRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Updates an existing registry record. This operation uses PATCH
    # semantics, so you only need to specify the fields you want to change.
    # The update is processed asynchronously and returns HTTP 202 Accepted.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation update_registry_record, "UpdateRegistryRecord", ::AWS::BedrockAgentCoreControl::UpdateRegistryRecordRequest, ::AWS::BedrockAgentCoreControl::UpdateRegistryRecordResponse, "PATCH", "/registries/{registryId}/records/{recordId}", path_shape: "UpdateRegistryRecordRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Deletes a registry record. The record's status transitions to
    # `DELETING` and the record is removed asynchronously.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation delete_registry_record, "DeleteRegistryRecord", ::AWS::BedrockAgentCoreControl::DeleteRegistryRecordRequest, ::AWS::BedrockAgentCoreControl::DeleteRegistryRecordResponse, "DELETE", "/registries/{registryId}/records/{recordId}", path_shape: "DeleteRegistryRecordRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Lists registry records within a registry. You can optionally filter
    # results using the `name`, `status`, and `descriptorType` parameters.
    # When multiple filters are specified, they are combined using AND
    # logic.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation list_registry_records, "ListRegistryRecords", ::AWS::BedrockAgentCoreControl::ListRegistryRecordsRequest, ::AWS::BedrockAgentCoreControl::ListRegistryRecordsResponse, "GET", "/registries/{registryId}/records", path_shape: "ListRegistryRecordsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Submits a registry record for approval. This transitions the record
    # from `DRAFT` status to `PENDING_APPROVAL` status. If the registry has
    # auto-approval enabled, the record is automatically approved.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation submit_registry_record_for_approval, "SubmitRegistryRecordForApproval", ::AWS::BedrockAgentCoreControl::SubmitRegistryRecordForApprovalRequest, ::AWS::BedrockAgentCoreControl::SubmitRegistryRecordForApprovalResponse, "POST", "/registries/{registryId}/records/{recordId}/submit-for-approval", path_shape: "SubmitRegistryRecordForApprovalRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Updates the status of a registry record. Use this operation to
    # approve, reject, or deprecate a registry record.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation update_registry_record_status, "UpdateRegistryRecordStatus", ::AWS::BedrockAgentCoreControl::UpdateRegistryRecordStatusRequest, ::AWS::BedrockAgentCoreControl::UpdateRegistryRecordStatusResponse, "PATCH", "/registries/{registryId}/records/{recordId}/status", path_shape: "UpdateRegistryRecordStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Creates a new registry in your Amazon Web Services account. A registry
    # serves as a centralized catalog for organizing and managing registry
    # records, including MCP servers, A2A agents, agent skills, and custom
    # resource types.
    #
    # If you specify `CUSTOM_JWT` as the `authorizerType`, you must provide
    # an `authorizerConfiguration`.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation create_registry, "CreateRegistry", ::AWS::BedrockAgentCoreControl::CreateRegistryRequest, ::AWS::BedrockAgentCoreControl::CreateRegistryResponse, "POST", "/registries",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Retrieves information about a specific registry.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation get_registry, "GetRegistry", ::AWS::BedrockAgentCoreControl::GetRegistryRequest, ::AWS::BedrockAgentCoreControl::GetRegistryResponse, "GET", "/registries/{registryId}", path_shape: "GetRegistryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Updates an existing registry. This operation uses PATCH semantics, so
    # you only need to specify the fields you want to change.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation update_registry, "UpdateRegistry", ::AWS::BedrockAgentCoreControl::UpdateRegistryRequest, ::AWS::BedrockAgentCoreControl::UpdateRegistryResponse, "PATCH", "/registries/{registryId}", path_shape: "UpdateRegistryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Deletes a registry. The registry must contain zero records before it
    # can be deleted. This operation initiates the deletion process
    # asynchronously.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation delete_registry, "DeleteRegistry", ::AWS::BedrockAgentCoreControl::DeleteRegistryRequest, ::AWS::BedrockAgentCoreControl::DeleteRegistryResponse, "DELETE", "/registries/{registryId}", path_shape: "DeleteRegistryRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Lists all registries in the account. You can optionally filter results
    # by status using the `status` parameter, or by authorizer type using
    # the `authorizerType` parameter.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation list_registries, "ListRegistries", ::AWS::BedrockAgentCoreControl::ListRegistriesRequest, ::AWS::BedrockAgentCoreControl::ListRegistriesResponse, "GET", "/registries",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a workload identity.
    rest_operation get_workload_identity, "GetWorkloadIdentity", ::AWS::BedrockAgentCoreControl::GetWorkloadIdentityRequest, ::AWS::BedrockAgentCoreControl::GetWorkloadIdentityResponse, "POST", "/identities/GetWorkloadIdentity",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Updates an existing workload identity.
    rest_operation update_workload_identity, "UpdateWorkloadIdentity", ::AWS::BedrockAgentCoreControl::UpdateWorkloadIdentityRequest, ::AWS::BedrockAgentCoreControl::UpdateWorkloadIdentityResponse, "POST", "/identities/UpdateWorkloadIdentity",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Deletes a workload identity.
    rest_operation delete_workload_identity, "DeleteWorkloadIdentity", ::AWS::BedrockAgentCoreControl::DeleteWorkloadIdentityRequest, ::AWS::BedrockAgentCoreControl::DeleteWorkloadIdentityResponse, "POST", "/identities/DeleteWorkloadIdentity",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates a new workload identity.
    rest_operation create_workload_identity, "CreateWorkloadIdentity", ::AWS::BedrockAgentCoreControl::CreateWorkloadIdentityRequest, ::AWS::BedrockAgentCoreControl::CreateWorkloadIdentityResponse, "POST", "/identities/CreateWorkloadIdentity",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists all workload identities in your account.
    rest_operation list_workload_identities, "ListWorkloadIdentities", ::AWS::BedrockAgentCoreControl::ListWorkloadIdentitiesRequest, ::AWS::BedrockAgentCoreControl::ListWorkloadIdentitiesResponse, "POST", "/identities/ListWorkloadIdentities",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    def list_agent_runtime_endpoints_pages(input : ListAgentRuntimeEndpointsRequest) : ::Iterator(ListAgentRuntimeEndpointsResponse)
      Paginators::ListAgentRuntimeEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_agent_runtime_endpoints_pages, ListAgentRuntimeEndpointsRequest, ::Iterator(ListAgentRuntimeEndpointsResponse))

    def list_agent_runtime_endpoints_each_item(input : ListAgentRuntimeEndpointsRequest) : ::Iterator(AgentRuntimeEndpoint)
      list_agent_runtime_endpoints_pages(input).flat_map do |page|
        page.runtime_endpoints || ::Array(AgentRuntimeEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_runtime_endpoints_each_item, ListAgentRuntimeEndpointsRequest, ::Iterator(AgentRuntimeEndpoint))

    def list_agent_insight_stores_pages(input : ListAgentInsightStoresRequest) : ::Iterator(ListAgentInsightStoresResponse)
      Paginators::ListAgentInsightStores.new(self, input)
    end

    define_kwargs_overload(:list_agent_insight_stores_pages, ListAgentInsightStoresRequest, ::Iterator(ListAgentInsightStoresResponse))

    def list_agent_insight_stores_each_item(input : ListAgentInsightStoresRequest) : ::Iterator(AgentInsightStoreSummary)
      list_agent_insight_stores_pages(input).flat_map do |page|
        page.agent_insight_stores || ::Array(AgentInsightStoreSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_insight_stores_each_item, ListAgentInsightStoresRequest, ::Iterator(AgentInsightStoreSummary))

    def list_agent_runtimes_pages(input : ListAgentRuntimesRequest) : ::Iterator(ListAgentRuntimesResponse)
      Paginators::ListAgentRuntimes.new(self, input)
    end

    define_kwargs_overload(:list_agent_runtimes_pages, ListAgentRuntimesRequest, ::Iterator(ListAgentRuntimesResponse))

    def list_agent_runtimes_each_item(input : ListAgentRuntimesRequest) : ::Iterator(AgentRuntime)
      list_agent_runtimes_pages(input).flat_map do |page|
        page.agent_runtimes || ::Array(AgentRuntime?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_runtimes_each_item, ListAgentRuntimesRequest, ::Iterator(AgentRuntime))

    def list_agent_runtime_versions_pages(input : ListAgentRuntimeVersionsRequest) : ::Iterator(ListAgentRuntimeVersionsResponse)
      Paginators::ListAgentRuntimeVersions.new(self, input)
    end

    define_kwargs_overload(:list_agent_runtime_versions_pages, ListAgentRuntimeVersionsRequest, ::Iterator(ListAgentRuntimeVersionsResponse))

    def list_agent_runtime_versions_each_item(input : ListAgentRuntimeVersionsRequest) : ::Iterator(AgentRuntime)
      list_agent_runtime_versions_pages(input).flat_map do |page|
        page.agent_runtimes || ::Array(AgentRuntime?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_runtime_versions_each_item, ListAgentRuntimeVersionsRequest, ::Iterator(AgentRuntime))

    def list_api_key_credential_providers_pages(input : ListApiKeyCredentialProvidersRequest) : ::Iterator(ListApiKeyCredentialProvidersResponse)
      Paginators::ListApiKeyCredentialProviders.new(self, input)
    end

    define_kwargs_overload(:list_api_key_credential_providers_pages, ListApiKeyCredentialProvidersRequest, ::Iterator(ListApiKeyCredentialProvidersResponse))

    def list_api_key_credential_providers_each_item(input : ListApiKeyCredentialProvidersRequest) : ::Iterator(ApiKeyCredentialProviderItem)
      list_api_key_credential_providers_pages(input).flat_map do |page|
        page.credential_providers || ::Array(ApiKeyCredentialProviderItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_api_key_credential_providers_each_item, ListApiKeyCredentialProvidersRequest, ::Iterator(ApiKeyCredentialProviderItem))

    def list_browser_profiles_pages(input : ListBrowserProfilesRequest) : ::Iterator(ListBrowserProfilesResponse)
      Paginators::ListBrowserProfiles.new(self, input)
    end

    define_kwargs_overload(:list_browser_profiles_pages, ListBrowserProfilesRequest, ::Iterator(ListBrowserProfilesResponse))

    def list_browser_profiles_each_item(input : ListBrowserProfilesRequest) : ::Iterator(BrowserProfileSummary)
      list_browser_profiles_pages(input).flat_map do |page|
        page.profile_summaries || ::Array(BrowserProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_browser_profiles_each_item, ListBrowserProfilesRequest, ::Iterator(BrowserProfileSummary))

    def list_browsers_pages(input : ListBrowsersRequest) : ::Iterator(ListBrowsersResponse)
      Paginators::ListBrowsers.new(self, input)
    end

    define_kwargs_overload(:list_browsers_pages, ListBrowsersRequest, ::Iterator(ListBrowsersResponse))

    def list_browsers_each_item(input : ListBrowsersRequest) : ::Iterator(BrowserSummary)
      list_browsers_pages(input).flat_map do |page|
        page.browser_summaries || ::Array(BrowserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_browsers_each_item, ListBrowsersRequest, ::Iterator(BrowserSummary))

    def list_capacity_providers_pages(input : ListCapacityProvidersRequest) : ::Iterator(ListCapacityProvidersResponse)
      Paginators::ListCapacityProviders.new(self, input)
    end

    define_kwargs_overload(:list_capacity_providers_pages, ListCapacityProvidersRequest, ::Iterator(ListCapacityProvidersResponse))

    def list_capacity_providers_each_item(input : ListCapacityProvidersRequest) : ::Iterator(CapacityProviderSummary)
      list_capacity_providers_pages(input).flat_map do |page|
        page.capacity_providers || ::Array(CapacityProviderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capacity_providers_each_item, ListCapacityProvidersRequest, ::Iterator(CapacityProviderSummary))

    def list_agent_runtime_versions_by_capacity_provider_pages(input : ListAgentRuntimeVersionsByCapacityProviderRequest) : ::Iterator(ListAgentRuntimeVersionsByCapacityProviderResponse)
      Paginators::ListAgentRuntimeVersionsByCapacityProvider.new(self, input)
    end

    define_kwargs_overload(:list_agent_runtime_versions_by_capacity_provider_pages, ListAgentRuntimeVersionsByCapacityProviderRequest, ::Iterator(ListAgentRuntimeVersionsByCapacityProviderResponse))

    def list_agent_runtime_versions_by_capacity_provider_each_item(input : ListAgentRuntimeVersionsByCapacityProviderRequest) : ::Iterator(AgentRuntimeVersionSummary)
      list_agent_runtime_versions_by_capacity_provider_pages(input).flat_map do |page|
        page.agent_runtimes || ::Array(AgentRuntimeVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_runtime_versions_by_capacity_provider_each_item, ListAgentRuntimeVersionsByCapacityProviderRequest, ::Iterator(AgentRuntimeVersionSummary))

    def list_code_interpreters_pages(input : ListCodeInterpretersRequest) : ::Iterator(ListCodeInterpretersResponse)
      Paginators::ListCodeInterpreters.new(self, input)
    end

    define_kwargs_overload(:list_code_interpreters_pages, ListCodeInterpretersRequest, ::Iterator(ListCodeInterpretersResponse))

    def list_code_interpreters_each_item(input : ListCodeInterpretersRequest) : ::Iterator(CodeInterpreterSummary)
      list_code_interpreters_pages(input).flat_map do |page|
        page.code_interpreter_summaries || ::Array(CodeInterpreterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_interpreters_each_item, ListCodeInterpretersRequest, ::Iterator(CodeInterpreterSummary))

    def list_configuration_bundles_pages(input : ListConfigurationBundlesRequest) : ::Iterator(ListConfigurationBundlesResponse)
      Paginators::ListConfigurationBundles.new(self, input)
    end

    define_kwargs_overload(:list_configuration_bundles_pages, ListConfigurationBundlesRequest, ::Iterator(ListConfigurationBundlesResponse))

    def list_configuration_bundles_each_item(input : ListConfigurationBundlesRequest) : ::Iterator(ConfigurationBundleSummary)
      list_configuration_bundles_pages(input).flat_map do |page|
        page.bundles || ::Array(ConfigurationBundleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_bundles_each_item, ListConfigurationBundlesRequest, ::Iterator(ConfigurationBundleSummary))

    def list_configuration_bundle_versions_pages(input : ListConfigurationBundleVersionsRequest) : ::Iterator(ListConfigurationBundleVersionsResponse)
      Paginators::ListConfigurationBundleVersions.new(self, input)
    end

    define_kwargs_overload(:list_configuration_bundle_versions_pages, ListConfigurationBundleVersionsRequest, ::Iterator(ListConfigurationBundleVersionsResponse))

    def list_configuration_bundle_versions_each_item(input : ListConfigurationBundleVersionsRequest) : ::Iterator(ConfigurationBundleVersionSummary)
      list_configuration_bundle_versions_pages(input).flat_map do |page|
        page.versions || ::Array(ConfigurationBundleVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_bundle_versions_each_item, ListConfigurationBundleVersionsRequest, ::Iterator(ConfigurationBundleVersionSummary))

    def list_consent_portals_pages(input : ListConsentPortalsRequest) : ::Iterator(ListConsentPortalsResponse)
      Paginators::ListConsentPortals.new(self, input)
    end

    define_kwargs_overload(:list_consent_portals_pages, ListConsentPortalsRequest, ::Iterator(ListConsentPortalsResponse))

    def list_consent_portals_each_item(input : ListConsentPortalsRequest) : ::Iterator(ConsentPortalSummary)
      list_consent_portals_pages(input).flat_map do |page|
        page.consent_portals || ::Array(ConsentPortalSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_consent_portals_each_item, ListConsentPortalsRequest, ::Iterator(ConsentPortalSummary))

    def list_datasets_pages(input : ListDatasetsRequest) : ::Iterator(ListDatasetsResponse)
      Paginators::ListDatasets.new(self, input)
    end

    define_kwargs_overload(:list_datasets_pages, ListDatasetsRequest, ::Iterator(ListDatasetsResponse))

    def list_datasets_each_item(input : ListDatasetsRequest) : ::Iterator(DatasetSummary)
      list_datasets_pages(input).flat_map do |page|
        page.datasets || ::Array(DatasetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_datasets_each_item, ListDatasetsRequest, ::Iterator(DatasetSummary))

    def list_dataset_examples_pages(input : ListDatasetExamplesRequest) : ::Iterator(ListDatasetExamplesResponse)
      Paginators::ListDatasetExamples.new(self, input)
    end

    define_kwargs_overload(:list_dataset_examples_pages, ListDatasetExamplesRequest, ::Iterator(ListDatasetExamplesResponse))

    def list_dataset_examples_each_item(input : ListDatasetExamplesRequest) : ::Iterator(::AWS::Document)
      list_dataset_examples_pages(input).flat_map do |page|
        page.examples || ::Array(::AWS::Document?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_examples_each_item, ListDatasetExamplesRequest, ::Iterator(::AWS::Document))

    def list_dataset_versions_pages(input : ListDatasetVersionsRequest) : ::Iterator(ListDatasetVersionsResponse)
      Paginators::ListDatasetVersions.new(self, input)
    end

    define_kwargs_overload(:list_dataset_versions_pages, ListDatasetVersionsRequest, ::Iterator(ListDatasetVersionsResponse))

    def list_dataset_versions_each_item(input : ListDatasetVersionsRequest) : ::Iterator(DatasetVersionSummary)
      list_dataset_versions_pages(input).flat_map do |page|
        page.versions || ::Array(DatasetVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_versions_each_item, ListDatasetVersionsRequest, ::Iterator(DatasetVersionSummary))

    def list_evaluators_pages(input : ListEvaluatorsRequest) : ::Iterator(ListEvaluatorsResponse)
      Paginators::ListEvaluators.new(self, input)
    end

    define_kwargs_overload(:list_evaluators_pages, ListEvaluatorsRequest, ::Iterator(ListEvaluatorsResponse))

    def list_evaluators_each_item(input : ListEvaluatorsRequest) : ::Iterator(EvaluatorSummary)
      list_evaluators_pages(input).flat_map do |page|
        page.evaluators || ::Array(EvaluatorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_evaluators_each_item, ListEvaluatorsRequest, ::Iterator(EvaluatorSummary))

    def list_gateway_rate_limits_pages(input : ListGatewayRateLimitsRequest) : ::Iterator(ListGatewayRateLimitsResponse)
      Paginators::ListGatewayRateLimits.new(self, input)
    end

    define_kwargs_overload(:list_gateway_rate_limits_pages, ListGatewayRateLimitsRequest, ::Iterator(ListGatewayRateLimitsResponse))

    def list_gateway_rate_limits_each_item(input : ListGatewayRateLimitsRequest) : ::Iterator(GatewayRateLimitDetail)
      list_gateway_rate_limits_pages(input).flat_map do |page|
        page.rate_limits || ::Array(GatewayRateLimitDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateway_rate_limits_each_item, ListGatewayRateLimitsRequest, ::Iterator(GatewayRateLimitDetail))

    def list_gateways_pages(input : ListGatewaysRequest) : ::Iterator(ListGatewaysResponse)
      Paginators::ListGateways.new(self, input)
    end

    define_kwargs_overload(:list_gateways_pages, ListGatewaysRequest, ::Iterator(ListGatewaysResponse))

    def list_gateways_each_item(input : ListGatewaysRequest) : ::Iterator(GatewaySummary)
      list_gateways_pages(input).flat_map do |page|
        page.items || ::Array(GatewaySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateways_each_item, ListGatewaysRequest, ::Iterator(GatewaySummary))

    def list_gateway_rules_pages(input : ListGatewayRulesRequest) : ::Iterator(ListGatewayRulesResponse)
      Paginators::ListGatewayRules.new(self, input)
    end

    define_kwargs_overload(:list_gateway_rules_pages, ListGatewayRulesRequest, ::Iterator(ListGatewayRulesResponse))

    def list_gateway_rules_each_item(input : ListGatewayRulesRequest) : ::Iterator(GatewayRuleDetail)
      list_gateway_rules_pages(input).flat_map do |page|
        page.gateway_rules || ::Array(GatewayRuleDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateway_rules_each_item, ListGatewayRulesRequest, ::Iterator(GatewayRuleDetail))

    def list_gateway_targets_pages(input : ListGatewayTargetsRequest) : ::Iterator(ListGatewayTargetsResponse)
      Paginators::ListGatewayTargets.new(self, input)
    end

    define_kwargs_overload(:list_gateway_targets_pages, ListGatewayTargetsRequest, ::Iterator(ListGatewayTargetsResponse))

    def list_gateway_targets_each_item(input : ListGatewayTargetsRequest) : ::Iterator(TargetSummary)
      list_gateway_targets_pages(input).flat_map do |page|
        page.items || ::Array(TargetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateway_targets_each_item, ListGatewayTargetsRequest, ::Iterator(TargetSummary))

    def list_harness_endpoints_pages(input : ListHarnessEndpointsRequest) : ::Iterator(ListHarnessEndpointsResponse)
      Paginators::ListHarnessEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_harness_endpoints_pages, ListHarnessEndpointsRequest, ::Iterator(ListHarnessEndpointsResponse))

    def list_harness_endpoints_each_item(input : ListHarnessEndpointsRequest) : ::Iterator(HarnessEndpoint)
      list_harness_endpoints_pages(input).flat_map do |page|
        page.endpoints || ::Array(HarnessEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_harness_endpoints_each_item, ListHarnessEndpointsRequest, ::Iterator(HarnessEndpoint))

    def list_harnesses_pages(input : ListHarnessesRequest) : ::Iterator(ListHarnessesResponse)
      Paginators::ListHarnesses.new(self, input)
    end

    define_kwargs_overload(:list_harnesses_pages, ListHarnessesRequest, ::Iterator(ListHarnessesResponse))

    def list_harnesses_each_item(input : ListHarnessesRequest) : ::Iterator(HarnessSummary)
      list_harnesses_pages(input).flat_map do |page|
        page.harnesses || ::Array(HarnessSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_harnesses_each_item, ListHarnessesRequest, ::Iterator(HarnessSummary))

    def list_harness_versions_pages(input : ListHarnessVersionsRequest) : ::Iterator(ListHarnessVersionsResponse)
      Paginators::ListHarnessVersions.new(self, input)
    end

    define_kwargs_overload(:list_harness_versions_pages, ListHarnessVersionsRequest, ::Iterator(ListHarnessVersionsResponse))

    def list_harness_versions_each_item(input : ListHarnessVersionsRequest) : ::Iterator(HarnessVersionSummary)
      list_harness_versions_pages(input).flat_map do |page|
        page.harness_versions || ::Array(HarnessVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_harness_versions_each_item, ListHarnessVersionsRequest, ::Iterator(HarnessVersionSummary))

    def list_memories_pages(input : ListMemoriesRequest) : ::Iterator(ListMemoriesResponse)
      Paginators::ListMemories.new(self, input)
    end

    define_kwargs_overload(:list_memories_pages, ListMemoriesRequest, ::Iterator(ListMemoriesResponse))

    def list_memories_each_item(input : ListMemoriesRequest) : ::Iterator(MemorySummary)
      list_memories_pages(input).flat_map do |page|
        page.memories || ::Array(MemorySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_memories_each_item, ListMemoriesRequest, ::Iterator(MemorySummary))

    def list_oauth2_credential_providers_pages(input : ListOauth2CredentialProvidersRequest) : ::Iterator(ListOauth2CredentialProvidersResponse)
      Paginators::ListOauth2CredentialProviders.new(self, input)
    end

    define_kwargs_overload(:list_oauth2_credential_providers_pages, ListOauth2CredentialProvidersRequest, ::Iterator(ListOauth2CredentialProvidersResponse))

    def list_oauth2_credential_providers_each_item(input : ListOauth2CredentialProvidersRequest) : ::Iterator(Oauth2CredentialProviderItem)
      list_oauth2_credential_providers_pages(input).flat_map do |page|
        page.credential_providers || ::Array(Oauth2CredentialProviderItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_oauth2_credential_providers_each_item, ListOauth2CredentialProvidersRequest, ::Iterator(Oauth2CredentialProviderItem))

    def list_online_evaluation_configs_pages(input : ListOnlineEvaluationConfigsRequest) : ::Iterator(ListOnlineEvaluationConfigsResponse)
      Paginators::ListOnlineEvaluationConfigs.new(self, input)
    end

    define_kwargs_overload(:list_online_evaluation_configs_pages, ListOnlineEvaluationConfigsRequest, ::Iterator(ListOnlineEvaluationConfigsResponse))

    def list_online_evaluation_configs_each_item(input : ListOnlineEvaluationConfigsRequest) : ::Iterator(OnlineEvaluationConfigSummary)
      list_online_evaluation_configs_pages(input).flat_map do |page|
        page.online_evaluation_configs || ::Array(OnlineEvaluationConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_online_evaluation_configs_each_item, ListOnlineEvaluationConfigsRequest, ::Iterator(OnlineEvaluationConfigSummary))

    def list_payment_credential_providers_pages(input : ListPaymentCredentialProvidersRequest) : ::Iterator(ListPaymentCredentialProvidersResponse)
      Paginators::ListPaymentCredentialProviders.new(self, input)
    end

    define_kwargs_overload(:list_payment_credential_providers_pages, ListPaymentCredentialProvidersRequest, ::Iterator(ListPaymentCredentialProvidersResponse))

    def list_payment_credential_providers_each_item(input : ListPaymentCredentialProvidersRequest) : ::Iterator(PaymentCredentialProviderItem)
      list_payment_credential_providers_pages(input).flat_map do |page|
        page.credential_providers || ::Array(PaymentCredentialProviderItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_payment_credential_providers_each_item, ListPaymentCredentialProvidersRequest, ::Iterator(PaymentCredentialProviderItem))

    def list_payment_managers_pages(input : ListPaymentManagersRequest) : ::Iterator(ListPaymentManagersResponse)
      Paginators::ListPaymentManagers.new(self, input)
    end

    define_kwargs_overload(:list_payment_managers_pages, ListPaymentManagersRequest, ::Iterator(ListPaymentManagersResponse))

    def list_payment_managers_each_item(input : ListPaymentManagersRequest) : ::Iterator(PaymentManagerSummary)
      list_payment_managers_pages(input).flat_map do |page|
        page.payment_managers || ::Array(PaymentManagerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_payment_managers_each_item, ListPaymentManagersRequest, ::Iterator(PaymentManagerSummary))

    def list_payment_connectors_pages(input : ListPaymentConnectorsRequest) : ::Iterator(ListPaymentConnectorsResponse)
      Paginators::ListPaymentConnectors.new(self, input)
    end

    define_kwargs_overload(:list_payment_connectors_pages, ListPaymentConnectorsRequest, ::Iterator(ListPaymentConnectorsResponse))

    def list_payment_connectors_each_item(input : ListPaymentConnectorsRequest) : ::Iterator(PaymentConnectorSummary)
      list_payment_connectors_pages(input).flat_map do |page|
        page.payment_connectors || ::Array(PaymentConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_payment_connectors_each_item, ListPaymentConnectorsRequest, ::Iterator(PaymentConnectorSummary))

    def list_policy_engines_pages(input : ListPolicyEnginesRequest) : ::Iterator(ListPolicyEnginesResponse)
      Paginators::ListPolicyEngines.new(self, input)
    end

    define_kwargs_overload(:list_policy_engines_pages, ListPolicyEnginesRequest, ::Iterator(ListPolicyEnginesResponse))

    def list_policy_engines_each_item(input : ListPolicyEnginesRequest) : ::Iterator(PolicyEngine)
      list_policy_engines_pages(input).flat_map do |page|
        page.policy_engines || ::Array(PolicyEngine?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_engines_each_item, ListPolicyEnginesRequest, ::Iterator(PolicyEngine))

    def list_policy_engine_summaries_pages(input : ListPolicyEngineSummariesRequest) : ::Iterator(ListPolicyEngineSummariesResponse)
      Paginators::ListPolicyEngineSummaries.new(self, input)
    end

    define_kwargs_overload(:list_policy_engine_summaries_pages, ListPolicyEngineSummariesRequest, ::Iterator(ListPolicyEngineSummariesResponse))

    def list_policy_engine_summaries_each_item(input : ListPolicyEngineSummariesRequest) : ::Iterator(PolicyEngineSummary)
      list_policy_engine_summaries_pages(input).flat_map do |page|
        page.policy_engines || ::Array(PolicyEngineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_engine_summaries_each_item, ListPolicyEngineSummariesRequest, ::Iterator(PolicyEngineSummary))

    def list_policy_generations_pages(input : ListPolicyGenerationsRequest) : ::Iterator(ListPolicyGenerationsResponse)
      Paginators::ListPolicyGenerations.new(self, input)
    end

    define_kwargs_overload(:list_policy_generations_pages, ListPolicyGenerationsRequest, ::Iterator(ListPolicyGenerationsResponse))

    def list_policy_generations_each_item(input : ListPolicyGenerationsRequest) : ::Iterator(PolicyGeneration)
      list_policy_generations_pages(input).flat_map do |page|
        page.policy_generations || ::Array(PolicyGeneration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_generations_each_item, ListPolicyGenerationsRequest, ::Iterator(PolicyGeneration))

    def list_policy_generation_assets_pages(input : ListPolicyGenerationAssetsRequest) : ::Iterator(ListPolicyGenerationAssetsResponse)
      Paginators::ListPolicyGenerationAssets.new(self, input)
    end

    define_kwargs_overload(:list_policy_generation_assets_pages, ListPolicyGenerationAssetsRequest, ::Iterator(ListPolicyGenerationAssetsResponse))

    def list_policy_generation_assets_each_item(input : ListPolicyGenerationAssetsRequest) : ::Iterator(PolicyGenerationAsset)
      list_policy_generation_assets_pages(input).flat_map do |page|
        page.policy_generation_assets || ::Array(PolicyGenerationAsset?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_generation_assets_each_item, ListPolicyGenerationAssetsRequest, ::Iterator(PolicyGenerationAsset))

    def list_policy_generation_summaries_pages(input : ListPolicyGenerationSummariesRequest) : ::Iterator(ListPolicyGenerationSummariesResponse)
      Paginators::ListPolicyGenerationSummaries.new(self, input)
    end

    define_kwargs_overload(:list_policy_generation_summaries_pages, ListPolicyGenerationSummariesRequest, ::Iterator(ListPolicyGenerationSummariesResponse))

    def list_policy_generation_summaries_each_item(input : ListPolicyGenerationSummariesRequest) : ::Iterator(PolicyGenerationSummary)
      list_policy_generation_summaries_pages(input).flat_map do |page|
        page.policy_generations || ::Array(PolicyGenerationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_generation_summaries_each_item, ListPolicyGenerationSummariesRequest, ::Iterator(PolicyGenerationSummary))

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(Policy)
      list_policies_pages(input).flat_map do |page|
        page.policies || ::Array(Policy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(Policy))

    def list_policy_summaries_pages(input : ListPolicySummariesRequest) : ::Iterator(ListPolicySummariesResponse)
      Paginators::ListPolicySummaries.new(self, input)
    end

    define_kwargs_overload(:list_policy_summaries_pages, ListPolicySummariesRequest, ::Iterator(ListPolicySummariesResponse))

    def list_policy_summaries_each_item(input : ListPolicySummariesRequest) : ::Iterator(PolicySummary)
      list_policy_summaries_pages(input).flat_map do |page|
        page.policies || ::Array(PolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_summaries_each_item, ListPolicySummariesRequest, ::Iterator(PolicySummary))

    def list_registry_records_pages(input : ListRegistryRecordsRequest) : ::Iterator(ListRegistryRecordsResponse)
      Paginators::ListRegistryRecords.new(self, input)
    end

    define_kwargs_overload(:list_registry_records_pages, ListRegistryRecordsRequest, ::Iterator(ListRegistryRecordsResponse))

    def list_registry_records_each_item(input : ListRegistryRecordsRequest) : ::Iterator(RegistryRecordSummary)
      list_registry_records_pages(input).flat_map do |page|
        page.registry_records || ::Array(RegistryRecordSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registry_records_each_item, ListRegistryRecordsRequest, ::Iterator(RegistryRecordSummary))

    def list_registries_pages(input : ListRegistriesRequest) : ::Iterator(ListRegistriesResponse)
      Paginators::ListRegistries.new(self, input)
    end

    define_kwargs_overload(:list_registries_pages, ListRegistriesRequest, ::Iterator(ListRegistriesResponse))

    def list_registries_each_item(input : ListRegistriesRequest) : ::Iterator(RegistrySummary)
      list_registries_pages(input).flat_map do |page|
        page.registries || ::Array(RegistrySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registries_each_item, ListRegistriesRequest, ::Iterator(RegistrySummary))

    def list_workload_identities_pages(input : ListWorkloadIdentitiesRequest) : ::Iterator(ListWorkloadIdentitiesResponse)
      Paginators::ListWorkloadIdentities.new(self, input)
    end

    define_kwargs_overload(:list_workload_identities_pages, ListWorkloadIdentitiesRequest, ::Iterator(ListWorkloadIdentitiesResponse))

    def list_workload_identities_each_item(input : ListWorkloadIdentitiesRequest) : ::Iterator(WorkloadIdentityType)
      list_workload_identities_pages(input).flat_map do |page|
        page.workload_identities || ::Array(WorkloadIdentityType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_identities_each_item, ListWorkloadIdentitiesRequest, ::Iterator(WorkloadIdentityType))

    def wait_until_memory_created(input : GetMemoryRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetMemoryResponse
      AWS::Waiters.poll(
        waiter_name: "MemoryCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetMemoryResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_memory(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.memory).try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.memory).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.memory).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetMemoryResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_memory_created, GetMemoryRequest, GetMemoryResponse)

    # Wait until a PolicyEngine is active
    def wait_until_policy_engine_active(input : GetPolicyEngineRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetPolicyEngineResponse
      AWS::Waiters.poll(
        waiter_name: "PolicyEngineActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPolicyEngineResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_policy_engine(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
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
      end.as(GetPolicyEngineResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_policy_engine_active, GetPolicyEngineRequest, GetPolicyEngineResponse)

    # Wait until a PolicyEngine is deleted
    def wait_until_policy_engine_deleted(input : GetPolicyEngineRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "PolicyEngineDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPolicyEngineResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_policy_engine(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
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

    define_kwargs_overload_for_waiter(:wait_until_policy_engine_deleted, GetPolicyEngineRequest, ::Nil)

    # Wait until policy generation is completed
    def wait_until_policy_generation_completed(input : GetPolicyGenerationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetPolicyGenerationResponse
      AWS::Waiters.poll(
        waiter_name: "PolicyGenerationCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPolicyGenerationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_policy_generation(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "GENERATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "GENERATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "GENERATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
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
      end.as(GetPolicyGenerationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_policy_generation_completed, GetPolicyGenerationRequest, GetPolicyGenerationResponse)

    # Wait until a Policy is active
    def wait_until_policy_active(input : GetPolicyRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetPolicyResponse
      AWS::Waiters.poll(
        waiter_name: "PolicyActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPolicyResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_policy(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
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
      end.as(GetPolicyResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_policy_active, GetPolicyRequest, GetPolicyResponse)

    # Wait until a Policy is deleted
    def wait_until_policy_deleted(input : GetPolicyRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "PolicyDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPolicyResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_policy(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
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

    define_kwargs_overload_for_waiter(:wait_until_policy_deleted, GetPolicyRequest, ::Nil)
    OPERATIONS = {
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_token_vault, input: GetTokenVaultRequest, output: GetTokenVaultResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :reset_token_vault_key_material, input: ResetTokenVaultKeyMaterialRequest, output: ResetTokenVaultKeyMaterialResponse, kind: :request},
      {name: :set_token_vault_cmk, input: SetTokenVaultCMKRequest, output: SetTokenVaultCMKResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_agent_runtime_endpoint, input: CreateAgentRuntimeEndpointRequest, output: CreateAgentRuntimeEndpointResponse, kind: :request},
      {name: :get_agent_runtime_endpoint, input: GetAgentRuntimeEndpointRequest, output: GetAgentRuntimeEndpointResponse, kind: :request},
      {name: :update_agent_runtime_endpoint, input: UpdateAgentRuntimeEndpointRequest, output: UpdateAgentRuntimeEndpointResponse, kind: :request},
      {name: :delete_agent_runtime_endpoint, input: DeleteAgentRuntimeEndpointRequest, output: DeleteAgentRuntimeEndpointResponse, kind: :request},
      {name: :list_agent_runtime_endpoints, input: ListAgentRuntimeEndpointsRequest, output: ListAgentRuntimeEndpointsResponse, kind: :request},
      {name: :get_agent_insight_store, input: GetAgentInsightStoreRequest, output: GetAgentInsightStoreResponse, kind: :request},
      {name: :update_agent_insight_store, input: UpdateAgentInsightStoreRequest, output: UpdateAgentInsightStoreResponse, kind: :request},
      {name: :list_agent_insight_stores, input: ListAgentInsightStoresRequest, output: ListAgentInsightStoresResponse, kind: :request},
      {name: :create_agent_runtime, input: CreateAgentRuntimeRequest, output: CreateAgentRuntimeResponse, kind: :request},
      {name: :get_agent_runtime, input: GetAgentRuntimeRequest, output: GetAgentRuntimeResponse, kind: :request},
      {name: :update_agent_runtime, input: UpdateAgentRuntimeRequest, output: UpdateAgentRuntimeResponse, kind: :request},
      {name: :delete_agent_runtime, input: DeleteAgentRuntimeRequest, output: DeleteAgentRuntimeResponse, kind: :request},
      {name: :list_agent_runtimes, input: ListAgentRuntimesRequest, output: ListAgentRuntimesResponse, kind: :request},
      {name: :list_agent_runtime_versions, input: ListAgentRuntimeVersionsRequest, output: ListAgentRuntimeVersionsResponse, kind: :request},
      {name: :get_api_key_credential_provider, input: GetApiKeyCredentialProviderRequest, output: GetApiKeyCredentialProviderResponse, kind: :request},
      {name: :update_api_key_credential_provider, input: UpdateApiKeyCredentialProviderRequest, output: UpdateApiKeyCredentialProviderResponse, kind: :request},
      {name: :delete_api_key_credential_provider, input: DeleteApiKeyCredentialProviderRequest, output: DeleteApiKeyCredentialProviderResponse, kind: :request},
      {name: :create_api_key_credential_provider, input: CreateApiKeyCredentialProviderRequest, output: CreateApiKeyCredentialProviderResponse, kind: :request},
      {name: :list_api_key_credential_providers, input: ListApiKeyCredentialProvidersRequest, output: ListApiKeyCredentialProvidersResponse, kind: :request},
      {name: :create_browser_profile, input: CreateBrowserProfileRequest, output: CreateBrowserProfileResponse, kind: :request},
      {name: :get_browser_profile, input: GetBrowserProfileRequest, output: GetBrowserProfileResponse, kind: :request},
      {name: :delete_browser_profile, input: DeleteBrowserProfileRequest, output: DeleteBrowserProfileResponse, kind: :request},
      {name: :list_browser_profiles, input: ListBrowserProfilesRequest, output: ListBrowserProfilesResponse, kind: :request},
      {name: :create_browser, input: CreateBrowserRequest, output: CreateBrowserResponse, kind: :request},
      {name: :get_browser, input: GetBrowserRequest, output: GetBrowserResponse, kind: :request},
      {name: :delete_browser, input: DeleteBrowserRequest, output: DeleteBrowserResponse, kind: :request},
      {name: :list_browsers, input: ListBrowsersRequest, output: ListBrowsersResponse, kind: :request},
      {name: :create_capacity_provider, input: CreateCapacityProviderRequest, output: CreateCapacityProviderResponse, kind: :request},
      {name: :get_capacity_provider, input: GetCapacityProviderRequest, output: GetCapacityProviderResponse, kind: :request},
      {name: :update_capacity_provider, input: UpdateCapacityProviderRequest, output: UpdateCapacityProviderResponse, kind: :request},
      {name: :delete_capacity_provider, input: DeleteCapacityProviderRequest, output: DeleteCapacityProviderResponse, kind: :request},
      {name: :list_capacity_providers, input: ListCapacityProvidersRequest, output: ListCapacityProvidersResponse, kind: :request},
      {name: :list_agent_runtime_versions_by_capacity_provider, input: ListAgentRuntimeVersionsByCapacityProviderRequest, output: ListAgentRuntimeVersionsByCapacityProviderResponse, kind: :request},
      {name: :create_code_interpreter, input: CreateCodeInterpreterRequest, output: CreateCodeInterpreterResponse, kind: :request},
      {name: :get_code_interpreter, input: GetCodeInterpreterRequest, output: GetCodeInterpreterResponse, kind: :request},
      {name: :delete_code_interpreter, input: DeleteCodeInterpreterRequest, output: DeleteCodeInterpreterResponse, kind: :request},
      {name: :list_code_interpreters, input: ListCodeInterpretersRequest, output: ListCodeInterpretersResponse, kind: :request},
      {name: :create_configuration_bundle, input: CreateConfigurationBundleRequest, output: CreateConfigurationBundleResponse, kind: :request},
      {name: :get_configuration_bundle, input: GetConfigurationBundleRequest, output: GetConfigurationBundleResponse, kind: :request},
      {name: :update_configuration_bundle, input: UpdateConfigurationBundleRequest, output: UpdateConfigurationBundleResponse, kind: :request},
      {name: :delete_configuration_bundle, input: DeleteConfigurationBundleRequest, output: DeleteConfigurationBundleResponse, kind: :request},
      {name: :list_configuration_bundles, input: ListConfigurationBundlesRequest, output: ListConfigurationBundlesResponse, kind: :request},
      {name: :get_configuration_bundle_version, input: GetConfigurationBundleVersionRequest, output: GetConfigurationBundleVersionResponse, kind: :request},
      {name: :list_configuration_bundle_versions, input: ListConfigurationBundleVersionsRequest, output: ListConfigurationBundleVersionsResponse, kind: :request},
      {name: :create_consent_portal, input: CreateConsentPortalRequest, output: CreateConsentPortalResponse, kind: :request},
      {name: :get_consent_portal, input: GetConsentPortalRequest, output: GetConsentPortalResponse, kind: :request},
      {name: :update_consent_portal, input: UpdateConsentPortalRequest, output: UpdateConsentPortalResponse, kind: :request},
      {name: :delete_consent_portal, input: DeleteConsentPortalRequest, output: DeleteConsentPortalResponse, kind: :request},
      {name: :list_consent_portals, input: ListConsentPortalsRequest, output: ListConsentPortalsResponse, kind: :request},
      {name: :create_dataset, input: CreateDatasetRequest, output: CreateDatasetResponse, kind: :request},
      {name: :get_dataset, input: GetDatasetRequest, output: GetDatasetResponse, kind: :request},
      {name: :update_dataset, input: UpdateDatasetRequest, output: UpdateDatasetResponse, kind: :request},
      {name: :delete_dataset, input: DeleteDatasetRequest, output: DeleteDatasetResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :add_dataset_examples, input: AddDatasetExamplesRequest, output: AddDatasetExamplesResponse, kind: :request},
      {name: :create_dataset_version, input: CreateDatasetVersionRequest, output: CreateDatasetVersionResponse, kind: :request},
      {name: :delete_dataset_examples, input: DeleteDatasetExamplesRequest, output: DeleteDatasetExamplesResponse, kind: :request},
      {name: :list_dataset_examples, input: ListDatasetExamplesRequest, output: ListDatasetExamplesResponse, kind: :request},
      {name: :list_dataset_versions, input: ListDatasetVersionsRequest, output: ListDatasetVersionsResponse, kind: :request},
      {name: :update_dataset_examples, input: UpdateDatasetExamplesRequest, output: UpdateDatasetExamplesResponse, kind: :request},
      {name: :create_evaluator, input: CreateEvaluatorRequest, output: CreateEvaluatorResponse, kind: :request},
      {name: :get_evaluator, input: GetEvaluatorRequest, output: GetEvaluatorResponse, kind: :request},
      {name: :update_evaluator, input: UpdateEvaluatorRequest, output: UpdateEvaluatorResponse, kind: :request},
      {name: :delete_evaluator, input: DeleteEvaluatorRequest, output: DeleteEvaluatorResponse, kind: :request},
      {name: :list_evaluators, input: ListEvaluatorsRequest, output: ListEvaluatorsResponse, kind: :request},
      {name: :batch_put_gateway_rate_limits, input: BatchPutGatewayRateLimitsRequest, output: BatchPutGatewayRateLimitsResponse, kind: :request},
      {name: :create_gateway_rate_limit, input: CreateGatewayRateLimitRequest, output: CreateGatewayRateLimitResponse, kind: :request},
      {name: :delete_gateway_rate_limit, input: DeleteGatewayRateLimitRequest, output: DeleteGatewayRateLimitResponse, kind: :request},
      {name: :get_gateway_rate_limit, input: GetGatewayRateLimitRequest, output: GetGatewayRateLimitResponse, kind: :request},
      {name: :list_gateway_rate_limits, input: ListGatewayRateLimitsRequest, output: ListGatewayRateLimitsResponse, kind: :request},
      {name: :update_gateway_rate_limit, input: UpdateGatewayRateLimitRequest, output: UpdateGatewayRateLimitResponse, kind: :request},
      {name: :create_gateway, input: CreateGatewayRequest, output: CreateGatewayResponse, kind: :request},
      {name: :delete_gateway, input: DeleteGatewayRequest, output: DeleteGatewayResponse, kind: :request},
      {name: :get_gateway, input: GetGatewayRequest, output: GetGatewayResponse, kind: :request},
      {name: :list_gateways, input: ListGatewaysRequest, output: ListGatewaysResponse, kind: :request},
      {name: :update_gateway, input: UpdateGatewayRequest, output: UpdateGatewayResponse, kind: :request},
      {name: :create_gateway_rule, input: CreateGatewayRuleRequest, output: CreateGatewayRuleResponse, kind: :request},
      {name: :delete_gateway_rule, input: DeleteGatewayRuleRequest, output: DeleteGatewayRuleResponse, kind: :request},
      {name: :get_gateway_rule, input: GetGatewayRuleRequest, output: GetGatewayRuleResponse, kind: :request},
      {name: :list_gateway_rules, input: ListGatewayRulesRequest, output: ListGatewayRulesResponse, kind: :request},
      {name: :update_gateway_rule, input: UpdateGatewayRuleRequest, output: UpdateGatewayRuleResponse, kind: :request},
      {name: :create_gateway_target, input: CreateGatewayTargetRequest, output: CreateGatewayTargetResponse, kind: :request},
      {name: :delete_gateway_target, input: DeleteGatewayTargetRequest, output: DeleteGatewayTargetResponse, kind: :request},
      {name: :get_gateway_target, input: GetGatewayTargetRequest, output: GetGatewayTargetResponse, kind: :request},
      {name: :list_gateway_targets, input: ListGatewayTargetsRequest, output: ListGatewayTargetsResponse, kind: :request},
      {name: :synchronize_gateway_targets, input: SynchronizeGatewayTargetsRequest, output: SynchronizeGatewayTargetsResponse, kind: :request},
      {name: :update_gateway_target, input: UpdateGatewayTargetRequest, output: UpdateGatewayTargetResponse, kind: :request},
      {name: :create_harness_endpoint, input: CreateHarnessEndpointRequest, output: CreateHarnessEndpointResponse, kind: :request},
      {name: :delete_harness_endpoint, input: DeleteHarnessEndpointRequest, output: DeleteHarnessEndpointResponse, kind: :request},
      {name: :get_harness_endpoint, input: GetHarnessEndpointRequest, output: GetHarnessEndpointResponse, kind: :request},
      {name: :list_harness_endpoints, input: ListHarnessEndpointsRequest, output: ListHarnessEndpointsResponse, kind: :request},
      {name: :update_harness_endpoint, input: UpdateHarnessEndpointRequest, output: UpdateHarnessEndpointResponse, kind: :request},
      {name: :create_harness, input: CreateHarnessRequest, output: CreateHarnessResponse, kind: :request},
      {name: :delete_harness, input: DeleteHarnessRequest, output: DeleteHarnessResponse, kind: :request},
      {name: :get_harness, input: GetHarnessRequest, output: GetHarnessResponse, kind: :request},
      {name: :list_harnesses, input: ListHarnessesRequest, output: ListHarnessesResponse, kind: :request},
      {name: :list_harness_versions, input: ListHarnessVersionsRequest, output: ListHarnessVersionsResponse, kind: :request},
      {name: :update_harness, input: UpdateHarnessRequest, output: UpdateHarnessResponse, kind: :request},
      {name: :create_memory, input: CreateMemoryRequest, output: CreateMemoryResponse, kind: :request},
      {name: :get_memory, input: GetMemoryRequest, output: GetMemoryResponse, kind: :request},
      {name: :update_memory, input: UpdateMemoryRequest, output: UpdateMemoryResponse, kind: :request},
      {name: :delete_memory, input: DeleteMemoryRequest, output: DeleteMemoryResponse, kind: :request},
      {name: :list_memories, input: ListMemoriesRequest, output: ListMemoriesResponse, kind: :request},
      {name: :get_oauth2_credential_provider, input: GetOauth2CredentialProviderRequest, output: GetOauth2CredentialProviderResponse, kind: :request},
      {name: :update_oauth2_credential_provider, input: UpdateOauth2CredentialProviderRequest, output: UpdateOauth2CredentialProviderResponse, kind: :request},
      {name: :delete_oauth2_credential_provider, input: DeleteOauth2CredentialProviderRequest, output: DeleteOauth2CredentialProviderResponse, kind: :request},
      {name: :create_oauth2_credential_provider, input: CreateOauth2CredentialProviderRequest, output: CreateOauth2CredentialProviderResponse, kind: :request},
      {name: :list_oauth2_credential_providers, input: ListOauth2CredentialProvidersRequest, output: ListOauth2CredentialProvidersResponse, kind: :request},
      {name: :create_online_evaluation_config, input: CreateOnlineEvaluationConfigRequest, output: CreateOnlineEvaluationConfigResponse, kind: :request},
      {name: :get_online_evaluation_config, input: GetOnlineEvaluationConfigRequest, output: GetOnlineEvaluationConfigResponse, kind: :request},
      {name: :update_online_evaluation_config, input: UpdateOnlineEvaluationConfigRequest, output: UpdateOnlineEvaluationConfigResponse, kind: :request},
      {name: :delete_online_evaluation_config, input: DeleteOnlineEvaluationConfigRequest, output: DeleteOnlineEvaluationConfigResponse, kind: :request},
      {name: :list_online_evaluation_configs, input: ListOnlineEvaluationConfigsRequest, output: ListOnlineEvaluationConfigsResponse, kind: :request},
      {name: :get_payment_credential_provider, input: GetPaymentCredentialProviderRequest, output: GetPaymentCredentialProviderResponse, kind: :request},
      {name: :update_payment_credential_provider, input: UpdatePaymentCredentialProviderRequest, output: UpdatePaymentCredentialProviderResponse, kind: :request},
      {name: :delete_payment_credential_provider, input: DeletePaymentCredentialProviderRequest, output: DeletePaymentCredentialProviderResponse, kind: :request},
      {name: :create_payment_credential_provider, input: CreatePaymentCredentialProviderRequest, output: CreatePaymentCredentialProviderResponse, kind: :request},
      {name: :list_payment_credential_providers, input: ListPaymentCredentialProvidersRequest, output: ListPaymentCredentialProvidersResponse, kind: :request},
      {name: :create_payment_manager, input: CreatePaymentManagerRequest, output: CreatePaymentManagerResponse, kind: :request},
      {name: :get_payment_manager, input: GetPaymentManagerRequest, output: GetPaymentManagerResponse, kind: :request},
      {name: :update_payment_manager, input: UpdatePaymentManagerRequest, output: UpdatePaymentManagerResponse, kind: :request},
      {name: :delete_payment_manager, input: DeletePaymentManagerRequest, output: DeletePaymentManagerResponse, kind: :request},
      {name: :list_payment_managers, input: ListPaymentManagersRequest, output: ListPaymentManagersResponse, kind: :request},
      {name: :create_payment_connector, input: CreatePaymentConnectorRequest, output: CreatePaymentConnectorResponse, kind: :request},
      {name: :get_payment_connector, input: GetPaymentConnectorRequest, output: GetPaymentConnectorResponse, kind: :request},
      {name: :update_payment_connector, input: UpdatePaymentConnectorRequest, output: UpdatePaymentConnectorResponse, kind: :request},
      {name: :delete_payment_connector, input: DeletePaymentConnectorRequest, output: DeletePaymentConnectorResponse, kind: :request},
      {name: :list_payment_connectors, input: ListPaymentConnectorsRequest, output: ListPaymentConnectorsResponse, kind: :request},
      {name: :rotate_payment_connector_credentials, input: RotatePaymentConnectorCredentialsRequest, output: RotatePaymentConnectorCredentialsResponse, kind: :request},
      {name: :create_policy_engine, input: CreatePolicyEngineRequest, output: CreatePolicyEngineResponse, kind: :request},
      {name: :get_policy_engine, input: GetPolicyEngineRequest, output: GetPolicyEngineResponse, kind: :request},
      {name: :update_policy_engine, input: UpdatePolicyEngineRequest, output: UpdatePolicyEngineResponse, kind: :request},
      {name: :delete_policy_engine, input: DeletePolicyEngineRequest, output: DeletePolicyEngineResponse, kind: :request},
      {name: :list_policy_engines, input: ListPolicyEnginesRequest, output: ListPolicyEnginesResponse, kind: :request},
      {name: :get_policy_engine_summary, input: GetPolicyEngineSummaryRequest, output: GetPolicyEngineSummaryResponse, kind: :request},
      {name: :list_policy_engine_summaries, input: ListPolicyEngineSummariesRequest, output: ListPolicyEngineSummariesResponse, kind: :request},
      {name: :start_policy_generation, input: StartPolicyGenerationRequest, output: StartPolicyGenerationResponse, kind: :request},
      {name: :get_policy_generation, input: GetPolicyGenerationRequest, output: GetPolicyGenerationResponse, kind: :request},
      {name: :list_policy_generations, input: ListPolicyGenerationsRequest, output: ListPolicyGenerationsResponse, kind: :request},
      {name: :get_policy_generation_summary, input: GetPolicyGenerationSummaryRequest, output: GetPolicyGenerationSummaryResponse, kind: :request},
      {name: :list_policy_generation_assets, input: ListPolicyGenerationAssetsRequest, output: ListPolicyGenerationAssetsResponse, kind: :request},
      {name: :list_policy_generation_summaries, input: ListPolicyGenerationSummariesRequest, output: ListPolicyGenerationSummariesResponse, kind: :request},
      {name: :create_policy, input: CreatePolicyRequest, output: CreatePolicyResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :update_policy, input: UpdatePolicyRequest, output: UpdatePolicyResponse, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: DeletePolicyResponse, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :get_policy_summary, input: GetPolicySummaryRequest, output: GetPolicySummaryResponse, kind: :request},
      {name: :list_policy_summaries, input: ListPolicySummariesRequest, output: ListPolicySummariesResponse, kind: :request},
      {name: :create_registry_record, input: CreateRegistryRecordRequest, output: CreateRegistryRecordResponse, kind: :request},
      {name: :get_registry_record, input: GetRegistryRecordRequest, output: GetRegistryRecordResponse, kind: :request},
      {name: :update_registry_record, input: UpdateRegistryRecordRequest, output: UpdateRegistryRecordResponse, kind: :request},
      {name: :delete_registry_record, input: DeleteRegistryRecordRequest, output: DeleteRegistryRecordResponse, kind: :request},
      {name: :list_registry_records, input: ListRegistryRecordsRequest, output: ListRegistryRecordsResponse, kind: :request},
      {name: :submit_registry_record_for_approval, input: SubmitRegistryRecordForApprovalRequest, output: SubmitRegistryRecordForApprovalResponse, kind: :request},
      {name: :update_registry_record_status, input: UpdateRegistryRecordStatusRequest, output: UpdateRegistryRecordStatusResponse, kind: :request},
      {name: :create_registry, input: CreateRegistryRequest, output: CreateRegistryResponse, kind: :request},
      {name: :get_registry, input: GetRegistryRequest, output: GetRegistryResponse, kind: :request},
      {name: :update_registry, input: UpdateRegistryRequest, output: UpdateRegistryResponse, kind: :request},
      {name: :delete_registry, input: DeleteRegistryRequest, output: DeleteRegistryResponse, kind: :request},
      {name: :list_registries, input: ListRegistriesRequest, output: ListRegistriesResponse, kind: :request},
      {name: :get_workload_identity, input: GetWorkloadIdentityRequest, output: GetWorkloadIdentityResponse, kind: :request},
      {name: :update_workload_identity, input: UpdateWorkloadIdentityRequest, output: UpdateWorkloadIdentityResponse, kind: :request},
      {name: :delete_workload_identity, input: DeleteWorkloadIdentityRequest, output: DeleteWorkloadIdentityResponse, kind: :request},
      {name: :create_workload_identity, input: CreateWorkloadIdentityRequest, output: CreateWorkloadIdentityResponse, kind: :request},
      {name: :list_workload_identities, input: ListWorkloadIdentitiesRequest, output: ListWorkloadIdentitiesResponse, kind: :request},
    }
  end
end
