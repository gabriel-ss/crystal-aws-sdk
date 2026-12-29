require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::FMS
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSFMS_20180101", "fms", config, sdk_id: "FMS")
    end

    # Sets a Firewall Manager default administrator account. The Firewall
    # Manager default administrator account can manage third-party firewalls
    # and has full administrative scope that allows administration of all
    # policy types, accounts, organizational units, and Regions. This
    # account must be a member account of the organization in Organizations
    # whose resources you want to protect.
    #
    # For information about working with Firewall Manager administrator
    # accounts, see [Managing Firewall Manager
    # administrators](https://docs.aws.amazon.com/organizations/latest/userguide/fms-administrators.html)
    # in the *Firewall Manager Developer Guide*.
    cbor_operation associate_admin_account, "AssociateAdminAccount", ::AWS::FMS::AssociateAdminAccountRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Sets the Firewall Manager policy administrator as a tenant
    # administrator of a third-party firewall service. A tenant is an
    # instance of the third-party firewall service that's associated with
    # your Amazon Web Services customer account.
    cbor_operation associate_third_party_firewall, "AssociateThirdPartyFirewall", ::AWS::FMS::AssociateThirdPartyFirewallRequest, ::AWS::FMS::AssociateThirdPartyFirewallResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Associate resources to a Firewall Manager resource set.
    cbor_operation batch_associate_resource, "BatchAssociateResource", ::AWS::FMS::BatchAssociateResourceRequest, ::AWS::FMS::BatchAssociateResourceResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Disassociates resources from a Firewall Manager resource set.
    cbor_operation batch_disassociate_resource, "BatchDisassociateResource", ::AWS::FMS::BatchDisassociateResourceRequest, ::AWS::FMS::BatchDisassociateResourceResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Permanently deletes an Firewall Manager applications list.
    cbor_operation delete_apps_list, "DeleteAppsList", ::AWS::FMS::DeleteAppsListRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Deletes an Firewall Manager association with the IAM role and the
    # Amazon Simple Notification Service (SNS) topic that is used to record
    # Firewall Manager SNS logs.
    cbor_operation delete_notification_channel, "DeleteNotificationChannel", ::AWS::FMS::DeleteNotificationChannelRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Permanently deletes an Firewall Manager policy.
    cbor_operation delete_policy, "DeletePolicy", ::AWS::FMS::DeletePolicyRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Permanently deletes an Firewall Manager protocols list.
    cbor_operation delete_protocols_list, "DeleteProtocolsList", ::AWS::FMS::DeleteProtocolsListRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Deletes the specified ResourceSet.
    cbor_operation delete_resource_set, "DeleteResourceSet", ::AWS::FMS::DeleteResourceSetRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Disassociates an Firewall Manager administrator account. To set a
    # different account as an Firewall Manager administrator, submit a
    # PutAdminAccount request. To set an account as a default administrator
    # account, you must submit an AssociateAdminAccount request.
    #
    # Disassociation of the default administrator account follows the first
    # in, last out principle. If you are the default administrator, all
    # Firewall Manager administrators within the organization must first
    # disassociate their accounts before you can disassociate your account.
    cbor_operation disassociate_admin_account, "DisassociateAdminAccount", ::AWS::FMS::DisassociateAdminAccountRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Disassociates a Firewall Manager policy administrator from a
    # third-party firewall tenant. When you call
    # `DisassociateThirdPartyFirewall`, the third-party firewall vendor
    # deletes all of the firewalls that are associated with the account.
    cbor_operation disassociate_third_party_firewall, "DisassociateThirdPartyFirewall", ::AWS::FMS::DisassociateThirdPartyFirewallRequest, ::AWS::FMS::DisassociateThirdPartyFirewallResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Returns the Organizations account that is associated with Firewall
    # Manager as the Firewall Manager default administrator.
    cbor_operation get_admin_account, "GetAdminAccount", ::AWS::FMS::GetAdminAccountRequest, ::AWS::FMS::GetAdminAccountResponse,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Returns information about the specified account's administrative
    # scope. The administrative scope defines the resources that an Firewall
    # Manager administrator can manage.
    cbor_operation get_admin_scope, "GetAdminScope", ::AWS::FMS::GetAdminScopeRequest, ::AWS::FMS::GetAdminScopeResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Returns information about the specified Firewall Manager applications
    # list.
    cbor_operation get_apps_list, "GetAppsList", ::AWS::FMS::GetAppsListRequest, ::AWS::FMS::GetAppsListResponse,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Returns detailed compliance information about the specified member
    # account. Details include resources that are in and out of compliance
    # with the specified policy.
    #
    # The reasons for resources being considered compliant depend on the
    # Firewall Manager policy type.
    cbor_operation get_compliance_detail, "GetComplianceDetail", ::AWS::FMS::GetComplianceDetailRequest, ::AWS::FMS::GetComplianceDetailResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Information about the Amazon Simple Notification Service (SNS) topic
    # that is used to record Firewall Manager SNS logs.
    cbor_operation get_notification_channel, "GetNotificationChannel", ::AWS::FMS::GetNotificationChannelRequest, ::AWS::FMS::GetNotificationChannelResponse,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Returns information about the specified Firewall Manager policy.
    cbor_operation get_policy, "GetPolicy", ::AWS::FMS::GetPolicyRequest, ::AWS::FMS::GetPolicyResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidTypeException, ResourceNotFoundException]

    # If you created a Shield Advanced policy, returns policy-level attack
    # summary information in the event of a potential DDoS attack. Other
    # policy types are currently unsupported.
    cbor_operation get_protection_status, "GetProtectionStatus", ::AWS::FMS::GetProtectionStatusRequest, ::AWS::FMS::GetProtectionStatusResponse,
      errors: [InternalErrorException, InvalidInputException, ResourceNotFoundException]

    # Returns information about the specified Firewall Manager protocols
    # list.
    cbor_operation get_protocols_list, "GetProtocolsList", ::AWS::FMS::GetProtocolsListRequest, ::AWS::FMS::GetProtocolsListResponse,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Gets information about a specific resource set.
    cbor_operation get_resource_set, "GetResourceSet", ::AWS::FMS::GetResourceSetRequest, ::AWS::FMS::GetResourceSetResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # The onboarding status of a Firewall Manager admin account to
    # third-party firewall vendor tenant.
    cbor_operation get_third_party_firewall_association_status, "GetThirdPartyFirewallAssociationStatus", ::AWS::FMS::GetThirdPartyFirewallAssociationStatusRequest, ::AWS::FMS::GetThirdPartyFirewallAssociationStatusResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Retrieves violations for a resource based on the specified Firewall
    # Manager policy and Amazon Web Services account.
    cbor_operation get_violation_details, "GetViolationDetails", ::AWS::FMS::GetViolationDetailsRequest, ::AWS::FMS::GetViolationDetailsResponse,
      errors: [InternalErrorException, InvalidInputException, ResourceNotFoundException]

    # Returns a `AdminAccounts` object that lists the Firewall Manager
    # administrators within the organization that are onboarded to Firewall
    # Manager by AssociateAdminAccount.
    #
    # This operation can be called only from the organization's management
    # account.
    cbor_operation list_admin_accounts_for_organization, "ListAdminAccountsForOrganization", ::AWS::FMS::ListAdminAccountsForOrganizationRequest, ::AWS::FMS::ListAdminAccountsForOrganizationResponse,
      errors: [InternalErrorException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Lists the accounts that are managing the specified Organizations
    # member account. This is useful for any member account so that they can
    # view the accounts who are managing their account. This operation only
    # returns the managing administrators that have the requested account
    # within their AdminScope.
    cbor_operation list_admins_managing_account, "ListAdminsManagingAccount", ::AWS::FMS::ListAdminsManagingAccountRequest, ::AWS::FMS::ListAdminsManagingAccountResponse,
      errors: [InternalErrorException, InvalidInputException, ResourceNotFoundException]

    # Returns an array of `AppsListDataSummary` objects.
    cbor_operation list_apps_lists, "ListAppsLists", ::AWS::FMS::ListAppsListsRequest, ::AWS::FMS::ListAppsListsResponse,
      errors: [InternalErrorException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Returns an array of `PolicyComplianceStatus` objects. Use
    # `PolicyComplianceStatus` to get a summary of which member accounts are
    # protected by the specified policy.
    cbor_operation list_compliance_status, "ListComplianceStatus", ::AWS::FMS::ListComplianceStatusRequest, ::AWS::FMS::ListComplianceStatusResponse,
      errors: [InternalErrorException, ResourceNotFoundException]

    # Returns an array of resources in the organization's accounts that are
    # available to be associated with a resource set.
    cbor_operation list_discovered_resources, "ListDiscoveredResources", ::AWS::FMS::ListDiscoveredResourcesRequest, ::AWS::FMS::ListDiscoveredResourcesResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException]

    # Returns a `MemberAccounts` object that lists the member accounts in
    # the administrator's Amazon Web Services organization.
    #
    # Either an Firewall Manager administrator or the organization's
    # management account can make this request.
    cbor_operation list_member_accounts, "ListMemberAccounts", ::AWS::FMS::ListMemberAccountsRequest, ::AWS::FMS::ListMemberAccountsResponse,
      errors: [InternalErrorException, ResourceNotFoundException]

    # Returns an array of `PolicySummary` objects.
    cbor_operation list_policies, "ListPolicies", ::AWS::FMS::ListPoliciesRequest, ::AWS::FMS::ListPoliciesResponse,
      errors: [InternalErrorException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Returns an array of `ProtocolsListDataSummary` objects.
    cbor_operation list_protocols_lists, "ListProtocolsLists", ::AWS::FMS::ListProtocolsListsRequest, ::AWS::FMS::ListProtocolsListsResponse,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Returns an array of resources that are currently associated to a
    # resource set.
    cbor_operation list_resource_set_resources, "ListResourceSetResources", ::AWS::FMS::ListResourceSetResourcesRequest, ::AWS::FMS::ListResourceSetResourcesResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Returns an array of `ResourceSetSummary` objects.
    cbor_operation list_resource_sets, "ListResourceSets", ::AWS::FMS::ListResourceSetsRequest, ::AWS::FMS::ListResourceSetsResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException]

    # Retrieves the list of tags for the specified Amazon Web Services
    # resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::FMS::ListTagsForResourceRequest, ::AWS::FMS::ListTagsForResourceResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Retrieves a list of all of the third-party firewall policies that are
    # associated with the third-party firewall administrator's account.
    cbor_operation list_third_party_firewall_firewall_policies, "ListThirdPartyFirewallFirewallPolicies", ::AWS::FMS::ListThirdPartyFirewallFirewallPoliciesRequest, ::AWS::FMS::ListThirdPartyFirewallFirewallPoliciesResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    # Creates or updates an Firewall Manager administrator account. The
    # account must be a member of the organization that was onboarded to
    # Firewall Manager by AssociateAdminAccount. Only the organization's
    # management account can create an Firewall Manager administrator
    # account. When you create an Firewall Manager administrator account,
    # the service checks to see if the account is already a delegated
    # administrator within Organizations. If the account isn't a delegated
    # administrator, Firewall Manager calls Organizations to delegate the
    # account within Organizations. For more information about administrator
    # accounts within Organizations, see [Managing the Amazon Web Services
    # Accounts in Your
    # Organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts.html).
    cbor_operation put_admin_account, "PutAdminAccount", ::AWS::FMS::PutAdminAccountRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException]

    # Creates an Firewall Manager applications list.
    cbor_operation put_apps_list, "PutAppsList", ::AWS::FMS::PutAppsListRequest, ::AWS::FMS::PutAppsListResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Designates the IAM role and Amazon Simple Notification Service (SNS)
    # topic that Firewall Manager uses to record SNS logs.
    #
    # To perform this action outside of the console, you must first
    # configure the SNS topic's access policy to allow the `SnsRoleName` to
    # publish SNS logs. If the `SnsRoleName` provided is a role other than
    # the `AWSServiceRoleForFMS` service-linked role, this role must have a
    # trust relationship configured to allow the Firewall Manager service
    # principal `fms.amazonaws.com` to assume this role. For information
    # about configuring an SNS access policy, see [Service roles for
    # Firewall
    # Manager](https://docs.aws.amazon.com/waf/latest/developerguide/fms-security_iam_service-with-iam.html#fms-security_iam_service-with-iam-roles-service)
    # in the *Firewall Manager Developer Guide*.
    cbor_operation put_notification_channel, "PutNotificationChannel", ::AWS::FMS::PutNotificationChannelRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidOperationException, ResourceNotFoundException]

    # Creates an Firewall Manager policy.
    #
    # A Firewall Manager policy is specific to the individual policy type.
    # If you want to enforce multiple 		policy types across accounts, you
    # can create multiple policies. You can create more than one 		policy
    # for each type.
    #
    # If you add a new account to an organization that you created with
    # Organizations, Firewall Manager 		automatically applies the policy to
    # the resources in that account that are within scope of 		the policy.
    #
    # Firewall Manager provides the following types of policies:
    #
    # - **WAF policy** - This policy applies WAF web ACL protections to
    #   specified accounts and resources.
    # - **Shield Advanced policy** - This policy applies Shield Advanced
    #   protection to specified accounts and resources.
    # - **Security Groups policy** - This type of policy gives you control
    #   over security groups that are in use throughout your organization in
    #   Organizations and lets you enforce a baseline set of rules across
    #   your organization.
    # - **Network ACL policy** - This type of policy gives you control over
    #   the network ACLs that are in use throughout your organization in
    #   Organizations and lets you enforce a baseline set of first and last
    #   network ACL rules across your organization.
    # - **Network Firewall policy** - This policy applies Network Firewall
    #   protection to your organization's VPCs.
    # - **DNS Firewall policy** - This policy applies Amazon Route 53
    #   Resolver DNS Firewall protections to your organization's VPCs.
    # - **Third-party firewall policy** - This policy applies third-party
    #   firewall protections. Third-party firewalls are available by
    #   subscription through the Amazon Web Services Marketplace console at
    #   [Amazon Web Services
    #   Marketplace](http://aws.amazon.com/marketplace). **Palo Alto
    #   Networks Cloud NGFW policy** - This policy applies Palo Alto
    #   Networks Cloud Next Generation Firewall (NGFW) protections and Palo
    #   Alto Networks Cloud NGFW rulestacks to your organization's VPCs.
    # - **Fortigate CNF policy** - This policy applies Fortigate Cloud
    #   Native Firewall (CNF) protections. Fortigate CNF is a cloud-centered
    #   solution that blocks Zero-Day threats and secures cloud
    #   infrastructures with industry-leading advanced threat prevention,
    #   smart web application firewalls (WAF), and API protection.
    cbor_operation put_policy, "PutPolicy", ::AWS::FMS::PutPolicyRequest, ::AWS::FMS::PutPolicyResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, InvalidTypeException, LimitExceededException, ResourceNotFoundException]

    # Creates an Firewall Manager protocols list.
    cbor_operation put_protocols_list, "PutProtocolsList", ::AWS::FMS::PutProtocolsListRequest, ::AWS::FMS::PutProtocolsListResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Creates the resource set.
    #
    # An Firewall Manager resource set defines the resources to import into
    # an Firewall Manager policy from another Amazon Web Services service.
    cbor_operation put_resource_set, "PutResourceSet", ::AWS::FMS::PutResourceSetRequest, ::AWS::FMS::PutResourceSetResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException]

    # Adds one or more tags to an Amazon Web Services resource.
    cbor_operation tag_resource, "TagResource", ::AWS::FMS::TagResourceRequest, ::AWS::FMS::TagResourceResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, LimitExceededException, ResourceNotFoundException]

    # Removes one or more tags from an Amazon Web Services resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::FMS::UntagResourceRequest, ::AWS::FMS::UntagResourceResponse,
      errors: [InternalErrorException, InvalidInputException, InvalidOperationException, ResourceNotFoundException]

    def list_admin_accounts_for_organization_pages(input : ListAdminAccountsForOrganizationRequest) : ::Iterator(ListAdminAccountsForOrganizationResponse)
      Paginators::ListAdminAccountsForOrganization.new(self, input)
    end

    define_kwargs_overload(:list_admin_accounts_for_organization_pages, ListAdminAccountsForOrganizationRequest, ::Iterator(ListAdminAccountsForOrganizationResponse))

    def list_admin_accounts_for_organization_each_item(input : ListAdminAccountsForOrganizationRequest) : ::Iterator(AdminAccountSummary)
      list_admin_accounts_for_organization_pages(input).flat_map do |page|
        page.admin_accounts || ::Array(AdminAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_admin_accounts_for_organization_each_item, ListAdminAccountsForOrganizationRequest, ::Iterator(AdminAccountSummary))

    def list_admins_managing_account_pages(input : ListAdminsManagingAccountRequest) : ::Iterator(ListAdminsManagingAccountResponse)
      Paginators::ListAdminsManagingAccount.new(self, input)
    end

    define_kwargs_overload(:list_admins_managing_account_pages, ListAdminsManagingAccountRequest, ::Iterator(ListAdminsManagingAccountResponse))

    def list_admins_managing_account_each_item(input : ListAdminsManagingAccountRequest) : ::Iterator(::String)
      list_admins_managing_account_pages(input).flat_map do |page|
        page.admin_accounts || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_admins_managing_account_each_item, ListAdminsManagingAccountRequest, ::Iterator(::String))

    def list_apps_lists_pages(input : ListAppsListsRequest) : ::Iterator(ListAppsListsResponse)
      Paginators::ListAppsLists.new(self, input)
    end

    define_kwargs_overload(:list_apps_lists_pages, ListAppsListsRequest, ::Iterator(ListAppsListsResponse))

    def list_apps_lists_each_item(input : ListAppsListsRequest) : ::Iterator(AppsListDataSummary)
      list_apps_lists_pages(input).flat_map do |page|
        page.apps_lists || ::Array(AppsListDataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_apps_lists_each_item, ListAppsListsRequest, ::Iterator(AppsListDataSummary))

    def list_compliance_status_pages(input : ListComplianceStatusRequest) : ::Iterator(ListComplianceStatusResponse)
      Paginators::ListComplianceStatus.new(self, input)
    end

    define_kwargs_overload(:list_compliance_status_pages, ListComplianceStatusRequest, ::Iterator(ListComplianceStatusResponse))

    def list_compliance_status_each_item(input : ListComplianceStatusRequest) : ::Iterator(PolicyComplianceStatus)
      list_compliance_status_pages(input).flat_map do |page|
        page.policy_compliance_status_list || ::Array(PolicyComplianceStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compliance_status_each_item, ListComplianceStatusRequest, ::Iterator(PolicyComplianceStatus))

    def list_member_accounts_pages(input : ListMemberAccountsRequest) : ::Iterator(ListMemberAccountsResponse)
      Paginators::ListMemberAccounts.new(self, input)
    end

    define_kwargs_overload(:list_member_accounts_pages, ListMemberAccountsRequest, ::Iterator(ListMemberAccountsResponse))

    def list_member_accounts_each_item(input : ListMemberAccountsRequest) : ::Iterator(::String)
      list_member_accounts_pages(input).flat_map do |page|
        page.member_accounts || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_member_accounts_each_item, ListMemberAccountsRequest, ::Iterator(::String))

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(PolicySummary)
      list_policies_pages(input).flat_map do |page|
        page.policy_list || ::Array(PolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(PolicySummary))

    def list_protocols_lists_pages(input : ListProtocolsListsRequest) : ::Iterator(ListProtocolsListsResponse)
      Paginators::ListProtocolsLists.new(self, input)
    end

    define_kwargs_overload(:list_protocols_lists_pages, ListProtocolsListsRequest, ::Iterator(ListProtocolsListsResponse))

    def list_protocols_lists_each_item(input : ListProtocolsListsRequest) : ::Iterator(ProtocolsListDataSummary)
      list_protocols_lists_pages(input).flat_map do |page|
        page.protocols_lists || ::Array(ProtocolsListDataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protocols_lists_each_item, ListProtocolsListsRequest, ::Iterator(ProtocolsListDataSummary))

    def list_third_party_firewall_firewall_policies_pages(input : ListThirdPartyFirewallFirewallPoliciesRequest) : ::Iterator(ListThirdPartyFirewallFirewallPoliciesResponse)
      Paginators::ListThirdPartyFirewallFirewallPolicies.new(self, input)
    end

    define_kwargs_overload(:list_third_party_firewall_firewall_policies_pages, ListThirdPartyFirewallFirewallPoliciesRequest, ::Iterator(ListThirdPartyFirewallFirewallPoliciesResponse))

    def list_third_party_firewall_firewall_policies_each_item(input : ListThirdPartyFirewallFirewallPoliciesRequest) : ::Iterator(ThirdPartyFirewallFirewallPolicy)
      list_third_party_firewall_firewall_policies_pages(input).flat_map do |page|
        page.third_party_firewall_firewall_policies || ::Array(ThirdPartyFirewallFirewallPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_third_party_firewall_firewall_policies_each_item, ListThirdPartyFirewallFirewallPoliciesRequest, ::Iterator(ThirdPartyFirewallFirewallPolicy))
    OPERATIONS = {
      {name: :associate_admin_account, input: AssociateAdminAccountRequest, output: Nil, kind: :request},
      {name: :associate_third_party_firewall, input: AssociateThirdPartyFirewallRequest, output: AssociateThirdPartyFirewallResponse, kind: :request},
      {name: :batch_associate_resource, input: BatchAssociateResourceRequest, output: BatchAssociateResourceResponse, kind: :request},
      {name: :batch_disassociate_resource, input: BatchDisassociateResourceRequest, output: BatchDisassociateResourceResponse, kind: :request},
      {name: :delete_apps_list, input: DeleteAppsListRequest, output: Nil, kind: :request},
      {name: :delete_notification_channel, input: DeleteNotificationChannelRequest, output: Nil, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: Nil, kind: :request},
      {name: :delete_protocols_list, input: DeleteProtocolsListRequest, output: Nil, kind: :request},
      {name: :delete_resource_set, input: DeleteResourceSetRequest, output: Nil, kind: :request},
      {name: :disassociate_admin_account, input: DisassociateAdminAccountRequest, output: Nil, kind: :request},
      {name: :disassociate_third_party_firewall, input: DisassociateThirdPartyFirewallRequest, output: DisassociateThirdPartyFirewallResponse, kind: :request},
      {name: :get_admin_account, input: GetAdminAccountRequest, output: GetAdminAccountResponse, kind: :request},
      {name: :get_admin_scope, input: GetAdminScopeRequest, output: GetAdminScopeResponse, kind: :request},
      {name: :get_apps_list, input: GetAppsListRequest, output: GetAppsListResponse, kind: :request},
      {name: :get_compliance_detail, input: GetComplianceDetailRequest, output: GetComplianceDetailResponse, kind: :request},
      {name: :get_notification_channel, input: GetNotificationChannelRequest, output: GetNotificationChannelResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_protection_status, input: GetProtectionStatusRequest, output: GetProtectionStatusResponse, kind: :request},
      {name: :get_protocols_list, input: GetProtocolsListRequest, output: GetProtocolsListResponse, kind: :request},
      {name: :get_resource_set, input: GetResourceSetRequest, output: GetResourceSetResponse, kind: :request},
      {name: :get_third_party_firewall_association_status, input: GetThirdPartyFirewallAssociationStatusRequest, output: GetThirdPartyFirewallAssociationStatusResponse, kind: :request},
      {name: :get_violation_details, input: GetViolationDetailsRequest, output: GetViolationDetailsResponse, kind: :request},
      {name: :list_admin_accounts_for_organization, input: ListAdminAccountsForOrganizationRequest, output: ListAdminAccountsForOrganizationResponse, kind: :request},
      {name: :list_admins_managing_account, input: ListAdminsManagingAccountRequest, output: ListAdminsManagingAccountResponse, kind: :request},
      {name: :list_apps_lists, input: ListAppsListsRequest, output: ListAppsListsResponse, kind: :request},
      {name: :list_compliance_status, input: ListComplianceStatusRequest, output: ListComplianceStatusResponse, kind: :request},
      {name: :list_discovered_resources, input: ListDiscoveredResourcesRequest, output: ListDiscoveredResourcesResponse, kind: :request},
      {name: :list_member_accounts, input: ListMemberAccountsRequest, output: ListMemberAccountsResponse, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :list_protocols_lists, input: ListProtocolsListsRequest, output: ListProtocolsListsResponse, kind: :request},
      {name: :list_resource_set_resources, input: ListResourceSetResourcesRequest, output: ListResourceSetResourcesResponse, kind: :request},
      {name: :list_resource_sets, input: ListResourceSetsRequest, output: ListResourceSetsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_third_party_firewall_firewall_policies, input: ListThirdPartyFirewallFirewallPoliciesRequest, output: ListThirdPartyFirewallFirewallPoliciesResponse, kind: :request},
      {name: :put_admin_account, input: PutAdminAccountRequest, output: Nil, kind: :request},
      {name: :put_apps_list, input: PutAppsListRequest, output: PutAppsListResponse, kind: :request},
      {name: :put_notification_channel, input: PutNotificationChannelRequest, output: Nil, kind: :request},
      {name: :put_policy, input: PutPolicyRequest, output: PutPolicyResponse, kind: :request},
      {name: :put_protocols_list, input: PutProtocolsListRequest, output: PutProtocolsListResponse, kind: :request},
      {name: :put_resource_set, input: PutResourceSetRequest, output: PutResourceSetResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
