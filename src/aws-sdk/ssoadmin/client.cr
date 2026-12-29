require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SSOAdmin
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("SWBExternalService", "sso", "1.1", config, sdk_id: "SSO Admin")
    end

    # Adds a Region to an IAM Identity Center instance. This operation
    # initiates an asynchronous workflow to replicate the IAM Identity
    # Center instance to the target Region. The Region status is set to
    # ADDING at first and changes to ACTIVE when the workflow completes.
    #
    # To use this operation, your IAM Identity Center instance and the
    # target Region must meet the requirements described in the [IAM
    # Identity Center User
    # Guide](https://docs.aws.amazon.com/singlesignon/latest/userguide/multi-region-iam-identity-center.html#multi-region-prerequisites).
    #
    # The following actions are related to `AddRegion`:
    #
    # - [RemoveRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_RemoveRegion.html)
    # - [DescribeRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_DescribeRegion.html)
    # - [ListRegions](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_ListRegions.html)
    json_operation add_region, "AddRegion", ::AWS::SSOAdmin::AddRegionRequest, ::AWS::SSOAdmin::AddRegionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Attaches the specified customer managed policy to the specified
    # PermissionSet.
    json_operation attach_customer_managed_policy_reference_to_permission_set, "AttachCustomerManagedPolicyReferenceToPermissionSet", ::AWS::SSOAdmin::AttachCustomerManagedPolicyReferenceToPermissionSetRequest, ::AWS::SSOAdmin::AttachCustomerManagedPolicyReferenceToPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Attaches an Amazon Web Services managed policy ARN to a permission
    # set.
    #
    # **Note:**
    #
    # If the permission set is already referenced by one or more account
    # assignments, you will need to call `ProvisionPermissionSet` after this
    # operation. Calling `ProvisionPermissionSet` applies the corresponding
    # IAM policy updates to all assigned accounts.
    json_operation attach_managed_policy_to_permission_set, "AttachManagedPolicyToPermissionSet", ::AWS::SSOAdmin::AttachManagedPolicyToPermissionSetRequest, ::AWS::SSOAdmin::AttachManagedPolicyToPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Assigns access to a principal for a specified Amazon Web Services
    # account using a specified permission set.
    #
    # **Note:**
    #
    # The term *principal* here refers to a user or group that is defined in
    # IAM Identity Center.
    #
    # **Note:**
    #
    # As part of a successful `CreateAccountAssignment` call, the specified
    # permission set will automatically be provisioned to the account in the
    # form of an IAM policy. That policy is attached to the IAM role created
    # in IAM Identity Center. If the permission set is subsequently updated,
    # the corresponding IAM policies attached to roles in your accounts will
    # not be updated automatically. In this case, you must call
    # `ProvisionPermissionSet` to make these updates.
    #
    # **Note:**
    #
    # After a successful response, call
    # `DescribeAccountAssignmentCreationStatus` to describe the status of an
    # assignment creation request.
    json_operation create_account_assignment, "CreateAccountAssignment", ::AWS::SSOAdmin::CreateAccountAssignmentRequest, ::AWS::SSOAdmin::CreateAccountAssignmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an OAuth 2.0 customer managed application in IAM Identity
    # Center for the given application provider.
    #
    # **Note:**
    #
    # This API does not support creating SAML 2.0 customer managed
    # applications or Amazon Web Services managed applications. To learn how
    # to create an Amazon Web Services managed application, see the
    # application user guide. You can create a SAML 2.0 customer managed
    # application in the Amazon Web Services Management Console only. See
    # [Setting up customer managed SAML 2.0
    # applications](https://docs.aws.amazon.com/singlesignon/latest/userguide/customermanagedapps-saml2-setup.html).
    # For more information on these application types, see [Amazon Web
    # Services managed
    # applications](https://docs.aws.amazon.com/singlesignon/latest/userguide/awsapps.html).
    json_operation create_application, "CreateApplication", ::AWS::SSOAdmin::CreateApplicationRequest, ::AWS::SSOAdmin::CreateApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Grant application access to a user or group.
    json_operation create_application_assignment, "CreateApplicationAssignment", ::AWS::SSOAdmin::CreateApplicationAssignmentRequest, ::AWS::SSOAdmin::CreateApplicationAssignmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an instance of IAM Identity Center for a standalone Amazon Web
    # Services account that is not managed by Organizations or a member
    # Amazon Web Services account in an organization. You can create only
    # one instance per account and across all Amazon Web Services Regions.
    #
    # The CreateInstance request is rejected if the following apply:
    #
    # - The instance is created within the organization management account.
    # - An instance already exists in the same account.
    json_operation create_instance, "CreateInstance", ::AWS::SSOAdmin::CreateInstanceRequest, ::AWS::SSOAdmin::CreateInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Enables the attributes-based access control (ABAC) feature for the
    # specified IAM Identity Center instance. You can also specify new
    # attributes to add to your ABAC configuration during the enabling
    # process. For more information about ABAC, see [Attribute-Based Access
    # Control](/singlesignon/latest/userguide/abac.html) in the *IAM
    # Identity Center User Guide*.
    #
    # **Note:**
    #
    # After a successful response, call
    # `DescribeInstanceAccessControlAttributeConfiguration` to validate that
    # `InstanceAccessControlAttributeConfiguration` was created.
    json_operation create_instance_access_control_attribute_configuration, "CreateInstanceAccessControlAttributeConfiguration", ::AWS::SSOAdmin::CreateInstanceAccessControlAttributeConfigurationRequest, ::AWS::SSOAdmin::CreateInstanceAccessControlAttributeConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a permission set within a specified IAM Identity Center
    # instance.
    #
    # **Note:**
    #
    # To grant users and groups access to Amazon Web Services account
    # resources, use `CreateAccountAssignment`.
    json_operation create_permission_set, "CreatePermissionSet", ::AWS::SSOAdmin::CreatePermissionSetRequest, ::AWS::SSOAdmin::CreatePermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a connection to a trusted token issuer in an instance of IAM
    # Identity Center. A trusted token issuer enables trusted identity
    # propagation to be used with applications that authenticate outside of
    # Amazon Web Services.
    #
    # This trusted token issuer describes an external identity provider
    # (IdP) that can generate claims or assertions in the form of access
    # tokens for a user. Applications enabled for IAM Identity Center can
    # use these tokens for authentication.
    json_operation create_trusted_token_issuer, "CreateTrustedTokenIssuer", ::AWS::SSOAdmin::CreateTrustedTokenIssuerRequest, ::AWS::SSOAdmin::CreateTrustedTokenIssuerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a principal's access from a specified Amazon Web Services
    # account using a specified permission set.
    #
    # **Note:**
    #
    # After a successful response, call
    # `DescribeAccountAssignmentDeletionStatus` to describe the status of an
    # assignment deletion request.
    json_operation delete_account_assignment, "DeleteAccountAssignment", ::AWS::SSOAdmin::DeleteAccountAssignmentRequest, ::AWS::SSOAdmin::DeleteAccountAssignmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the association with the application. The connected service
    # resource still exists.
    json_operation delete_application, "DeleteApplication", ::AWS::SSOAdmin::DeleteApplicationRequest, ::AWS::SSOAdmin::DeleteApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Revoke application access to an application by deleting application
    # assignments for a user or group.
    json_operation delete_application_assignment, "DeleteApplicationAssignment", ::AWS::SSOAdmin::DeleteApplicationAssignmentRequest, ::AWS::SSOAdmin::DeleteApplicationAssignmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the inline policy from a specified permission set.
    json_operation delete_inline_policy_from_permission_set, "DeleteInlinePolicyFromPermissionSet", ::AWS::SSOAdmin::DeleteInlinePolicyFromPermissionSetRequest, ::AWS::SSOAdmin::DeleteInlinePolicyFromPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the instance of IAM Identity Center. Only the account that
    # owns the instance can call this API. Neither the delegated
    # administrator nor member account can delete the organization instance,
    # but those roles can delete their own instance.
    json_operation delete_instance, "DeleteInstance", ::AWS::SSOAdmin::DeleteInstanceRequest, ::AWS::SSOAdmin::DeleteInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Disables the attributes-based access control (ABAC) feature for the
    # specified IAM Identity Center instance and deletes all of the
    # attribute mappings that have been configured. Once deleted, any
    # attributes that are received from an identity source and any custom
    # attributes you have previously configured will not be passed. For more
    # information about ABAC, see [Attribute-Based Access
    # Control](/singlesignon/latest/userguide/abac.html) in the *IAM
    # Identity Center User Guide*.
    json_operation delete_instance_access_control_attribute_configuration, "DeleteInstanceAccessControlAttributeConfiguration", ::AWS::SSOAdmin::DeleteInstanceAccessControlAttributeConfigurationRequest, ::AWS::SSOAdmin::DeleteInstanceAccessControlAttributeConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the permissions boundary from a specified PermissionSet.
    json_operation delete_permissions_boundary_from_permission_set, "DeletePermissionsBoundaryFromPermissionSet", ::AWS::SSOAdmin::DeletePermissionsBoundaryFromPermissionSetRequest, ::AWS::SSOAdmin::DeletePermissionsBoundaryFromPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified permission set.
    json_operation delete_permission_set, "DeletePermissionSet", ::AWS::SSOAdmin::DeletePermissionSetRequest, ::AWS::SSOAdmin::DeletePermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a trusted token issuer configuration from an instance of IAM
    # Identity Center.
    #
    # **Note:**
    #
    # Deleting this trusted token issuer configuration will cause users to
    # lose access to any applications that are configured to use the trusted
    # token issuer.
    json_operation delete_trusted_token_issuer, "DeleteTrustedTokenIssuer", ::AWS::SSOAdmin::DeleteTrustedTokenIssuerRequest, ::AWS::SSOAdmin::DeleteTrustedTokenIssuerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the status of the assignment creation request.
    json_operation describe_account_assignment_creation_status, "DescribeAccountAssignmentCreationStatus", ::AWS::SSOAdmin::DescribeAccountAssignmentCreationStatusRequest, ::AWS::SSOAdmin::DescribeAccountAssignmentCreationStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the status of the assignment deletion request.
    json_operation describe_account_assignment_deletion_status, "DescribeAccountAssignmentDeletionStatus", ::AWS::SSOAdmin::DescribeAccountAssignmentDeletionStatusRequest, ::AWS::SSOAdmin::DescribeAccountAssignmentDeletionStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the details of an application associated with an instance of
    # IAM Identity Center.
    json_operation describe_application, "DescribeApplication", ::AWS::SSOAdmin::DescribeApplicationRequest, ::AWS::SSOAdmin::DescribeApplicationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a direct assignment of a user or group to an application. If
    # the user doesn’t have a direct assignment to the application, the
    # user may still have access to the application through a group.
    # Therefore, don’t use this API to test access to an application for a
    # user. Instead use ListApplicationAssignmentsForPrincipal.
    json_operation describe_application_assignment, "DescribeApplicationAssignment", ::AWS::SSOAdmin::DescribeApplicationAssignmentRequest, ::AWS::SSOAdmin::DescribeApplicationAssignmentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about a provider that can be used to connect an
    # Amazon Web Services managed application or customer managed
    # application to IAM Identity Center.
    json_operation describe_application_provider, "DescribeApplicationProvider", ::AWS::SSOAdmin::DescribeApplicationProviderRequest, ::AWS::SSOAdmin::DescribeApplicationProviderResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the details of an instance of IAM Identity Center. The status
    # can be one of the following:
    #
    # - `CREATE_IN_PROGRESS` - The instance is in the process of being
    #   created. When the instance is ready for use, DescribeInstance
    #   returns the status of `ACTIVE`. While the instance is in the
    #   `CREATE_IN_PROGRESS` state, you can call only DescribeInstance and
    #   DeleteInstance operations.
    # - `DELETE_IN_PROGRESS` - The instance is being deleted. Returns
    #   `AccessDeniedException` after the delete operation completes.
    # - `ACTIVE` - The instance is active.
    json_operation describe_instance, "DescribeInstance", ::AWS::SSOAdmin::DescribeInstanceRequest, ::AWS::SSOAdmin::DescribeInstanceResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the list of IAM Identity Center identity store attributes that
    # have been configured to work with attributes-based access control
    # (ABAC) for the specified IAM Identity Center instance. This will not
    # return attributes configured and sent by an external identity
    # provider. For more information about ABAC, see [Attribute-Based Access
    # Control](/singlesignon/latest/userguide/abac.html) in the *IAM
    # Identity Center User Guide*.
    json_operation describe_instance_access_control_attribute_configuration, "DescribeInstanceAccessControlAttributeConfiguration", ::AWS::SSOAdmin::DescribeInstanceAccessControlAttributeConfigurationRequest, ::AWS::SSOAdmin::DescribeInstanceAccessControlAttributeConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the details of the permission set.
    json_operation describe_permission_set, "DescribePermissionSet", ::AWS::SSOAdmin::DescribePermissionSetRequest, ::AWS::SSOAdmin::DescribePermissionSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the status for the given permission set provisioning
    # request.
    json_operation describe_permission_set_provisioning_status, "DescribePermissionSetProvisioningStatus", ::AWS::SSOAdmin::DescribePermissionSetProvisioningStatusRequest, ::AWS::SSOAdmin::DescribePermissionSetProvisioningStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about a specific Region enabled in an IAM Identity
    # Center instance. Details include the Region name, current status
    # (ACTIVE, ADDING, or REMOVING), the date when the Region was added, and
    # whether it is the primary Region. The request must be made from one of
    # the enabled Regions of the IAM Identity Center instance.
    #
    # The following actions are related to `DescribeRegion`:
    #
    # - [AddRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_AddRegion.html)
    # - [RemoveRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_RemoveRegion.html)
    # - [ListRegions](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_ListRegions.html)
    json_operation describe_region, "DescribeRegion", ::AWS::SSOAdmin::DescribeRegionRequest, ::AWS::SSOAdmin::DescribeRegionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about a trusted token issuer configuration stored in
    # an instance of IAM Identity Center. Details include the name of the
    # trusted token issuer, the issuer URL, and the path of the source
    # attribute and the destination attribute for a trusted token issuer
    # configuration.
    json_operation describe_trusted_token_issuer, "DescribeTrustedTokenIssuer", ::AWS::SSOAdmin::DescribeTrustedTokenIssuerRequest, ::AWS::SSOAdmin::DescribeTrustedTokenIssuerResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Detaches the specified customer managed policy from the specified
    # PermissionSet.
    json_operation detach_customer_managed_policy_reference_from_permission_set, "DetachCustomerManagedPolicyReferenceFromPermissionSet", ::AWS::SSOAdmin::DetachCustomerManagedPolicyReferenceFromPermissionSetRequest, ::AWS::SSOAdmin::DetachCustomerManagedPolicyReferenceFromPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Detaches the attached Amazon Web Services managed policy ARN from the
    # specified permission set.
    json_operation detach_managed_policy_from_permission_set, "DetachManagedPolicyFromPermissionSet", ::AWS::SSOAdmin::DetachManagedPolicyFromPermissionSetRequest, ::AWS::SSOAdmin::DetachManagedPolicyFromPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the configuration of PutApplicationAssignmentConfiguration.
    json_operation get_application_assignment_configuration, "GetApplicationAssignmentConfiguration", ::AWS::SSOAdmin::GetApplicationAssignmentConfigurationRequest, ::AWS::SSOAdmin::GetApplicationAssignmentConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the session configuration for an application in IAM Identity
    # Center.
    #
    # The session configuration determines how users can access an
    # application. This includes whether user background sessions are
    # enabled. User background sessions allow users to start a job on a
    # supported Amazon Web Services managed application without having to
    # remain signed in to an active session while the job runs.
    json_operation get_application_session_configuration, "GetApplicationSessionConfiguration", ::AWS::SSOAdmin::GetApplicationSessionConfigurationRequest, ::AWS::SSOAdmin::GetApplicationSessionConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Obtains the inline policy assigned to the permission set.
    json_operation get_inline_policy_for_permission_set, "GetInlinePolicyForPermissionSet", ::AWS::SSOAdmin::GetInlinePolicyForPermissionSetRequest, ::AWS::SSOAdmin::GetInlinePolicyForPermissionSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Obtains the permissions boundary for a specified PermissionSet.
    json_operation get_permissions_boundary_for_permission_set, "GetPermissionsBoundaryForPermissionSet", ::AWS::SSOAdmin::GetPermissionsBoundaryForPermissionSetRequest, ::AWS::SSOAdmin::GetPermissionsBoundaryForPermissionSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the status of the Amazon Web Services account assignment
    # creation requests for a specified IAM Identity Center instance.
    json_operation list_account_assignment_creation_status, "ListAccountAssignmentCreationStatus", ::AWS::SSOAdmin::ListAccountAssignmentCreationStatusRequest, ::AWS::SSOAdmin::ListAccountAssignmentCreationStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the status of the Amazon Web Services account assignment
    # deletion requests for a specified IAM Identity Center instance.
    json_operation list_account_assignment_deletion_status, "ListAccountAssignmentDeletionStatus", ::AWS::SSOAdmin::ListAccountAssignmentDeletionStatusRequest, ::AWS::SSOAdmin::ListAccountAssignmentDeletionStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the assignee of the specified Amazon Web Services account with
    # the specified permission set.
    json_operation list_account_assignments, "ListAccountAssignments", ::AWS::SSOAdmin::ListAccountAssignmentsRequest, ::AWS::SSOAdmin::ListAccountAssignmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of the IAM Identity Center associated Amazon Web
    # Services accounts that the principal has access to. This action must
    # be called from the management account containing your organization
    # instance of IAM Identity Center. This action is not valid for account
    # instances of IAM Identity Center.
    json_operation list_account_assignments_for_principal, "ListAccountAssignmentsForPrincipal", ::AWS::SSOAdmin::ListAccountAssignmentsForPrincipalRequest, ::AWS::SSOAdmin::ListAccountAssignmentsForPrincipalResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the Amazon Web Services accounts where the specified
    # permission set is provisioned.
    json_operation list_accounts_for_provisioned_permission_set, "ListAccountsForProvisionedPermissionSet", ::AWS::SSOAdmin::ListAccountsForProvisionedPermissionSetRequest, ::AWS::SSOAdmin::ListAccountsForProvisionedPermissionSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists Amazon Web Services account users that are assigned to an
    # application.
    json_operation list_application_assignments, "ListApplicationAssignments", ::AWS::SSOAdmin::ListApplicationAssignmentsRequest, ::AWS::SSOAdmin::ListApplicationAssignmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the applications to which a specified principal is assigned. You
    # must provide a filter when calling this action from a member account
    # against your organization instance of IAM Identity Center. A filter is
    # not required when called from the management account against an
    # organization instance of IAM Identity Center, or from a member account
    # against an account instance of IAM Identity Center in the same
    # account.
    json_operation list_application_assignments_for_principal, "ListApplicationAssignmentsForPrincipal", ::AWS::SSOAdmin::ListApplicationAssignmentsForPrincipalRequest, ::AWS::SSOAdmin::ListApplicationAssignmentsForPrincipalResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the application providers configured in the IAM Identity Center
    # identity store.
    json_operation list_application_providers, "ListApplicationProviders", ::AWS::SSOAdmin::ListApplicationProvidersRequest, ::AWS::SSOAdmin::ListApplicationProvidersResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all applications associated with the instance of IAM Identity
    # Center. When listing applications for an organization instance in the
    # management account, member accounts must use the `applicationAccount`
    # parameter to filter the list to only applications created from that
    # account. When listing applications for an account instance in the same
    # member account, a filter is not required.
    json_operation list_applications, "ListApplications", ::AWS::SSOAdmin::ListApplicationsRequest, ::AWS::SSOAdmin::ListApplicationsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all customer managed policies attached to a specified
    # PermissionSet.
    json_operation list_customer_managed_policy_references_in_permission_set, "ListCustomerManagedPolicyReferencesInPermissionSet", ::AWS::SSOAdmin::ListCustomerManagedPolicyReferencesInPermissionSetRequest, ::AWS::SSOAdmin::ListCustomerManagedPolicyReferencesInPermissionSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the details of the organization and account instances of IAM
    # Identity Center that were created in or visible to the account calling
    # this API.
    json_operation list_instances, "ListInstances", ::AWS::SSOAdmin::ListInstancesRequest, ::AWS::SSOAdmin::ListInstancesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the Amazon Web Services managed policy that is attached to a
    # specified permission set.
    json_operation list_managed_policies_in_permission_set, "ListManagedPoliciesInPermissionSet", ::AWS::SSOAdmin::ListManagedPoliciesInPermissionSetRequest, ::AWS::SSOAdmin::ListManagedPoliciesInPermissionSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the status of the permission set provisioning requests for a
    # specified IAM Identity Center instance.
    json_operation list_permission_set_provisioning_status, "ListPermissionSetProvisioningStatus", ::AWS::SSOAdmin::ListPermissionSetProvisioningStatusRequest, ::AWS::SSOAdmin::ListPermissionSetProvisioningStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the PermissionSets in an IAM Identity Center instance.
    json_operation list_permission_sets, "ListPermissionSets", ::AWS::SSOAdmin::ListPermissionSetsRequest, ::AWS::SSOAdmin::ListPermissionSetsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the permission sets that are provisioned to a specified
    # Amazon Web Services account.
    json_operation list_permission_sets_provisioned_to_account, "ListPermissionSetsProvisionedToAccount", ::AWS::SSOAdmin::ListPermissionSetsProvisionedToAccountRequest, ::AWS::SSOAdmin::ListPermissionSetsProvisionedToAccountResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all enabled Regions of an IAM Identity Center instance,
    # including those that are being added or removed. This operation
    # returns Regions with ACTIVE, ADDING, or REMOVING status.
    #
    # The following actions are related to `ListRegions`:
    #
    # - [AddRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_AddRegion.html)
    # - [RemoveRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_RemoveRegion.html)
    # - [DescribeRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_DescribeRegion.html)
    json_operation list_regions, "ListRegions", ::AWS::SSOAdmin::ListRegionsRequest, ::AWS::SSOAdmin::ListRegionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the tags that are attached to a specified resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SSOAdmin::ListTagsForResourceRequest, ::AWS::SSOAdmin::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the trusted token issuers configured in an instance of IAM
    # Identity Center.
    json_operation list_trusted_token_issuers, "ListTrustedTokenIssuers", ::AWS::SSOAdmin::ListTrustedTokenIssuersRequest, ::AWS::SSOAdmin::ListTrustedTokenIssuersResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # The process by which a specified permission set is provisioned to the
    # specified target.
    json_operation provision_permission_set, "ProvisionPermissionSet", ::AWS::SSOAdmin::ProvisionPermissionSetRequest, ::AWS::SSOAdmin::ProvisionPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Configure how users gain access to an application. If
    # `AssignmentsRequired` is `true` (default value), users don’t have
    # access to the application unless an assignment is created using the
    # [CreateApplicationAssignment
    # API](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_CreateApplicationAssignment.html).
    # If `false`, all users have access to the application. If an assignment
    # is created using
    # [CreateApplicationAssignment](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_CreateApplicationAssignment.html).,
    # the user retains access if `AssignmentsRequired` is set to `true`.
    json_operation put_application_assignment_configuration, "PutApplicationAssignmentConfiguration", ::AWS::SSOAdmin::PutApplicationAssignmentConfigurationRequest, ::AWS::SSOAdmin::PutApplicationAssignmentConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the session configuration for an application in IAM Identity
    # Center.
    #
    # The session configuration determines how users can access an
    # application. This includes whether user background sessions are
    # enabled. User background sessions allow users to start a job on a
    # supported Amazon Web Services managed application without having to
    # remain signed in to an active session while the job runs.
    json_operation put_application_session_configuration, "PutApplicationSessionConfiguration", ::AWS::SSOAdmin::PutApplicationSessionConfigurationRequest, ::AWS::SSOAdmin::PutApplicationSessionConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Attaches an inline policy to a permission set.
    #
    # **Note:**
    #
    # If the permission set is already referenced by one or more account
    # assignments, you will need to call `ProvisionPermissionSet` after this
    # action to apply the corresponding IAM policy updates to all assigned
    # accounts.
    json_operation put_inline_policy_to_permission_set, "PutInlinePolicyToPermissionSet", ::AWS::SSOAdmin::PutInlinePolicyToPermissionSetRequest, ::AWS::SSOAdmin::PutInlinePolicyToPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Attaches an Amazon Web Services managed or customer managed policy to
    # the specified PermissionSet as a permissions boundary.
    json_operation put_permissions_boundary_to_permission_set, "PutPermissionsBoundaryToPermissionSet", ::AWS::SSOAdmin::PutPermissionsBoundaryToPermissionSetRequest, ::AWS::SSOAdmin::PutPermissionsBoundaryToPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes an additional Region from an IAM Identity Center instance.
    # This operation initiates an asynchronous workflow to clean up IAM
    # Identity Center resources in the specified additional Region. The
    # Region status is set to REMOVING and the Region record is deleted when
    # the workflow completes. The request must be made from the primary
    # Region. The target Region cannot be the primary Region, and no other
    # add or remove Region workflows can be in progress.
    #
    # The following actions are related to `RemoveRegion`:
    #
    # - [AddRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_AddRegion.html)
    # - [DescribeRegion](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_DescribeRegion.html)
    # - [ListRegions](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_ListRegions.html)
    json_operation remove_region, "RemoveRegion", ::AWS::SSOAdmin::RemoveRegionRequest, ::AWS::SSOAdmin::RemoveRegionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a set of tags with a specified resource.
    json_operation tag_resource, "TagResource", ::AWS::SSOAdmin::TagResourceRequest, ::AWS::SSOAdmin::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Disassociates a set of tags from a specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::SSOAdmin::UntagResourceRequest, ::AWS::SSOAdmin::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates application properties.
    json_operation update_application, "UpdateApplication", ::AWS::SSOAdmin::UpdateApplicationRequest, ::AWS::SSOAdmin::UpdateApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the details for the instance of IAM Identity Center that is
    # owned by the Amazon Web Services account.
    #
    # In a single `UpdateInstance` request, you can perform only one of the
    # following operations:
    #
    # - Update the encryption configuration of the instance by specifying
    #   `EncryptionConfiguration`.
    # - Enable permission sets for the instance by specifying
    #   `PermissionSetsEnabled`.
    # - Update the network configuration of the instance by specifying
    #   `NetworkConfiguration`.
    #
    # A request that specifies more than one of `EncryptionConfiguration`,
    # `PermissionSetsEnabled`, and `NetworkConfiguration` returns a
    # `ValidationException`. To perform more than one of these operations,
    # call `UpdateInstance` separately for each. The calls can be made in
    # parallel.
    json_operation update_instance, "UpdateInstance", ::AWS::SSOAdmin::UpdateInstanceRequest, ::AWS::SSOAdmin::UpdateInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the IAM Identity Center identity store attributes that you can
    # use with the IAM Identity Center instance for attributes-based access
    # control (ABAC). When using an external identity provider as an
    # identity source, you can pass attributes through the SAML assertion as
    # an alternative to configuring attributes from the IAM Identity Center
    # identity store. If a SAML assertion passes any of these attributes,
    # IAM Identity Center replaces the attribute value with the value from
    # the IAM Identity Center identity store. For more information about
    # ABAC, see [Attribute-Based Access
    # Control](/singlesignon/latest/userguide/abac.html) in the *IAM
    # Identity Center User Guide*.
    json_operation update_instance_access_control_attribute_configuration, "UpdateInstanceAccessControlAttributeConfiguration", ::AWS::SSOAdmin::UpdateInstanceAccessControlAttributeConfigurationRequest, ::AWS::SSOAdmin::UpdateInstanceAccessControlAttributeConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing permission set.
    json_operation update_permission_set, "UpdatePermissionSet", ::AWS::SSOAdmin::UpdatePermissionSetRequest, ::AWS::SSOAdmin::UpdatePermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the name of the trusted token issuer, or the path of a source
    # attribute or destination attribute for a trusted token issuer
    # configuration.
    #
    # **Note:**
    #
    # Updating this trusted token issuer configuration might cause users to
    # lose access to any applications that are configured to use the trusted
    # token issuer.
    json_operation update_trusted_token_issuer, "UpdateTrustedTokenIssuer", ::AWS::SSOAdmin::UpdateTrustedTokenIssuerRequest, ::AWS::SSOAdmin::UpdateTrustedTokenIssuerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the authorized targets for an IAM Identity Center access
    # scope for an application.
    json_operation get_application_access_scope, "GetApplicationAccessScope", ::AWS::SSOAdmin::GetApplicationAccessScopeRequest, ::AWS::SSOAdmin::GetApplicationAccessScopeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an IAM Identity Center access scope from an application.
    json_operation delete_application_access_scope, "DeleteApplicationAccessScope", ::AWS::SSOAdmin::DeleteApplicationAccessScopeRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds or updates the list of authorized targets for an IAM Identity
    # Center access scope for an application.
    json_operation put_application_access_scope, "PutApplicationAccessScope", ::AWS::SSOAdmin::PutApplicationAccessScopeRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the access scopes and authorized targets associated with an
    # application.
    json_operation list_application_access_scopes, "ListApplicationAccessScopes", ::AWS::SSOAdmin::ListApplicationAccessScopesRequest, ::AWS::SSOAdmin::ListApplicationAccessScopesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about an authentication method used by an
    # application.
    json_operation get_application_authentication_method, "GetApplicationAuthenticationMethod", ::AWS::SSOAdmin::GetApplicationAuthenticationMethodRequest, ::AWS::SSOAdmin::GetApplicationAuthenticationMethodResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an authentication method from an application.
    json_operation delete_application_authentication_method, "DeleteApplicationAuthenticationMethod", ::AWS::SSOAdmin::DeleteApplicationAuthenticationMethodRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds or updates an authentication method for an application.
    json_operation put_application_authentication_method, "PutApplicationAuthenticationMethod", ::AWS::SSOAdmin::PutApplicationAuthenticationMethodRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all of the authentication methods supported by the specified
    # application.
    json_operation list_application_authentication_methods, "ListApplicationAuthenticationMethods", ::AWS::SSOAdmin::ListApplicationAuthenticationMethodsRequest, ::AWS::SSOAdmin::ListApplicationAuthenticationMethodsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about an application grant.
    json_operation get_application_grant, "GetApplicationGrant", ::AWS::SSOAdmin::GetApplicationGrantRequest, ::AWS::SSOAdmin::GetApplicationGrantResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a grant from an application.
    json_operation delete_application_grant, "DeleteApplicationGrant", ::AWS::SSOAdmin::DeleteApplicationGrantRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a configuration for an application to use grants. Conceptually
    # grants are authorization to request actions related to tokens. This
    # configuration will be used when parties are requesting and receiving
    # tokens during the trusted identity propagation process. For more
    # information on the IAM Identity Center supported grant workflows, see
    # [SAML 2.0 and OAuth
    # 2.0](https://docs.aws.amazon.com/singlesignon/latest/userguide/customermanagedapps-saml2-oauth2.html).
    #
    # A grant is created between your applications and Identity Center
    # instance which enables an application to use specified mechanisms to
    # obtain tokens. These tokens are used by your applications to gain
    # access to Amazon Web Services resources on behalf of users. The
    # following elements are within these exchanges:
    #
    # - **Requester** - The application requesting access to Amazon Web
    #   Services resources.
    # - **Subject** - Typically the user that is requesting access to Amazon
    #   Web Services resources.
    # - **Grant** - Conceptually, a grant is authorization to access Amazon
    #   Web Services resources. These grants authorize token generation for
    #   authenticating access to the requester and for the request to make
    #   requests on behalf of the subjects. There are four types of grants:
    #   **AuthorizationCode** - Allows an application to request
    #   authorization through a series of user-agent redirects.
    # - **JWT bearer** - Authorizes an application to exchange a JSON Web
    #   Token that came from an external identity provider. To learn more,
    #   see [RFC 6479](https://datatracker.ietf.org/doc/html/rfc6749).
    # - **Refresh token** - Enables application to request new access tokens
    #   to replace expiring or expired access tokens.
    # - **Exchange token** - A grant that requests tokens from the
    #   authorization server by providing a ‘subject’ token with access
    #   scope authorizing trusted identity propagation to this application.
    #   To learn more, see [RFC
    #   8693](https://datatracker.ietf.org/doc/html/rfc8693).
    #
    # **Authorization server** - IAM Identity Center requests tokens.
    #
    # User credentials are never shared directly within these exchanges.
    # Instead, applications use grants to request access tokens from IAM
    # Identity Center. For more information, see [RFC
    # 6479](https://datatracker.ietf.org/doc/html/rfc6749).
    #
    # **Use cases**
    #
    # - Connecting to custom applications.
    # - Configuring an Amazon Web Services service to make calls to another
    #   Amazon Web Services services using JWT tokens.
    json_operation put_application_grant, "PutApplicationGrant", ::AWS::SSOAdmin::PutApplicationGrantRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List the grants associated with an application.
    json_operation list_application_grants, "ListApplicationGrants", ::AWS::SSOAdmin::ListApplicationGrantsRequest, ::AWS::SSOAdmin::ListApplicationGrantsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_account_assignment_creation_status_pages(input : ListAccountAssignmentCreationStatusRequest) : ::Iterator(ListAccountAssignmentCreationStatusResponse)
      Paginators::ListAccountAssignmentCreationStatus.new(self, input)
    end

    define_kwargs_overload(:list_account_assignment_creation_status_pages, ListAccountAssignmentCreationStatusRequest, ::Iterator(ListAccountAssignmentCreationStatusResponse))

    def list_account_assignment_creation_status_each_item(input : ListAccountAssignmentCreationStatusRequest) : ::Iterator(AccountAssignmentOperationStatusMetadata)
      list_account_assignment_creation_status_pages(input).flat_map do |page|
        page.account_assignments_creation_status || ::Array(AccountAssignmentOperationStatusMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_assignment_creation_status_each_item, ListAccountAssignmentCreationStatusRequest, ::Iterator(AccountAssignmentOperationStatusMetadata))

    def list_account_assignment_deletion_status_pages(input : ListAccountAssignmentDeletionStatusRequest) : ::Iterator(ListAccountAssignmentDeletionStatusResponse)
      Paginators::ListAccountAssignmentDeletionStatus.new(self, input)
    end

    define_kwargs_overload(:list_account_assignment_deletion_status_pages, ListAccountAssignmentDeletionStatusRequest, ::Iterator(ListAccountAssignmentDeletionStatusResponse))

    def list_account_assignment_deletion_status_each_item(input : ListAccountAssignmentDeletionStatusRequest) : ::Iterator(AccountAssignmentOperationStatusMetadata)
      list_account_assignment_deletion_status_pages(input).flat_map do |page|
        page.account_assignments_deletion_status || ::Array(AccountAssignmentOperationStatusMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_assignment_deletion_status_each_item, ListAccountAssignmentDeletionStatusRequest, ::Iterator(AccountAssignmentOperationStatusMetadata))

    def list_account_assignments_pages(input : ListAccountAssignmentsRequest) : ::Iterator(ListAccountAssignmentsResponse)
      Paginators::ListAccountAssignments.new(self, input)
    end

    define_kwargs_overload(:list_account_assignments_pages, ListAccountAssignmentsRequest, ::Iterator(ListAccountAssignmentsResponse))

    def list_account_assignments_each_item(input : ListAccountAssignmentsRequest) : ::Iterator(AccountAssignment)
      list_account_assignments_pages(input).flat_map do |page|
        page.account_assignments || ::Array(AccountAssignment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_assignments_each_item, ListAccountAssignmentsRequest, ::Iterator(AccountAssignment))

    def list_account_assignments_for_principal_pages(input : ListAccountAssignmentsForPrincipalRequest) : ::Iterator(ListAccountAssignmentsForPrincipalResponse)
      Paginators::ListAccountAssignmentsForPrincipal.new(self, input)
    end

    define_kwargs_overload(:list_account_assignments_for_principal_pages, ListAccountAssignmentsForPrincipalRequest, ::Iterator(ListAccountAssignmentsForPrincipalResponse))

    def list_account_assignments_for_principal_each_item(input : ListAccountAssignmentsForPrincipalRequest) : ::Iterator(AccountAssignmentForPrincipal)
      list_account_assignments_for_principal_pages(input).flat_map do |page|
        page.account_assignments || ::Array(AccountAssignmentForPrincipal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_assignments_for_principal_each_item, ListAccountAssignmentsForPrincipalRequest, ::Iterator(AccountAssignmentForPrincipal))

    def list_accounts_for_provisioned_permission_set_pages(input : ListAccountsForProvisionedPermissionSetRequest) : ::Iterator(ListAccountsForProvisionedPermissionSetResponse)
      Paginators::ListAccountsForProvisionedPermissionSet.new(self, input)
    end

    define_kwargs_overload(:list_accounts_for_provisioned_permission_set_pages, ListAccountsForProvisionedPermissionSetRequest, ::Iterator(ListAccountsForProvisionedPermissionSetResponse))

    def list_accounts_for_provisioned_permission_set_each_item(input : ListAccountsForProvisionedPermissionSetRequest) : ::Iterator(::String)
      list_accounts_for_provisioned_permission_set_pages(input).flat_map do |page|
        page.account_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accounts_for_provisioned_permission_set_each_item, ListAccountsForProvisionedPermissionSetRequest, ::Iterator(::String))

    def list_application_assignments_pages(input : ListApplicationAssignmentsRequest) : ::Iterator(ListApplicationAssignmentsResponse)
      Paginators::ListApplicationAssignments.new(self, input)
    end

    define_kwargs_overload(:list_application_assignments_pages, ListApplicationAssignmentsRequest, ::Iterator(ListApplicationAssignmentsResponse))

    def list_application_assignments_each_item(input : ListApplicationAssignmentsRequest) : ::Iterator(ApplicationAssignment)
      list_application_assignments_pages(input).flat_map do |page|
        page.application_assignments || ::Array(ApplicationAssignment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_assignments_each_item, ListApplicationAssignmentsRequest, ::Iterator(ApplicationAssignment))

    def list_application_assignments_for_principal_pages(input : ListApplicationAssignmentsForPrincipalRequest) : ::Iterator(ListApplicationAssignmentsForPrincipalResponse)
      Paginators::ListApplicationAssignmentsForPrincipal.new(self, input)
    end

    define_kwargs_overload(:list_application_assignments_for_principal_pages, ListApplicationAssignmentsForPrincipalRequest, ::Iterator(ListApplicationAssignmentsForPrincipalResponse))

    def list_application_assignments_for_principal_each_item(input : ListApplicationAssignmentsForPrincipalRequest) : ::Iterator(ApplicationAssignmentForPrincipal)
      list_application_assignments_for_principal_pages(input).flat_map do |page|
        page.application_assignments || ::Array(ApplicationAssignmentForPrincipal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_assignments_for_principal_each_item, ListApplicationAssignmentsForPrincipalRequest, ::Iterator(ApplicationAssignmentForPrincipal))

    def list_application_providers_pages(input : ListApplicationProvidersRequest) : ::Iterator(ListApplicationProvidersResponse)
      Paginators::ListApplicationProviders.new(self, input)
    end

    define_kwargs_overload(:list_application_providers_pages, ListApplicationProvidersRequest, ::Iterator(ListApplicationProvidersResponse))

    def list_application_providers_each_item(input : ListApplicationProvidersRequest) : ::Iterator(ApplicationProvider)
      list_application_providers_pages(input).flat_map do |page|
        page.application_providers || ::Array(ApplicationProvider?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_providers_each_item, ListApplicationProvidersRequest, ::Iterator(ApplicationProvider))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(Application)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(Application?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(Application))

    def list_customer_managed_policy_references_in_permission_set_pages(input : ListCustomerManagedPolicyReferencesInPermissionSetRequest) : ::Iterator(ListCustomerManagedPolicyReferencesInPermissionSetResponse)
      Paginators::ListCustomerManagedPolicyReferencesInPermissionSet.new(self, input)
    end

    define_kwargs_overload(:list_customer_managed_policy_references_in_permission_set_pages, ListCustomerManagedPolicyReferencesInPermissionSetRequest, ::Iterator(ListCustomerManagedPolicyReferencesInPermissionSetResponse))

    def list_customer_managed_policy_references_in_permission_set_each_item(input : ListCustomerManagedPolicyReferencesInPermissionSetRequest) : ::Iterator(CustomerManagedPolicyReference)
      list_customer_managed_policy_references_in_permission_set_pages(input).flat_map do |page|
        page.customer_managed_policy_references || ::Array(CustomerManagedPolicyReference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_customer_managed_policy_references_in_permission_set_each_item, ListCustomerManagedPolicyReferencesInPermissionSetRequest, ::Iterator(CustomerManagedPolicyReference))

    def list_instances_pages(input : ListInstancesRequest) : ::Iterator(ListInstancesResponse)
      Paginators::ListInstances.new(self, input)
    end

    define_kwargs_overload(:list_instances_pages, ListInstancesRequest, ::Iterator(ListInstancesResponse))

    def list_instances_each_item(input : ListInstancesRequest) : ::Iterator(InstanceMetadata)
      list_instances_pages(input).flat_map do |page|
        page.instances || ::Array(InstanceMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instances_each_item, ListInstancesRequest, ::Iterator(InstanceMetadata))

    def list_managed_policies_in_permission_set_pages(input : ListManagedPoliciesInPermissionSetRequest) : ::Iterator(ListManagedPoliciesInPermissionSetResponse)
      Paginators::ListManagedPoliciesInPermissionSet.new(self, input)
    end

    define_kwargs_overload(:list_managed_policies_in_permission_set_pages, ListManagedPoliciesInPermissionSetRequest, ::Iterator(ListManagedPoliciesInPermissionSetResponse))

    def list_managed_policies_in_permission_set_each_item(input : ListManagedPoliciesInPermissionSetRequest) : ::Iterator(AttachedManagedPolicy)
      list_managed_policies_in_permission_set_pages(input).flat_map do |page|
        page.attached_managed_policies || ::Array(AttachedManagedPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_policies_in_permission_set_each_item, ListManagedPoliciesInPermissionSetRequest, ::Iterator(AttachedManagedPolicy))

    def list_permission_set_provisioning_status_pages(input : ListPermissionSetProvisioningStatusRequest) : ::Iterator(ListPermissionSetProvisioningStatusResponse)
      Paginators::ListPermissionSetProvisioningStatus.new(self, input)
    end

    define_kwargs_overload(:list_permission_set_provisioning_status_pages, ListPermissionSetProvisioningStatusRequest, ::Iterator(ListPermissionSetProvisioningStatusResponse))

    def list_permission_set_provisioning_status_each_item(input : ListPermissionSetProvisioningStatusRequest) : ::Iterator(PermissionSetProvisioningStatusMetadata)
      list_permission_set_provisioning_status_pages(input).flat_map do |page|
        page.permission_sets_provisioning_status || ::Array(PermissionSetProvisioningStatusMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permission_set_provisioning_status_each_item, ListPermissionSetProvisioningStatusRequest, ::Iterator(PermissionSetProvisioningStatusMetadata))

    def list_permission_sets_pages(input : ListPermissionSetsRequest) : ::Iterator(ListPermissionSetsResponse)
      Paginators::ListPermissionSets.new(self, input)
    end

    define_kwargs_overload(:list_permission_sets_pages, ListPermissionSetsRequest, ::Iterator(ListPermissionSetsResponse))

    def list_permission_sets_each_item(input : ListPermissionSetsRequest) : ::Iterator(::String)
      list_permission_sets_pages(input).flat_map do |page|
        page.permission_sets || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permission_sets_each_item, ListPermissionSetsRequest, ::Iterator(::String))

    def list_permission_sets_provisioned_to_account_pages(input : ListPermissionSetsProvisionedToAccountRequest) : ::Iterator(ListPermissionSetsProvisionedToAccountResponse)
      Paginators::ListPermissionSetsProvisionedToAccount.new(self, input)
    end

    define_kwargs_overload(:list_permission_sets_provisioned_to_account_pages, ListPermissionSetsProvisionedToAccountRequest, ::Iterator(ListPermissionSetsProvisionedToAccountResponse))

    def list_permission_sets_provisioned_to_account_each_item(input : ListPermissionSetsProvisionedToAccountRequest) : ::Iterator(::String)
      list_permission_sets_provisioned_to_account_pages(input).flat_map do |page|
        page.permission_sets || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permission_sets_provisioned_to_account_each_item, ListPermissionSetsProvisionedToAccountRequest, ::Iterator(::String))

    def list_regions_pages(input : ListRegionsRequest) : ::Iterator(ListRegionsResponse)
      Paginators::ListRegions.new(self, input)
    end

    define_kwargs_overload(:list_regions_pages, ListRegionsRequest, ::Iterator(ListRegionsResponse))

    def list_regions_each_item(input : ListRegionsRequest) : ::Iterator(RegionMetadata)
      list_regions_pages(input).flat_map do |page|
        page.regions || ::Array(RegionMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_regions_each_item, ListRegionsRequest, ::Iterator(RegionMetadata))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def list_trusted_token_issuers_pages(input : ListTrustedTokenIssuersRequest) : ::Iterator(ListTrustedTokenIssuersResponse)
      Paginators::ListTrustedTokenIssuers.new(self, input)
    end

    define_kwargs_overload(:list_trusted_token_issuers_pages, ListTrustedTokenIssuersRequest, ::Iterator(ListTrustedTokenIssuersResponse))

    def list_trusted_token_issuers_each_item(input : ListTrustedTokenIssuersRequest) : ::Iterator(TrustedTokenIssuerMetadata)
      list_trusted_token_issuers_pages(input).flat_map do |page|
        page.trusted_token_issuers || ::Array(TrustedTokenIssuerMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trusted_token_issuers_each_item, ListTrustedTokenIssuersRequest, ::Iterator(TrustedTokenIssuerMetadata))

    def list_application_access_scopes_pages(input : ListApplicationAccessScopesRequest) : ::Iterator(ListApplicationAccessScopesResponse)
      Paginators::ListApplicationAccessScopes.new(self, input)
    end

    define_kwargs_overload(:list_application_access_scopes_pages, ListApplicationAccessScopesRequest, ::Iterator(ListApplicationAccessScopesResponse))

    def list_application_access_scopes_each_item(input : ListApplicationAccessScopesRequest) : ::Iterator(ScopeDetails)
      list_application_access_scopes_pages(input).flat_map do |page|
        page.scopes || ::Array(ScopeDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_access_scopes_each_item, ListApplicationAccessScopesRequest, ::Iterator(ScopeDetails))

    def list_application_authentication_methods_pages(input : ListApplicationAuthenticationMethodsRequest) : ::Iterator(ListApplicationAuthenticationMethodsResponse)
      Paginators::ListApplicationAuthenticationMethods.new(self, input)
    end

    define_kwargs_overload(:list_application_authentication_methods_pages, ListApplicationAuthenticationMethodsRequest, ::Iterator(ListApplicationAuthenticationMethodsResponse))

    def list_application_authentication_methods_each_item(input : ListApplicationAuthenticationMethodsRequest) : ::Iterator(AuthenticationMethodItem)
      list_application_authentication_methods_pages(input).flat_map do |page|
        page.authentication_methods || ::Array(AuthenticationMethodItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_authentication_methods_each_item, ListApplicationAuthenticationMethodsRequest, ::Iterator(AuthenticationMethodItem))

    def list_application_grants_pages(input : ListApplicationGrantsRequest) : ::Iterator(ListApplicationGrantsResponse)
      Paginators::ListApplicationGrants.new(self, input)
    end

    define_kwargs_overload(:list_application_grants_pages, ListApplicationGrantsRequest, ::Iterator(ListApplicationGrantsResponse))

    def list_application_grants_each_item(input : ListApplicationGrantsRequest) : ::Iterator(GrantItem)
      list_application_grants_pages(input).flat_map do |page|
        page.grants || ::Array(GrantItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_grants_each_item, ListApplicationGrantsRequest, ::Iterator(GrantItem))
    OPERATIONS = {
      {name: :add_region, input: AddRegionRequest, output: AddRegionResponse, kind: :request},
      {name: :attach_customer_managed_policy_reference_to_permission_set, input: AttachCustomerManagedPolicyReferenceToPermissionSetRequest, output: AttachCustomerManagedPolicyReferenceToPermissionSetResponse, kind: :request},
      {name: :attach_managed_policy_to_permission_set, input: AttachManagedPolicyToPermissionSetRequest, output: AttachManagedPolicyToPermissionSetResponse, kind: :request},
      {name: :create_account_assignment, input: CreateAccountAssignmentRequest, output: CreateAccountAssignmentResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_application_assignment, input: CreateApplicationAssignmentRequest, output: CreateApplicationAssignmentResponse, kind: :request},
      {name: :create_instance, input: CreateInstanceRequest, output: CreateInstanceResponse, kind: :request},
      {name: :create_instance_access_control_attribute_configuration, input: CreateInstanceAccessControlAttributeConfigurationRequest, output: CreateInstanceAccessControlAttributeConfigurationResponse, kind: :request},
      {name: :create_permission_set, input: CreatePermissionSetRequest, output: CreatePermissionSetResponse, kind: :request},
      {name: :create_trusted_token_issuer, input: CreateTrustedTokenIssuerRequest, output: CreateTrustedTokenIssuerResponse, kind: :request},
      {name: :delete_account_assignment, input: DeleteAccountAssignmentRequest, output: DeleteAccountAssignmentResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_application_assignment, input: DeleteApplicationAssignmentRequest, output: DeleteApplicationAssignmentResponse, kind: :request},
      {name: :delete_inline_policy_from_permission_set, input: DeleteInlinePolicyFromPermissionSetRequest, output: DeleteInlinePolicyFromPermissionSetResponse, kind: :request},
      {name: :delete_instance, input: DeleteInstanceRequest, output: DeleteInstanceResponse, kind: :request},
      {name: :delete_instance_access_control_attribute_configuration, input: DeleteInstanceAccessControlAttributeConfigurationRequest, output: DeleteInstanceAccessControlAttributeConfigurationResponse, kind: :request},
      {name: :delete_permissions_boundary_from_permission_set, input: DeletePermissionsBoundaryFromPermissionSetRequest, output: DeletePermissionsBoundaryFromPermissionSetResponse, kind: :request},
      {name: :delete_permission_set, input: DeletePermissionSetRequest, output: DeletePermissionSetResponse, kind: :request},
      {name: :delete_trusted_token_issuer, input: DeleteTrustedTokenIssuerRequest, output: DeleteTrustedTokenIssuerResponse, kind: :request},
      {name: :describe_account_assignment_creation_status, input: DescribeAccountAssignmentCreationStatusRequest, output: DescribeAccountAssignmentCreationStatusResponse, kind: :request},
      {name: :describe_account_assignment_deletion_status, input: DescribeAccountAssignmentDeletionStatusRequest, output: DescribeAccountAssignmentDeletionStatusResponse, kind: :request},
      {name: :describe_application, input: DescribeApplicationRequest, output: DescribeApplicationResponse, kind: :request},
      {name: :describe_application_assignment, input: DescribeApplicationAssignmentRequest, output: DescribeApplicationAssignmentResponse, kind: :request},
      {name: :describe_application_provider, input: DescribeApplicationProviderRequest, output: DescribeApplicationProviderResponse, kind: :request},
      {name: :describe_instance, input: DescribeInstanceRequest, output: DescribeInstanceResponse, kind: :request},
      {name: :describe_instance_access_control_attribute_configuration, input: DescribeInstanceAccessControlAttributeConfigurationRequest, output: DescribeInstanceAccessControlAttributeConfigurationResponse, kind: :request},
      {name: :describe_permission_set, input: DescribePermissionSetRequest, output: DescribePermissionSetResponse, kind: :request},
      {name: :describe_permission_set_provisioning_status, input: DescribePermissionSetProvisioningStatusRequest, output: DescribePermissionSetProvisioningStatusResponse, kind: :request},
      {name: :describe_region, input: DescribeRegionRequest, output: DescribeRegionResponse, kind: :request},
      {name: :describe_trusted_token_issuer, input: DescribeTrustedTokenIssuerRequest, output: DescribeTrustedTokenIssuerResponse, kind: :request},
      {name: :detach_customer_managed_policy_reference_from_permission_set, input: DetachCustomerManagedPolicyReferenceFromPermissionSetRequest, output: DetachCustomerManagedPolicyReferenceFromPermissionSetResponse, kind: :request},
      {name: :detach_managed_policy_from_permission_set, input: DetachManagedPolicyFromPermissionSetRequest, output: DetachManagedPolicyFromPermissionSetResponse, kind: :request},
      {name: :get_application_assignment_configuration, input: GetApplicationAssignmentConfigurationRequest, output: GetApplicationAssignmentConfigurationResponse, kind: :request},
      {name: :get_application_session_configuration, input: GetApplicationSessionConfigurationRequest, output: GetApplicationSessionConfigurationResponse, kind: :request},
      {name: :get_inline_policy_for_permission_set, input: GetInlinePolicyForPermissionSetRequest, output: GetInlinePolicyForPermissionSetResponse, kind: :request},
      {name: :get_permissions_boundary_for_permission_set, input: GetPermissionsBoundaryForPermissionSetRequest, output: GetPermissionsBoundaryForPermissionSetResponse, kind: :request},
      {name: :list_account_assignment_creation_status, input: ListAccountAssignmentCreationStatusRequest, output: ListAccountAssignmentCreationStatusResponse, kind: :request},
      {name: :list_account_assignment_deletion_status, input: ListAccountAssignmentDeletionStatusRequest, output: ListAccountAssignmentDeletionStatusResponse, kind: :request},
      {name: :list_account_assignments, input: ListAccountAssignmentsRequest, output: ListAccountAssignmentsResponse, kind: :request},
      {name: :list_account_assignments_for_principal, input: ListAccountAssignmentsForPrincipalRequest, output: ListAccountAssignmentsForPrincipalResponse, kind: :request},
      {name: :list_accounts_for_provisioned_permission_set, input: ListAccountsForProvisionedPermissionSetRequest, output: ListAccountsForProvisionedPermissionSetResponse, kind: :request},
      {name: :list_application_assignments, input: ListApplicationAssignmentsRequest, output: ListApplicationAssignmentsResponse, kind: :request},
      {name: :list_application_assignments_for_principal, input: ListApplicationAssignmentsForPrincipalRequest, output: ListApplicationAssignmentsForPrincipalResponse, kind: :request},
      {name: :list_application_providers, input: ListApplicationProvidersRequest, output: ListApplicationProvidersResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_customer_managed_policy_references_in_permission_set, input: ListCustomerManagedPolicyReferencesInPermissionSetRequest, output: ListCustomerManagedPolicyReferencesInPermissionSetResponse, kind: :request},
      {name: :list_instances, input: ListInstancesRequest, output: ListInstancesResponse, kind: :request},
      {name: :list_managed_policies_in_permission_set, input: ListManagedPoliciesInPermissionSetRequest, output: ListManagedPoliciesInPermissionSetResponse, kind: :request},
      {name: :list_permission_set_provisioning_status, input: ListPermissionSetProvisioningStatusRequest, output: ListPermissionSetProvisioningStatusResponse, kind: :request},
      {name: :list_permission_sets, input: ListPermissionSetsRequest, output: ListPermissionSetsResponse, kind: :request},
      {name: :list_permission_sets_provisioned_to_account, input: ListPermissionSetsProvisionedToAccountRequest, output: ListPermissionSetsProvisionedToAccountResponse, kind: :request},
      {name: :list_regions, input: ListRegionsRequest, output: ListRegionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_trusted_token_issuers, input: ListTrustedTokenIssuersRequest, output: ListTrustedTokenIssuersResponse, kind: :request},
      {name: :provision_permission_set, input: ProvisionPermissionSetRequest, output: ProvisionPermissionSetResponse, kind: :request},
      {name: :put_application_assignment_configuration, input: PutApplicationAssignmentConfigurationRequest, output: PutApplicationAssignmentConfigurationResponse, kind: :request},
      {name: :put_application_session_configuration, input: PutApplicationSessionConfigurationRequest, output: PutApplicationSessionConfigurationResponse, kind: :request},
      {name: :put_inline_policy_to_permission_set, input: PutInlinePolicyToPermissionSetRequest, output: PutInlinePolicyToPermissionSetResponse, kind: :request},
      {name: :put_permissions_boundary_to_permission_set, input: PutPermissionsBoundaryToPermissionSetRequest, output: PutPermissionsBoundaryToPermissionSetResponse, kind: :request},
      {name: :remove_region, input: RemoveRegionRequest, output: RemoveRegionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :update_instance, input: UpdateInstanceRequest, output: UpdateInstanceResponse, kind: :request},
      {name: :update_instance_access_control_attribute_configuration, input: UpdateInstanceAccessControlAttributeConfigurationRequest, output: UpdateInstanceAccessControlAttributeConfigurationResponse, kind: :request},
      {name: :update_permission_set, input: UpdatePermissionSetRequest, output: UpdatePermissionSetResponse, kind: :request},
      {name: :update_trusted_token_issuer, input: UpdateTrustedTokenIssuerRequest, output: UpdateTrustedTokenIssuerResponse, kind: :request},
      {name: :get_application_access_scope, input: GetApplicationAccessScopeRequest, output: GetApplicationAccessScopeResponse, kind: :request},
      {name: :delete_application_access_scope, input: DeleteApplicationAccessScopeRequest, output: Nil, kind: :request},
      {name: :put_application_access_scope, input: PutApplicationAccessScopeRequest, output: Nil, kind: :request},
      {name: :list_application_access_scopes, input: ListApplicationAccessScopesRequest, output: ListApplicationAccessScopesResponse, kind: :request},
      {name: :get_application_authentication_method, input: GetApplicationAuthenticationMethodRequest, output: GetApplicationAuthenticationMethodResponse, kind: :request},
      {name: :delete_application_authentication_method, input: DeleteApplicationAuthenticationMethodRequest, output: Nil, kind: :request},
      {name: :put_application_authentication_method, input: PutApplicationAuthenticationMethodRequest, output: Nil, kind: :request},
      {name: :list_application_authentication_methods, input: ListApplicationAuthenticationMethodsRequest, output: ListApplicationAuthenticationMethodsResponse, kind: :request},
      {name: :get_application_grant, input: GetApplicationGrantRequest, output: GetApplicationGrantResponse, kind: :request},
      {name: :delete_application_grant, input: DeleteApplicationGrantRequest, output: Nil, kind: :request},
      {name: :put_application_grant, input: PutApplicationGrantRequest, output: Nil, kind: :request},
      {name: :list_application_grants, input: ListApplicationGrantsRequest, output: ListApplicationGrantsResponse, kind: :request},
    }
  end
end
