require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::NetworkSecurityManager
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("network-security-manager", config, sdk_id: "Network Security Manager")
    end

    private RETRYABLE_ERRORS_DELETEADMINACCOUNT                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEADMINACCOUNT                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GENERATERULECONFIGURATION                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GENERATERULECONFIGURATION                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETADMINACCOUNT                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETADMINACCOUNT                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTADMINACCOUNTS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTADMINACCOUNTS                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAGGREGATERESOURCESYNCHRONIZATIONSTATUSES  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAGGREGATERESOURCESYNCHRONIZATIONSTATUSES = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENTITYCOVERAGES                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENTITYCOVERAGES                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROTECTEDRESOURCECOVERAGES                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROTECTEDRESOURCECOVERAGES               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESOURCEASSOCIATIONS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRESOURCEASSOCIATIONS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTADMINACCOUNT                               = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTADMINACCOUNT                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDEPLOYMENT                              = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDEPLOYMENT                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEPLOYMENT                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDEPLOYMENT                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDEPLOYMENT                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDEPLOYMENT                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDEPLOYMENT                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDEPLOYMENT                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEPLOYMENTS                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEPLOYMENTS                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDEPLOYMENTSNAPSHOT                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDEPLOYMENTSNAPSHOT                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEPLOYMENTSNAPSHOTS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEPLOYMENTSNAPSHOTS                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESOURCESYNCHRONIZATIONSTATUSES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRESOURCESYNCHRONIZATIONSTATUSES          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPOLICY                                  = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPOLICY                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPOLICY                                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPOLICY                                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPOLICY                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPOLICY                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPOLICY                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPOLICY                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOLICIES                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPOLICIES                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPOLICYSNAPSHOT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPOLICYSNAPSHOT                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOLICYSNAPSHOTS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPOLICYSNAPSHOTS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERULE                                    = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERULE                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRULE                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRULE                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERULE                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERULE                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERULE                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERULE                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRULES                                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRULES                                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERULESNAPSHOT                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERULESNAPSHOT                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRULESNAPSHOTS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRULESNAPSHOTS                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESCOPE                                   = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESCOPE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSCOPE                                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSCOPE                                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESCOPE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESCOPE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESCOPE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESCOPE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSCOPES                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSCOPES                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESCOPESNAPSHOT                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESCOPESNAPSHOT                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSCOPESNAPSHOTS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSCOPESNAPSHOTS                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETEMPLATE                                = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETEMPLATE                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTEMPLATE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTEMPLATE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETEMPLATE                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATETEMPLATE                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETEMPLATE                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETETEMPLATE                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTEMPLATES                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTEMPLATES                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETEMPLATESNAPSHOT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETEMPLATESNAPSHOT                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTEMPLATESNAPSHOTS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTEMPLATESNAPSHOTS                        = ::Set(::String){"ThrottlingException"}
    # Removes the specified AWS Network Security Manager administrator
    # account.
    rest_operation delete_admin_account, "DeleteAdminAccount", ::AWS::NetworkSecurityManager::DeleteAdminAccountRequest, nil, "DELETE", "/admin-account/{accountId}", return_type: Nil, path_shape: "DeleteAdminAccountRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEADMINACCOUNT, throttling_error_codes: THROTTLING_ERRORS_DELETEADMINACCOUNT}

    # Generates a rule configuration from a natural-language description.
    # Provide a prompt along with the rule's firewall type and rule type.
    # The service returns a configuration that you can use when you create
    # or update a rule. If you also provide an existing configuration, the
    # service edits that configuration instead of generating a new one.
    rest_operation generate_rule_configuration, "GenerateRuleConfiguration", ::AWS::NetworkSecurityManager::GenerateRuleConfigurationRequest, ::AWS::NetworkSecurityManager::GenerateRuleConfigurationResponse, "POST", "/GenerateRuleConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GENERATERULECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GENERATERULECONFIGURATION},
      idempotency_token: true

    # Retrieves the details of the specified AWS Network Security Manager
    # administrator account.
    rest_operation get_admin_account, "GetAdminAccount", ::AWS::NetworkSecurityManager::GetAdminAccountRequest, ::AWS::NetworkSecurityManager::GetAdminAccountResponse, "GET", "/admin-account/{accountId}", path_shape: "GetAdminAccountRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETADMINACCOUNT, throttling_error_codes: THROTTLING_ERRORS_GETADMINACCOUNT}

    # Lists the AWS Network Security Manager administrator accounts in the
    # organization.
    rest_operation list_admin_accounts, "ListAdminAccounts", ::AWS::NetworkSecurityManager::ListAdminAccountsRequest, ::AWS::NetworkSecurityManager::ListAdminAccountsResponse, "GET", "/admin-accounts",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTADMINACCOUNTS, throttling_error_codes: THROTTLING_ERRORS_LISTADMINACCOUNTS}

    # Lists the aggregated synchronization statuses of resources across the
    # deployments in your administrator account. You can filter the results
    # by synchronization status and page through them.
    rest_operation list_aggregate_resource_synchronization_statuses, "ListAggregateResourceSynchronizationStatuses", ::AWS::NetworkSecurityManager::ListAggregateResourceSynchronizationStatusesRequest, ::AWS::NetworkSecurityManager::ListAggregateResourceSynchronizationStatusesResponse, "GET", "/aggregate-sync-statuses",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAGGREGATERESOURCESYNCHRONIZATIONSTATUSES, throttling_error_codes: THROTTLING_ERRORS_LISTAGGREGATERESOURCESYNCHRONIZATIONSTATUSES}

    # Lists the protected resources that the specified Network Security
    # Manager entity covers. You can filter the results to the resources
    # owned by a single account and page through them. You must call this
    # operation from the administrator account that owns the Network
    # Security Manager entity.
    rest_operation list_entity_coverages, "ListEntityCoverages", ::AWS::NetworkSecurityManager::ListEntityCoveragesRequest, ::AWS::NetworkSecurityManager::ListEntityCoveragesResponse, "GET", "/resource-coverage/entities",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENTITYCOVERAGES, throttling_error_codes: THROTTLING_ERRORS_LISTENTITYCOVERAGES}

    # Lists the AWS Network Security Manager entities that cover the
    # specified protected resource. You can filter the results by entity
    # type and page through them. You must own the resource.
    rest_operation list_protected_resource_coverages, "ListProtectedResourceCoverages", ::AWS::NetworkSecurityManager::ListProtectedResourceCoveragesRequest, ::AWS::NetworkSecurityManager::ListProtectedResourceCoveragesResponse, "GET", "/resource-coverage/protected-resources",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROTECTEDRESOURCECOVERAGES, throttling_error_codes: THROTTLING_ERRORS_LISTPROTECTEDRESOURCECOVERAGES}

    # Lists the resources associated with the specified resource.
    rest_operation list_resource_associations, "ListResourceAssociations", ::AWS::NetworkSecurityManager::ListResourceAssociationsRequest, ::AWS::NetworkSecurityManager::ListResourceAssociationsResponse, "GET", "/resource-associations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCEASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTRESOURCEASSOCIATIONS}

    # Lists the tags associated with the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::NetworkSecurityManager::ListTagsForResourceRequest, ::AWS::NetworkSecurityManager::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Sets the AWS account that serves as an AWS Network Security Manager
    # administrator account, and optionally configures the scope of
    # resources that the administrator can manage.
    #
    # You can't set an administrator account again immediately after you
    # remove it, or while the service creates its service-linked role. Retry
    # the request after a few minutes.
    rest_operation put_admin_account, "PutAdminAccount", ::AWS::NetworkSecurityManager::PutAdminAccountRequest, ::AWS::NetworkSecurityManager::PutAdminAccountResponse, "PUT", "/admin-account",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTADMINACCOUNT, throttling_error_codes: THROTTLING_ERRORS_PUTADMINACCOUNT}

    # Adds or overwrites the specified tags on the given resource.
    rest_operation tag_resource, "TagResource", ::AWS::NetworkSecurityManager::TagResourceRequest, ::AWS::NetworkSecurityManager::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the specified tags from the given resource.
    rest_operation untag_resource, "UntagResource", ::AWS::NetworkSecurityManager::UntagResourceRequest, ::AWS::NetworkSecurityManager::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a deployment. A deployment applies one or more policies to the
    # accounts and resources selected by a scope. Use `isPublished` to
    # create the deployment in published (`ACTIVE`) or draft (`DRAFT`)
    # state. The response includes coverage information and any warnings
    # about the deployment.
    rest_operation create_deployment, "CreateDeployment", ::AWS::NetworkSecurityManager::CreateDeploymentRequest, ::AWS::NetworkSecurityManager::CreateDeploymentResponse, "POST", "/deployments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ServiceUnavailableException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEDEPLOYMENT},
      idempotency_token: true

    # Retrieves the details of the specified deployment, including coverage
    # information and any warnings.
    rest_operation get_deployment, "GetDeployment", ::AWS::NetworkSecurityManager::GetDeploymentRequest, ::AWS::NetworkSecurityManager::GetDeploymentResponse, "GET", "/deployments/{deploymentIdentifier}", path_shape: "GetDeploymentInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_GETDEPLOYMENT}

    # Updates the specified deployment. To prevent conflicting concurrent
    # updates, provide the current `updateToken`. Use `isPublished` to
    # publish the update or keep the deployment as a draft.
    rest_operation update_deployment, "UpdateDeployment", ::AWS::NetworkSecurityManager::UpdateDeploymentRequest, ::AWS::NetworkSecurityManager::UpdateDeploymentResponse, "PATCH", "/deployments/{deploymentIdentifier}", path_shape: "UpdateDeploymentInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATEDEPLOYMENT},
      idempotency_token: true

    # Deletes the specified deployment.
    rest_operation delete_deployment, "DeleteDeployment", ::AWS::NetworkSecurityManager::DeleteDeploymentRequest, nil, "DELETE", "/deployments/{deploymentIdentifier}", return_type: Nil, path_shape: "DeleteDeploymentInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEDEPLOYMENT}

    # Lists the deployments in the account. You can filter the results by
    # status and page through them using `maxResults` and `nextToken`.
    rest_operation list_deployments, "ListDeployments", ::AWS::NetworkSecurityManager::ListDeploymentsRequest, ::AWS::NetworkSecurityManager::ListDeploymentsResponse, "GET", "/deployments",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEPLOYMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTDEPLOYMENTS}

    # Creates a snapshot of the current published version of the specified
    # deployment.
    rest_operation create_deployment_snapshot, "CreateDeploymentSnapshot", ::AWS::NetworkSecurityManager::CreateDeploymentSnapshotRequest, ::AWS::NetworkSecurityManager::CreateDeploymentSnapshotResponse, "POST", "/deployments/{deploymentIdentifier}/snapshots", path_shape: "CreateDeploymentSnapshotInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDEPLOYMENTSNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_CREATEDEPLOYMENTSNAPSHOT},
      idempotency_token: true

    # Lists the snapshots of the specified deployment.
    rest_operation list_deployment_snapshots, "ListDeploymentSnapshots", ::AWS::NetworkSecurityManager::ListDeploymentSnapshotsRequest, ::AWS::NetworkSecurityManager::ListDeploymentSnapshotsResponse, "GET", "/deployments/{deploymentIdentifier}/snapshots", path_shape: "ListDeploymentSnapshotsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEPLOYMENTSNAPSHOTS, throttling_error_codes: THROTTLING_ERRORS_LISTDEPLOYMENTSNAPSHOTS}

    # Lists the synchronization statuses of the resources covered by the
    # specified deployment. You can filter the results by synchronization
    # status and page through them.
    rest_operation list_resource_synchronization_statuses, "ListResourceSynchronizationStatuses", ::AWS::NetworkSecurityManager::ListResourceSynchronizationStatusesRequest, ::AWS::NetworkSecurityManager::ListResourceSynchronizationStatusesResponse, "GET", "/resource-sync-statuses",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCESYNCHRONIZATIONSTATUSES, throttling_error_codes: THROTTLING_ERRORS_LISTRESOURCESYNCHRONIZATIONSTATUSES}

    # Creates a policy. A policy combines templates and rules with
    # enforcement settings for a firewall type, such as AWS WAF or AWS
    # Shield Advanced. Use `isPublished` to create the policy in published
    # (`ACTIVE`) or draft (`DRAFT`) state.
    rest_operation create_policy, "CreatePolicy", ::AWS::NetworkSecurityManager::CreatePolicyRequest, ::AWS::NetworkSecurityManager::CreatePolicyResponse, "POST", "/policies",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ServiceUnavailableException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPOLICY, throttling_error_codes: THROTTLING_ERRORS_CREATEPOLICY},
      idempotency_token: true

    # Retrieves the details of the specified policy.
    rest_operation get_policy, "GetPolicy", ::AWS::NetworkSecurityManager::GetPolicyRequest, ::AWS::NetworkSecurityManager::GetPolicyResponse, "GET", "/policies/{policyIdentifier}", path_shape: "GetPolicyInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETPOLICY}

    # Updates the specified policy. To prevent conflicting concurrent
    # updates, provide the current `updateToken`. Use `isPublished` to
    # publish the update or keep the policy as a draft.
    rest_operation update_policy, "UpdatePolicy", ::AWS::NetworkSecurityManager::UpdatePolicyRequest, ::AWS::NetworkSecurityManager::UpdatePolicyResponse, "PATCH", "/policies/{policyIdentifier}", path_shape: "UpdatePolicyInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPOLICY, throttling_error_codes: THROTTLING_ERRORS_UPDATEPOLICY},
      idempotency_token: true

    # Deletes the specified policy.
    rest_operation delete_policy, "DeletePolicy", ::AWS::NetworkSecurityManager::DeletePolicyRequest, nil, "DELETE", "/policies/{policyIdentifier}", return_type: Nil, path_shape: "DeletePolicyInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETEPOLICY}

    # Lists the policies in the account. You can filter the results by
    # status and page through them using `maxResults` and `nextToken`.
    rest_operation list_policies, "ListPolicies", ::AWS::NetworkSecurityManager::ListPoliciesRequest, ::AWS::NetworkSecurityManager::ListPoliciesResponse, "GET", "/policies",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICIES, throttling_error_codes: THROTTLING_ERRORS_LISTPOLICIES}

    # Creates a snapshot of the current published version of the specified
    # policy.
    rest_operation create_policy_snapshot, "CreatePolicySnapshot", ::AWS::NetworkSecurityManager::CreatePolicySnapshotRequest, ::AWS::NetworkSecurityManager::CreatePolicySnapshotResponse, "POST", "/policies/{policyIdentifier}/snapshots", path_shape: "CreatePolicySnapshotInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPOLICYSNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_CREATEPOLICYSNAPSHOT},
      idempotency_token: true

    # Lists the snapshots of the specified policy.
    rest_operation list_policy_snapshots, "ListPolicySnapshots", ::AWS::NetworkSecurityManager::ListPolicySnapshotsRequest, ::AWS::NetworkSecurityManager::ListPolicySnapshotsResponse, "GET", "/policies/{policyIdentifier}/snapshots", path_shape: "ListPolicySnapshotsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICYSNAPSHOTS, throttling_error_codes: THROTTLING_ERRORS_LISTPOLICYSNAPSHOTS}

    # Creates a rule. A rule defines a network security configuration to
    # enforce, such as an AWS WAF rule group or configuration data. Use
    # `isPublished` to create the rule in published (`ACTIVE`) or draft
    # (`DRAFT`) state.
    rest_operation create_rule, "CreateRule", ::AWS::NetworkSecurityManager::CreateRuleRequest, ::AWS::NetworkSecurityManager::CreateRuleResponse, "POST", "/rules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ServiceUnavailableException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERULE, throttling_error_codes: THROTTLING_ERRORS_CREATERULE},
      idempotency_token: true

    # Retrieves the details of the specified rule.
    rest_operation get_rule, "GetRule", ::AWS::NetworkSecurityManager::GetRuleRequest, ::AWS::NetworkSecurityManager::GetRuleResponse, "GET", "/rules/{ruleIdentifier}", path_shape: "GetRuleInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRULE, throttling_error_codes: THROTTLING_ERRORS_GETRULE}

    # Updates the specified rule. To prevent conflicting concurrent updates,
    # provide the current `updateToken`. Use `isPublished` to publish the
    # update or keep the rule as a draft.
    rest_operation update_rule, "UpdateRule", ::AWS::NetworkSecurityManager::UpdateRuleRequest, ::AWS::NetworkSecurityManager::UpdateRuleResponse, "PATCH", "/rules/{ruleIdentifier}", path_shape: "UpdateRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERULE, throttling_error_codes: THROTTLING_ERRORS_UPDATERULE},
      idempotency_token: true

    # Deletes the specified rule.
    rest_operation delete_rule, "DeleteRule", ::AWS::NetworkSecurityManager::DeleteRuleRequest, nil, "DELETE", "/rules/{ruleIdentifier}", return_type: Nil, path_shape: "DeleteRuleInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERULE, throttling_error_codes: THROTTLING_ERRORS_DELETERULE}

    # Lists the rules in the account. You can filter the results by status
    # and page through them using `maxResults` and `nextToken`.
    rest_operation list_rules, "ListRules", ::AWS::NetworkSecurityManager::ListRulesRequest, ::AWS::NetworkSecurityManager::ListRulesResponse, "GET", "/rules",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRULES, throttling_error_codes: THROTTLING_ERRORS_LISTRULES}

    # Creates a snapshot of the current published version of the specified
    # rule. A snapshot is an immutable, versioned copy that other resources
    # can reference.
    rest_operation create_rule_snapshot, "CreateRuleSnapshot", ::AWS::NetworkSecurityManager::CreateRuleSnapshotRequest, ::AWS::NetworkSecurityManager::CreateRuleSnapshotResponse, "POST", "/rules/{ruleIdentifier}/snapshots", path_shape: "CreateRuleSnapshotInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERULESNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_CREATERULESNAPSHOT},
      idempotency_token: true

    # Lists the snapshots of the specified rule.
    rest_operation list_rule_snapshots, "ListRuleSnapshots", ::AWS::NetworkSecurityManager::ListRuleSnapshotsRequest, ::AWS::NetworkSecurityManager::ListRuleSnapshotsResponse, "GET", "/rules/{ruleIdentifier}/snapshots", path_shape: "ListRuleSnapshotsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRULESNAPSHOTS, throttling_error_codes: THROTTLING_ERRORS_LISTRULESNAPSHOTS}

    # Creates a scope. A scope selects the accounts and resources that a
    # deployment applies to. Use `isPublished` to create the scope in
    # published (`ACTIVE`) or draft (`DRAFT`) state.
    rest_operation create_scope, "CreateScope", ::AWS::NetworkSecurityManager::CreateScopeRequest, ::AWS::NetworkSecurityManager::CreateScopeResponse, "POST", "/scopes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ServiceUnavailableException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESCOPE, throttling_error_codes: THROTTLING_ERRORS_CREATESCOPE},
      idempotency_token: true

    # Retrieves the details of the specified scope.
    rest_operation get_scope, "GetScope", ::AWS::NetworkSecurityManager::GetScopeRequest, ::AWS::NetworkSecurityManager::GetScopeResponse, "GET", "/scopes/{scopeIdentifier}", path_shape: "GetScopeInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSCOPE, throttling_error_codes: THROTTLING_ERRORS_GETSCOPE}

    # Updates the specified scope. To prevent conflicting concurrent
    # updates, provide the current `updateToken`. Use `isPublished` to
    # publish the update or keep the scope as a draft.
    rest_operation update_scope, "UpdateScope", ::AWS::NetworkSecurityManager::UpdateScopeRequest, ::AWS::NetworkSecurityManager::UpdateScopeResponse, "PATCH", "/scopes/{scopeIdentifier}", path_shape: "UpdateScopeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESCOPE, throttling_error_codes: THROTTLING_ERRORS_UPDATESCOPE},
      idempotency_token: true

    # Deletes the specified scope.
    rest_operation delete_scope, "DeleteScope", ::AWS::NetworkSecurityManager::DeleteScopeRequest, nil, "DELETE", "/scopes/{scopeIdentifier}", return_type: Nil, path_shape: "DeleteScopeInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESCOPE, throttling_error_codes: THROTTLING_ERRORS_DELETESCOPE}

    # Lists the scopes in the account. You can filter the results by status
    # and page through them using `maxResults` and `nextToken`.
    rest_operation list_scopes, "ListScopes", ::AWS::NetworkSecurityManager::ListScopesRequest, ::AWS::NetworkSecurityManager::ListScopesResponse, "GET", "/scopes",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSCOPES, throttling_error_codes: THROTTLING_ERRORS_LISTSCOPES}

    # Creates a snapshot of the current published version of the specified
    # scope.
    rest_operation create_scope_snapshot, "CreateScopeSnapshot", ::AWS::NetworkSecurityManager::CreateScopeSnapshotRequest, ::AWS::NetworkSecurityManager::CreateScopeSnapshotResponse, "POST", "/scopes/{scopeIdentifier}/snapshots", path_shape: "CreateScopeSnapshotInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESCOPESNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_CREATESCOPESNAPSHOT},
      idempotency_token: true

    # Lists the snapshots of the specified scope.
    rest_operation list_scope_snapshots, "ListScopeSnapshots", ::AWS::NetworkSecurityManager::ListScopeSnapshotsRequest, ::AWS::NetworkSecurityManager::ListScopeSnapshotsResponse, "GET", "/scopes/{scopeIdentifier}/snapshots", path_shape: "ListScopeSnapshotsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSCOPESNAPSHOTS, throttling_error_codes: THROTTLING_ERRORS_LISTSCOPESNAPSHOTS}

    # Creates a template. A template groups one or more rules to simplify
    # reuse across policies. You can also associate rules with a policy
    # directly, without a template. Use `isPublished` to create the template
    # in published (`ACTIVE`) or draft (`DRAFT`) state.
    rest_operation create_template, "CreateTemplate", ::AWS::NetworkSecurityManager::CreateTemplateRequest, ::AWS::NetworkSecurityManager::CreateTemplateResponse, "POST", "/templates",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ServiceUnavailableException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_CREATETEMPLATE},
      idempotency_token: true

    # Retrieves the details of the specified template.
    rest_operation get_template, "GetTemplate", ::AWS::NetworkSecurityManager::GetTemplateRequest, ::AWS::NetworkSecurityManager::GetTemplateResponse, "GET", "/templates/{templateIdentifier}", path_shape: "GetTemplateInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_GETTEMPLATE}

    # Updates the specified template. To prevent conflicting concurrent
    # updates, provide the current `updateToken`. Use `isPublished` to
    # publish the update or keep the template as a draft.
    rest_operation update_template, "UpdateTemplate", ::AWS::NetworkSecurityManager::UpdateTemplateRequest, ::AWS::NetworkSecurityManager::UpdateTemplateResponse, "PATCH", "/templates/{templateIdentifier}", path_shape: "UpdateTemplateInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_UPDATETEMPLATE},
      idempotency_token: true

    # Deletes the specified template.
    rest_operation delete_template, "DeleteTemplate", ::AWS::NetworkSecurityManager::DeleteTemplateRequest, nil, "DELETE", "/templates/{templateIdentifier}", return_type: Nil, path_shape: "DeleteTemplateInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_DELETETEMPLATE}

    # Lists the templates in the account. You can filter the results by
    # status and page through them using `maxResults` and `nextToken`.
    rest_operation list_templates, "ListTemplates", ::AWS::NetworkSecurityManager::ListTemplatesRequest, ::AWS::NetworkSecurityManager::ListTemplatesResponse, "GET", "/templates",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTEMPLATES, throttling_error_codes: THROTTLING_ERRORS_LISTTEMPLATES}

    # Creates a snapshot of the current published version of the specified
    # template.
    rest_operation create_template_snapshot, "CreateTemplateSnapshot", ::AWS::NetworkSecurityManager::CreateTemplateSnapshotRequest, ::AWS::NetworkSecurityManager::CreateTemplateSnapshotResponse, "POST", "/templates/{templateIdentifier}/snapshots", path_shape: "CreateTemplateSnapshotInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TagPolicyViolationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETEMPLATESNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_CREATETEMPLATESNAPSHOT},
      idempotency_token: true

    # Lists the snapshots of the specified template.
    rest_operation list_template_snapshots, "ListTemplateSnapshots", ::AWS::NetworkSecurityManager::ListTemplateSnapshotsRequest, ::AWS::NetworkSecurityManager::ListTemplateSnapshotsResponse, "GET", "/templates/{templateIdentifier}/snapshots", path_shape: "ListTemplateSnapshotsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTEMPLATESNAPSHOTS, throttling_error_codes: THROTTLING_ERRORS_LISTTEMPLATESNAPSHOTS}

    def list_admin_accounts_pages(input : ListAdminAccountsRequest) : ::Iterator(ListAdminAccountsResponse)
      Paginators::ListAdminAccounts.new(self, input)
    end

    define_kwargs_overload(:list_admin_accounts_pages, ListAdminAccountsRequest, ::Iterator(ListAdminAccountsResponse))

    def list_admin_accounts_each_item(input : ListAdminAccountsRequest) : ::Iterator(AdminAccountSummary)
      list_admin_accounts_pages(input).flat_map do |page|
        page.admin_accounts || ::Array(AdminAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_admin_accounts_each_item, ListAdminAccountsRequest, ::Iterator(AdminAccountSummary))

    def list_aggregate_resource_synchronization_statuses_pages(input : ListAggregateResourceSynchronizationStatusesRequest) : ::Iterator(ListAggregateResourceSynchronizationStatusesResponse)
      Paginators::ListAggregateResourceSynchronizationStatuses.new(self, input)
    end

    define_kwargs_overload(:list_aggregate_resource_synchronization_statuses_pages, ListAggregateResourceSynchronizationStatusesRequest, ::Iterator(ListAggregateResourceSynchronizationStatusesResponse))

    def list_aggregate_resource_synchronization_statuses_each_item(input : ListAggregateResourceSynchronizationStatusesRequest) : ::Iterator(ResourceSynchronizationStatusSummary)
      list_aggregate_resource_synchronization_statuses_pages(input).flat_map do |page|
        page.resource_synchronization_statuses || ::Array(ResourceSynchronizationStatusSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aggregate_resource_synchronization_statuses_each_item, ListAggregateResourceSynchronizationStatusesRequest, ::Iterator(ResourceSynchronizationStatusSummary))

    def list_entity_coverages_pages(input : ListEntityCoveragesRequest) : ::Iterator(ListEntityCoveragesResponse)
      Paginators::ListEntityCoverages.new(self, input)
    end

    define_kwargs_overload(:list_entity_coverages_pages, ListEntityCoveragesRequest, ::Iterator(ListEntityCoveragesResponse))

    def list_entity_coverages_each_item(input : ListEntityCoveragesRequest) : ::Iterator(ResourceCoverageSummary)
      list_entity_coverages_pages(input).flat_map do |page|
        page.resource_coverages || ::Array(ResourceCoverageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entity_coverages_each_item, ListEntityCoveragesRequest, ::Iterator(ResourceCoverageSummary))

    def list_protected_resource_coverages_pages(input : ListProtectedResourceCoveragesRequest) : ::Iterator(ListProtectedResourceCoveragesResponse)
      Paginators::ListProtectedResourceCoverages.new(self, input)
    end

    define_kwargs_overload(:list_protected_resource_coverages_pages, ListProtectedResourceCoveragesRequest, ::Iterator(ListProtectedResourceCoveragesResponse))

    def list_protected_resource_coverages_each_item(input : ListProtectedResourceCoveragesRequest) : ::Iterator(ResourceCoverageSummary)
      list_protected_resource_coverages_pages(input).flat_map do |page|
        page.resource_coverages || ::Array(ResourceCoverageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protected_resource_coverages_each_item, ListProtectedResourceCoveragesRequest, ::Iterator(ResourceCoverageSummary))

    def list_resource_associations_pages(input : ListResourceAssociationsRequest) : ::Iterator(ListResourceAssociationsResponse)
      Paginators::ListResourceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_resource_associations_pages, ListResourceAssociationsRequest, ::Iterator(ListResourceAssociationsResponse))

    def list_resource_associations_each_item(input : ListResourceAssociationsRequest) : ::Iterator(ResourceAssociation)
      list_resource_associations_pages(input).flat_map do |page|
        page.resource_associations || ::Array(ResourceAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_associations_each_item, ListResourceAssociationsRequest, ::Iterator(ResourceAssociation))

    def list_deployments_pages(input : ListDeploymentsRequest) : ::Iterator(ListDeploymentsResponse)
      Paginators::ListDeployments.new(self, input)
    end

    define_kwargs_overload(:list_deployments_pages, ListDeploymentsRequest, ::Iterator(ListDeploymentsResponse))

    def list_deployments_each_item(input : ListDeploymentsRequest) : ::Iterator(DeploymentSummary)
      list_deployments_pages(input).flat_map do |page|
        page.deployments || ::Array(DeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_each_item, ListDeploymentsRequest, ::Iterator(DeploymentSummary))

    def list_deployment_snapshots_pages(input : ListDeploymentSnapshotsRequest) : ::Iterator(ListDeploymentSnapshotsResponse)
      Paginators::ListDeploymentSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_deployment_snapshots_pages, ListDeploymentSnapshotsRequest, ::Iterator(ListDeploymentSnapshotsResponse))

    def list_deployment_snapshots_each_item(input : ListDeploymentSnapshotsRequest) : ::Iterator(DeploymentSummary)
      list_deployment_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(DeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployment_snapshots_each_item, ListDeploymentSnapshotsRequest, ::Iterator(DeploymentSummary))

    def list_resource_synchronization_statuses_pages(input : ListResourceSynchronizationStatusesRequest) : ::Iterator(ListResourceSynchronizationStatusesResponse)
      Paginators::ListResourceSynchronizationStatuses.new(self, input)
    end

    define_kwargs_overload(:list_resource_synchronization_statuses_pages, ListResourceSynchronizationStatusesRequest, ::Iterator(ListResourceSynchronizationStatusesResponse))

    def list_resource_synchronization_statuses_each_item(input : ListResourceSynchronizationStatusesRequest) : ::Iterator(ResourceSynchronizationStatusSummary)
      list_resource_synchronization_statuses_pages(input).flat_map do |page|
        page.resource_synchronization_statuses || ::Array(ResourceSynchronizationStatusSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_synchronization_statuses_each_item, ListResourceSynchronizationStatusesRequest, ::Iterator(ResourceSynchronizationStatusSummary))

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(PolicySummary)
      list_policies_pages(input).flat_map do |page|
        page.policies || ::Array(PolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(PolicySummary))

    def list_policy_snapshots_pages(input : ListPolicySnapshotsRequest) : ::Iterator(ListPolicySnapshotsResponse)
      Paginators::ListPolicySnapshots.new(self, input)
    end

    define_kwargs_overload(:list_policy_snapshots_pages, ListPolicySnapshotsRequest, ::Iterator(ListPolicySnapshotsResponse))

    def list_policy_snapshots_each_item(input : ListPolicySnapshotsRequest) : ::Iterator(PolicySummary)
      list_policy_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(PolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_snapshots_each_item, ListPolicySnapshotsRequest, ::Iterator(PolicySummary))

    def list_rules_pages(input : ListRulesRequest) : ::Iterator(ListRulesResponse)
      Paginators::ListRules.new(self, input)
    end

    define_kwargs_overload(:list_rules_pages, ListRulesRequest, ::Iterator(ListRulesResponse))

    def list_rules_each_item(input : ListRulesRequest) : ::Iterator(RuleSummary)
      list_rules_pages(input).flat_map do |page|
        page.rules || ::Array(RuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rules_each_item, ListRulesRequest, ::Iterator(RuleSummary))

    def list_rule_snapshots_pages(input : ListRuleSnapshotsRequest) : ::Iterator(ListRuleSnapshotsResponse)
      Paginators::ListRuleSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_rule_snapshots_pages, ListRuleSnapshotsRequest, ::Iterator(ListRuleSnapshotsResponse))

    def list_rule_snapshots_each_item(input : ListRuleSnapshotsRequest) : ::Iterator(RuleSummary)
      list_rule_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(RuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rule_snapshots_each_item, ListRuleSnapshotsRequest, ::Iterator(RuleSummary))

    def list_scopes_pages(input : ListScopesRequest) : ::Iterator(ListScopesResponse)
      Paginators::ListScopes.new(self, input)
    end

    define_kwargs_overload(:list_scopes_pages, ListScopesRequest, ::Iterator(ListScopesResponse))

    def list_scopes_each_item(input : ListScopesRequest) : ::Iterator(ScopeSummary)
      list_scopes_pages(input).flat_map do |page|
        page.scopes || ::Array(ScopeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scopes_each_item, ListScopesRequest, ::Iterator(ScopeSummary))

    def list_scope_snapshots_pages(input : ListScopeSnapshotsRequest) : ::Iterator(ListScopeSnapshotsResponse)
      Paginators::ListScopeSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_scope_snapshots_pages, ListScopeSnapshotsRequest, ::Iterator(ListScopeSnapshotsResponse))

    def list_scope_snapshots_each_item(input : ListScopeSnapshotsRequest) : ::Iterator(ScopeSummary)
      list_scope_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(ScopeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scope_snapshots_each_item, ListScopeSnapshotsRequest, ::Iterator(ScopeSummary))

    def list_templates_pages(input : ListTemplatesRequest) : ::Iterator(ListTemplatesResponse)
      Paginators::ListTemplates.new(self, input)
    end

    define_kwargs_overload(:list_templates_pages, ListTemplatesRequest, ::Iterator(ListTemplatesResponse))

    def list_templates_each_item(input : ListTemplatesRequest) : ::Iterator(TemplateSummary)
      list_templates_pages(input).flat_map do |page|
        page.templates || ::Array(TemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_templates_each_item, ListTemplatesRequest, ::Iterator(TemplateSummary))

    def list_template_snapshots_pages(input : ListTemplateSnapshotsRequest) : ::Iterator(ListTemplateSnapshotsResponse)
      Paginators::ListTemplateSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_template_snapshots_pages, ListTemplateSnapshotsRequest, ::Iterator(ListTemplateSnapshotsResponse))

    def list_template_snapshots_each_item(input : ListTemplateSnapshotsRequest) : ::Iterator(TemplateSummary)
      list_template_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(TemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_template_snapshots_each_item, ListTemplateSnapshotsRequest, ::Iterator(TemplateSummary))
    OPERATIONS = {
      {name: :delete_admin_account, input: DeleteAdminAccountRequest, output: Nil, kind: :request},
      {name: :generate_rule_configuration, input: GenerateRuleConfigurationRequest, output: GenerateRuleConfigurationResponse, kind: :request},
      {name: :get_admin_account, input: GetAdminAccountRequest, output: GetAdminAccountResponse, kind: :request},
      {name: :list_admin_accounts, input: ListAdminAccountsRequest, output: ListAdminAccountsResponse, kind: :request},
      {name: :list_aggregate_resource_synchronization_statuses, input: ListAggregateResourceSynchronizationStatusesRequest, output: ListAggregateResourceSynchronizationStatusesResponse, kind: :request},
      {name: :list_entity_coverages, input: ListEntityCoveragesRequest, output: ListEntityCoveragesResponse, kind: :request},
      {name: :list_protected_resource_coverages, input: ListProtectedResourceCoveragesRequest, output: ListProtectedResourceCoveragesResponse, kind: :request},
      {name: :list_resource_associations, input: ListResourceAssociationsRequest, output: ListResourceAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_admin_account, input: PutAdminAccountRequest, output: PutAdminAccountResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: GetDeploymentResponse, kind: :request},
      {name: :update_deployment, input: UpdateDeploymentRequest, output: UpdateDeploymentResponse, kind: :request},
      {name: :delete_deployment, input: DeleteDeploymentRequest, output: Nil, kind: :request},
      {name: :list_deployments, input: ListDeploymentsRequest, output: ListDeploymentsResponse, kind: :request},
      {name: :create_deployment_snapshot, input: CreateDeploymentSnapshotRequest, output: CreateDeploymentSnapshotResponse, kind: :request},
      {name: :list_deployment_snapshots, input: ListDeploymentSnapshotsRequest, output: ListDeploymentSnapshotsResponse, kind: :request},
      {name: :list_resource_synchronization_statuses, input: ListResourceSynchronizationStatusesRequest, output: ListResourceSynchronizationStatusesResponse, kind: :request},
      {name: :create_policy, input: CreatePolicyRequest, output: CreatePolicyResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :update_policy, input: UpdatePolicyRequest, output: UpdatePolicyResponse, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: Nil, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :create_policy_snapshot, input: CreatePolicySnapshotRequest, output: CreatePolicySnapshotResponse, kind: :request},
      {name: :list_policy_snapshots, input: ListPolicySnapshotsRequest, output: ListPolicySnapshotsResponse, kind: :request},
      {name: :create_rule, input: CreateRuleRequest, output: CreateRuleResponse, kind: :request},
      {name: :get_rule, input: GetRuleRequest, output: GetRuleResponse, kind: :request},
      {name: :update_rule, input: UpdateRuleRequest, output: UpdateRuleResponse, kind: :request},
      {name: :delete_rule, input: DeleteRuleRequest, output: Nil, kind: :request},
      {name: :list_rules, input: ListRulesRequest, output: ListRulesResponse, kind: :request},
      {name: :create_rule_snapshot, input: CreateRuleSnapshotRequest, output: CreateRuleSnapshotResponse, kind: :request},
      {name: :list_rule_snapshots, input: ListRuleSnapshotsRequest, output: ListRuleSnapshotsResponse, kind: :request},
      {name: :create_scope, input: CreateScopeRequest, output: CreateScopeResponse, kind: :request},
      {name: :get_scope, input: GetScopeRequest, output: GetScopeResponse, kind: :request},
      {name: :update_scope, input: UpdateScopeRequest, output: UpdateScopeResponse, kind: :request},
      {name: :delete_scope, input: DeleteScopeRequest, output: Nil, kind: :request},
      {name: :list_scopes, input: ListScopesRequest, output: ListScopesResponse, kind: :request},
      {name: :create_scope_snapshot, input: CreateScopeSnapshotRequest, output: CreateScopeSnapshotResponse, kind: :request},
      {name: :list_scope_snapshots, input: ListScopeSnapshotsRequest, output: ListScopeSnapshotsResponse, kind: :request},
      {name: :create_template, input: CreateTemplateRequest, output: CreateTemplateResponse, kind: :request},
      {name: :get_template, input: GetTemplateRequest, output: GetTemplateResponse, kind: :request},
      {name: :update_template, input: UpdateTemplateRequest, output: UpdateTemplateResponse, kind: :request},
      {name: :delete_template, input: DeleteTemplateRequest, output: Nil, kind: :request},
      {name: :list_templates, input: ListTemplatesRequest, output: ListTemplatesResponse, kind: :request},
      {name: :create_template_snapshot, input: CreateTemplateSnapshotRequest, output: CreateTemplateSnapshotResponse, kind: :request},
      {name: :list_template_snapshots, input: ListTemplateSnapshotsRequest, output: ListTemplateSnapshotsResponse, kind: :request},
    }
  end
end
