require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::WorkMail
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("WorkMailService", "workmail", "1.1", config, sdk_id: "WorkMail")
    end

    # Adds a member (user or group) to the resource's set of delegates.
    json_operation associate_delegate_to_resource, "AssociateDelegateToResource", ::AWS::WorkMail::AssociateDelegateToResourceRequest, ::AWS::WorkMail::AssociateDelegateToResourceResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Adds a member (user or group) to the group's set.
    json_operation associate_member_to_group, "AssociateMemberToGroup", ::AWS::WorkMail::AssociateMemberToGroupRequest, ::AWS::WorkMail::AssociateMemberToGroupResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Assumes an impersonation role for the given WorkMail organization.
    # This method returns an authentication token you can use to make
    # impersonated calls.
    json_operation assume_impersonation_role, "AssumeImpersonationRole", ::AWS::WorkMail::AssumeImpersonationRoleRequest, ::AWS::WorkMail::AssumeImpersonationRoleResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Cancels a mailbox export job.
    #
    # **Note:**
    #
    # If the mailbox export job is near completion, it might not be possible
    # to cancel it.
    json_operation cancel_mailbox_export_job, "CancelMailboxExportJob", ::AWS::WorkMail::CancelMailboxExportJobRequest, ::AWS::WorkMail::CancelMailboxExportJobResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException],
      idempotency_token: true

    # Adds an alias to the set of a given member (user or group) of
    # WorkMail.
    json_operation create_alias, "CreateAlias", ::AWS::WorkMail::CreateAliasRequest, ::AWS::WorkMail::CreateAliasResponse,
      errors: [EmailAddressInUseException, EntityNotFoundException, EntityStateException, InvalidParameterException, LimitExceededException, MailDomainNotFoundException, MailDomainStateException, OrganizationNotFoundException, OrganizationStateException]

    # Creates an `AvailabilityConfiguration` for the given WorkMail
    # organization and domain.
    json_operation create_availability_configuration, "CreateAvailabilityConfiguration", ::AWS::WorkMail::CreateAvailabilityConfigurationRequest, ::AWS::WorkMail::CreateAvailabilityConfigurationResponse,
      errors: [InvalidParameterException, LimitExceededException, NameAvailabilityException, OrganizationNotFoundException, OrganizationStateException],
      idempotency_token: true

    # Creates a group that can be used in WorkMail by calling the
    # RegisterToWorkMail operation.
    json_operation create_group, "CreateGroup", ::AWS::WorkMail::CreateGroupRequest, ::AWS::WorkMail::CreateGroupResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, InvalidParameterException, NameAvailabilityException, OrganizationNotFoundException, OrganizationStateException, ReservedNameException, UnsupportedOperationException]

    # Creates the WorkMail application in IAM Identity Center that can be
    # used later in the WorkMail - IdC integration. For more information,
    # see PutIdentityProviderConfiguration. This action does not affect the
    # authentication settings for any WorkMail organizations.
    json_operation create_identity_center_application, "CreateIdentityCenterApplication", ::AWS::WorkMail::CreateIdentityCenterApplicationRequest, ::AWS::WorkMail::CreateIdentityCenterApplicationResponse,
      errors: [InvalidParameterException],
      idempotency_token: true

    # Creates an impersonation role for the given WorkMail organization.
    #
    # *Idempotency* ensures that an API request completes no more than one
    # time. With an idempotent request, if the original request completes
    # successfully, any subsequent retries also complete successfully
    # without performing any further actions.
    json_operation create_impersonation_role, "CreateImpersonationRole", ::AWS::WorkMail::CreateImpersonationRoleRequest, ::AWS::WorkMail::CreateImpersonationRoleResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, LimitExceededException, OrganizationNotFoundException, OrganizationStateException],
      idempotency_token: true

    # Creates a new mobile device access rule for the specified WorkMail
    # organization.
    json_operation create_mobile_device_access_rule, "CreateMobileDeviceAccessRule", ::AWS::WorkMail::CreateMobileDeviceAccessRuleRequest, ::AWS::WorkMail::CreateMobileDeviceAccessRuleResponse,
      errors: [InvalidParameterException, LimitExceededException, OrganizationNotFoundException, OrganizationStateException],
      idempotency_token: true

    # Creates a new WorkMail organization. Optionally, you can choose to
    # associate an existing AWS Directory Service directory with your
    # organization. If an AWS Directory Service directory ID is specified,
    # the organization alias must match the directory alias. If you choose
    # not to associate an existing directory with your organization, then we
    # create a new WorkMail directory for you. For more information, see
    # [Adding an
    # organization](https://docs.aws.amazon.com/workmail/latest/adminguide/add_new_organization.html)
    # in the *WorkMail Administrator Guide*.
    #
    # You can associate multiple email domains with an organization, then
    # choose your default email domain from the WorkMail console. You can
    # also associate a domain that is managed in an Amazon Route 53 public
    # hosted zone. For more information, see [Adding a
    # domain](https://docs.aws.amazon.com/workmail/latest/adminguide/add_domain.html)
    # and [Choosing the default
    # domain](https://docs.aws.amazon.com/workmail/latest/adminguide/default_domain.html)
    # in the *WorkMail Administrator Guide*.
    #
    # Optionally, you can use a customer managed key from AWS Key Management
    # Service (AWS KMS) to encrypt email for your organization. If you don't
    # associate an AWS KMS key, WorkMail creates a default, AWS managed key
    # for you.
    json_operation create_organization, "CreateOrganization", ::AWS::WorkMail::CreateOrganizationRequest, ::AWS::WorkMail::CreateOrganizationResponse,
      errors: [DirectoryInUseException, DirectoryUnavailableException, InvalidParameterException, LimitExceededException, NameAvailabilityException],
      idempotency_token: true

    # Creates a new WorkMail resource.
    json_operation create_resource, "CreateResource", ::AWS::WorkMail::CreateResourceRequest, ::AWS::WorkMail::CreateResourceResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, InvalidParameterException, NameAvailabilityException, OrganizationNotFoundException, OrganizationStateException, ReservedNameException, UnsupportedOperationException]

    # Creates a user who can be used in WorkMail by calling the
    # RegisterToWorkMail operation.
    json_operation create_user, "CreateUser", ::AWS::WorkMail::CreateUserRequest, ::AWS::WorkMail::CreateUserResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, InvalidParameterException, InvalidPasswordException, NameAvailabilityException, OrganizationNotFoundException, OrganizationStateException, ReservedNameException, UnsupportedOperationException]

    # Deletes an access control rule for the specified WorkMail
    # organization.
    #
    # **Note:**
    #
    # Deleting already deleted and non-existing rules does not produce an
    # error. In those cases, the service sends back an HTTP 200 response
    # with an empty HTTP body.
    json_operation delete_access_control_rule, "DeleteAccessControlRule", ::AWS::WorkMail::DeleteAccessControlRuleRequest, ::AWS::WorkMail::DeleteAccessControlRuleResponse,
      errors: [OrganizationNotFoundException, OrganizationStateException]

    # Remove one or more specified aliases from a set of aliases for a given
    # user.
    json_operation delete_alias, "DeleteAlias", ::AWS::WorkMail::DeleteAliasRequest, ::AWS::WorkMail::DeleteAliasResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes the `AvailabilityConfiguration` for the given WorkMail
    # organization and domain.
    json_operation delete_availability_configuration, "DeleteAvailabilityConfiguration", ::AWS::WorkMail::DeleteAvailabilityConfigurationRequest, ::AWS::WorkMail::DeleteAvailabilityConfigurationResponse,
      errors: [OrganizationNotFoundException, OrganizationStateException]

    # Deletes the email monitoring configuration for a specified
    # organization.
    json_operation delete_email_monitoring_configuration, "DeleteEmailMonitoringConfiguration", ::AWS::WorkMail::DeleteEmailMonitoringConfigurationRequest, ::AWS::WorkMail::DeleteEmailMonitoringConfigurationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes a group from WorkMail.
    json_operation delete_group, "DeleteGroup", ::AWS::WorkMail::DeleteGroupRequest, ::AWS::WorkMail::DeleteGroupResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Deletes the IAM Identity Center application from WorkMail. This action
    # does not affect the authentication settings for any WorkMail
    # organizations.
    json_operation delete_identity_center_application, "DeleteIdentityCenterApplication", ::AWS::WorkMail::DeleteIdentityCenterApplicationRequest, ::AWS::WorkMail::DeleteIdentityCenterApplicationResponse,
      errors: [InvalidParameterException, OrganizationStateException]

    # Disables the integration between IdC and WorkMail. Authentication will
    # continue with the directory as it was before the IdC integration. You
    # might have to reset your directory passwords and reconfigure your
    # desktop and mobile email clients.
    json_operation delete_identity_provider_configuration, "DeleteIdentityProviderConfiguration", ::AWS::WorkMail::DeleteIdentityProviderConfigurationRequest, ::AWS::WorkMail::DeleteIdentityProviderConfigurationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes an impersonation role for the given WorkMail organization.
    json_operation delete_impersonation_role, "DeleteImpersonationRole", ::AWS::WorkMail::DeleteImpersonationRoleRequest, ::AWS::WorkMail::DeleteImpersonationRoleResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes permissions granted to a member (user or group).
    json_operation delete_mailbox_permissions, "DeleteMailboxPermissions", ::AWS::WorkMail::DeleteMailboxPermissionsRequest, ::AWS::WorkMail::DeleteMailboxPermissionsResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes the mobile device access override for the given WorkMail
    # organization, user, and device.
    #
    # **Note:**
    #
    # Deleting already deleted and non-existing overrides does not produce
    # an error. In those cases, the service sends back an HTTP 200 response
    # with an empty HTTP body.
    json_operation delete_mobile_device_access_override, "DeleteMobileDeviceAccessOverride", ::AWS::WorkMail::DeleteMobileDeviceAccessOverrideRequest, ::AWS::WorkMail::DeleteMobileDeviceAccessOverrideResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes a mobile device access rule for the specified WorkMail
    # organization.
    #
    # **Note:**
    #
    # Deleting already deleted and non-existing rules does not produce an
    # error. In those cases, the service sends back an HTTP 200 response
    # with an empty HTTP body.
    json_operation delete_mobile_device_access_rule, "DeleteMobileDeviceAccessRule", ::AWS::WorkMail::DeleteMobileDeviceAccessRuleRequest, ::AWS::WorkMail::DeleteMobileDeviceAccessRuleResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes an WorkMail organization and all underlying AWS resources
    # managed by WorkMail as part of the organization. You can choose
    # whether to delete the associated directory. For more information, see
    # [Removing an
    # organization](https://docs.aws.amazon.com/workmail/latest/adminguide/remove_organization.html)
    # in the *WorkMail Administrator Guide*.
    json_operation delete_organization, "DeleteOrganization", ::AWS::WorkMail::DeleteOrganizationRequest, ::AWS::WorkMail::DeleteOrganizationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException],
      idempotency_token: true

    # Deletes the Personal Access Token from the provided WorkMail
    # Organization.
    json_operation delete_personal_access_token, "DeletePersonalAccessToken", ::AWS::WorkMail::DeletePersonalAccessTokenRequest, ::AWS::WorkMail::DeletePersonalAccessTokenResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes the specified resource.
    json_operation delete_resource, "DeleteResource", ::AWS::WorkMail::DeleteResourceRequest, ::AWS::WorkMail::DeleteResourceResponse,
      errors: [EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Deletes the specified retention policy from the specified
    # organization.
    json_operation delete_retention_policy, "DeleteRetentionPolicy", ::AWS::WorkMail::DeleteRetentionPolicyRequest, ::AWS::WorkMail::DeleteRetentionPolicyResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Deletes a user from WorkMail and all subsequent systems. Before you
    # can delete a user, the user state must be `DISABLED`. Use the
    # DescribeUser action to confirm the user state.
    #
    # Deleting a user is permanent and cannot be undone. WorkMail archives
    # user mailboxes for 30 days before they are permanently removed.
    json_operation delete_user, "DeleteUser", ::AWS::WorkMail::DeleteUserRequest, ::AWS::WorkMail::DeleteUserResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Mark a user, group, or resource as no longer used in WorkMail. This
    # action disassociates the mailbox and schedules it for clean-up.
    # WorkMail keeps mailboxes for 30 days before they are permanently
    # removed. The functionality in the console is *Disable*.
    json_operation deregister_from_work_mail, "DeregisterFromWorkMail", ::AWS::WorkMail::DeregisterFromWorkMailRequest, ::AWS::WorkMail::DeregisterFromWorkMailResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Removes a domain from WorkMail, stops email routing to WorkMail, and
    # removes the authorization allowing WorkMail use. SES keeps the domain
    # because other applications may use it. You must first remove any email
    # address used by WorkMail entities before you remove the domain.
    json_operation deregister_mail_domain, "DeregisterMailDomain", ::AWS::WorkMail::DeregisterMailDomainRequest, ::AWS::WorkMail::DeregisterMailDomainResponse,
      errors: [InvalidCustomSesConfigurationException, InvalidParameterException, MailDomainInUseException, OrganizationNotFoundException, OrganizationStateException]

    # Describes the current email monitoring configuration for a specified
    # organization.
    json_operation describe_email_monitoring_configuration, "DescribeEmailMonitoringConfiguration", ::AWS::WorkMail::DescribeEmailMonitoringConfigurationRequest, ::AWS::WorkMail::DescribeEmailMonitoringConfigurationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Returns basic details about an entity in WorkMail.
    json_operation describe_entity, "DescribeEntity", ::AWS::WorkMail::DescribeEntityRequest, ::AWS::WorkMail::DescribeEntityResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Returns the data available for the group.
    json_operation describe_group, "DescribeGroup", ::AWS::WorkMail::DescribeGroupRequest, ::AWS::WorkMail::DescribeGroupResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Returns detailed information on the current IdC setup for the WorkMail
    # organization.
    json_operation describe_identity_provider_configuration, "DescribeIdentityProviderConfiguration", ::AWS::WorkMail::DescribeIdentityProviderConfigurationRequest, ::AWS::WorkMail::DescribeIdentityProviderConfigurationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Lists the settings in a DMARC policy for a specified organization.
    json_operation describe_inbound_dmarc_settings, "DescribeInboundDmarcSettings", ::AWS::WorkMail::DescribeInboundDmarcSettingsRequest, ::AWS::WorkMail::DescribeInboundDmarcSettingsResponse,
      errors: [OrganizationNotFoundException, OrganizationStateException]

    # Describes the current status of a mailbox export job.
    json_operation describe_mailbox_export_job, "DescribeMailboxExportJob", ::AWS::WorkMail::DescribeMailboxExportJobRequest, ::AWS::WorkMail::DescribeMailboxExportJobResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Provides more information regarding a given organization based on its
    # identifier.
    json_operation describe_organization, "DescribeOrganization", ::AWS::WorkMail::DescribeOrganizationRequest, ::AWS::WorkMail::DescribeOrganizationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException]

    # Returns the data available for the resource.
    json_operation describe_resource, "DescribeResource", ::AWS::WorkMail::DescribeResourceRequest, ::AWS::WorkMail::DescribeResourceResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException],
      traits: {response_contains_sensitive: true}

    # Provides information regarding the user.
    json_operation describe_user, "DescribeUser", ::AWS::WorkMail::DescribeUserRequest, ::AWS::WorkMail::DescribeUserResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException],
      traits: {response_contains_sensitive: true}

    # Removes a member from the resource's set of delegates.
    json_operation disassociate_delegate_from_resource, "DisassociateDelegateFromResource", ::AWS::WorkMail::DisassociateDelegateFromResourceRequest, ::AWS::WorkMail::DisassociateDelegateFromResourceResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Removes a member from a group.
    json_operation disassociate_member_from_group, "DisassociateMemberFromGroup", ::AWS::WorkMail::DisassociateMemberFromGroupRequest, ::AWS::WorkMail::DisassociateMemberFromGroupResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Gets the effects of an organization's access control rules as they
    # apply to a specified IPv4 address, access protocol action, and user ID
    # or impersonation role ID. You must provide either the user ID or
    # impersonation role ID. Impersonation role ID can only be used with
    # Action EWS.
    json_operation get_access_control_effect, "GetAccessControlEffect", ::AWS::WorkMail::GetAccessControlEffectRequest, ::AWS::WorkMail::GetAccessControlEffectResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Gets the default retention policy details for the specified
    # organization.
    json_operation get_default_retention_policy, "GetDefaultRetentionPolicy", ::AWS::WorkMail::GetDefaultRetentionPolicyRequest, ::AWS::WorkMail::GetDefaultRetentionPolicyResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Gets the impersonation role details for the given WorkMail
    # organization.
    json_operation get_impersonation_role, "GetImpersonationRole", ::AWS::WorkMail::GetImpersonationRoleRequest, ::AWS::WorkMail::GetImpersonationRoleResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Tests whether the given impersonation role can impersonate a target
    # user.
    json_operation get_impersonation_role_effect, "GetImpersonationRoleEffect", ::AWS::WorkMail::GetImpersonationRoleEffectRequest, ::AWS::WorkMail::GetImpersonationRoleEffectResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Requests a user's mailbox details for a specified organization and
    # user.
    json_operation get_mailbox_details, "GetMailboxDetails", ::AWS::WorkMail::GetMailboxDetailsRequest, ::AWS::WorkMail::GetMailboxDetailsResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Gets details for a mail domain, including domain records required to
    # configure your domain with recommended security.
    json_operation get_mail_domain, "GetMailDomain", ::AWS::WorkMail::GetMailDomainRequest, ::AWS::WorkMail::GetMailDomainResponse,
      errors: [InvalidParameterException, MailDomainNotFoundException, OrganizationNotFoundException, OrganizationStateException]

    # Simulates the effect of the mobile device access rules for the given
    # attributes of a sample access event. Use this method to test the
    # effects of the current set of mobile device access rules for the
    # WorkMail organization for a particular user's attributes.
    json_operation get_mobile_device_access_effect, "GetMobileDeviceAccessEffect", ::AWS::WorkMail::GetMobileDeviceAccessEffectRequest, ::AWS::WorkMail::GetMobileDeviceAccessEffectResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Gets the mobile device access override for the given WorkMail
    # organization, user, and device.
    json_operation get_mobile_device_access_override, "GetMobileDeviceAccessOverride", ::AWS::WorkMail::GetMobileDeviceAccessOverrideRequest, ::AWS::WorkMail::GetMobileDeviceAccessOverrideResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Requests details of a specific Personal Access Token within the
    # WorkMail organization.
    json_operation get_personal_access_token_metadata, "GetPersonalAccessTokenMetadata", ::AWS::WorkMail::GetPersonalAccessTokenMetadataRequest, ::AWS::WorkMail::GetPersonalAccessTokenMetadataResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Lists the access control rules for the specified organization.
    json_operation list_access_control_rules, "ListAccessControlRules", ::AWS::WorkMail::ListAccessControlRulesRequest, ::AWS::WorkMail::ListAccessControlRulesResponse,
      errors: [OrganizationNotFoundException, OrganizationStateException]

    # Creates a paginated call to list the aliases associated with a given
    # entity.
    json_operation list_aliases, "ListAliases", ::AWS::WorkMail::ListAliasesRequest, ::AWS::WorkMail::ListAliasesResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # List all the `AvailabilityConfiguration`'s for the given WorkMail
    # organization.
    json_operation list_availability_configurations, "ListAvailabilityConfigurations", ::AWS::WorkMail::ListAvailabilityConfigurationsRequest, ::AWS::WorkMail::ListAvailabilityConfigurationsResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Returns an overview of the members of a group. Users and groups can be
    # members of a group.
    json_operation list_group_members, "ListGroupMembers", ::AWS::WorkMail::ListGroupMembersRequest, ::AWS::WorkMail::ListGroupMembersResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Returns summaries of the organization's groups.
    json_operation list_groups, "ListGroups", ::AWS::WorkMail::ListGroupsRequest, ::AWS::WorkMail::ListGroupsResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Returns all the groups to which an entity belongs.
    json_operation list_groups_for_entity, "ListGroupsForEntity", ::AWS::WorkMail::ListGroupsForEntityRequest, ::AWS::WorkMail::ListGroupsForEntityResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Lists all the impersonation roles for the given WorkMail organization.
    json_operation list_impersonation_roles, "ListImpersonationRoles", ::AWS::WorkMail::ListImpersonationRolesRequest, ::AWS::WorkMail::ListImpersonationRolesResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Lists the mailbox export jobs started for the specified organization
    # within the last seven days.
    json_operation list_mailbox_export_jobs, "ListMailboxExportJobs", ::AWS::WorkMail::ListMailboxExportJobsRequest, ::AWS::WorkMail::ListMailboxExportJobsResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Lists the mailbox permissions associated with a user, group, or
    # resource mailbox.
    json_operation list_mailbox_permissions, "ListMailboxPermissions", ::AWS::WorkMail::ListMailboxPermissionsRequest, ::AWS::WorkMail::ListMailboxPermissionsResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Lists the mail domains in a given WorkMail organization.
    json_operation list_mail_domains, "ListMailDomains", ::AWS::WorkMail::ListMailDomainsRequest, ::AWS::WorkMail::ListMailDomainsResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Lists all the mobile device access overrides for any given combination
    # of WorkMail organization, user, or device.
    json_operation list_mobile_device_access_overrides, "ListMobileDeviceAccessOverrides", ::AWS::WorkMail::ListMobileDeviceAccessOverridesRequest, ::AWS::WorkMail::ListMobileDeviceAccessOverridesResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Lists the mobile device access rules for the specified WorkMail
    # organization.
    json_operation list_mobile_device_access_rules, "ListMobileDeviceAccessRules", ::AWS::WorkMail::ListMobileDeviceAccessRulesRequest, ::AWS::WorkMail::ListMobileDeviceAccessRulesResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Returns summaries of the customer's organizations.
    json_operation list_organizations, "ListOrganizations", ::AWS::WorkMail::ListOrganizationsRequest, ::AWS::WorkMail::ListOrganizationsResponse,
      errors: [InvalidParameterException]

    # Returns a summary of your Personal Access Tokens.
    json_operation list_personal_access_tokens, "ListPersonalAccessTokens", ::AWS::WorkMail::ListPersonalAccessTokensRequest, ::AWS::WorkMail::ListPersonalAccessTokensResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Lists the delegates associated with a resource. Users and groups can
    # be resource delegates and answer requests on behalf of the resource.
    json_operation list_resource_delegates, "ListResourceDelegates", ::AWS::WorkMail::ListResourceDelegatesRequest, ::AWS::WorkMail::ListResourceDelegatesResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Returns summaries of the organization's resources.
    json_operation list_resources, "ListResources", ::AWS::WorkMail::ListResourcesRequest, ::AWS::WorkMail::ListResourcesResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException],
      traits: {response_contains_sensitive: true}

    # Lists the tags applied to an WorkMail organization resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::WorkMail::ListTagsForResourceRequest, ::AWS::WorkMail::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # Returns summaries of the organization's users.
    json_operation list_users, "ListUsers", ::AWS::WorkMail::ListUsersRequest, ::AWS::WorkMail::ListUsersResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Adds a new access control rule for the specified organization. The
    # rule allows or denies access to the organization for the specified
    # IPv4 addresses, access protocol actions, user IDs and impersonation
    # IDs. Adding a new rule with the same name as an existing rule replaces
    # the older rule.
    json_operation put_access_control_rule, "PutAccessControlRule", ::AWS::WorkMail::PutAccessControlRuleRequest, ::AWS::WorkMail::PutAccessControlRuleResponse,
      errors: [EntityNotFoundException, InvalidParameterException, LimitExceededException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Creates or updates the email monitoring configuration for a specified
    # organization.
    json_operation put_email_monitoring_configuration, "PutEmailMonitoringConfiguration", ::AWS::WorkMail::PutEmailMonitoringConfigurationRequest, ::AWS::WorkMail::PutEmailMonitoringConfigurationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Enables integration between IAM Identity Center (IdC) and WorkMail to
    # proxy authentication requests for mailbox users. You can connect your
    # IdC directory or your external directory to WorkMail through IdC and
    # manage access to WorkMail mailboxes in a single place. For enhanced
    # protection, you could enable Multifactor Authentication (MFA) and
    # Personal Access Tokens.
    json_operation put_identity_provider_configuration, "PutIdentityProviderConfiguration", ::AWS::WorkMail::PutIdentityProviderConfigurationRequest, ::AWS::WorkMail::PutIdentityProviderConfigurationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Enables or disables a DMARC policy for a given organization.
    json_operation put_inbound_dmarc_settings, "PutInboundDmarcSettings", ::AWS::WorkMail::PutInboundDmarcSettingsRequest, ::AWS::WorkMail::PutInboundDmarcSettingsResponse,
      errors: [OrganizationNotFoundException, OrganizationStateException]

    # Sets permissions for a user, group, or resource. This replaces any
    # pre-existing permissions.
    json_operation put_mailbox_permissions, "PutMailboxPermissions", ::AWS::WorkMail::PutMailboxPermissionsRequest, ::AWS::WorkMail::PutMailboxPermissionsResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Creates or updates a mobile device access override for the given
    # WorkMail organization, user, and device.
    json_operation put_mobile_device_access_override, "PutMobileDeviceAccessOverride", ::AWS::WorkMail::PutMobileDeviceAccessOverrideRequest, ::AWS::WorkMail::PutMobileDeviceAccessOverrideResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Puts a retention policy to the specified organization.
    json_operation put_retention_policy, "PutRetentionPolicy", ::AWS::WorkMail::PutRetentionPolicyRequest, ::AWS::WorkMail::PutRetentionPolicyResponse,
      errors: [InvalidParameterException, LimitExceededException, OrganizationNotFoundException, OrganizationStateException]

    # Registers a new domain in WorkMail and SES, and configures it for use
    # by WorkMail. Emails received by SES for this domain are routed to the
    # specified WorkMail organization, and WorkMail has permanent permission
    # to use the specified domain for sending your users' emails.
    json_operation register_mail_domain, "RegisterMailDomain", ::AWS::WorkMail::RegisterMailDomainRequest, ::AWS::WorkMail::RegisterMailDomainResponse,
      errors: [InvalidParameterException, LimitExceededException, MailDomainInUseException, OrganizationNotFoundException, OrganizationStateException],
      idempotency_token: true

    # Registers an existing and disabled user, group, or resource for
    # WorkMail use by associating a mailbox and calendaring capabilities. It
    # performs no change if the user, group, or resource is enabled and
    # fails if the user, group, or resource is deleted. This operation
    # results in the accumulation of costs. For more information, see
    # [Pricing](https://aws.amazon.com/workmail/pricing). The equivalent
    # console functionality for this operation is *Enable*.
    #
    # Users can either be created by calling the CreateUser API operation or
    # they can be synchronized from your directory. For more information,
    # see DeregisterFromWorkMail.
    json_operation register_to_work_mail, "RegisterToWorkMail", ::AWS::WorkMail::RegisterToWorkMailRequest, ::AWS::WorkMail::RegisterToWorkMailResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EmailAddressInUseException, EntityAlreadyRegisteredException, EntityNotFoundException, EntityStateException, InvalidParameterException, MailDomainNotFoundException, MailDomainStateException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Allows the administrator to reset the password for a user.
    json_operation reset_password, "ResetPassword", ::AWS::WorkMail::ResetPasswordRequest, ::AWS::WorkMail::ResetPasswordResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EntityNotFoundException, EntityStateException, InvalidParameterException, InvalidPasswordException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Starts a mailbox export job to export MIME-format email messages and
    # calendar items from the specified mailbox to the specified Amazon
    # Simple Storage Service (Amazon S3) bucket. For more information, see
    # [Exporting mailbox
    # content](https://docs.aws.amazon.com/workmail/latest/adminguide/mail-export.html)
    # in the *WorkMail Administrator Guide*.
    json_operation start_mailbox_export_job, "StartMailboxExportJob", ::AWS::WorkMail::StartMailboxExportJobRequest, ::AWS::WorkMail::StartMailboxExportJobResponse,
      errors: [EntityNotFoundException, InvalidParameterException, LimitExceededException, OrganizationNotFoundException, OrganizationStateException],
      idempotency_token: true

    # Applies the specified tags to the specified WorkMailorganization
    # resource.
    json_operation tag_resource, "TagResource", ::AWS::WorkMail::TagResourceRequest, ::AWS::WorkMail::TagResourceResponse,
      errors: [InvalidParameterException, OrganizationStateException, ResourceNotFoundException, TooManyTagsException]

    # Performs a test on an availability provider to ensure that access is
    # allowed. For EWS, it verifies the provided credentials can be used to
    # successfully log in. For Lambda, it verifies that the Lambda function
    # can be invoked and that the resource access policy was configured to
    # deny anonymous access. An anonymous invocation is one done without
    # providing either a `SourceArn` or `SourceAccount` header.
    #
    # **Note:**
    #
    # The request must contain either one provider definition (`EwsProvider`
    # or `LambdaProvider`) or the `DomainName` parameter. If the
    # `DomainName` parameter is provided, the configuration stored under the
    # `DomainName` will be tested.
    json_operation test_availability_configuration, "TestAvailabilityConfiguration", ::AWS::WorkMail::TestAvailabilityConfigurationRequest, ::AWS::WorkMail::TestAvailabilityConfigurationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Untags the specified tags from the specified WorkMail organization
    # resource.
    json_operation untag_resource, "UntagResource", ::AWS::WorkMail::UntagResourceRequest, ::AWS::WorkMail::UntagResourceResponse,
      errors: [ResourceNotFoundException]

    # Updates an existing `AvailabilityConfiguration` for the given WorkMail
    # organization and domain.
    json_operation update_availability_configuration, "UpdateAvailabilityConfiguration", ::AWS::WorkMail::UpdateAvailabilityConfigurationRequest, ::AWS::WorkMail::UpdateAvailabilityConfigurationResponse,
      errors: [InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Updates the default mail domain for an organization. The default mail
    # domain is used by the WorkMail AWS Console to suggest an email address
    # when enabling a mail user. You can only have one default domain.
    json_operation update_default_mail_domain, "UpdateDefaultMailDomain", ::AWS::WorkMail::UpdateDefaultMailDomainRequest, ::AWS::WorkMail::UpdateDefaultMailDomainResponse,
      errors: [InvalidParameterException, MailDomainNotFoundException, MailDomainStateException, OrganizationNotFoundException, OrganizationStateException]

    # Updates attributes in a group.
    json_operation update_group, "UpdateGroup", ::AWS::WorkMail::UpdateGroupRequest, ::AWS::WorkMail::UpdateGroupResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Updates an impersonation role for the given WorkMail organization.
    json_operation update_impersonation_role, "UpdateImpersonationRole", ::AWS::WorkMail::UpdateImpersonationRoleRequest, ::AWS::WorkMail::UpdateImpersonationRoleResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, LimitExceededException, OrganizationNotFoundException, OrganizationStateException, ResourceNotFoundException]

    # Updates a user's current mailbox quota for a specified organization
    # and user.
    json_operation update_mailbox_quota, "UpdateMailboxQuota", ::AWS::WorkMail::UpdateMailboxQuotaRequest, ::AWS::WorkMail::UpdateMailboxQuotaResponse,
      errors: [EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Updates a mobile device access rule for the specified WorkMail
    # organization.
    json_operation update_mobile_device_access_rule, "UpdateMobileDeviceAccessRule", ::AWS::WorkMail::UpdateMobileDeviceAccessRuleRequest, ::AWS::WorkMail::UpdateMobileDeviceAccessRuleResponse,
      errors: [EntityNotFoundException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException]

    # Updates the primary email for a user, group, or resource. The current
    # email is moved into the list of aliases (or swapped between an
    # existing alias and the current primary email), and the email provided
    # in the input is promoted as the primary.
    json_operation update_primary_email_address, "UpdatePrimaryEmailAddress", ::AWS::WorkMail::UpdatePrimaryEmailAddressRequest, ::AWS::WorkMail::UpdatePrimaryEmailAddressResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EmailAddressInUseException, EntityNotFoundException, EntityStateException, InvalidParameterException, MailDomainNotFoundException, MailDomainStateException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Updates data for the resource. To have the latest information, it must
    # be preceded by a DescribeResource call. The dataset in the request
    # should be the one expected when performing another `DescribeResource`
    # call.
    json_operation update_resource, "UpdateResource", ::AWS::WorkMail::UpdateResourceRequest, ::AWS::WorkMail::UpdateResourceResponse,
      errors: [DirectoryUnavailableException, EmailAddressInUseException, EntityNotFoundException, EntityStateException, InvalidConfigurationException, InvalidParameterException, MailDomainNotFoundException, MailDomainStateException, NameAvailabilityException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    # Updates data for the user. To have the latest information, it must be
    # preceded by a DescribeUser call. The dataset in the request should be
    # the one expected when performing another `DescribeUser` call.
    json_operation update_user, "UpdateUser", ::AWS::WorkMail::UpdateUserRequest, ::AWS::WorkMail::UpdateUserResponse,
      errors: [DirectoryServiceAuthenticationFailedException, DirectoryUnavailableException, EntityNotFoundException, EntityStateException, InvalidParameterException, OrganizationNotFoundException, OrganizationStateException, UnsupportedOperationException]

    def list_aliases_pages(input : ListAliasesRequest) : ::Iterator(ListAliasesResponse)
      Paginators::ListAliases.new(self, input)
    end

    define_kwargs_overload(:list_aliases_pages, ListAliasesRequest, ::Iterator(ListAliasesResponse))

    def list_aliases_each_item(input : ListAliasesRequest) : ::Iterator(::String)
      list_aliases_pages(input).flat_map do |page|
        page.aliases || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aliases_each_item, ListAliasesRequest, ::Iterator(::String))

    def list_availability_configurations_pages(input : ListAvailabilityConfigurationsRequest) : ::Iterator(ListAvailabilityConfigurationsResponse)
      Paginators::ListAvailabilityConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_availability_configurations_pages, ListAvailabilityConfigurationsRequest, ::Iterator(ListAvailabilityConfigurationsResponse))

    def list_availability_configurations_each_item(input : ListAvailabilityConfigurationsRequest) : ::Iterator(AvailabilityConfiguration)
      list_availability_configurations_pages(input).flat_map do |page|
        page.availability_configurations || ::Array(AvailabilityConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_availability_configurations_each_item, ListAvailabilityConfigurationsRequest, ::Iterator(AvailabilityConfiguration))

    def list_group_members_pages(input : ListGroupMembersRequest) : ::Iterator(ListGroupMembersResponse)
      Paginators::ListGroupMembers.new(self, input)
    end

    define_kwargs_overload(:list_group_members_pages, ListGroupMembersRequest, ::Iterator(ListGroupMembersResponse))

    def list_group_members_each_item(input : ListGroupMembersRequest) : ::Iterator(Member)
      list_group_members_pages(input).flat_map do |page|
        page.members || ::Array(Member?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_group_members_each_item, ListGroupMembersRequest, ::Iterator(Member))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(Group)
      list_groups_pages(input).flat_map do |page|
        page.groups || ::Array(Group?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(Group))

    def list_groups_for_entity_pages(input : ListGroupsForEntityRequest) : ::Iterator(ListGroupsForEntityResponse)
      Paginators::ListGroupsForEntity.new(self, input)
    end

    define_kwargs_overload(:list_groups_for_entity_pages, ListGroupsForEntityRequest, ::Iterator(ListGroupsForEntityResponse))

    def list_groups_for_entity_each_item(input : ListGroupsForEntityRequest) : ::Iterator(GroupIdentifier)
      list_groups_for_entity_pages(input).flat_map do |page|
        page.groups || ::Array(GroupIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_for_entity_each_item, ListGroupsForEntityRequest, ::Iterator(GroupIdentifier))

    def list_impersonation_roles_pages(input : ListImpersonationRolesRequest) : ::Iterator(ListImpersonationRolesResponse)
      Paginators::ListImpersonationRoles.new(self, input)
    end

    define_kwargs_overload(:list_impersonation_roles_pages, ListImpersonationRolesRequest, ::Iterator(ListImpersonationRolesResponse))

    def list_impersonation_roles_each_item(input : ListImpersonationRolesRequest) : ::Iterator(ImpersonationRole)
      list_impersonation_roles_pages(input).flat_map do |page|
        page.roles || ::Array(ImpersonationRole?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_impersonation_roles_each_item, ListImpersonationRolesRequest, ::Iterator(ImpersonationRole))

    def list_mailbox_export_jobs_pages(input : ListMailboxExportJobsRequest) : ::Iterator(ListMailboxExportJobsResponse)
      Paginators::ListMailboxExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_mailbox_export_jobs_pages, ListMailboxExportJobsRequest, ::Iterator(ListMailboxExportJobsResponse))

    def list_mailbox_export_jobs_each_item(input : ListMailboxExportJobsRequest) : ::Iterator(MailboxExportJob)
      list_mailbox_export_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(MailboxExportJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mailbox_export_jobs_each_item, ListMailboxExportJobsRequest, ::Iterator(MailboxExportJob))

    def list_mailbox_permissions_pages(input : ListMailboxPermissionsRequest) : ::Iterator(ListMailboxPermissionsResponse)
      Paginators::ListMailboxPermissions.new(self, input)
    end

    define_kwargs_overload(:list_mailbox_permissions_pages, ListMailboxPermissionsRequest, ::Iterator(ListMailboxPermissionsResponse))

    def list_mailbox_permissions_each_item(input : ListMailboxPermissionsRequest) : ::Iterator(Permission)
      list_mailbox_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(Permission?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mailbox_permissions_each_item, ListMailboxPermissionsRequest, ::Iterator(Permission))

    def list_mail_domains_pages(input : ListMailDomainsRequest) : ::Iterator(ListMailDomainsResponse)
      Paginators::ListMailDomains.new(self, input)
    end

    define_kwargs_overload(:list_mail_domains_pages, ListMailDomainsRequest, ::Iterator(ListMailDomainsResponse))

    def list_mail_domains_each_item(input : ListMailDomainsRequest) : ::Iterator(MailDomainSummary)
      list_mail_domains_pages(input).flat_map do |page|
        page.mail_domains || ::Array(MailDomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mail_domains_each_item, ListMailDomainsRequest, ::Iterator(MailDomainSummary))

    def list_mobile_device_access_overrides_pages(input : ListMobileDeviceAccessOverridesRequest) : ::Iterator(ListMobileDeviceAccessOverridesResponse)
      Paginators::ListMobileDeviceAccessOverrides.new(self, input)
    end

    define_kwargs_overload(:list_mobile_device_access_overrides_pages, ListMobileDeviceAccessOverridesRequest, ::Iterator(ListMobileDeviceAccessOverridesResponse))

    def list_mobile_device_access_overrides_each_item(input : ListMobileDeviceAccessOverridesRequest) : ::Iterator(MobileDeviceAccessOverride)
      list_mobile_device_access_overrides_pages(input).flat_map do |page|
        page.overrides || ::Array(MobileDeviceAccessOverride?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mobile_device_access_overrides_each_item, ListMobileDeviceAccessOverridesRequest, ::Iterator(MobileDeviceAccessOverride))

    def list_organizations_pages(input : ListOrganizationsRequest) : ::Iterator(ListOrganizationsResponse)
      Paginators::ListOrganizations.new(self, input)
    end

    define_kwargs_overload(:list_organizations_pages, ListOrganizationsRequest, ::Iterator(ListOrganizationsResponse))

    def list_organizations_each_item(input : ListOrganizationsRequest) : ::Iterator(OrganizationSummary)
      list_organizations_pages(input).flat_map do |page|
        page.organization_summaries || ::Array(OrganizationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organizations_each_item, ListOrganizationsRequest, ::Iterator(OrganizationSummary))

    def list_personal_access_tokens_pages(input : ListPersonalAccessTokensRequest) : ::Iterator(ListPersonalAccessTokensResponse)
      Paginators::ListPersonalAccessTokens.new(self, input)
    end

    define_kwargs_overload(:list_personal_access_tokens_pages, ListPersonalAccessTokensRequest, ::Iterator(ListPersonalAccessTokensResponse))

    def list_personal_access_tokens_each_item(input : ListPersonalAccessTokensRequest) : ::Iterator(PersonalAccessTokenSummary)
      list_personal_access_tokens_pages(input).flat_map do |page|
        page.personal_access_token_summaries || ::Array(PersonalAccessTokenSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_personal_access_tokens_each_item, ListPersonalAccessTokensRequest, ::Iterator(PersonalAccessTokenSummary))

    def list_resource_delegates_pages(input : ListResourceDelegatesRequest) : ::Iterator(ListResourceDelegatesResponse)
      Paginators::ListResourceDelegates.new(self, input)
    end

    define_kwargs_overload(:list_resource_delegates_pages, ListResourceDelegatesRequest, ::Iterator(ListResourceDelegatesResponse))

    def list_resource_delegates_each_item(input : ListResourceDelegatesRequest) : ::Iterator(Delegate)
      list_resource_delegates_pages(input).flat_map do |page|
        page.delegates || ::Array(Delegate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_delegates_each_item, ListResourceDelegatesRequest, ::Iterator(Delegate))

    def list_resources_pages(input : ListResourcesRequest) : ::Iterator(ListResourcesResponse)
      Paginators::ListResources.new(self, input)
    end

    define_kwargs_overload(:list_resources_pages, ListResourcesRequest, ::Iterator(ListResourcesResponse))

    def list_resources_each_item(input : ListResourcesRequest) : ::Iterator(Resource)
      list_resources_pages(input).flat_map do |page|
        page.resources || ::Array(Resource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_each_item, ListResourcesRequest, ::Iterator(Resource))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(User)
      list_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(User))
    OPERATIONS = {
      {name: :associate_delegate_to_resource, input: AssociateDelegateToResourceRequest, output: AssociateDelegateToResourceResponse, kind: :request},
      {name: :associate_member_to_group, input: AssociateMemberToGroupRequest, output: AssociateMemberToGroupResponse, kind: :request},
      {name: :assume_impersonation_role, input: AssumeImpersonationRoleRequest, output: AssumeImpersonationRoleResponse, kind: :request},
      {name: :cancel_mailbox_export_job, input: CancelMailboxExportJobRequest, output: CancelMailboxExportJobResponse, kind: :request},
      {name: :create_alias, input: CreateAliasRequest, output: CreateAliasResponse, kind: :request},
      {name: :create_availability_configuration, input: CreateAvailabilityConfigurationRequest, output: CreateAvailabilityConfigurationResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :create_identity_center_application, input: CreateIdentityCenterApplicationRequest, output: CreateIdentityCenterApplicationResponse, kind: :request},
      {name: :create_impersonation_role, input: CreateImpersonationRoleRequest, output: CreateImpersonationRoleResponse, kind: :request},
      {name: :create_mobile_device_access_rule, input: CreateMobileDeviceAccessRuleRequest, output: CreateMobileDeviceAccessRuleResponse, kind: :request},
      {name: :create_organization, input: CreateOrganizationRequest, output: CreateOrganizationResponse, kind: :request},
      {name: :create_resource, input: CreateResourceRequest, output: CreateResourceResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :delete_access_control_rule, input: DeleteAccessControlRuleRequest, output: DeleteAccessControlRuleResponse, kind: :request},
      {name: :delete_alias, input: DeleteAliasRequest, output: DeleteAliasResponse, kind: :request},
      {name: :delete_availability_configuration, input: DeleteAvailabilityConfigurationRequest, output: DeleteAvailabilityConfigurationResponse, kind: :request},
      {name: :delete_email_monitoring_configuration, input: DeleteEmailMonitoringConfigurationRequest, output: DeleteEmailMonitoringConfigurationResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :delete_identity_center_application, input: DeleteIdentityCenterApplicationRequest, output: DeleteIdentityCenterApplicationResponse, kind: :request},
      {name: :delete_identity_provider_configuration, input: DeleteIdentityProviderConfigurationRequest, output: DeleteIdentityProviderConfigurationResponse, kind: :request},
      {name: :delete_impersonation_role, input: DeleteImpersonationRoleRequest, output: DeleteImpersonationRoleResponse, kind: :request},
      {name: :delete_mailbox_permissions, input: DeleteMailboxPermissionsRequest, output: DeleteMailboxPermissionsResponse, kind: :request},
      {name: :delete_mobile_device_access_override, input: DeleteMobileDeviceAccessOverrideRequest, output: DeleteMobileDeviceAccessOverrideResponse, kind: :request},
      {name: :delete_mobile_device_access_rule, input: DeleteMobileDeviceAccessRuleRequest, output: DeleteMobileDeviceAccessRuleResponse, kind: :request},
      {name: :delete_organization, input: DeleteOrganizationRequest, output: DeleteOrganizationResponse, kind: :request},
      {name: :delete_personal_access_token, input: DeletePersonalAccessTokenRequest, output: DeletePersonalAccessTokenResponse, kind: :request},
      {name: :delete_resource, input: DeleteResourceRequest, output: DeleteResourceResponse, kind: :request},
      {name: :delete_retention_policy, input: DeleteRetentionPolicyRequest, output: DeleteRetentionPolicyResponse, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: DeleteUserResponse, kind: :request},
      {name: :deregister_from_work_mail, input: DeregisterFromWorkMailRequest, output: DeregisterFromWorkMailResponse, kind: :request},
      {name: :deregister_mail_domain, input: DeregisterMailDomainRequest, output: DeregisterMailDomainResponse, kind: :request},
      {name: :describe_email_monitoring_configuration, input: DescribeEmailMonitoringConfigurationRequest, output: DescribeEmailMonitoringConfigurationResponse, kind: :request},
      {name: :describe_entity, input: DescribeEntityRequest, output: DescribeEntityResponse, kind: :request},
      {name: :describe_group, input: DescribeGroupRequest, output: DescribeGroupResponse, kind: :request},
      {name: :describe_identity_provider_configuration, input: DescribeIdentityProviderConfigurationRequest, output: DescribeIdentityProviderConfigurationResponse, kind: :request},
      {name: :describe_inbound_dmarc_settings, input: DescribeInboundDmarcSettingsRequest, output: DescribeInboundDmarcSettingsResponse, kind: :request},
      {name: :describe_mailbox_export_job, input: DescribeMailboxExportJobRequest, output: DescribeMailboxExportJobResponse, kind: :request},
      {name: :describe_organization, input: DescribeOrganizationRequest, output: DescribeOrganizationResponse, kind: :request},
      {name: :describe_resource, input: DescribeResourceRequest, output: DescribeResourceResponse, kind: :request},
      {name: :describe_user, input: DescribeUserRequest, output: DescribeUserResponse, kind: :request},
      {name: :disassociate_delegate_from_resource, input: DisassociateDelegateFromResourceRequest, output: DisassociateDelegateFromResourceResponse, kind: :request},
      {name: :disassociate_member_from_group, input: DisassociateMemberFromGroupRequest, output: DisassociateMemberFromGroupResponse, kind: :request},
      {name: :get_access_control_effect, input: GetAccessControlEffectRequest, output: GetAccessControlEffectResponse, kind: :request},
      {name: :get_default_retention_policy, input: GetDefaultRetentionPolicyRequest, output: GetDefaultRetentionPolicyResponse, kind: :request},
      {name: :get_impersonation_role, input: GetImpersonationRoleRequest, output: GetImpersonationRoleResponse, kind: :request},
      {name: :get_impersonation_role_effect, input: GetImpersonationRoleEffectRequest, output: GetImpersonationRoleEffectResponse, kind: :request},
      {name: :get_mailbox_details, input: GetMailboxDetailsRequest, output: GetMailboxDetailsResponse, kind: :request},
      {name: :get_mail_domain, input: GetMailDomainRequest, output: GetMailDomainResponse, kind: :request},
      {name: :get_mobile_device_access_effect, input: GetMobileDeviceAccessEffectRequest, output: GetMobileDeviceAccessEffectResponse, kind: :request},
      {name: :get_mobile_device_access_override, input: GetMobileDeviceAccessOverrideRequest, output: GetMobileDeviceAccessOverrideResponse, kind: :request},
      {name: :get_personal_access_token_metadata, input: GetPersonalAccessTokenMetadataRequest, output: GetPersonalAccessTokenMetadataResponse, kind: :request},
      {name: :list_access_control_rules, input: ListAccessControlRulesRequest, output: ListAccessControlRulesResponse, kind: :request},
      {name: :list_aliases, input: ListAliasesRequest, output: ListAliasesResponse, kind: :request},
      {name: :list_availability_configurations, input: ListAvailabilityConfigurationsRequest, output: ListAvailabilityConfigurationsResponse, kind: :request},
      {name: :list_group_members, input: ListGroupMembersRequest, output: ListGroupMembersResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_groups_for_entity, input: ListGroupsForEntityRequest, output: ListGroupsForEntityResponse, kind: :request},
      {name: :list_impersonation_roles, input: ListImpersonationRolesRequest, output: ListImpersonationRolesResponse, kind: :request},
      {name: :list_mailbox_export_jobs, input: ListMailboxExportJobsRequest, output: ListMailboxExportJobsResponse, kind: :request},
      {name: :list_mailbox_permissions, input: ListMailboxPermissionsRequest, output: ListMailboxPermissionsResponse, kind: :request},
      {name: :list_mail_domains, input: ListMailDomainsRequest, output: ListMailDomainsResponse, kind: :request},
      {name: :list_mobile_device_access_overrides, input: ListMobileDeviceAccessOverridesRequest, output: ListMobileDeviceAccessOverridesResponse, kind: :request},
      {name: :list_mobile_device_access_rules, input: ListMobileDeviceAccessRulesRequest, output: ListMobileDeviceAccessRulesResponse, kind: :request},
      {name: :list_organizations, input: ListOrganizationsRequest, output: ListOrganizationsResponse, kind: :request},
      {name: :list_personal_access_tokens, input: ListPersonalAccessTokensRequest, output: ListPersonalAccessTokensResponse, kind: :request},
      {name: :list_resource_delegates, input: ListResourceDelegatesRequest, output: ListResourceDelegatesResponse, kind: :request},
      {name: :list_resources, input: ListResourcesRequest, output: ListResourcesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :put_access_control_rule, input: PutAccessControlRuleRequest, output: PutAccessControlRuleResponse, kind: :request},
      {name: :put_email_monitoring_configuration, input: PutEmailMonitoringConfigurationRequest, output: PutEmailMonitoringConfigurationResponse, kind: :request},
      {name: :put_identity_provider_configuration, input: PutIdentityProviderConfigurationRequest, output: PutIdentityProviderConfigurationResponse, kind: :request},
      {name: :put_inbound_dmarc_settings, input: PutInboundDmarcSettingsRequest, output: PutInboundDmarcSettingsResponse, kind: :request},
      {name: :put_mailbox_permissions, input: PutMailboxPermissionsRequest, output: PutMailboxPermissionsResponse, kind: :request},
      {name: :put_mobile_device_access_override, input: PutMobileDeviceAccessOverrideRequest, output: PutMobileDeviceAccessOverrideResponse, kind: :request},
      {name: :put_retention_policy, input: PutRetentionPolicyRequest, output: PutRetentionPolicyResponse, kind: :request},
      {name: :register_mail_domain, input: RegisterMailDomainRequest, output: RegisterMailDomainResponse, kind: :request},
      {name: :register_to_work_mail, input: RegisterToWorkMailRequest, output: RegisterToWorkMailResponse, kind: :request},
      {name: :reset_password, input: ResetPasswordRequest, output: ResetPasswordResponse, kind: :request},
      {name: :start_mailbox_export_job, input: StartMailboxExportJobRequest, output: StartMailboxExportJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :test_availability_configuration, input: TestAvailabilityConfigurationRequest, output: TestAvailabilityConfigurationResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_availability_configuration, input: UpdateAvailabilityConfigurationRequest, output: UpdateAvailabilityConfigurationResponse, kind: :request},
      {name: :update_default_mail_domain, input: UpdateDefaultMailDomainRequest, output: UpdateDefaultMailDomainResponse, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: UpdateGroupResponse, kind: :request},
      {name: :update_impersonation_role, input: UpdateImpersonationRoleRequest, output: UpdateImpersonationRoleResponse, kind: :request},
      {name: :update_mailbox_quota, input: UpdateMailboxQuotaRequest, output: UpdateMailboxQuotaResponse, kind: :request},
      {name: :update_mobile_device_access_rule, input: UpdateMobileDeviceAccessRuleRequest, output: UpdateMobileDeviceAccessRuleResponse, kind: :request},
      {name: :update_primary_email_address, input: UpdatePrimaryEmailAddressRequest, output: UpdatePrimaryEmailAddressResponse, kind: :request},
      {name: :update_resource, input: UpdateResourceRequest, output: UpdateResourceResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
    }
  end
end
