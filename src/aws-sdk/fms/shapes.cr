require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::FMS
  ::AWS::Core.define_aws_enum(::AWS::FMS::AccountRoleStatus, AccountRoleStatus,
    {Ready, "READY", ""},
    {Creating, "CREATING", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Configures the accounts within the administrator's Organizations
  # organization that the specified Firewall Manager administrator can apply
  # policies to.
  class AccountScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of accounts within the organization that the specified
    # Firewall Manager administrator either can or cannot apply policies to,
    # based on the value of `ExcludeSpecifiedAccounts`. If
    # `ExcludeSpecifiedAccounts` is set to `true`, then the Firewall Manager
    # administrator can apply policies to all members of the organization
    # except for the accounts in this list. If `ExcludeSpecifiedAccounts` is
    # set to `false`, then the Firewall Manager administrator can only apply
    # policies to the accounts in this list.
    member accounts : ::Array(::String), "Accounts"

    # A boolean value that indicates if the administrator can apply policies
    # to all accounts within an organization. If true, the administrator can
    # apply policies to all accounts within the organization. You can either
    # enable management of all accounts through this operation, or you can
    # specify a list of accounts to manage in `AccountScope$Accounts`. You
    # cannot specify both.
    member all_accounts_enabled : ::Bool, "AllAccountsEnabled", default: false

    # A boolean value that excludes the accounts in `AccountScope$Accounts`
    # from the administrator's scope. If true, the Firewall Manager
    # administrator can apply policies to all members of the organization
    # except for the accounts listed in `AccountScope$Accounts`. You can
    # either specify a list of accounts to exclude by
    # `AccountScope$Accounts`, or you can enable management of all accounts
    # by `AccountScope$AllAccountsEnabled`. You cannot specify both.
    member exclude_specified_accounts : ::Bool, "ExcludeSpecifiedAccounts", default: false

    define_shape_methods
  end

  # Describes a remediation action target.
  class ActionTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the remediation target.
    member resource_id : ::String, "ResourceId"

    # A description of the remediation action target.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Contains high level information about the Firewall Manager administrator
  # account.
  class AdminAccountSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account ID of the Firewall Manager
    # administrator's account.
    member admin_account : ::String, "AdminAccount"

    # A boolean value that indicates if the administrator is the default
    # administrator. If true, then this is the default administrator
    # account. The default administrator can manage third-party firewalls
    # and has full administrative scope. There is only one default
    # administrator account per organization. For information about Firewall
    # Manager default administrator accounts, see [Managing Firewall Manager
    # administrators](https://docs.aws.amazon.com/waf/latest/developerguide/fms-administrators.html)
    # in the *Firewall Manager Developer Guide*.
    member default_admin : ::Bool, "DefaultAdmin", default: false

    # The current status of the request to onboard a member account as an
    # Firewall Manager administrator.
    #
    # - `ONBOARDING` - The account is onboarding to Firewall Manager as an
    #   administrator.
    # - `ONBOARDING_COMPLETE` - Firewall Manager The account is onboarded to
    #   Firewall Manager as an administrator, and can perform actions on the
    #   resources defined in their AdminScope.
    # - `OFFBOARDING` - The account is being removed as an Firewall Manager
    #   administrator.
    # - `OFFBOARDING_COMPLETE` - The account has been removed as an Firewall
    #   Manager administrator.
    member status : (AWS::FMS::OrganizationStatus | ::String), "Status", converter: AWS::FMS::Converters::OrganizationStatus

    define_shape_methods
  end

  # Defines the resources that the Firewall Manager administrator can
  # manage. For more information about administrative scope, see [Managing
  # Firewall Manager
  # administrators](https://docs.aws.amazon.com/waf/latest/developerguide/fms-administrators.html)
  # in the *Firewall Manager Developer Guide*.
  class AdminScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defines the accounts that the specified Firewall Manager administrator
    # can apply policies to.
    member account_scope : AWS::FMS::AccountScope, "AccountScope"

    # Defines the Organizations organizational units that the specified
    # Firewall Manager administrator can apply policies to. For more
    # information about OUs in Organizations, see [Managing organizational
    # units
    # (OUs)](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_ous.html)
    # in the *Organizations User Guide*.
    member organizational_unit_scope : AWS::FMS::OrganizationalUnitScope, "OrganizationalUnitScope"

    # Defines the Amazon Web Services Regions that the specified Firewall
    # Manager administrator can perform actions in.
    member region_scope : AWS::FMS::RegionScope, "RegionScope"

    # Defines the Firewall Manager policy types that the specified Firewall
    # Manager administrator can create and manage.
    member policy_type_scope : AWS::FMS::PolicyTypeScope, "PolicyTypeScope"

    define_shape_methods
  end

  # An individual Firewall Manager application.
  class App
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The application's name.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The IP protocol name or number. The name can be one of `tcp`, `udp`,
    # or `icmp`. For information on possible numbers, see [Protocol
    # Numbers](https://www.iana.org/assignments/protocol-numbers/protocol-numbers.xhtml).
    member protocol : ::String, "Protocol", required: true

    # **Required.**
    # The application's port number, for example `80`.
    member port : ::Int64, "Port", required: true

    define_shape_methods
  end

  # An Firewall Manager applications list.
  class AppsListData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Firewall Manager applications list.
    member list_name : ::String, "ListName", required: true

    # **Required.**
    # An array of applications in the Firewall Manager applications list.
    member apps_list : ::Array(AWS::FMS::App), "AppsList", required: true

    # The ID of the Firewall Manager applications list.
    member list_id : ::String, "ListId"

    # A unique identifier for each update to the list. When you update the
    # list, the update token must match the token of the current version of
    # the application list. You can retrieve the update token by getting the
    # list.
    member list_update_token : ::String, "ListUpdateToken"

    # The time that the Firewall Manager applications list was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the Firewall Manager applications list was last updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # A map of previous version numbers to their corresponding `App` object
    # arrays.
    member previous_apps_list : ::Hash(::String, ::Array(AWS::FMS::App)), "PreviousAppsList"

    define_shape_methods
  end

  # Details of the Firewall Manager applications list.
  class AppsListDataSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the applications list.
    member list_arn : ::String, "ListArn"

    # The ID of the applications list.
    member list_id : ::String, "ListId"

    # The name of the applications list.
    member list_name : ::String, "ListName"

    # An array of `App` objects in the Firewall Manager applications list.
    member apps_list : ::Array(AWS::FMS::App), "AppsList"

    define_shape_methods
  end

  class AssociateAdminAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services account ID to associate with Firewall Manager
    # as the Firewall Manager default administrator account. This account
    # must be a member account of the organization in Organizations whose
    # resources you want to protect. For more information about
    # Organizations, see [Managing the Amazon Web Services Accounts in Your
    # Organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts.html).
    member admin_account : ::String, "AdminAccount", required: true

    define_shape_methods
  end

  class AssociateThirdPartyFirewallRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the third-party firewall vendor.
    member third_party_firewall : (AWS::FMS::ThirdPartyFirewall | ::String), "ThirdPartyFirewall", converter: AWS::FMS::Converters::ThirdPartyFirewall, required: true

    define_shape_methods
  end

  class AssociateThirdPartyFirewallResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current status for setting a Firewall Manager policy
    # administrator's account as an administrator of the third-party
    # firewall tenant.
    #
    # - `ONBOARDING` - The Firewall Manager policy administrator is being
    #   designated as a tenant administrator.
    # - `ONBOARD_COMPLETE` - The Firewall Manager policy administrator is
    #   designated as a tenant administrator.
    # - `OFFBOARDING` - The Firewall Manager policy administrator is being
    #   removed as a tenant administrator.
    # - `OFFBOARD_COMPLETE` - The Firewall Manager policy administrator has
    #   been removed as a tenant administrator.
    # - `NOT_EXIST` - The Firewall Manager policy administrator doesn't
    #   exist as a tenant administrator.
    member third_party_firewall_status : (AWS::FMS::ThirdPartyFirewallAssociationStatus | ::String), "ThirdPartyFirewallStatus", converter: AWS::FMS::Converters::ThirdPartyFirewallAssociationStatus

    define_shape_methods
  end

  # Violation detail for an EC2 instance resource.
  class AwsEc2InstanceViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resource ID of the EC2 instance.
    member violation_target : ::String, "ViolationTarget"

    # Violation detail for network interfaces associated with the EC2
    # instance.
    member aws_ec2_network_interface_violations : ::Array(AWS::FMS::AwsEc2NetworkInterfaceViolation), "AwsEc2NetworkInterfaceViolations"

    define_shape_methods
  end

  # Violation detail for network interfaces associated with an EC2 instance.
  class AwsEc2NetworkInterfaceViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resource ID of the network interface.
    member violation_target : ::String, "ViolationTarget"

    # List of security groups that violate the rules specified in the
    # primary security group of the Firewall Manager policy.
    member violating_security_groups : ::Array(::String), "ViolatingSecurityGroups"

    define_shape_methods
  end

  # Violation detail for the rule violation in a security group when
  # compared to the primary security group of the Firewall Manager policy.
  class AwsVPCSecurityGroupViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The security group rule that is being evaluated.
    member violation_target : ::String, "ViolationTarget"

    # A description of the security group that violates the policy.
    member violation_target_description : ::String, "ViolationTargetDescription"

    # List of rules specified in the security group of the Firewall Manager
    # policy that partially match the `ViolationTarget` rule.
    member partial_matches : ::Array(AWS::FMS::PartialMatch), "PartialMatches"

    # Remediation options for the rule specified in the `ViolationTarget`.
    member possible_security_group_remediation_actions : ::Array(AWS::FMS::SecurityGroupRemediationAction), "PossibleSecurityGroupRemediationActions"

    define_shape_methods
  end

  class BatchAssociateResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the resource set, used in a request to refer
    # to the resource set.
    member resource_set_identifier : ::String, "ResourceSetIdentifier", required: true

    # **Required.**
    # The uniform resource identifiers (URIs) of resources that should be
    # associated to the resource set. The URIs must be Amazon Resource Names
    # (ARNs).
    member items : ::Array(::String), "Items", required: true

    define_shape_methods
  end

  class BatchAssociateResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the resource set, used in a request to refer
    # to the resource set.
    member resource_set_identifier : ::String, "ResourceSetIdentifier", required: true

    # **Required.**
    # The resources that failed to associate to the resource set.
    member failed_items : ::Array(AWS::FMS::FailedItem), "FailedItems", required: true

    define_shape_methods
  end

  class BatchDisassociateResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the resource set, used in a request to refer
    # to the resource set.
    member resource_set_identifier : ::String, "ResourceSetIdentifier", required: true

    # **Required.**
    # The uniform resource identifiers (URI) of resources that should be
    # disassociated from the resource set. The URIs must be Amazon Resource
    # Names (ARNs).
    member items : ::Array(::String), "Items", required: true

    define_shape_methods
  end

  class BatchDisassociateResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the resource set, used in a request to refer
    # to the resource set.
    member resource_set_identifier : ::String, "ResourceSetIdentifier", required: true

    # **Required.**
    # The resources that failed to disassociate from the resource set.
    member failed_items : ::Array(AWS::FMS::FailedItem), "FailedItems", required: true

    define_shape_methods
  end

  # Details of the resource that is not protected by the policy.
  class ComplianceViolator
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resource ID.
    member resource_id : ::String, "ResourceId"

    # The reason that the resource is not protected by the policy.
    member violation_reason : (AWS::FMS::ViolationReason | ::String), "ViolationReason", converter: AWS::FMS::Converters::ViolationReason

    # The resource type. This is in the format shown in the [Amazon Web
    # Services Resource Types
    # Reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html).
    # For example: `AWS::ElasticLoadBalancingV2::LoadBalancer`,
    # `AWS::CloudFront::Distribution`, or
    # `AWS::NetworkFirewall::FirewallPolicy`.
    member resource_type : ::String, "ResourceType"

    # Metadata about the resource that doesn't comply with the policy scope.
    member metadata : ::Hash(::String, ::String), "Metadata"

    define_shape_methods
  end

  # Information about the `CreateNetworkAcl` action in Amazon EC2. This is a
  # remediation option in `RemediationAction`.
  class CreateNetworkAclAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Brief description of this remediation action.
    member description : ::String, "Description"

    # The VPC that's associated with the remediation action.
    member vpc : AWS::FMS::ActionTarget, "Vpc"

    # Indicates whether it is possible for Firewall Manager to perform this
    # remediation action. A false value indicates that auto remediation is
    # disabled or Firewall Manager is unable to perform the action due to a
    # conflict of some kind.
    member fms_can_remediate : ::Bool, "FMSCanRemediate", default: false

    define_shape_methods
  end

  # Information about the `CreateNetworkAclEntries` action in Amazon EC2.
  # This is a remediation option in `RemediationAction`.
  class CreateNetworkAclEntriesAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Brief description of this remediation action.
    member description : ::String, "Description"

    # The network ACL that's associated with the remediation action.
    member network_acl_id : AWS::FMS::ActionTarget, "NetworkAclId"

    # Lists the entries that the remediation action would create.
    member network_acl_entries_to_be_created : ::Array(AWS::FMS::EntryDescription), "NetworkAclEntriesToBeCreated"

    # Indicates whether it is possible for Firewall Manager to perform this
    # remediation action. A false value indicates that auto remediation is
    # disabled or Firewall Manager is unable to perform the action due to a
    # conflict of some kind.
    member fms_can_remediate : ::Bool, "FMSCanRemediate", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::CustomerPolicyScopeIdType, CustomerPolicyScopeIdType,
    {Account, "ACCOUNT", ""},
    {OrgUnit, "ORG_UNIT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FMS::CustomerPolicyStatus, CustomerPolicyStatus,
    {Active, "ACTIVE", ""},
    {OutOfAdminScope, "OUT_OF_ADMIN_SCOPE", ""},
  )

  class DeleteAppsListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the applications list that you want to delete. You can
    # retrieve this ID from `PutAppsList`, `ListAppsLists`, and
    # `GetAppsList`.
    member list_id : ::String, "ListId", required: true

    define_shape_methods
  end

  # Information about the `DeleteNetworkAclEntries` action in Amazon EC2.
  # This is a remediation option in `RemediationAction`.
  class DeleteNetworkAclEntriesAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Brief description of this remediation action.
    member description : ::String, "Description"

    # The network ACL that's associated with the remediation action.
    member network_acl_id : AWS::FMS::ActionTarget, "NetworkAclId"

    # Lists the entries that the remediation action would delete.
    member network_acl_entries_to_be_deleted : ::Array(AWS::FMS::EntryDescription), "NetworkAclEntriesToBeDeleted"

    # Indicates whether it is possible for Firewall Manager to perform this
    # remediation action. A false value indicates that auto remediation is
    # disabled or Firewall Manager is unable to perform the action due to a
    # conflict of some kind.
    member fms_can_remediate : ::Bool, "FMSCanRemediate", default: false

    define_shape_methods
  end

  class DeleteNotificationChannelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeletePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the policy that you want to delete. You can retrieve this ID
    # from `PutPolicy` and `ListPolicies`.
    member policy_id : ::String, "PolicyId", required: true

    # If `True`, the request performs cleanup according to the policy type.
    #
    # For WAF and Shield Advanced policies, the cleanup does the following:
    #
    # - Deletes rule groups created by Firewall Manager
    # - Removes web ACLs from in-scope resources
    # - Deletes web ACLs that contain no rules or rule groups
    #
    # For security group policies, the cleanup does the following for each
    # security group in the policy:
    #
    # - Disassociates the security group from in-scope resources
    # - Deletes the security group if it was created through Firewall
    #   Manager and if it's no longer associated with any resources through
    #   another policy
    #
    # **Note:**
    #
    # For security group common policies, even if set to `False`, Firewall
    # Manager deletes all security groups created by Firewall Manager that
    # aren't associated with any other resources through another policy.
    #
    # After the cleanup, in-scope resources are no longer protected by web
    # ACLs in this policy. Protection of out-of-scope resources remains
    # unchanged. Scope is determined by tags that you create and accounts
    # that you associate with the policy. When creating the policy, if you
    # specify that only resources in specific accounts or with specific tags
    # are in scope of the policy, those accounts and resources are handled
    # by the policy. All others are out of scope. If you don't specify tags
    # or accounts, all resources are in scope.
    member delete_all_policy_resources : ::Bool, "DeleteAllPolicyResources"

    define_shape_methods
  end

  class DeleteProtocolsListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the protocols list that you want to delete. You can retrieve
    # this ID from `PutProtocolsList`, `ListProtocolsLists`, and
    # `GetProtocolsLost`.
    member list_id : ::String, "ListId", required: true

    define_shape_methods
  end

  class DeleteResourceSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the resource set, used in a request to refer
    # to the resource set.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::DependentServiceName, DependentServiceName,
    {AwsConfig, "AWSCONFIG", ""},
    {Awswaf, "AWSWAF", ""},
    {AwsShieldAdvanced, "AWSSHIELD_ADVANCED", ""},
    {AwsVirtualPrivateCloud, "AWSVPC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FMS::DestinationType, DestinationType,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
    {PrefixList, "PREFIX_LIST", ""},
  )

  class DisassociateAdminAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateThirdPartyFirewallRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the third-party firewall vendor.
    member third_party_firewall : (AWS::FMS::ThirdPartyFirewall | ::String), "ThirdPartyFirewall", converter: AWS::FMS::Converters::ThirdPartyFirewall, required: true

    define_shape_methods
  end

  class DisassociateThirdPartyFirewallResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current status for the disassociation of a Firewall Manager
    # administrators account with a third-party firewall.
    member third_party_firewall_status : (AWS::FMS::ThirdPartyFirewallAssociationStatus | ::String), "ThirdPartyFirewallStatus", converter: AWS::FMS::Converters::ThirdPartyFirewallAssociationStatus

    define_shape_methods
  end

  # A resource in the organization that's available to be associated with a
  # Firewall Manager resource set.
  class DiscoveredResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The universal resource identifier (URI) of the discovered resource.
    member uri : ::String, "URI"

    # The Amazon Web Services account ID associated with the discovered
    # resource.
    member account_id : ::String, "AccountId"

    # The type of the discovered resource.
    member type_ : ::String, "Type"

    # The name of the discovered resource.
    member name : ::String, "Name"

    define_shape_methods
  end

  # A DNS Firewall rule group that Firewall Manager tried to associate with
  # a VPC is already associated with the VPC and can't be associated again.
  class DnsDuplicateRuleGroupViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the VPC ID.
    member violation_target : ::String, "ViolationTarget"

    # A description of the violation that specifies the rule group and VPC.
    member violation_target_description : ::String, "ViolationTargetDescription"

    define_shape_methods
  end

  # The VPC that Firewall Manager was applying a DNS Fireall policy to
  # reached the limit for associated DNS Firewall rule groups. Firewall
  # Manager tried to associate another rule group with the VPC and failed
  # due to the limit.
  class DnsRuleGroupLimitExceededViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the VPC ID.
    member violation_target : ::String, "ViolationTarget"

    # A description of the violation that specifies the rule group and VPC.
    member violation_target_description : ::String, "ViolationTargetDescription"

    # The number of rule groups currently associated with the VPC.
    member number_of_rule_groups_already_associated : ::Int32, "NumberOfRuleGroupsAlreadyAssociated", default: 0

    define_shape_methods
  end

  # A rule group that Firewall Manager tried to associate with a VPC has the
  # same priority as a rule group that's already associated.
  class DnsRuleGroupPriorityConflictViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the VPC ID.
    member violation_target : ::String, "ViolationTarget"

    # A description of the violation that specifies the VPC and the rule
    # group that's already associated with it.
    member violation_target_description : ::String, "ViolationTargetDescription"

    # The priority setting of the two conflicting rule groups.
    member conflicting_priority : ::Int32, "ConflictingPriority", default: 0

    # The ID of the Firewall Manager DNS Firewall policy that was already
    # applied to the VPC. This policy contains the rule group that's already
    # associated with the VPC.
    member conflicting_policy_id : ::String, "ConflictingPolicyId"

    # The priorities of rule groups that are already associated with the
    # VPC. To retry your operation, choose priority settings that aren't in
    # this list for the rule groups in your new DNS Firewall policy.
    member unavailable_priorities : ::Array(::Int32), "UnavailablePriorities"

    define_shape_methods
  end

  # The action of associating an EC2 resource, such as a subnet or internet
  # gateway, with a route table.
  class EC2AssociateRouteTableAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the EC2 route table that is associated with the remediation
    # action.
    member route_table_id : AWS::FMS::ActionTarget, "RouteTableId", required: true

    # A description of the EC2 route table that is associated with the
    # remediation action.
    member description : ::String, "Description"

    # The ID of the subnet for the EC2 route table that is associated with
    # the remediation action.
    member subnet_id : AWS::FMS::ActionTarget, "SubnetId"

    # The ID of the gateway to be used with the EC2 route table that is
    # associated with the remediation action.
    member gateway_id : AWS::FMS::ActionTarget, "GatewayId"

    define_shape_methods
  end

  # An action that copies the EC2 route table for use in remediation.
  class EC2CopyRouteTableAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The VPC ID of the copied EC2 route table that is associated with the
    # remediation action.
    member vpc_id : AWS::FMS::ActionTarget, "VpcId", required: true

    # **Required.**
    # The ID of the copied EC2 route table that is associated with the
    # remediation action.
    member route_table_id : AWS::FMS::ActionTarget, "RouteTableId", required: true

    # A description of the copied EC2 route table that is associated with
    # the remediation action.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Information about the CreateRoute action in Amazon EC2.
  class EC2CreateRouteAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the ID of the route table for the route.
    member route_table_id : AWS::FMS::ActionTarget, "RouteTableId", required: true

    # A description of CreateRoute action in Amazon EC2.
    member description : ::String, "Description"

    # Information about the IPv4 CIDR address block used for the destination
    # match.
    member destination_cidr_block : ::String, "DestinationCidrBlock"

    # Information about the ID of a prefix list used for the destination
    # match.
    member destination_prefix_list_id : ::String, "DestinationPrefixListId"

    # Information about the IPv6 CIDR block destination.
    member destination_ipv6_cidr_block : ::String, "DestinationIpv6CidrBlock"

    # Information about the ID of a VPC endpoint. Supported for Gateway Load
    # Balancer endpoints only.
    member vpc_endpoint_id : AWS::FMS::ActionTarget, "VpcEndpointId"

    # Information about the ID of an internet gateway or virtual private
    # gateway attached to your VPC.
    member gateway_id : AWS::FMS::ActionTarget, "GatewayId"

    define_shape_methods
  end

  # Information about the CreateRouteTable action in Amazon EC2.
  class EC2CreateRouteTableAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the ID of a VPC.
    member vpc_id : AWS::FMS::ActionTarget, "VpcId", required: true

    # A description of the CreateRouteTable action.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Information about the DeleteRoute action in Amazon EC2.
  class EC2DeleteRouteAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the ID of the route table.
    member route_table_id : AWS::FMS::ActionTarget, "RouteTableId", required: true

    # A description of the DeleteRoute action.
    member description : ::String, "Description"

    # Information about the IPv4 CIDR range for the route. The value you
    # specify must match the CIDR for the route exactly.
    member destination_cidr_block : ::String, "DestinationCidrBlock"

    # Information about the ID of the prefix list for the route.
    member destination_prefix_list_id : ::String, "DestinationPrefixListId"

    # Information about the IPv6 CIDR range for the route. The value you
    # specify must match the CIDR for the route exactly.
    member destination_ipv6_cidr_block : ::String, "DestinationIpv6CidrBlock"

    define_shape_methods
  end

  # Information about the ReplaceRoute action in Amazon EC2.
  class EC2ReplaceRouteAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the ID of the route table.
    member route_table_id : AWS::FMS::ActionTarget, "RouteTableId", required: true

    # A description of the ReplaceRoute action in Amazon EC2.
    member description : ::String, "Description"

    # Information about the IPv4 CIDR address block used for the destination
    # match. The value that you provide must match the CIDR of an existing
    # route in the table.
    member destination_cidr_block : ::String, "DestinationCidrBlock"

    # Information about the ID of the prefix list for the route.
    member destination_prefix_list_id : ::String, "DestinationPrefixListId"

    # Information about the IPv6 CIDR address block used for the destination
    # match. The value that you provide must match the CIDR of an existing
    # route in the table.
    member destination_ipv6_cidr_block : ::String, "DestinationIpv6CidrBlock"

    # Information about the ID of an internet gateway or virtual private
    # gateway.
    member gateway_id : AWS::FMS::ActionTarget, "GatewayId"

    define_shape_methods
  end

  # Information about the ReplaceRouteTableAssociation action in Amazon EC2.
  class EC2ReplaceRouteTableAssociationAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the association ID.
    member association_id : AWS::FMS::ActionTarget, "AssociationId", required: true

    # **Required.**
    # Information about the ID of the new route table to associate with the
    # subnet.
    member route_table_id : AWS::FMS::ActionTarget, "RouteTableId", required: true

    # A description of the ReplaceRouteTableAssociation action in Amazon
    # EC2.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Describes a single rule in a network ACL.
  class EntryDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes a rule in a network ACL.
    #
    # Each network ACL has a set of numbered ingress rules and a separate
    # set of numbered egress rules. When determining whether a packet should
    # be allowed in or out of a subnet associated with the network ACL,
    # Amazon Web Services processes the entries in the network ACL according
    # to the rule numbers, in ascending order.
    #
    # When you manage an individual network ACL, you explicitly specify the
    # rule numbers. When you specify the network ACL rules in a Firewall
    # Manager policy, you provide the rules to run first, in the order that
    # you want them to run, and the rules to run last, in the order that you
    # want them to run. Firewall Manager assigns the rule numbers for you
    # when you save the network ACL policy specification.
    member entry_detail : AWS::FMS::NetworkAclEntry, "EntryDetail"

    # The rule number for the entry. ACL entries are processed in ascending
    # order by rule number. In a Firewall Manager network ACL policy,
    # Firewall Manager assigns rule numbers.
    member entry_rule_number : ::Int32, "EntryRuleNumber", default: 0

    # Specifies whether the entry is managed by Firewall Manager or by a
    # user, and, for Firewall Manager-managed entries, specifies whether the
    # entry is among those that run first in the network ACL or those that
    # run last.
    member entry_type : (AWS::FMS::EntryType | ::String), "EntryType", converter: AWS::FMS::Converters::EntryType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::EntryType, EntryType,
    {FmsManagedFirstEntry, "FMS_MANAGED_FIRST_ENTRY", ""},
    {FmsManagedLastEntry, "FMS_MANAGED_LAST_ENTRY", ""},
    {CustomEntry, "CUSTOM_ENTRY", ""},
  )

  # Detailed information about an entry violation in a network ACL. The
  # violation is against the network ACL specification inside the Firewall
  # Manager network ACL policy. This data object is part of
  # `InvalidNetworkAclEntriesViolation`.
  class EntryViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Firewall Manager-managed network ACL entry that is involved in the
    # entry violation.
    member expected_entry : AWS::FMS::EntryDescription, "ExpectedEntry"

    # The evaluation location within the ordered list of entries where the
    # `ExpectedEntry` should be, according to the network ACL policy
    # specifications.
    member expected_evaluation_order : ::String, "ExpectedEvaluationOrder"

    # The evaluation location within the ordered list of entries where the
    # `ExpectedEntry` is currently located.
    member actual_evaluation_order : ::String, "ActualEvaluationOrder"

    # The entry that's currently in the `ExpectedEvaluationOrder` location,
    # in place of the expected entry.
    member entry_at_expected_evaluation_order : AWS::FMS::EntryDescription, "EntryAtExpectedEvaluationOrder"

    # The list of entries that are in conflict with `ExpectedEntry`.
    member entries_with_conflicts : ::Array(AWS::FMS::EntryDescription), "EntriesWithConflicts"

    # Descriptions of the violations that Firewall Manager found for these
    # entries.
    member entry_violation_reasons : ::Array((AWS::FMS::EntryViolationReason | ::String)), "EntryViolationReasons", converter: ::JSON::ArrayConverter(AWS::FMS::Converters::EntryViolationReason)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::EntryViolationReason, EntryViolationReason,
    {MissingExpectedEntry, "MISSING_EXPECTED_ENTRY", ""},
    {IncorrectEntryOrder, "INCORRECT_ENTRY_ORDER", ""},
    {EntryConflict, "ENTRY_CONFLICT", ""},
  )

  # Describes the compliance status for the account. An account is
  # considered noncompliant if it includes resources that are not protected
  # by the specified policy or that don't comply with the policy.
  class EvaluationResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes an Amazon Web Services account's compliance with the
    # Firewall Manager policy.
    member compliance_status : (AWS::FMS::PolicyComplianceStatusType | ::String), "ComplianceStatus", converter: AWS::FMS::Converters::PolicyComplianceStatusType

    # The number of resources that are noncompliant with the specified
    # policy. For WAF and Shield Advanced policies, a resource is considered
    # noncompliant if it is not associated with the policy. For security
    # group policies, a resource is considered noncompliant if it doesn't
    # comply with the rules of the policy and remediation is disabled or not
    # possible.
    member violator_count : ::Int64, "ViolatorCount", default: 0_i64

    # Indicates that over 100 resources are noncompliant with the Firewall
    # Manager policy.
    member evaluation_limit_exceeded : ::Bool, "EvaluationLimitExceeded", default: false

    define_shape_methods
  end

  # Information about the expected route in the route table.
  class ExpectedRoute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the IPv4 CIDR block.
    member ip_v4_cidr : ::String, "IpV4Cidr"

    # Information about the ID of the prefix list for the route.
    member prefix_list_id : ::String, "PrefixListId"

    # Information about the IPv6 CIDR block.
    member ip_v6_cidr : ::String, "IpV6Cidr"

    # Information about the contributing subnets.
    member contributing_subnets : ::Array(::String), "ContributingSubnets"

    # Information about the allowed targets.
    member allowed_targets : ::Array(::String), "AllowedTargets"

    # Information about the route table ID.
    member route_table_id : ::String, "RouteTableId"

    define_shape_methods
  end

  # Contains information about the actions that you can take to remediate
  # scope violations caused by your policy's `FirewallCreationConfig`.
  # `FirewallCreationConfig` is an optional configuration that you can use
  # to choose which Availability Zones Firewall Manager creates Network
  # Firewall endpoints in.
  class FMSPolicyUpdateFirewallCreationConfigAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the remedial action.
    member description : ::String, "Description"

    # A `FirewallCreationConfig` that you can copy into your current
    # policy's
    # [SecurityServiceData](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_SecurityServicePolicyData.html)
    # in order to remedy scope violations.
    member firewall_creation_config : ::String, "FirewallCreationConfig"

    define_shape_methods
  end

  # Details of a resource that failed when trying to update it's association
  # to a resource set.
  class FailedItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The univeral resource indicator (URI) of the resource that failed.
    member uri : ::String, "URI"

    # The reason the resource's association could not be updated.
    member reason : (AWS::FMS::FailedItemReason | ::String), "Reason", converter: AWS::FMS::Converters::FailedItemReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::FailedItemReason, FailedItemReason,
    {NotValidArn, "NOT_VALID_ARN", ""},
    {NotValidPartition, "NOT_VALID_PARTITION", ""},
    {NotValidRegion, "NOT_VALID_REGION", ""},
    {NotValidService, "NOT_VALID_SERVICE", ""},
    {NotValidResourceType, "NOT_VALID_RESOURCE_TYPE", ""},
    {NotValidAccountId, "NOT_VALID_ACCOUNT_ID", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FMS::FirewallDeploymentModel, FirewallDeploymentModel,
    {Centralized, "CENTRALIZED", ""},
    {Distributed, "DISTRIBUTED", ""},
  )

  # Contains details about the firewall subnet that violates the policy
  # scope.
  class FirewallSubnetIsOutOfScopeViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the firewall subnet that violates the policy scope.
    member firewall_subnet_id : ::String, "FirewallSubnetId"

    # The VPC ID of the firewall subnet that violates the policy scope.
    member vpc_id : ::String, "VpcId"

    # The Availability Zone of the firewall subnet that violates the policy
    # scope.
    member subnet_availability_zone : ::String, "SubnetAvailabilityZone"

    # The Availability Zone ID of the firewall subnet that violates the
    # policy scope.
    member subnet_availability_zone_id : ::String, "SubnetAvailabilityZoneId"

    # The VPC endpoint ID of the firewall subnet that violates the policy
    # scope.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    define_shape_methods
  end

  # The violation details for a firewall subnet's VPC endpoint that's
  # deleted or missing.
  class FirewallSubnetMissingVPCEndpointViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the firewall that this VPC endpoint is associated with.
    member firewall_subnet_id : ::String, "FirewallSubnetId"

    # The resource ID of the VPC associated with the deleted VPC subnet.
    member vpc_id : ::String, "VpcId"

    # The name of the Availability Zone of the deleted VPC subnet.
    member subnet_availability_zone : ::String, "SubnetAvailabilityZone"

    # The ID of the Availability Zone of the deleted VPC subnet.
    member subnet_availability_zone_id : ::String, "SubnetAvailabilityZoneId"

    define_shape_methods
  end

  class GetAdminAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetAdminAccountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The account that is set as the Firewall Manager default administrator.
    member admin_account : ::String, "AdminAccount"

    # The status of the account that you set as the Firewall Manager default
    # administrator.
    member role_status : (AWS::FMS::AccountRoleStatus | ::String), "RoleStatus", converter: AWS::FMS::Converters::AccountRoleStatus

    define_shape_methods
  end

  class GetAdminScopeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The administrator account that you want to get the details for.
    member admin_account : ::String, "AdminAccount", required: true

    define_shape_methods
  end

  class GetAdminScopeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains details about the administrative scope of the requested
    # account.
    member admin_scope : AWS::FMS::AdminScope, "AdminScope"

    # The current status of the request to onboard a member account as an
    # Firewall Manager administrator.
    #
    # - `ONBOARDING` - The account is onboarding to Firewall Manager as an
    #   administrator.
    # - `ONBOARDING_COMPLETE` - Firewall Manager The account is onboarded to
    #   Firewall Manager as an administrator, and can perform actions on the
    #   resources defined in their AdminScope.
    # - `OFFBOARDING` - The account is being removed as an Firewall Manager
    #   administrator.
    # - `OFFBOARDING_COMPLETE` - The account has been removed as an Firewall
    #   Manager administrator.
    member status : (AWS::FMS::OrganizationStatus | ::String), "Status", converter: AWS::FMS::Converters::OrganizationStatus

    define_shape_methods
  end

  class GetAppsListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Firewall Manager applications list that you want the
    # details for.
    member list_id : ::String, "ListId", required: true

    # Specifies whether the list to retrieve is a default list owned by
    # Firewall Manager.
    member default_list : ::Bool, "DefaultList"

    define_shape_methods
  end

  class GetAppsListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the specified Firewall Manager applications list.
    member apps_list : AWS::FMS::AppsListData, "AppsList"

    # The Amazon Resource Name (ARN) of the applications list.
    member apps_list_arn : ::String, "AppsListArn"

    define_shape_methods
  end

  class GetComplianceDetailRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the policy that you want to get the details for. `PolicyId`
    # is returned by `PutPolicy` and by `ListPolicies`.
    member policy_id : ::String, "PolicyId", required: true

    # **Required.**
    # The Amazon Web Services account that owns the resources that you want
    # to get the details for.
    member member_account : ::String, "MemberAccount", required: true

    define_shape_methods
  end

  class GetComplianceDetailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the resources and the policy that you specified in
    # the `GetComplianceDetail` request.
    member policy_compliance_detail : AWS::FMS::PolicyComplianceDetail, "PolicyComplianceDetail"

    define_shape_methods
  end

  class GetNotificationChannelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetNotificationChannelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The SNS topic that records Firewall Manager activity.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # The IAM role that is used by Firewall Manager to record activity to
    # SNS.
    member sns_role_name : ::String, "SnsRoleName"

    define_shape_methods
  end

  class GetPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Firewall Manager policy that you want the details for.
    member policy_id : ::String, "PolicyId", required: true

    define_shape_methods
  end

  class GetPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the specified Firewall Manager policy.
    member policy : AWS::FMS::Policy, "Policy"

    # The Amazon Resource Name (ARN) of the specified policy.
    member policy_arn : ::String, "PolicyArn"

    define_shape_methods
  end

  class GetProtectionStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the policy for which you want to get the attack information.
    member policy_id : ::String, "PolicyId", required: true

    # The Amazon Web Services account that is in scope of the policy that
    # you want to get the details for.
    member member_account_id : ::String, "MemberAccountId"

    # The start of the time period to query for the attacks. This is a
    # `timestamp` type. The request syntax listing indicates a `number` type
    # because the default used by Firewall Manager is Unix time in seconds.
    # However, any valid `timestamp` format is allowed.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time period to query for the attacks. This is a
    # `timestamp` type. The request syntax listing indicates a `number` type
    # because the default used by Firewall Manager is Unix time in seconds.
    # However, any valid `timestamp` format is allowed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # If you specify a value for `MaxResults` and you have more objects than
    # the number that you specify for `MaxResults`, Firewall Manager returns
    # a `NextToken` value in the response, which you can use to retrieve
    # another group of objects. For the second and subsequent
    # `GetProtectionStatus` requests, specify the value of `NextToken` from
    # the previous response to get information about another batch of
    # objects.
    member next_token : ::String, "NextToken"

    # Specifies the number of objects that you want Firewall Manager to
    # return for this request. If you have more objects than the number that
    # you specify for `MaxResults`, the response includes a `NextToken`
    # value that you can use to get another batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetProtectionStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Firewall Manager administrator account for this policy.
    member admin_account_id : ::String, "AdminAccountId"

    # The service type that is protected by the policy. Currently, this is
    # always `SHIELD_ADVANCED`.
    member service_type : (AWS::FMS::SecurityServiceType | ::String), "ServiceType", converter: AWS::FMS::Converters::SecurityServiceType

    # Details about the attack, including the following:
    #
    # - Attack type
    # - Account ID
    # - ARN of the resource attacked
    # - Start time of the attack
    # - End time of the attack (ongoing attacks will not have an end time)
    #
    # The details are in JSON format.
    member data : ::String, "Data"

    # If you have more objects than the number that you specified for
    # `MaxResults` in the request, the response includes a `NextToken`
    # value. To list more objects, submit another `GetProtectionStatus`
    # request, and specify the `NextToken` value from the response in the
    # `NextToken` value in the next request.
    #
    # Amazon Web Services SDKs provide auto-pagination that identify
    # `NextToken` in a response and make subsequent request calls
    # automatically on your behalf. However, this feature is not supported
    # by `GetProtectionStatus`. You must submit subsequent requests with
    # `NextToken` using your own processes.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetProtocolsListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Firewall Manager protocols list that you want the
    # details for.
    member list_id : ::String, "ListId", required: true

    # Specifies whether the list to retrieve is a default list owned by
    # Firewall Manager.
    member default_list : ::Bool, "DefaultList"

    define_shape_methods
  end

  class GetProtocolsListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the specified Firewall Manager protocols list.
    member protocols_list : AWS::FMS::ProtocolsListData, "ProtocolsList"

    # The Amazon Resource Name (ARN) of the specified protocols list.
    member protocols_list_arn : ::String, "ProtocolsListArn"

    define_shape_methods
  end

  class GetResourceSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the resource set, used in a request to refer
    # to the resource set.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetResourceSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the specified resource set.
    member resource_set : AWS::FMS::ResourceSet, "ResourceSet", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource set.
    member resource_set_arn : ::String, "ResourceSetArn", required: true

    define_shape_methods
  end

  class GetThirdPartyFirewallAssociationStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the third-party firewall vendor.
    member third_party_firewall : (AWS::FMS::ThirdPartyFirewall | ::String), "ThirdPartyFirewall", converter: AWS::FMS::Converters::ThirdPartyFirewall, required: true

    define_shape_methods
  end

  class GetThirdPartyFirewallAssociationStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current status for setting a Firewall Manager policy
    # administrators account as an administrator of the third-party firewall
    # tenant.
    #
    # - `ONBOARDING` - The Firewall Manager policy administrator is being
    #   designated as a tenant administrator.
    # - `ONBOARD_COMPLETE` - The Firewall Manager policy administrator is
    #   designated as a tenant administrator.
    # - `OFFBOARDING` - The Firewall Manager policy administrator is being
    #   removed as a tenant administrator.
    # - `OFFBOARD_COMPLETE` - The Firewall Manager policy administrator has
    #   been removed as a tenant administrator.
    # - `NOT_EXIST` - The Firewall Manager policy administrator doesn't
    #   exist as a tenant administrator.
    member third_party_firewall_status : (AWS::FMS::ThirdPartyFirewallAssociationStatus | ::String), "ThirdPartyFirewallStatus", converter: AWS::FMS::Converters::ThirdPartyFirewallAssociationStatus

    # The status for subscribing to the third-party firewall vendor in the
    # Amazon Web Services Marketplace.
    #
    # - `NO_SUBSCRIPTION` - The Firewall Manager policy administrator isn't
    #   subscribed to the third-party firewall service in the Amazon Web
    #   Services Marketplace.
    # - `NOT_COMPLETE` - The Firewall Manager policy administrator is in the
    #   process of subscribing to the third-party firewall service in the
    #   Amazon Web Services Marketplace, but doesn't yet have an active
    #   subscription.
    # - `COMPLETE` - The Firewall Manager policy administrator has an active
    #   subscription to the third-party firewall service in the Amazon Web
    #   Services Marketplace.
    member marketplace_onboarding_status : (AWS::FMS::MarketplaceSubscriptionOnboardingStatus | ::String), "MarketplaceOnboardingStatus", converter: AWS::FMS::Converters::MarketplaceSubscriptionOnboardingStatus

    define_shape_methods
  end

  class GetViolationDetailsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Firewall Manager policy that you want the details for.
    # You can get violation details for the following policy types:
    #
    # - WAF
    # - DNS Firewall
    # - Imported Network Firewall
    # - Network Firewall
    # - Security group content audit
    # - Network ACL
    # - Third-party firewall
    member policy_id : ::String, "PolicyId", required: true

    # **Required.**
    # The Amazon Web Services account ID that you want the details for.
    member member_account : ::String, "MemberAccount", required: true

    # **Required.**
    # The ID of the resource that has violations.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The resource type. This is in the format shown in the [Amazon Web
    # Services Resource Types
    # Reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html).
    # Supported resource types are: `AWS::WAFv2::WebACL`,
    # `AWS::EC2::Instance`, `AWS::EC2::NetworkInterface`,
    # `AWS::EC2::SecurityGroup`, `AWS::NetworkFirewall::FirewallPolicy`, and
    # `AWS::EC2::Subnet`.
    member resource_type : ::String, "ResourceType", required: true

    define_shape_methods
  end

  class GetViolationDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Violation detail for a resource.
    member violation_detail : AWS::FMS::ViolationDetail, "ViolationDetail"

    define_shape_methods
  end

  struct InternalErrorExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because of a system problem, even though the
  # request was valid. Retry your request.
  class InternalErrorException < ServiceError
    cbor_error InternalErrorExceptionPayload, message: message
  end

  struct InvalidInputExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The parameters of the request were invalid.
  class InvalidInputException < ServiceError
    cbor_error InvalidInputExceptionPayload, message: message
  end

  # Violation detail for the entries in a network ACL resource.
  class InvalidNetworkAclEntriesViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The VPC where the violation was found.
    member vpc : ::String, "Vpc"

    # The subnet that's associated with the network ACL.
    member subnet : ::String, "Subnet"

    # The Availability Zone where the network ACL is in use.
    member subnet_availability_zone : ::String, "SubnetAvailabilityZone"

    # The network ACL containing the entry violations.
    member current_associated_network_acl : ::String, "CurrentAssociatedNetworkAcl"

    # Detailed information about the entry violations in the network ACL.
    member entry_violations : ::Array(AWS::FMS::EntryViolation), "EntryViolations"

    define_shape_methods
  end

  struct InvalidOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because there was nothing to do or the operation
  # wasn't possible. For example, you might have submitted an
  # `AssociateAdminAccount` request for an account ID that was already set
  # as the Firewall Manager administrator. Or you might have tried to access
  # a Region that's disabled by default, and that you need to enable for the
  # Firewall Manager administrator account and for Organizations before you
  # can access it.
  class InvalidOperationException < ServiceError
    cbor_error InvalidOperationExceptionPayload, message: message
  end

  struct InvalidTypeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The value of the `Type` parameter is invalid.
  class InvalidTypeException < ServiceError
    cbor_error InvalidTypeExceptionPayload, message: message
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation exceeds a resource limit, for example, the maximum number
  # of `policy` objects that you can create for an Amazon Web Services
  # account. For more information, see [Firewall Manager
  # Limits](https://docs.aws.amazon.com/waf/latest/developerguide/fms-limits.html)
  # in the *WAF Developer Guide*.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListAdminAccountsForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Firewall Manager to return
    # for this request. If more objects are available, in the response,
    # Firewall Manager provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAdminAccountsForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of Firewall Manager administrator accounts within the
    # organization that were onboarded as administrators by
    # AssociateAdminAccount or PutAdminAccount.
    member admin_accounts : ::Array(AWS::FMS::AdminAccountSummary), "AdminAccounts"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAdminsManagingAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Firewall Manager to return
    # for this request. If more objects are available, in the response,
    # Firewall Manager provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAdminsManagingAccountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of accounts who manage member accounts within their
    # AdminScope.
    member admin_accounts : ::Array(::String), "AdminAccounts"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAppsListsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether the lists to retrieve are default lists owned by
    # Firewall Manager.
    member default_lists : ::Bool, "DefaultLists"

    # If you specify a value for `MaxResults` in your list request, and you
    # have more objects than the maximum, Firewall Manager returns this
    # token in the response. For all but the first request, you provide the
    # token returned by the prior request in the request parameters, to
    # retrieve the next batch of objects.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The maximum number of objects that you want Firewall Manager to return
    # for this request. If more objects are available, in the response,
    # Firewall Manager provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    #
    # If you don't specify this, Firewall Manager returns all available
    # objects.
    member max_results : ::Int32, "MaxResults", required: true

    define_shape_methods
  end

  class ListAppsListsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of `AppsListDataSummary` objects.
    member apps_lists : ::Array(AWS::FMS::AppsListDataSummary), "AppsLists"

    # If you specify a value for `MaxResults` in your list request, and you
    # have more objects than the maximum, Firewall Manager returns this
    # token in the response. You can use this token in subsequent requests
    # to retrieve the next batch of objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListComplianceStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Firewall Manager policy that you want the details for.
    member policy_id : ::String, "PolicyId", required: true

    # If you specify a value for `MaxResults` and you have more
    # `PolicyComplianceStatus` objects than the number that you specify for
    # `MaxResults`, Firewall Manager returns a `NextToken` value in the
    # response that allows you to list another group of
    # `PolicyComplianceStatus` objects. For the second and subsequent
    # `ListComplianceStatus` requests, specify the value of `NextToken` from
    # the previous response to get information about another batch of
    # `PolicyComplianceStatus` objects.
    member next_token : ::String, "NextToken"

    # Specifies the number of `PolicyComplianceStatus` objects that you want
    # Firewall Manager to return for this request. If you have more
    # `PolicyComplianceStatus` objects than the number that you specify for
    # `MaxResults`, the response includes a `NextToken` value that you can
    # use to get another batch of `PolicyComplianceStatus` objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListComplianceStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of `PolicyComplianceStatus` objects.
    member policy_compliance_status_list : ::Array(AWS::FMS::PolicyComplianceStatus), "PolicyComplianceStatusList"

    # If you have more `PolicyComplianceStatus` objects than the number that
    # you specified for `MaxResults` in the request, the response includes a
    # `NextToken` value. To list more `PolicyComplianceStatus` objects,
    # submit another `ListComplianceStatus` request, and specify the
    # `NextToken` value from the response in the `NextToken` value in the
    # next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDiscoveredResourcesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services account IDs to discover resources in. Only one
    # account is supported per request. The account must be a member of your
    # organization.
    member member_account_ids : ::Array(::String), "MemberAccountIds", required: true

    # **Required.**
    # The type of resources to discover.
    member resource_type : ::String, "ResourceType", required: true

    # The maximum number of objects that you want Firewall Manager to return
    # for this request. If more objects are available, in the response,
    # Firewall Manager provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDiscoveredResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Details of the resources that were discovered.
    member items : ::Array(AWS::FMS::DiscoveredResource), "Items"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMemberAccountsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you specify a value for `MaxResults` and you have more account IDs
    # than the number that you specify for `MaxResults`, Firewall Manager
    # returns a `NextToken` value in the response that allows you to list
    # another group of IDs. For the second and subsequent
    # `ListMemberAccountsRequest` requests, specify the value of `NextToken`
    # from the previous response to get information about another batch of
    # member account IDs.
    member next_token : ::String, "NextToken"

    # Specifies the number of member account IDs that you want Firewall
    # Manager to return for this request. If you have more IDs than the
    # number that you specify for `MaxResults`, the response includes a
    # `NextToken` value that you can use to get another batch of member
    # account IDs.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMemberAccountsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of account IDs.
    member member_accounts : ::Array(::String), "MemberAccounts"

    # If you have more member account IDs than the number that you specified
    # for `MaxResults` in the request, the response includes a `NextToken`
    # value. To list more IDs, submit another `ListMemberAccounts` request,
    # and specify the `NextToken` value from the response in the `NextToken`
    # value in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you specify a value for `MaxResults` and you have more
    # `PolicySummary` objects than the number that you specify for
    # `MaxResults`, Firewall Manager returns a `NextToken` value in the
    # response that allows you to list another group of `PolicySummary`
    # objects. For the second and subsequent `ListPolicies` requests,
    # specify the value of `NextToken` from the previous response to get
    # information about another batch of `PolicySummary` objects.
    member next_token : ::String, "NextToken"

    # Specifies the number of `PolicySummary` objects that you want Firewall
    # Manager to return for this request. If you have more `PolicySummary`
    # objects than the number that you specify for `MaxResults`, the
    # response includes a `NextToken` value that you can use to get another
    # batch of `PolicySummary` objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of `PolicySummary` objects.
    member policy_list : ::Array(AWS::FMS::PolicySummary), "PolicyList"

    # If you have more `PolicySummary` objects than the number that you
    # specified for `MaxResults` in the request, the response includes a
    # `NextToken` value. To list more `PolicySummary` objects, submit
    # another `ListPolicies` request, and specify the `NextToken` value from
    # the response in the `NextToken` value in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProtocolsListsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether the lists to retrieve are default lists owned by
    # Firewall Manager.
    member default_lists : ::Bool, "DefaultLists"

    # If you specify a value for `MaxResults` in your list request, and you
    # have more objects than the maximum, Firewall Manager returns this
    # token in the response. For all but the first request, you provide the
    # token returned by the prior request in the request parameters, to
    # retrieve the next batch of objects.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The maximum number of objects that you want Firewall Manager to return
    # for this request. If more objects are available, in the response,
    # Firewall Manager provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    #
    # If you don't specify this, Firewall Manager returns all available
    # objects.
    member max_results : ::Int32, "MaxResults", required: true

    define_shape_methods
  end

  class ListProtocolsListsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of `ProtocolsListDataSummary` objects.
    member protocols_lists : ::Array(AWS::FMS::ProtocolsListDataSummary), "ProtocolsLists"

    # If you specify a value for `MaxResults` in your list request, and you
    # have more objects than the maximum, Firewall Manager returns this
    # token in the response. You can use this token in subsequent requests
    # to retrieve the next batch of objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceSetResourcesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the resource set, used in a request to refer
    # to the resource set.
    member identifier : ::String, "Identifier", required: true

    # The maximum number of objects that you want Firewall Manager to return
    # for this request. If more objects are available, in the response,
    # Firewall Manager provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceSetResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of the associated resources' uniform resource identifiers
    # (URI).
    member items : ::Array(AWS::FMS::Resource), "Items", required: true

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceSetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Firewall Manager to return
    # for this request. If more objects are available, in the response,
    # Firewall Manager provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListResourceSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of `ResourceSetSummary` objects.
    member resource_sets : ::Array(AWS::FMS::ResourceSetSummary), "ResourceSets"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Firewall Manager returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to return tags for. The
    # Firewall Manager resources that support tagging are policies,
    # applications lists, and protocols lists.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags associated with the resource.
    member tag_list : ::Array(AWS::FMS::Tag), "TagList"

    define_shape_methods
  end

  class ListThirdPartyFirewallFirewallPoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the third-party firewall vendor.
    member third_party_firewall : (AWS::FMS::ThirdPartyFirewall | ::String), "ThirdPartyFirewall", converter: AWS::FMS::Converters::ThirdPartyFirewall, required: true

    # If the previous response included a `NextToken` element, the specified
    # third-party firewall vendor is associated with more third-party
    # firewall policies. To get more third-party firewall policies, submit
    # another `ListThirdPartyFirewallFirewallPoliciesRequest` request.
    #
    # For the value of `NextToken`, specify the value of `NextToken` from
    # the previous response. If the previous response didn't include a
    # `NextToken` element, there are no more third-party firewall policies
    # to get.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The maximum number of third-party firewall policies that you want
    # Firewall Manager to return. If the specified third-party firewall
    # vendor is associated with more than `MaxResults` firewall policies,
    # the response includes a `NextToken` element. `NextToken` contains an
    # encrypted token that identifies the first third-party firewall
    # policies that Firewall Manager will return if you submit another
    # request.
    member max_results : ::Int32, "MaxResults", required: true

    define_shape_methods
  end

  class ListThirdPartyFirewallFirewallPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list that contains one `ThirdPartyFirewallFirewallPolicies` element
    # for each third-party firewall policies that the specified third-party
    # firewall vendor is associated with. Each
    # `ThirdPartyFirewallFirewallPolicies` element contains the firewall
    # policy name and ID.
    member third_party_firewall_firewall_policies : ::Array(AWS::FMS::ThirdPartyFirewallFirewallPolicy), "ThirdPartyFirewallFirewallPolicies"

    # The value that you will use for `NextToken` in the next
    # `ListThirdPartyFirewallFirewallPolicies` request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::MarketplaceSubscriptionOnboardingStatus, MarketplaceSubscriptionOnboardingStatus,
    {NoSubscription, "NO_SUBSCRIPTION", ""},
    {NotComplete, "NOT_COMPLETE", ""},
    {Complete, "COMPLETE", ""},
  )

  # Defines a Firewall Manager network ACL policy. This is used in the
  # `PolicyOption` of a `SecurityServicePolicyData` for a `Policy`, when the
  # `SecurityServicePolicyData` type is set to `NETWORK_ACL_COMMON`.
  #
  # For information about network ACLs, see [Control traffic to subnets
  # using network
  # ACLs](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-network-acls.html)
  # in the *Amazon Virtual Private Cloud User Guide*.
  class NetworkAclCommonPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The definition of the first and last rules for the network ACL policy.
    member network_acl_entry_set : AWS::FMS::NetworkAclEntrySet, "NetworkAclEntrySet", required: true

    define_shape_methods
  end

  # Describes a rule in a network ACL.
  #
  # Each network ACL has a set of numbered ingress rules and a separate set
  # of numbered egress rules. When determining whether a packet should be
  # allowed in or out of a subnet associated with the network ACL, Amazon
  # Web Services processes the entries in the network ACL according to the
  # rule numbers, in ascending order.
  #
  # When you manage an individual network ACL, you explicitly specify the
  # rule numbers. When you specify the network ACL rules in a Firewall
  # Manager policy, you provide the rules to run first, in the order that
  # you want them to run, and the rules to run last, in the order that you
  # want them to run. Firewall Manager assigns the rule numbers for you when
  # you save the network ACL policy specification.
  class NetworkAclEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The protocol number. A value of "-1" means all protocols.
    member protocol : ::String, "Protocol", required: true

    # **Required.**
    # Indicates whether to allow or deny the traffic that matches the rule.
    member rule_action : (AWS::FMS::NetworkAclRuleAction | ::String), "RuleAction", converter: AWS::FMS::Converters::NetworkAclRuleAction, required: true

    # **Required.**
    # Indicates whether the rule is an egress, or outbound, rule (applied to
    # traffic leaving the subnet). If it's not an egress rule, then it's an
    # ingress, or inbound, rule.
    member egress : ::Bool, "Egress", required: true

    # ICMP protocol: The ICMP type and code.
    member icmp_type_code : AWS::FMS::NetworkAclIcmpTypeCode, "IcmpTypeCode"

    # TCP or UDP protocols: The range of ports the rule applies to.
    member port_range : AWS::FMS::NetworkAclPortRange, "PortRange"

    # The IPv4 network range to allow or deny, in CIDR notation.
    member cidr_block : ::String, "CidrBlock"

    # The IPv6 network range to allow or deny, in CIDR notation.
    member ipv6_cidr_block : ::String, "Ipv6CidrBlock"

    define_shape_methods
  end

  # The configuration of the first and last rules for the network ACL
  # policy, and the remediation settings for each.
  class NetworkAclEntrySet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Applies only when remediation is enabled for the policy as a whole.
    # Firewall Manager uses this setting when it finds policy violations
    # that involve conflicts between the custom entries and the policy
    # entries.
    #
    # If forced remediation is disabled, Firewall Manager marks the network
    # ACL as noncompliant and does not try to remediate. For more
    # information about the remediation behavior, see [Remediation for
    # managed network
    # ACLs](https://docs.aws.amazon.com/waf/latest/developerguide/network-acl-policies.html#network-acls-remediation)
    # in the *Firewall Manager Developer Guide*.
    member force_remediate_for_first_entries : ::Bool, "ForceRemediateForFirstEntries", required: true

    # **Required.**
    # Applies only when remediation is enabled for the policy as a whole.
    # Firewall Manager uses this setting when it finds policy violations
    # that involve conflicts between the custom entries and the policy
    # entries.
    #
    # If forced remediation is disabled, Firewall Manager marks the network
    # ACL as noncompliant and does not try to remediate. For more
    # information about the remediation behavior, see [Remediation for
    # managed network
    # ACLs](https://docs.aws.amazon.com/waf/latest/developerguide/network-acl-policies.html#network-acls-remediation)
    # in the *Firewall Manager Developer Guide*.
    member force_remediate_for_last_entries : ::Bool, "ForceRemediateForLastEntries", required: true

    # The rules that you want to run first in the Firewall Manager managed
    # network ACLs.
    #
    # **Note:**
    #
    # Provide these in the order in which you want them to run. Firewall
    # Manager will assign the specific rule numbers for you, in the network
    # ACLs that it creates.
    #
    # You must specify at least one first entry or one last entry in any
    # network ACL policy.
    member first_entries : ::Array(AWS::FMS::NetworkAclEntry), "FirstEntries"

    # The rules that you want to run last in the Firewall Manager managed
    # network ACLs.
    #
    # **Note:**
    #
    # Provide these in the order in which you want them to run. Firewall
    # Manager will assign the specific rule numbers for you, in the network
    # ACLs that it creates.
    #
    # You must specify at least one first entry or one last entry in any
    # network ACL policy.
    member last_entries : ::Array(AWS::FMS::NetworkAclEntry), "LastEntries"

    define_shape_methods
  end

  # ICMP protocol: The ICMP type and code.
  class NetworkAclIcmpTypeCode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # ICMP code.
    member code : ::Int32, "Code"

    # ICMP type.
    member type_ : ::Int32, "Type"

    define_shape_methods
  end

  # TCP or UDP protocols: The range of ports the rule applies to.
  class NetworkAclPortRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The beginning port number of the range.
    member from : ::Int32, "From"

    # The ending port number of the range.
    member to : ::Int32, "To"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::NetworkAclRuleAction, NetworkAclRuleAction,
    {Allow, "allow", ""},
    {Deny, "deny", ""},
  )

  # Violation detail for an internet gateway route with an inactive state in
  # the customer subnet route table or Network Firewall subnet route table.
  class NetworkFirewallBlackHoleRouteDetectedViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The subnet that has an inactive state.
    member violation_target : ::String, "ViolationTarget"

    # Information about the route table ID.
    member route_table_id : ::String, "RouteTableId"

    # Information about the VPC ID.
    member vpc_id : ::String, "VpcId"

    # Information about the route or routes that are in violation.
    member violating_routes : ::Array(AWS::FMS::Route), "ViolatingRoutes"

    define_shape_methods
  end

  # Violation detail for the subnet for which internet traffic that hasn't
  # been inspected.
  class NetworkFirewallInternetTrafficNotInspectedViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The subnet ID.
    member subnet_id : ::String, "SubnetId"

    # The subnet Availability Zone.
    member subnet_availability_zone : ::String, "SubnetAvailabilityZone"

    # Information about the route table ID.
    member route_table_id : ::String, "RouteTableId"

    # The route or routes that are in violation.
    member violating_routes : ::Array(AWS::FMS::Route), "ViolatingRoutes"

    # Information about whether the route table is used in another
    # Availability Zone.
    member is_route_table_used_in_different_az : ::Bool, "IsRouteTableUsedInDifferentAZ", default: false

    # Information about the subnet route table for the current firewall.
    member current_firewall_subnet_route_table : ::String, "CurrentFirewallSubnetRouteTable"

    # The expected endpoint for the current firewall.
    member expected_firewall_endpoint : ::String, "ExpectedFirewallEndpoint"

    # The firewall subnet ID.
    member firewall_subnet_id : ::String, "FirewallSubnetId"

    # The firewall subnet routes that are expected.
    member expected_firewall_subnet_routes : ::Array(AWS::FMS::ExpectedRoute), "ExpectedFirewallSubnetRoutes"

    # The actual firewall subnet routes.
    member actual_firewall_subnet_routes : ::Array(AWS::FMS::Route), "ActualFirewallSubnetRoutes"

    # The internet gateway ID.
    member internet_gateway_id : ::String, "InternetGatewayId"

    # The current route table for the internet gateway.
    member current_internet_gateway_route_table : ::String, "CurrentInternetGatewayRouteTable"

    # The internet gateway routes that are expected.
    member expected_internet_gateway_routes : ::Array(AWS::FMS::ExpectedRoute), "ExpectedInternetGatewayRoutes"

    # The actual internet gateway routes.
    member actual_internet_gateway_routes : ::Array(AWS::FMS::Route), "ActualInternetGatewayRoutes"

    # Information about the VPC ID.
    member vpc_id : ::String, "VpcId"

    define_shape_methods
  end

  # Violation detail for the improperly configured subnet route. It's
  # possible there is a missing route table route, or a configuration that
  # causes traffic to cross an Availability Zone boundary.
  class NetworkFirewallInvalidRouteConfigurationViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The subnets that are affected.
    member affected_subnets : ::Array(::String), "AffectedSubnets"

    # The route table ID.
    member route_table_id : ::String, "RouteTableId"

    # Information about whether the route table is used in another
    # Availability Zone.
    member is_route_table_used_in_different_az : ::Bool, "IsRouteTableUsedInDifferentAZ", default: false

    # The route that's in violation.
    member violating_route : AWS::FMS::Route, "ViolatingRoute"

    # The subnet route table for the current firewall.
    member current_firewall_subnet_route_table : ::String, "CurrentFirewallSubnetRouteTable"

    # The firewall endpoint that's expected.
    member expected_firewall_endpoint : ::String, "ExpectedFirewallEndpoint"

    # The actual firewall endpoint.
    member actual_firewall_endpoint : ::String, "ActualFirewallEndpoint"

    # The expected subnet ID for the firewall.
    member expected_firewall_subnet_id : ::String, "ExpectedFirewallSubnetId"

    # The actual subnet ID for the firewall.
    member actual_firewall_subnet_id : ::String, "ActualFirewallSubnetId"

    # The firewall subnet routes that are expected.
    member expected_firewall_subnet_routes : ::Array(AWS::FMS::ExpectedRoute), "ExpectedFirewallSubnetRoutes"

    # The actual firewall subnet routes that are expected.
    member actual_firewall_subnet_routes : ::Array(AWS::FMS::Route), "ActualFirewallSubnetRoutes"

    # The internet gateway ID.
    member internet_gateway_id : ::String, "InternetGatewayId"

    # The route table for the current internet gateway.
    member current_internet_gateway_route_table : ::String, "CurrentInternetGatewayRouteTable"

    # The expected routes for the internet gateway.
    member expected_internet_gateway_routes : ::Array(AWS::FMS::ExpectedRoute), "ExpectedInternetGatewayRoutes"

    # The actual internet gateway routes.
    member actual_internet_gateway_routes : ::Array(AWS::FMS::Route), "ActualInternetGatewayRoutes"

    # Information about the VPC ID.
    member vpc_id : ::String, "VpcId"

    define_shape_methods
  end

  # Violation detail for Network Firewall for a subnet that's not associated
  # to the expected Firewall Manager managed route table.
  class NetworkFirewallMissingExpectedRTViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Network Firewall or VPC resource that's in violation.
    member violation_target : ::String, "ViolationTarget"

    # The resource ID of the VPC associated with a violating subnet.
    member vpc : ::String, "VPC"

    # The Availability Zone of a violating subnet.
    member availability_zone : ::String, "AvailabilityZone"

    # The resource ID of the current route table that's associated with the
    # subnet, if one is available.
    member current_route_table : ::String, "CurrentRouteTable"

    # The resource ID of the route table that should be associated with the
    # subnet.
    member expected_route_table : ::String, "ExpectedRouteTable"

    define_shape_methods
  end

  # Violation detail for an expected route missing in Network Firewall.
  class NetworkFirewallMissingExpectedRoutesViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The target of the violation.
    member violation_target : ::String, "ViolationTarget"

    # The expected routes.
    member expected_routes : ::Array(AWS::FMS::ExpectedRoute), "ExpectedRoutes"

    # Information about the VPC ID.
    member vpc_id : ::String, "VpcId"

    define_shape_methods
  end

  # Violation detail for Network Firewall for a subnet that doesn't have a
  # Firewall Manager managed firewall in its VPC.
  class NetworkFirewallMissingFirewallViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Network Firewall or VPC resource that's in violation.
    member violation_target : ::String, "ViolationTarget"

    # The resource ID of the VPC associated with a violating subnet.
    member vpc : ::String, "VPC"

    # The Availability Zone of a violating subnet.
    member availability_zone : ::String, "AvailabilityZone"

    # The reason the resource has this violation, if one is available.
    member target_violation_reason : ::String, "TargetViolationReason"

    define_shape_methods
  end

  # Violation detail for Network Firewall for an Availability Zone that's
  # missing the expected Firewall Manager managed subnet.
  class NetworkFirewallMissingSubnetViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Network Firewall or VPC resource that's in violation.
    member violation_target : ::String, "ViolationTarget"

    # The resource ID of the VPC associated with a violating subnet.
    member vpc : ::String, "VPC"

    # The Availability Zone of a violating subnet.
    member availability_zone : ::String, "AvailabilityZone"

    # The reason the resource has this violation, if one is available.
    member target_violation_reason : ::String, "TargetViolationReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::NetworkFirewallOverrideAction, NetworkFirewallOverrideAction,
    {DropToAlert, "DROP_TO_ALERT", ""},
  )

  # Configures the firewall policy deployment model of Network Firewall. For
  # information about Network Firewall deployment models, see [Network
  # Firewall example architectures with
  # routing](https://docs.aws.amazon.com/network-firewall/latest/developerguide/architectures.html)
  # in the *Network Firewall Developer Guide*.
  class NetworkFirewallPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defines the deployment model to use for the firewall policy. To use a
    # distributed model, set
    # [PolicyOption](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_PolicyOption.html)
    # to `NULL`.
    member firewall_deployment_model : (AWS::FMS::FirewallDeploymentModel | ::String), "FirewallDeploymentModel", converter: AWS::FMS::Converters::FirewallDeploymentModel

    define_shape_methods
  end

  # The definition of the Network Firewall firewall policy.
  class NetworkFirewallPolicyDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The stateless rule groups that are used in the Network Firewall
    # firewall policy.
    member stateless_rule_groups : ::Array(AWS::FMS::StatelessRuleGroup), "StatelessRuleGroups"

    # The actions to take on packets that don't match any of the stateless
    # rule groups.
    member stateless_default_actions : ::Array(::String), "StatelessDefaultActions"

    # The actions to take on packet fragments that don't match any of the
    # stateless rule groups.
    member stateless_fragment_default_actions : ::Array(::String), "StatelessFragmentDefaultActions"

    # Names of custom actions that are available for use in the stateless
    # default actions settings.
    member stateless_custom_actions : ::Array(::String), "StatelessCustomActions"

    # The stateful rule groups that are used in the Network Firewall
    # firewall policy.
    member stateful_rule_groups : ::Array(AWS::FMS::StatefulRuleGroup), "StatefulRuleGroups"

    # The default actions to take on a packet that doesn't match any
    # stateful rules. The stateful default action is optional, and is only
    # valid when using the strict rule order.
    #
    # Valid values of the stateful default action:
    #
    # - aws:drop_strict
    # - aws:drop_established
    # - aws:alert_strict
    # - aws:alert_established
    member stateful_default_actions : ::Array(::String), "StatefulDefaultActions"

    # Additional options governing how Network Firewall handles stateful
    # rules. The stateful rule groups that you use in your policy must have
    # stateful rule options settings that are compatible with these
    # settings.
    member stateful_engine_options : AWS::FMS::StatefulEngineOptions, "StatefulEngineOptions"

    define_shape_methods
  end

  # Violation detail for Network Firewall for a firewall policy that has a
  # different NetworkFirewallPolicyDescription than is required by the
  # Firewall Manager policy.
  class NetworkFirewallPolicyModifiedViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Network Firewall or VPC resource that's in violation.
    member violation_target : ::String, "ViolationTarget"

    # The policy that's currently in use in the individual account.
    member current_policy_description : AWS::FMS::NetworkFirewallPolicyDescription, "CurrentPolicyDescription"

    # The policy that should be in use in the individual account in order to
    # be compliant.
    member expected_policy_description : AWS::FMS::NetworkFirewallPolicyDescription, "ExpectedPolicyDescription"

    define_shape_methods
  end

  # The setting that allows the policy owner to change the behavior of the
  # rule group within a policy.
  class NetworkFirewallStatefulRuleGroupOverride
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The action that changes the rule group from `DROP` to `ALERT`. This
    # only applies to managed rule groups.
    member action : (AWS::FMS::NetworkFirewallOverrideAction | ::String), "Action", converter: AWS::FMS::Converters::NetworkFirewallOverrideAction

    define_shape_methods
  end

  # Violation detail for an unexpected route that's present in a route
  # table.
  class NetworkFirewallUnexpectedFirewallRoutesViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The subnet ID for the firewall.
    member firewall_subnet_id : ::String, "FirewallSubnetId"

    # The routes that are in violation.
    member violating_routes : ::Array(AWS::FMS::Route), "ViolatingRoutes"

    # The ID of the route table.
    member route_table_id : ::String, "RouteTableId"

    # The endpoint of the firewall.
    member firewall_endpoint : ::String, "FirewallEndpoint"

    # Information about the VPC ID.
    member vpc_id : ::String, "VpcId"

    define_shape_methods
  end

  # Violation detail for an unexpected gateway route that’s present in a
  # route table.
  class NetworkFirewallUnexpectedGatewayRoutesViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the gateway ID.
    member gateway_id : ::String, "GatewayId"

    # The routes that are in violation.
    member violating_routes : ::Array(AWS::FMS::Route), "ViolatingRoutes"

    # Information about the route table.
    member route_table_id : ::String, "RouteTableId"

    # Information about the VPC ID.
    member vpc_id : ::String, "VpcId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::OrganizationStatus, OrganizationStatus,
    {Onboarding, "ONBOARDING", ""},
    {OnboardingComplete, "ONBOARDING_COMPLETE", ""},
    {Offboarding, "OFFBOARDING", ""},
    {OffboardingComplete, "OFFBOARDING_COMPLETE", ""},
  )

  # Defines the Organizations organizational units (OUs) that the specified
  # Firewall Manager administrator can apply policies to. For more
  # information about OUs in Organizations, see [Managing organizational
  # units
  # (OUs)](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_ous.html)
  # in the *Organizations User Guide*.
  class OrganizationalUnitScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of OUs within the organization that the specified Firewall
    # Manager administrator either can or cannot apply policies to, based on
    # the value of
    # `OrganizationalUnitScope$ExcludeSpecifiedOrganizationalUnits`. If
    # `OrganizationalUnitScope$ExcludeSpecifiedOrganizationalUnits` is set
    # to `true`, then the Firewall Manager administrator can apply policies
    # to all OUs in the organization except for the OUs in this list. If
    # `OrganizationalUnitScope$ExcludeSpecifiedOrganizationalUnits` is set
    # to `false`, then the Firewall Manager administrator can only apply
    # policies to the OUs in this list.
    member organizational_units : ::Array(::String), "OrganizationalUnits"

    # A boolean value that indicates if the administrator can apply policies
    # to all OUs within an organization. If true, the administrator can
    # manage all OUs within the organization. You can either enable
    # management of all OUs through this operation, or you can specify OUs
    # to manage in `OrganizationalUnitScope$OrganizationalUnits`. You cannot
    # specify both.
    member all_organizational_units_enabled : ::Bool, "AllOrganizationalUnitsEnabled", default: false

    # A boolean value that excludes the OUs in
    # `OrganizationalUnitScope$OrganizationalUnits` from the administrator's
    # scope. If true, the Firewall Manager administrator can apply policies
    # to all OUs in the organization except for the OUs listed in
    # `OrganizationalUnitScope$OrganizationalUnits`. You can either specify
    # a list of OUs to exclude by
    # `OrganizationalUnitScope$OrganizationalUnits`, or you can enable
    # management of all OUs by
    # `OrganizationalUnitScope$AllOrganizationalUnitsEnabled`. You cannot
    # specify both.
    member exclude_specified_organizational_units : ::Bool, "ExcludeSpecifiedOrganizationalUnits", default: false

    define_shape_methods
  end

  # The reference rule that partially matches the `ViolationTarget` rule and
  # violation reason.
  class PartialMatch
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The reference rule from the primary security group of the Firewall
    # Manager policy.
    member reference : ::String, "Reference"

    # The violation reason.
    member target_violation_reasons : ::Array(::String), "TargetViolationReasons"

    define_shape_methods
  end

  # An Firewall Manager policy.
  class Policy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Firewall Manager policy.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # Details about the security service that is being used to protect the
    # resources.
    member security_service_policy_data : AWS::FMS::SecurityServicePolicyData, "SecurityServicePolicyData", required: true

    # **Required.**
    # The type of resource protected by or in scope of the policy. This is
    # in the format shown in the [Amazon Web Services Resource Types
    # Reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html).
    # To apply this policy to multiple resource types, specify a resource
    # type of `ResourceTypeList` and then specify the resource types in a
    # `ResourceTypeList`.
    #
    # The following are valid resource types for each Firewall Manager
    # policy type:
    #
    # - Amazon Web Services WAF Classic - `AWS::ApiGateway::Stage`,
    #   `AWS::CloudFront::Distribution`, and
    #   `AWS::ElasticLoadBalancingV2::LoadBalancer`.
    # - WAF - `AWS::ApiGateway::Stage`,
    #   `AWS::ElasticLoadBalancingV2::LoadBalancer`, and
    #   `AWS::CloudFront::Distribution`.
    # - Shield Advanced - `AWS::ElasticLoadBalancingV2::LoadBalancer`,
    #   `AWS::ElasticLoadBalancing::LoadBalancer`, `AWS::EC2::EIP`, and
    #   `AWS::CloudFront::Distribution`.
    # - Network ACL - `AWS::EC2::Subnet`.
    # - Security group usage audit - `AWS::EC2::SecurityGroup`.
    # - Security group content audit - `AWS::EC2::SecurityGroup`,
    #   `AWS::EC2::NetworkInterface`, and `AWS::EC2::Instance`.
    # - DNS Firewall, Network Firewall, and third-party firewall -
    #   `AWS::EC2::VPC`.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # If set to `True`, resources with the tags that are specified in the
    # `ResourceTag` array are not in scope of the policy. If set to `False`,
    # and the `ResourceTag` array is not null, only resources with the
    # specified tags are in scope of the policy.
    member exclude_resource_tags : ::Bool, "ExcludeResourceTags", default: false, required: true

    # **Required.**
    # Indicates if the policy should be automatically applied to new
    # resources.
    member remediation_enabled : ::Bool, "RemediationEnabled", default: false, required: true

    # The ID of the Firewall Manager policy.
    member policy_id : ::String, "PolicyId"

    # A unique identifier for each update to the policy. When issuing a
    # `PutPolicy` request, the `PolicyUpdateToken` in the request must match
    # the `PolicyUpdateToken` of the current policy version. To get the
    # `PolicyUpdateToken` of the current policy version, use a `GetPolicy`
    # request.
    member policy_update_token : ::String, "PolicyUpdateToken"

    # An array of `ResourceType` objects. Use this only to specify multiple
    # resource types. To specify a single resource type, use `ResourceType`.
    member resource_type_list : ::Array(::String), "ResourceTypeList"

    # An array of `ResourceTag` objects.
    member resource_tags : ::Array(AWS::FMS::ResourceTag), "ResourceTags"

    # Indicates whether Firewall Manager should automatically remove
    # protections from resources that leave the policy scope and clean up
    # resources that Firewall Manager is managing for accounts when those
    # accounts leave policy scope. For example, Firewall Manager will
    # disassociate a Firewall Manager managed web ACL from a protected
    # customer resource when the customer resource leaves policy scope.
    #
    # By default, Firewall Manager doesn't remove protections or delete
    # Firewall Manager managed resources.
    #
    # This option is not available for Shield Advanced or WAF Classic
    # policies.
    member delete_unused_fm_managed_resources : ::Bool, "DeleteUnusedFMManagedResources", default: false

    # Specifies the Amazon Web Services account IDs and Organizations
    # organizational units (OUs) to include in the policy. Specifying an OU
    # is the equivalent of specifying all accounts in the OU and in any of
    # its child OUs, including any child OUs and accounts that are added at
    # a later time.
    #
    # You can specify inclusions or exclusions, but not both. If you specify
    # an `IncludeMap`, Firewall Manager applies the policy to all accounts
    # specified by the `IncludeMap`, and does not evaluate any `ExcludeMap`
    # specifications. If you do not specify an `IncludeMap`, then Firewall
    # Manager applies the policy to all accounts except for those specified
    # by the `ExcludeMap`.
    #
    # You can specify account IDs, OUs, or a combination:
    #
    # - Specify account IDs by setting the key to `ACCOUNT`. For example,
    #   the following is a valid map: `{“ACCOUNT” : [“accountID1”,
    #   “accountID2”]}`.
    # - Specify OUs by setting the key to `ORG_UNIT`. For example, the
    #   following is a valid map: `{“ORG_UNIT” : [“ouid111”,
    #   “ouid112”]}`.
    # - Specify accounts and OUs together in a single map, separated with a
    #   comma. For example, the following is a valid map: `{“ACCOUNT” :
    #   [“accountID1”, “accountID2”], “ORG_UNIT” :
    #   [“ouid111”, “ouid112”]}`.
    member include_map : ::Hash((AWS::FMS::CustomerPolicyScopeIdType | ::String), ::Array(::String)), "IncludeMap", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::FMS::CustomerPolicyScopeIdType, AWS::JSON::IdentityConverter(::Array(::String)))

    # Specifies the Amazon Web Services account IDs and Organizations
    # organizational units (OUs) to exclude from the policy. Specifying an
    # OU is the equivalent of specifying all accounts in the OU and in any
    # of its child OUs, including any child OUs and accounts that are added
    # at a later time.
    #
    # You can specify inclusions or exclusions, but not both. If you specify
    # an `IncludeMap`, Firewall Manager applies the policy to all accounts
    # specified by the `IncludeMap`, and does not evaluate any `ExcludeMap`
    # specifications. If you do not specify an `IncludeMap`, then Firewall
    # Manager applies the policy to all accounts except for those specified
    # by the `ExcludeMap`.
    #
    # You can specify account IDs, OUs, or a combination:
    #
    # - Specify account IDs by setting the key to `ACCOUNT`. For example,
    #   the following is a valid map: `{“ACCOUNT” : [“accountID1”,
    #   “accountID2”]}`.
    # - Specify OUs by setting the key to `ORG_UNIT`. For example, the
    #   following is a valid map: `{“ORG_UNIT” : [“ouid111”,
    #   “ouid112”]}`.
    # - Specify accounts and OUs together in a single map, separated with a
    #   comma. For example, the following is a valid map: `{“ACCOUNT” :
    #   [“accountID1”, “accountID2”], “ORG_UNIT” :
    #   [“ouid111”, “ouid112”]}`.
    member exclude_map : ::Hash((AWS::FMS::CustomerPolicyScopeIdType | ::String), ::Array(::String)), "ExcludeMap", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::FMS::CustomerPolicyScopeIdType, AWS::JSON::IdentityConverter(::Array(::String)))

    # The unique identifiers of the resource sets used by the policy.
    member resource_set_ids : ::Array(::String), "ResourceSetIds"

    # Your description of the Firewall Manager policy.
    member policy_description : ::String, "PolicyDescription"

    # Indicates whether the policy is in or out of an admin's policy or
    # Region scope.
    #
    # - `ACTIVE` - The administrator can manage and delete the policy.
    # - `OUT_OF_ADMIN_SCOPE` - The administrator can view the policy, but
    #   they can't edit or delete the policy. Existing policy protections
    #   stay in place. Any new resources that come into scope of the policy
    #   won't be protected.
    member policy_status : (AWS::FMS::CustomerPolicyStatus | ::String), "PolicyStatus", converter: AWS::FMS::Converters::CustomerPolicyStatus

    # Specifies whether to combine multiple resource tags with AND, so that
    # a resource must have all tags to be included or excluded, or OR, so
    # that a resource must have at least one tag.
    #
    # Default: `AND`
    member resource_tag_logical_operator : (AWS::FMS::ResourceTagLogicalOperator | ::String), "ResourceTagLogicalOperator", converter: AWS::FMS::Converters::ResourceTagLogicalOperator

    define_shape_methods
  end

  # Describes the noncompliant resources in a member account for a specific
  # Firewall Manager policy. A maximum of 100 entries are displayed. If more
  # than 100 resources are noncompliant, `EvaluationLimitExceeded` is set to
  # `True`.
  class PolicyComplianceDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account that created the Firewall Manager
    # policy.
    member policy_owner : ::String, "PolicyOwner"

    # The ID of the Firewall Manager policy.
    member policy_id : ::String, "PolicyId"

    # The Amazon Web Services account ID.
    member member_account : ::String, "MemberAccount"

    # An array of resources that aren't protected by the WAF or Shield
    # Advanced policy or that aren't in compliance with the security group
    # policy.
    member violators : ::Array(AWS::FMS::ComplianceViolator), "Violators"

    # Indicates if over 100 resources are noncompliant with the Firewall
    # Manager policy.
    member evaluation_limit_exceeded : ::Bool, "EvaluationLimitExceeded", default: false

    # A timestamp that indicates when the returned information should be
    # considered out of date.
    member expired_at : ::Time, "ExpiredAt", converter: AWS::JSON::EpochSecondsConverter

    # Details about problems with dependent services, such as WAF or Config,
    # and the error message received that indicates the problem with the
    # service.
    member issue_info_map : ::Hash((AWS::FMS::DependentServiceName | ::String), ::String), "IssueInfoMap", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::FMS::DependentServiceName, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  # Indicates whether the account is compliant with the specified policy. An
  # account is considered noncompliant if it includes resources that are not
  # protected by the policy, for WAF and Shield Advanced policies, or that
  # are noncompliant with the policy, for security group policies.
  class PolicyComplianceStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account that created the Firewall Manager
    # policy.
    member policy_owner : ::String, "PolicyOwner"

    # The ID of the Firewall Manager policy.
    member policy_id : ::String, "PolicyId"

    # The name of the Firewall Manager policy.
    member policy_name : ::String, "PolicyName"

    # The member account ID.
    member member_account : ::String, "MemberAccount"

    # An array of `EvaluationResult` objects.
    member evaluation_results : ::Array(AWS::FMS::EvaluationResult), "EvaluationResults"

    # Timestamp of the last update to the `EvaluationResult` objects.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # Details about problems with dependent services, such as WAF or Config,
    # and the error message received that indicates the problem with the
    # service.
    member issue_info_map : ::Hash((AWS::FMS::DependentServiceName | ::String), ::String), "IssueInfoMap", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::FMS::DependentServiceName, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::PolicyComplianceStatusType, PolicyComplianceStatusType,
    {Compliant, "COMPLIANT", ""},
    {NonCompliant, "NON_COMPLIANT", ""},
  )

  # Contains the settings to configure a network ACL policy, a Network
  # Firewall firewall policy deployment model, or a third-party firewall
  # policy.
  class PolicyOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defines the deployment model to use for the firewall policy.
    member network_firewall_policy : AWS::FMS::NetworkFirewallPolicy, "NetworkFirewallPolicy"

    # Defines the policy options for a third-party firewall policy.
    member third_party_firewall_policy : AWS::FMS::ThirdPartyFirewallPolicy, "ThirdPartyFirewallPolicy"

    # Defines a Firewall Manager network ACL policy.
    member network_acl_common_policy : AWS::FMS::NetworkAclCommonPolicy, "NetworkAclCommonPolicy"

    define_shape_methods
  end

  # Details of the Firewall Manager policy.
  class PolicySummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the specified policy.
    member policy_arn : ::String, "PolicyArn"

    # The ID of the specified policy.
    member policy_id : ::String, "PolicyId"

    # The name of the specified policy.
    member policy_name : ::String, "PolicyName"

    # The type of resource protected by or in scope of the policy. This is
    # in the format shown in the [Amazon Web Services Resource Types
    # Reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html).
    member resource_type : ::String, "ResourceType"

    # The service that the policy is using to protect the resources. This
    # specifies the type of policy that is created, either an WAF policy, a
    # Shield Advanced policy, or a security group policy.
    member security_service_type : (AWS::FMS::SecurityServiceType | ::String), "SecurityServiceType", converter: AWS::FMS::Converters::SecurityServiceType

    # Indicates if the policy should be automatically applied to new
    # resources.
    member remediation_enabled : ::Bool, "RemediationEnabled", default: false

    # Indicates whether Firewall Manager should automatically remove
    # protections from resources that leave the policy scope and clean up
    # resources that Firewall Manager is managing for accounts when those
    # accounts leave policy scope. For example, Firewall Manager will
    # disassociate a Firewall Manager managed web ACL from a protected
    # customer resource when the customer resource leaves policy scope.
    #
    # By default, Firewall Manager doesn't remove protections or delete
    # Firewall Manager managed resources.
    #
    # This option is not available for Shield Advanced or WAF Classic
    # policies.
    member delete_unused_fm_managed_resources : ::Bool, "DeleteUnusedFMManagedResources", default: false

    # Indicates whether the policy is in or out of an admin's policy or
    # Region scope.
    #
    # - `ACTIVE` - The administrator can manage and delete the policy.
    # - `OUT_OF_ADMIN_SCOPE` - The administrator can view the policy, but
    #   they can't edit or delete the policy. Existing policy protections
    #   stay in place. Any new resources that come into scope of the policy
    #   won't be protected.
    member policy_status : (AWS::FMS::CustomerPolicyStatus | ::String), "PolicyStatus", converter: AWS::FMS::Converters::CustomerPolicyStatus

    define_shape_methods
  end

  # Defines the policy types that the specified Firewall Manager
  # administrator can manage.
  class PolicyTypeScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of policy types that the specified Firewall Manager
    # administrator can manage.
    member policy_types : ::Array((AWS::FMS::SecurityServiceType | ::String)), "PolicyTypes", converter: ::JSON::ArrayConverter(AWS::FMS::Converters::SecurityServiceType)

    # Allows the specified Firewall Manager administrator to manage all
    # Firewall Manager policy types, except for third-party policy types.
    # Third-party policy types can only be managed by the Firewall Manager
    # default administrator.
    member all_policy_types_enabled : ::Bool, "AllPolicyTypesEnabled", default: false

    define_shape_methods
  end

  # A list of remediation actions.
  class PossibleRemediationAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ordered list of remediation actions.
    member ordered_remediation_actions : ::Array(AWS::FMS::RemediationActionWithOrder), "OrderedRemediationActions", required: true

    # A description of the list of remediation actions.
    member description : ::String, "Description"

    # Information about whether an action is taken by default.
    member is_default_action : ::Bool, "IsDefaultAction", default: false

    define_shape_methods
  end

  # A list of possible remediation action lists. Each individual possible
  # remediation action is a list of individual remediation actions.
  class PossibleRemediationActions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A description of the possible remediation actions list.
    member description : ::String, "Description"

    # Information about the actions.
    member actions : ::Array(AWS::FMS::PossibleRemediationAction), "Actions"

    define_shape_methods
  end

  # An Firewall Manager protocols list.
  class ProtocolsListData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Firewall Manager protocols list.
    member list_name : ::String, "ListName", required: true

    # **Required.**
    # An array of protocols in the Firewall Manager protocols list.
    member protocols_list : ::Array(::String), "ProtocolsList", required: true

    # The ID of the Firewall Manager protocols list.
    member list_id : ::String, "ListId"

    # A unique identifier for each update to the list. When you update the
    # list, the update token must match the token of the current version of
    # the application list. You can retrieve the update token by getting the
    # list.
    member list_update_token : ::String, "ListUpdateToken"

    # The time that the Firewall Manager protocols list was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the Firewall Manager protocols list was last updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # A map of previous version numbers to their corresponding protocol
    # arrays.
    member previous_protocols_list : ::Hash(::String, ::Array(::String)), "PreviousProtocolsList"

    define_shape_methods
  end

  # Details of the Firewall Manager protocols list.
  class ProtocolsListDataSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the specified protocols list.
    member list_arn : ::String, "ListArn"

    # The ID of the specified protocols list.
    member list_id : ::String, "ListId"

    # The name of the specified protocols list.
    member list_name : ::String, "ListName"

    # An array of protocols in the Firewall Manager protocols list.
    member protocols_list : ::Array(::String), "ProtocolsList"

    define_shape_methods
  end

  class PutAdminAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services account ID to add as an Firewall Manager
    # administrator account. The account must be a member of the
    # organization that was onboarded to Firewall Manager by
    # AssociateAdminAccount. For more information about Organizations, see
    # [Managing the Amazon Web Services Accounts in Your
    # Organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts.html).
    member admin_account : ::String, "AdminAccount", required: true

    # Configures the resources that the specified Firewall Manager
    # administrator can manage. As a best practice, set the administrative
    # scope according to the principles of least privilege. Only grant the
    # administrator the specific resources or permissions that they need to
    # perform the duties of their role.
    member admin_scope : AWS::FMS::AdminScope, "AdminScope"

    define_shape_methods
  end

  class PutAppsListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the Firewall Manager applications list to be created.
    member apps_list : AWS::FMS::AppsListData, "AppsList", required: true

    # The tags associated with the resource.
    member tag_list : ::Array(AWS::FMS::Tag), "TagList"

    define_shape_methods
  end

  class PutAppsListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the Firewall Manager applications list.
    member apps_list : AWS::FMS::AppsListData, "AppsList"

    # The Amazon Resource Name (ARN) of the applications list.
    member apps_list_arn : ::String, "AppsListArn"

    define_shape_methods
  end

  class PutNotificationChannelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the SNS topic that collects
    # notifications from Firewall Manager.
    member sns_topic_arn : ::String, "SnsTopicArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that allows Amazon SNS
    # to record Firewall Manager activity.
    member sns_role_name : ::String, "SnsRoleName", required: true

    define_shape_methods
  end

  class PutPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the Firewall Manager policy to be created.
    member policy : AWS::FMS::Policy, "Policy", required: true

    # The tags to add to the Amazon Web Services resource.
    member tag_list : ::Array(AWS::FMS::Tag), "TagList"

    define_shape_methods
  end

  class PutPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the Firewall Manager policy.
    member policy : AWS::FMS::Policy, "Policy"

    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "PolicyArn"

    define_shape_methods
  end

  class PutProtocolsListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the Firewall Manager protocols list to be created.
    member protocols_list : AWS::FMS::ProtocolsListData, "ProtocolsList", required: true

    # The tags associated with the resource.
    member tag_list : ::Array(AWS::FMS::Tag), "TagList"

    define_shape_methods
  end

  class PutProtocolsListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the Firewall Manager protocols list.
    member protocols_list : AWS::FMS::ProtocolsListData, "ProtocolsList"

    # The Amazon Resource Name (ARN) of the protocols list.
    member protocols_list_arn : ::String, "ProtocolsListArn"

    define_shape_methods
  end

  class PutResourceSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Details about the resource set to be created or updated.>
    member resource_set : AWS::FMS::ResourceSet, "ResourceSet", required: true

    # Retrieves the tags associated with the specified resource set. Tags
    # are key:value pairs that you can use to categorize and manage your
    # resources, for purposes like billing. For example, you might set the
    # tag key to "customer" and the value to the customer name or ID. You
    # can specify one or more tags to add to each Amazon Web Services
    # resource, up to 50 tags for a resource.
    member tag_list : ::Array(AWS::FMS::Tag), "TagList"

    define_shape_methods
  end

  class PutResourceSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Details about the resource set.
    member resource_set : AWS::FMS::ResourceSet, "ResourceSet", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource set.
    member resource_set_arn : ::String, "ResourceSetArn", required: true

    define_shape_methods
  end

  # Defines the Amazon Web Services Regions that the specified Firewall
  # Manager administrator can manage.
  class RegionScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services Regions that the specified Firewall Manager
    # administrator can perform actions in.
    member regions : ::Array(::String), "Regions"

    # Allows the specified Firewall Manager administrator to manage all
    # Amazon Web Services Regions.
    member all_regions_enabled : ::Bool, "AllRegionsEnabled", default: false

    define_shape_methods
  end

  # Information about an individual action you can take to remediate a
  # violation.
  class RemediationAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A description of a remediation action.
    member description : ::String, "Description"

    # Information about the CreateRoute action in the Amazon EC2 API.
    member ec2_create_route_action : AWS::FMS::EC2CreateRouteAction, "EC2CreateRouteAction"

    # Information about the ReplaceRoute action in the Amazon EC2 API.
    member ec2_replace_route_action : AWS::FMS::EC2ReplaceRouteAction, "EC2ReplaceRouteAction"

    # Information about the DeleteRoute action in the Amazon EC2 API.
    member ec2_delete_route_action : AWS::FMS::EC2DeleteRouteAction, "EC2DeleteRouteAction"

    # Information about the CopyRouteTable action in the Amazon EC2 API.
    member ec2_copy_route_table_action : AWS::FMS::EC2CopyRouteTableAction, "EC2CopyRouteTableAction"

    # Information about the ReplaceRouteTableAssociation action in the
    # Amazon EC2 API.
    member ec2_replace_route_table_association_action : AWS::FMS::EC2ReplaceRouteTableAssociationAction, "EC2ReplaceRouteTableAssociationAction"

    # Information about the AssociateRouteTable action in the Amazon EC2
    # API.
    member ec2_associate_route_table_action : AWS::FMS::EC2AssociateRouteTableAction, "EC2AssociateRouteTableAction"

    # Information about the CreateRouteTable action in the Amazon EC2 API.
    member ec2_create_route_table_action : AWS::FMS::EC2CreateRouteTableAction, "EC2CreateRouteTableAction"

    # The remedial action to take when updating a firewall configuration.
    member fms_policy_update_firewall_creation_config_action : AWS::FMS::FMSPolicyUpdateFirewallCreationConfigAction, "FMSPolicyUpdateFirewallCreationConfigAction"

    # Information about the `CreateNetworkAcl` action in Amazon EC2.
    member create_network_acl_action : AWS::FMS::CreateNetworkAclAction, "CreateNetworkAclAction"

    # Information about the `ReplaceNetworkAclAssociation` action in Amazon
    # EC2.
    member replace_network_acl_association_action : AWS::FMS::ReplaceNetworkAclAssociationAction, "ReplaceNetworkAclAssociationAction"

    # Information about the `CreateNetworkAclEntries` action in Amazon EC2.
    member create_network_acl_entries_action : AWS::FMS::CreateNetworkAclEntriesAction, "CreateNetworkAclEntriesAction"

    # Information about the `DeleteNetworkAclEntries` action in Amazon EC2.
    member delete_network_acl_entries_action : AWS::FMS::DeleteNetworkAclEntriesAction, "DeleteNetworkAclEntriesAction"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::RemediationActionType, RemediationActionType,
    {Remove, "REMOVE", ""},
    {Modify, "MODIFY", ""},
  )

  # An ordered list of actions you can take to remediate a violation.
  class RemediationActionWithOrder
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about an action you can take to remediate a violation.
    member remediation_action : AWS::FMS::RemediationAction, "RemediationAction"

    # The order of the remediation actions in the list.
    member order : ::Int32, "Order", default: 0

    define_shape_methods
  end

  # Information about the `ReplaceNetworkAclAssociation` action in Amazon
  # EC2. This is a remediation option in `RemediationAction`.
  class ReplaceNetworkAclAssociationAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Brief description of this remediation action.
    member description : ::String, "Description"

    member association_id : AWS::FMS::ActionTarget, "AssociationId"

    # The network ACL that's associated with the remediation action.
    member network_acl_id : AWS::FMS::ActionTarget, "NetworkAclId"

    # Indicates whether it is possible for Firewall Manager to perform this
    # remediation action. A false value indicates that auto remediation is
    # disabled or Firewall Manager is unable to perform the action due to a
    # conflict of some kind.
    member fms_can_remediate : ::Bool, "FMSCanRemediate", default: false

    define_shape_methods
  end

  # Details of a resource that is associated to an Firewall Manager resource
  # set.
  class Resource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource's universal resource indicator (URI).
    member uri : ::String, "URI", required: true

    # The Amazon Web Services account ID that the associated resource
    # belongs to.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # A set of resources to include in a policy.
  class ResourceSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the resource set. You can't change the name of
    # a resource set after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Determines the resources that can be associated to the resource set.
    # Depending on your setting for max results and the number of resource
    # sets, a single call might not return the full list.
    member resource_type_list : ::Array(::String), "ResourceTypeList", required: true

    # A unique identifier for the resource set. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id"

    # A description of the resource set.
    member description : ::String, "Description"

    # An optional token that you can use for optimistic locking. Firewall
    # Manager returns a token to your requests that access the resource set.
    # The token marks the state of the resource set resource at the time of
    # the request. Update tokens are not allowed when creating a resource
    # set. After creation, each subsequent update call to the resource set
    # requires the update token.
    #
    # To make an unconditional change to the resource set, omit the token in
    # your update request. Without the token, Firewall Manager performs your
    # updates regardless of whether the resource set has changed since you
    # last retrieved it.
    #
    # To make a conditional change to the resource set, provide the token in
    # your update request. Firewall Manager uses the token to ensure that
    # the resource set hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the resource set again to get a current copy of it
    # with a new token. Reapply your changes as needed, then try the
    # operation again using the new token.
    member update_token : ::String, "UpdateToken"

    # The last time that the resource set was changed.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the resource set is in or out of an admin's Region
    # scope.
    #
    # - `ACTIVE` - The administrator can manage and delete the resource set.
    # - `OUT_OF_ADMIN_SCOPE` - The administrator can view the resource set,
    #   but they can't edit or delete the resource set. Existing protections
    #   stay in place. Any new resource that come into scope of the resource
    #   set won't be protected.
    member resource_set_status : (AWS::FMS::ResourceSetStatus | ::String), "ResourceSetStatus", converter: AWS::FMS::Converters::ResourceSetStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::ResourceSetStatus, ResourceSetStatus,
    {Active, "ACTIVE", ""},
    {OutOfAdminScope, "OUT_OF_ADMIN_SCOPE", ""},
  )

  # Summarizes the resource sets used in a policy.
  class ResourceSetSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the resource set. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id"

    # The descriptive name of the resource set. You can't change the name of
    # a resource set after you create it.
    member name : ::String, "Name"

    # A description of the resource set.
    member description : ::String, "Description"

    # The last time that the resource set was changed.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the resource set is in or out of an admin's Region
    # scope.
    #
    # - `ACTIVE` - The administrator can manage and delete the resource set.
    # - `OUT_OF_ADMIN_SCOPE` - The administrator can view the resource set,
    #   but they can't edit or delete the resource set. Existing protections
    #   stay in place. Any new resource that come into scope of the resource
    #   set won't be protected.
    member resource_set_status : (AWS::FMS::ResourceSetStatus | ::String), "ResourceSetStatus", converter: AWS::FMS::Converters::ResourceSetStatus

    define_shape_methods
  end

  # The resource tags that Firewall Manager uses to determine if a
  # particular resource should be included or excluded from the Firewall
  # Manager policy. Tags enable you to categorize your Amazon Web Services
  # resources in different ways, for example, by purpose, owner, or
  # environment. Each tag consists of a key and an optional value. If you
  # add more than one tag to a policy, you can specify whether to combine
  # them using the logical AND operator or the logical OR operator. For more
  # information, see [Working with Tag
  # Editor](https://docs.aws.amazon.com/awsconsolehelpdocs/latest/gsg/tag-editor.html).
  #
  # Every resource tag must have a string value, either a non-empty string
  # or an empty string. If you don't provide a value for a resource tag,
  # Firewall Manager saves the value as an empty string: "". When Firewall
  # Manager compares tags, it only matches two tags if they have the same
  # key and the same value. A tag with an empty string value only matches
  # with tags that also have an empty string value.
  class ResourceTag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource tag key.
    member key : ::String, "Key", required: true

    # The resource tag value. To specify an empty string value, either don't
    # provide this or specify it as "".
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::ResourceTagLogicalOperator, ResourceTagLogicalOperator,
    {And, "AND", ""},
    {Or, "OR", ""},
  )

  # Violation detail based on resource type.
  class ResourceViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Violation detail for security groups.
    member aws_vpc_security_group_violation : AWS::FMS::AwsVPCSecurityGroupViolation, "AwsVPCSecurityGroupViolation"

    # Violation detail for a network interface.
    member aws_ec2_network_interface_violation : AWS::FMS::AwsEc2NetworkInterfaceViolation, "AwsEc2NetworkInterfaceViolation"

    # Violation detail for an EC2 instance.
    member aws_ec2_instance_violation : AWS::FMS::AwsEc2InstanceViolation, "AwsEc2InstanceViolation"

    # Violation detail for an Network Firewall policy that indicates that a
    # subnet has no Firewall Manager managed firewall in its VPC.
    member network_firewall_missing_firewall_violation : AWS::FMS::NetworkFirewallMissingFirewallViolation, "NetworkFirewallMissingFirewallViolation"

    # Violation detail for an Network Firewall policy that indicates that an
    # Availability Zone is missing the expected Firewall Manager managed
    # subnet.
    member network_firewall_missing_subnet_violation : AWS::FMS::NetworkFirewallMissingSubnetViolation, "NetworkFirewallMissingSubnetViolation"

    # Violation detail for an Network Firewall policy that indicates that a
    # subnet is not associated with the expected Firewall Manager managed
    # route table.
    member network_firewall_missing_expected_rt_violation : AWS::FMS::NetworkFirewallMissingExpectedRTViolation, "NetworkFirewallMissingExpectedRTViolation"

    # Violation detail for an Network Firewall policy that indicates that a
    # firewall policy in an individual account has been modified in a way
    # that makes it noncompliant. For example, the individual account owner
    # might have deleted a rule group, changed the priority of a stateless
    # rule group, or changed a policy default action.
    member network_firewall_policy_modified_violation : AWS::FMS::NetworkFirewallPolicyModifiedViolation, "NetworkFirewallPolicyModifiedViolation"

    # Violation detail for the subnet for which internet traffic hasn't been
    # inspected.
    member network_firewall_internet_traffic_not_inspected_violation : AWS::FMS::NetworkFirewallInternetTrafficNotInspectedViolation, "NetworkFirewallInternetTrafficNotInspectedViolation"

    # The route configuration is invalid.
    member network_firewall_invalid_route_configuration_violation : AWS::FMS::NetworkFirewallInvalidRouteConfigurationViolation, "NetworkFirewallInvalidRouteConfigurationViolation"

    member network_firewall_black_hole_route_detected_violation : AWS::FMS::NetworkFirewallBlackHoleRouteDetectedViolation, "NetworkFirewallBlackHoleRouteDetectedViolation"

    # There's an unexpected firewall route.
    member network_firewall_unexpected_firewall_routes_violation : AWS::FMS::NetworkFirewallUnexpectedFirewallRoutesViolation, "NetworkFirewallUnexpectedFirewallRoutesViolation"

    # There's an unexpected gateway route.
    member network_firewall_unexpected_gateway_routes_violation : AWS::FMS::NetworkFirewallUnexpectedGatewayRoutesViolation, "NetworkFirewallUnexpectedGatewayRoutesViolation"

    # Expected routes are missing from Network Firewall.
    member network_firewall_missing_expected_routes_violation : AWS::FMS::NetworkFirewallMissingExpectedRoutesViolation, "NetworkFirewallMissingExpectedRoutesViolation"

    # Violation detail for a DNS Firewall policy that indicates that a rule
    # group that Firewall Manager tried to associate with a VPC has the same
    # priority as a rule group that's already associated.
    member dns_rule_group_priority_conflict_violation : AWS::FMS::DnsRuleGroupPriorityConflictViolation, "DnsRuleGroupPriorityConflictViolation"

    # Violation detail for a DNS Firewall policy that indicates that a rule
    # group that Firewall Manager tried to associate with a VPC is already
    # associated with the VPC and can't be associated again.
    member dns_duplicate_rule_group_violation : AWS::FMS::DnsDuplicateRuleGroupViolation, "DnsDuplicateRuleGroupViolation"

    # Violation detail for a DNS Firewall policy that indicates that the VPC
    # reached the limit for associated DNS Firewall rule groups. Firewall
    # Manager tried to associate another rule group with the VPC and failed.
    member dns_rule_group_limit_exceeded_violation : AWS::FMS::DnsRuleGroupLimitExceededViolation, "DnsRuleGroupLimitExceededViolation"

    # Contains details about the firewall subnet that violates the policy
    # scope.
    member firewall_subnet_is_out_of_scope_violation : AWS::FMS::FirewallSubnetIsOutOfScopeViolation, "FirewallSubnetIsOutOfScopeViolation"

    # Contains details about the route endpoint that violates the policy
    # scope.
    member route_has_out_of_scope_endpoint_violation : AWS::FMS::RouteHasOutOfScopeEndpointViolation, "RouteHasOutOfScopeEndpointViolation"

    # The violation details for a third-party firewall that's been deleted.
    member third_party_firewall_missing_firewall_violation : AWS::FMS::ThirdPartyFirewallMissingFirewallViolation, "ThirdPartyFirewallMissingFirewallViolation"

    # The violation details for a third-party firewall's subnet that's been
    # deleted.
    member third_party_firewall_missing_subnet_violation : AWS::FMS::ThirdPartyFirewallMissingSubnetViolation, "ThirdPartyFirewallMissingSubnetViolation"

    # The violation details for a third-party firewall that has the Firewall
    # Manager managed route table that was associated with the third-party
    # firewall has been deleted.
    member third_party_firewall_missing_expected_route_table_violation : AWS::FMS::ThirdPartyFirewallMissingExpectedRouteTableViolation, "ThirdPartyFirewallMissingExpectedRouteTableViolation"

    # The violation details for a third-party firewall's VPC endpoint subnet
    # that was deleted.
    member firewall_subnet_missing_vpc_endpoint_violation : AWS::FMS::FirewallSubnetMissingVPCEndpointViolation, "FirewallSubnetMissingVPCEndpointViolation"

    # Violation detail for the entries in a network ACL resource.
    member invalid_network_acl_entries_violation : AWS::FMS::InvalidNetworkAclEntriesViolation, "InvalidNetworkAclEntriesViolation"

    # A list of possible remediation action lists. Each individual possible
    # remediation action is a list of individual remediation actions.
    member possible_remediation_actions : AWS::FMS::PossibleRemediationActions, "PossibleRemediationActions"

    # The violation details for a web ACL whose configuration is
    # incompatible with the Firewall Manager policy.
    member web_acl_has_incompatible_configuration_violation : AWS::FMS::WebACLHasIncompatibleConfigurationViolation, "WebACLHasIncompatibleConfigurationViolation"

    # The violation details for a web ACL that's associated with at least
    # one resource that's out of scope of the Firewall Manager policy.
    member web_acl_has_out_of_scope_resources_violation : AWS::FMS::WebACLHasOutOfScopeResourcesViolation, "WebACLHasOutOfScopeResourcesViolation"

    define_shape_methods
  end

  # Describes a route in a route table.
  class Route
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of destination for the route.
    member destination_type : (AWS::FMS::DestinationType | ::String), "DestinationType", converter: AWS::FMS::Converters::DestinationType

    # The type of target for the route.
    member target_type : (AWS::FMS::TargetType | ::String), "TargetType", converter: AWS::FMS::Converters::TargetType

    # The destination of the route.
    member destination : ::String, "Destination"

    # The route's target.
    member target : ::String, "Target"

    define_shape_methods
  end

  # Contains details about the route endpoint that violates the policy
  # scope.
  class RouteHasOutOfScopeEndpointViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the subnet associated with the route that violates the
    # policy scope.
    member subnet_id : ::String, "SubnetId"

    # The VPC ID of the route that violates the policy scope.
    member vpc_id : ::String, "VpcId"

    # The ID of the route table.
    member route_table_id : ::String, "RouteTableId"

    # The list of routes that violate the route table.
    member violating_routes : ::Array(AWS::FMS::Route), "ViolatingRoutes"

    # The subnet's Availability Zone.
    member subnet_availability_zone : ::String, "SubnetAvailabilityZone"

    # The ID of the subnet's Availability Zone.
    member subnet_availability_zone_id : ::String, "SubnetAvailabilityZoneId"

    # The route table associated with the current firewall subnet.
    member current_firewall_subnet_route_table : ::String, "CurrentFirewallSubnetRouteTable"

    # The ID of the firewall subnet.
    member firewall_subnet_id : ::String, "FirewallSubnetId"

    # The list of firewall subnet routes.
    member firewall_subnet_routes : ::Array(AWS::FMS::Route), "FirewallSubnetRoutes"

    # The ID of the Internet Gateway.
    member internet_gateway_id : ::String, "InternetGatewayId"

    # The current route table associated with the Internet Gateway.
    member current_internet_gateway_route_table : ::String, "CurrentInternetGatewayRouteTable"

    # The routes in the route table associated with the Internet Gateway.
    member internet_gateway_routes : ::Array(AWS::FMS::Route), "InternetGatewayRoutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::RuleOrder, RuleOrder,
    {StrictOrder, "STRICT_ORDER", ""},
    {DefaultActionOrder, "DEFAULT_ACTION_ORDER", ""},
  )

  # Remediation option for the rule specified in the `ViolationTarget`.
  class SecurityGroupRemediationAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The remediation action that will be performed.
    member remediation_action_type : (AWS::FMS::RemediationActionType | ::String), "RemediationActionType", converter: AWS::FMS::Converters::RemediationActionType

    # Brief description of the action that will be performed.
    member description : ::String, "Description"

    # The final state of the rule specified in the `ViolationTarget` after
    # it is remediated.
    member remediation_result : AWS::FMS::SecurityGroupRuleDescription, "RemediationResult"

    # Indicates if the current action is the default action.
    member is_default_action : ::Bool, "IsDefaultAction", default: false

    define_shape_methods
  end

  # Describes a set of permissions for a security group rule.
  class SecurityGroupRuleDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IPv4 ranges for the security group rule.
    member ipv4_range : ::String, "IPV4Range"

    # The IPv6 ranges for the security group rule.
    member ipv6_range : ::String, "IPV6Range"

    # The ID of the prefix list for the security group rule.
    member prefix_list_id : ::String, "PrefixListId"

    # The IP protocol name (`tcp`, `udp`, `icmp`, `icmpv6`) or number.
    member protocol : ::String, "Protocol"

    # The start of the port range for the TCP and UDP protocols, or an
    # ICMP/ICMPv6 type number. A value of `-1` indicates all ICMP/ICMPv6
    # types.
    member from_port : ::Int64, "FromPort"

    # The end of the port range for the TCP and UDP protocols, or an
    # ICMP/ICMPv6 code. A value of `-1` indicates all ICMP/ICMPv6 codes.
    member to_port : ::Int64, "ToPort"

    define_shape_methods
  end

  # Details about the security service that is being used to protect the
  # resources.
  class SecurityServicePolicyData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The service that the policy is using to protect the resources. This
    # specifies the type of policy that is created, either an WAF policy, a
    # Shield Advanced policy, or a security group policy. For security group
    # policies, Firewall Manager supports one security group for each common
    # policy and for each content audit policy. This is an adjustable limit
    # that you can increase by contacting Amazon Web Services Support.
    member type_ : (AWS::FMS::SecurityServiceType | ::String), "Type", converter: AWS::FMS::Converters::SecurityServiceType, required: true

    # Details about the service that are specific to the service type, in
    # JSON format.
    #
    # - Example: `DNS_FIREWALL`
    #   `"{\"type\":\"DNS_FIREWALL\",\"preProcessRuleGroups\":[{\"ruleGroupId\":\"rslvr-frg-1\",\"priority\":10}],\"postProcessRuleGroups\":[{\"ruleGroupId\":\"rslvr-frg-2\",\"priority\":9911}]}"`
    #   Valid values for `preProcessRuleGroups` are between 1 and 99. Valid
    #   values for `postProcessRuleGroups` are between 9901 and 10000.
    # - Example: `IMPORT_NETWORK_FIREWALL`
    #   `"{\"type\":\"IMPORT_NETWORK_FIREWALL\",\"awsNetworkFirewallConfig\":{\"networkFirewallStatelessRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-west-2:000000000000:stateless-rulegroup\/rg1\",\"priority\":1}],\"networkFirewallStatelessDefaultActions\":[\"aws:drop\"],\"networkFirewallStatelessFragmentDefaultActions\":[\"aws:pass\"],\"networkFirewallStatelessCustomActions\":[],\"networkFirewallStatefulRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-west-2:aws-managed:stateful-rulegroup\/ThreatSignaturesEmergingEventsStrictOrder\",\"priority\":8}],\"networkFirewallStatefulEngineOptions\":{\"ruleOrder\":\"STRICT_ORDER\"},\"networkFirewallStatefulDefaultActions\":[\"aws:drop_strict\"]}}"`
    #   `"{\"type\":\"DNS_FIREWALL\",\"preProcessRuleGroups\":[{\"ruleGroupId\":\"rslvr-frg-1\",\"priority\":10}],\"postProcessRuleGroups\":[{\"ruleGroupId\":\"rslvr-frg-2\",\"priority\":9911}]}"`
    #   Valid values for `preProcessRuleGroups` are between 1 and 99. Valid
    #   values for `postProcessRuleGroups` are between 9901 and 10000.
    # - Example: `NETWORK_FIREWALL` - Centralized deployment model
    #   `"{\"type\":\"NETWORK_FIREWALL\",\"awsNetworkFirewallConfig\":{\"networkFirewallStatelessRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateless-rulegroup/test\",\"priority\":1}],\"networkFirewallStatelessDefaultActions\":[\"aws:forward_to_sfe\",\"customActionName\"],\"networkFirewallStatelessFragmentDefaultActions\":[\"aws:forward_to_sfe\",\"customActionName\"],\"networkFirewallStatelessCustomActions\":[{\"actionName\":\"customActionName\",\"actionDefinition\":{\"publishMetricAction\":{\"dimensions\":[{\"value\":\"metricdimensionvalue\"}]}}}],\"networkFirewallStatefulRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateful-rulegroup/test\"}],\"networkFirewallLoggingConfiguration\":{\"logDestinationConfigs\":[{\"logDestinationType\":\"S3\",\"logType\":\"ALERT\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}},{\"logDestinationType\":\"S3\",\"logType\":\"FLOW\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}}],\"overrideExistingConfig\":true}},\"firewallDeploymentModel\":{\"centralizedFirewallDeploymentModel\":{\"centralizedFirewallOrchestrationConfig\":{\"inspectionVpcIds\":[{\"resourceId\":\"vpc-1234\",\"accountId\":\"123456789011\"}],\"firewallCreationConfig\":{\"endpointLocation\":{\"availabilityZoneConfigList\":[{\"availabilityZoneId\":null,\"availabilityZoneName\":\"us-east-1a\",\"allowedIPV4CidrList\":[\"10.0.0.0/28\"]}]}},\"allowedIPV4CidrList\":[]}}}}"`
    #   To use the centralized deployment model, you must set
    #   [PolicyOption](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_PolicyOption.html)
    #   to `CENTRALIZED`.
    # - Example: `NETWORK_FIREWALL` - Distributed deployment model with
    #   automatic Availability Zone configuration
    #   `"{\"type\":\"NETWORK_FIREWALL\",\"networkFirewallStatelessRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateless-rulegroup/test\",\"priority\":1}],\"networkFirewallStatelessDefaultActions\":[\"aws:forward_to_sfe\",\"customActionName\"],\"networkFirewallStatelessFragmentDefaultActions\":[\"aws:forward_to_sfe\",\"customActionName\"],\"networkFirewallStatelessCustomActions\":[{\"actionName\":\"customActionName\",\"actionDefinition\":{\"publishMetricAction\":{\"dimensions\":[{\"value\":\"metricdimensionvalue\"}]}}}],\"networkFirewallStatefulRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateful-rulegroup/test\"}],\"networkFirewallOrchestrationConfig\":{\"singleFirewallEndpointPerVPC\":false,\"allowedIPV4CidrList\":[\"10.0.0.0/28\",\"192.168.0.0/28\"],\"routeManagementAction\":\"OFF\"},\"networkFirewallLoggingConfiguration\":{\"logDestinationConfigs\":[{\"logDestinationType\":\"S3\",\"logType\":\"ALERT\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}},{\"logDestinationType\":\"S3\",\"logType\":\"FLOW\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}}],\"overrideExistingConfig\":true}}"`
    #   With automatic Availbility Zone configuration, Firewall Manager
    #   chooses which Availability Zones to create the endpoints in. To use
    #   the distributed deployment model, you must set
    #   [PolicyOption](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_PolicyOption.html)
    #   to `NULL`.
    # - Example: `NETWORK_FIREWALL` - Distributed deployment model with
    #   automatic Availability Zone configuration and route management
    #   `"{\"type\":\"NETWORK_FIREWALL\",\"networkFirewallStatelessRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateless-rulegroup/test\",\"priority\":1}],\"networkFirewallStatelessDefaultActions\":[\"aws:forward_to_sfe\",\"customActionName\"],\"networkFirewallStatelessFragmentDefaultActions\":[\"aws:forward_to_sfe\",\"customActionName\"],\"networkFirewallStatelessCustomActions\":[{\"actionName\":\"customActionName\",\"actionDefinition\":{\"publishMetricAction\":{\"dimensions\":[{\"value\":\"metricdimensionvalue\"}]}}}],\"networkFirewallStatefulRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateful-rulegroup/test\"}],\"networkFirewallOrchestrationConfig\":{\"singleFirewallEndpointPerVPC\":false,\"allowedIPV4CidrList\":[\"10.0.0.0/28\",\"192.168.0.0/28\"],\"routeManagementAction\":\"MONITOR\",\"routeManagementTargetTypes\":[\"InternetGateway\"]},\"networkFirewallLoggingConfiguration\":{\"logDestinationConfigs\":[{\"logDestinationType\":\"S3\",\"logType\":\"ALERT\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}},{\"logDestinationType\":\"S3\",\"logType\":
    #   \"FLOW\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}}],\"overrideExistingConfig\":true}}"`
    #   To use the distributed deployment model, you must set
    #   [PolicyOption](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_PolicyOption.html)
    #   to `NULL`.
    # - Example: `NETWORK_FIREWALL` - Distributed deployment model with
    #   custom Availability Zone configuration
    #   `"{\"type\":\"NETWORK_FIREWALL\",\"networkFirewallStatelessRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateless-rulegroup/test\",\"priority\":1}],\"networkFirewallStatelessDefaultActions\":[\"aws:forward_to_sfe\",\"customActionName\"],\"networkFirewallStatelessFragmentDefaultActions\":[\"aws:forward_to_sfe\",\"fragmentcustomactionname\"],\"networkFirewallStatelessCustomActions\":[{\"actionName\":\"customActionName\",
    #   \"actionDefinition\":{\"publishMetricAction\":{\"dimensions\":[{\"value\":\"metricdimensionvalue\"}]}}},{\"actionName\":\"fragmentcustomactionname\",\"actionDefinition\":{\"publishMetricAction\":{\"dimensions\":[{\"value\":\"fragmentmetricdimensionvalue\"}]}}}],\"networkFirewallStatefulRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateful-rulegroup/test\"}],\"networkFirewallOrchestrationConfig\":{\"firewallCreationConfig\":{
    #   \"endpointLocation\":{\"availabilityZoneConfigList\":[{\"availabilityZoneName\":\"us-east-1a\",\"allowedIPV4CidrList\":[\"10.0.0.0/28\"]},{\"availabilityZoneName\":\"us-east-1b\",\"allowedIPV4CidrList\":[
    #   \"10.0.0.0/28\"]}]}
    #   },\"singleFirewallEndpointPerVPC\":false,\"allowedIPV4CidrList\":null,\"routeManagementAction\":\"OFF\",\"networkFirewallLoggingConfiguration\":{\"logDestinationConfigs\":[{\"logDestinationType\":\"S3\",\"logType\":\"ALERT\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}},{\"logDestinationType\":\"S3\",\"logType\":\"FLOW\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}}],\"overrideExistingConfig\":boolean}}"`
    #   With custom Availability Zone configuration, you define which
    #   specific Availability Zones to create endpoints in by configuring
    #   `firewallCreationConfig`. To configure the Availability Zones in
    #   `firewallCreationConfig`, specify either the `availabilityZoneName`
    #   or `availabilityZoneId` parameter, not both parameters. To use the
    #   distributed deployment model, you must set
    #   [PolicyOption](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_PolicyOption.html)
    #   to `NULL`.
    # - Example: `NETWORK_FIREWALL` - Distributed deployment model with
    #   custom Availability Zone configuration and route management
    #   `"{\"type\":\"NETWORK_FIREWALL\",\"networkFirewallStatelessRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateless-rulegroup/test\",\"priority\":1}],\"networkFirewallStatelessDefaultActions\":[\"aws:forward_to_sfe\",\"customActionName\"],\"networkFirewallStatelessFragmentDefaultActions\":[\"aws:forward_to_sfe\",\"fragmentcustomactionname\"],\"networkFirewallStatelessCustomActions\":[{\"actionName\":\"customActionName\",\"actionDefinition\":{\"publishMetricAction\":{\"dimensions\":[{\"value\":\"metricdimensionvalue\"}]}}},{\"actionName\":\"fragmentcustomactionname\",\"actionDefinition\":{\"publishMetricAction\":{\"dimensions\":[{\"value\":\"fragmentmetricdimensionvalue\"}]}}}],\"networkFirewallStatefulRuleGroupReferences\":[{\"resourceARN\":\"arn:aws:network-firewall:us-east-1:123456789011:stateful-rulegroup/test\"}],\"networkFirewallOrchestrationConfig\":{\"firewallCreationConfig\":{\"endpointLocation\":{\"availabilityZoneConfigList\":[{\"availabilityZoneName\":\"us-east-1a\",\"allowedIPV4CidrList\":[\"10.0.0.0/28\"]},{\"availabilityZoneName\":\"us-east-1b\",\"allowedIPV4CidrList\":[\"10.0.0.0/28\"]}]}},\"singleFirewallEndpointPerVPC\":false,\"allowedIPV4CidrList\":null,\"routeManagementAction\":\"MONITOR\",\"routeManagementTargetTypes\":[\"InternetGateway\"],\"routeManagementConfig\":{\"allowCrossAZTrafficIfNoEndpoint\":true}},\"networkFirewallLoggingConfiguration\":{\"logDestinationConfigs\":[{\"logDestinationType\":\"S3\",\"logType\":\"ALERT\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}},{\"logDestinationType\":\"S3\",\"logType\":\"FLOW\",\"logDestination\":{\"bucketName\":\"s3-bucket-name\"}}],\"overrideExistingConfig\":boolean}}"`
    #   To use the distributed deployment model, you must set
    #   [PolicyOption](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_PolicyOption.html)
    #   to `NULL`.
    # - Example: `SECURITY_GROUPS_COMMON`
    #   `"{\"type\":\"SECURITY_GROUPS_COMMON\",\"securityGroups\":[{\"id\":\"sg-03b1f67d69ed00197\"}],\"revertManualSecurityGroupChanges\":true,\"exclusiveResourceSecurityGroupManagement\":true,\"applyToAllEC2InstanceENIs\":false,\"includeSharedVPC\":true,\"enableSecurityGroupReferencesDistribution\":true}"`
    # - Example: `SECURITY_GROUPS_COMMON` - Security group tag distribution
    #   `""{\"type\":\"SECURITY_GROUPS_COMMON\",\"securityGroups\":[{\"id\":\"sg-000e55995d61a06bd\"}],\"revertManualSecurityGroupChanges\":true,\"exclusiveResourceSecurityGroupManagement\":false,\"applyToAllEC2InstanceENIs\":false,\"includeSharedVPC\":false,\"enableTagDistribution\":true}""`
    #   Firewall Manager automatically distributes tags from the primary
    #   group to the security groups created by this policy. To use security
    #   group tag distribution, you must also set
    #   `revertManualSecurityGroupChanges` to `true`, otherwise Firewall
    #   Manager won't be able to create the policy. When you enable
    #   `revertManualSecurityGroupChanges`, Firewall Manager identifies and
    #   reports when the security groups created by this policy become
    #   non-compliant. Firewall Manager won't distribute system tags added
    #   by Amazon Web Services services into the replica security groups.
    #   System tags begin with the `aws:` prefix.
    # - Example: Shared VPCs. Apply the preceding policy to resources in
    #   shared VPCs as well as to those in VPCs that the account owns
    #   `"{\"type\":\"SECURITY_GROUPS_COMMON\",\"revertManualSecurityGroupChanges\":false,\"exclusiveResourceSecurityGroupManagement\":false,
    #   \"applyToAllEC2InstanceENIs\":false,\"includeSharedVPC\":true,\"securityGroups\":[{\"id\":\"
    #   sg-000e55995d61a06bd\"}]}"`
    # - Example: `SECURITY_GROUPS_CONTENT_AUDIT`
    #   `"{\"type\":\"SECURITY_GROUPS_CONTENT_AUDIT\",\"preManagedOptions\":[{\"denyProtocolAllValue\":true},{\"auditSgDirection\":{\"type\":\"ALL\"}}],\"securityGroups\":[{\"id\":\"sg-049b2393a25468971\"}],\"securityGroupAction\":{\"type\":\"ALLOW\"}}"`
    #   The security group action for content audit can be `ALLOW` or
    #   `DENY`. For `ALLOW`, all in-scope security group rules must be
    #   within the allowed range of the policy's security group rules. For
    #   `DENY`, all in-scope security group rules must not contain a value
    #   or a range that matches a rule value or range in the policy security
    #   group.
    # - Example: `SECURITY_GROUPS_USAGE_AUDIT`
    #   `"{\"type\":\"SECURITY_GROUPS_USAGE_AUDIT\",\"deleteUnusedSecurityGroups\":true,\"coalesceRedundantSecurityGroups\":true,\"optionalDelayForUnusedInMinutes\":60}"`
    # - Example: `SHIELD_ADVANCED` with web ACL management
    #   `"{\"type\":\"SHIELD_ADVANCED\",\"optimizeUnassociatedWebACL\":true}"`
    #   If you set `optimizeUnassociatedWebACL` to `true`, Firewall Manager
    #   creates web ACLs in accounts within the policy scope if the web ACLs
    #   will be used by at least one resource. Firewall Manager creates web
    #   ACLs in the accounts within policy scope only if the web ACLs will
    #   be used by at least one resource. If at any time an account comes
    #   into policy scope, Firewall Manager automatically creates a web ACL
    #   in the account if at least one resource will use the web ACL. Upon
    #   enablement, Firewall Manager performs a one-time cleanup of unused
    #   web ACLs in your account. The cleanup process can take several
    #   hours. If a resource leaves policy scope after Firewall Manager
    #   creates a web ACL, Firewall Manager doesn't disassociate the
    #   resource from the web ACL. If you want Firewall Manager to clean up
    #   the web ACL, you must first manually disassociate the resources from
    #   the web ACL, and then enable the manage unused web ACLs option in
    #   your policy. If you set `optimizeUnassociatedWebACL` to `false`, and
    #   Firewall Manager automatically creates an empty web ACL in each
    #   account that's within policy scope.
    # - Specification for `SHIELD_ADVANCED` for Amazon CloudFront
    #   distributions
    #   `"{\"type\":\"SHIELD_ADVANCED\",\"automaticResponseConfiguration\":
    #   {\"automaticResponseStatus\":\"ENABLED|IGNORED|DISABLED\",
    #   \"automaticResponseAction\":\"BLOCK|COUNT\"},
    #   \"overrideCustomerWebaclClassic\":true|false,
    #   \"optimizeUnassociatedWebACL\":true|false}"` For example:
    #   `"{\"type\":\"SHIELD_ADVANCED\",\"automaticResponseConfiguration\":
    #   {\"automaticResponseStatus\":\"ENABLED\",
    #   \"automaticResponseAction\":\"COUNT\"}}"` The default value for
    #   `automaticResponseStatus` is `IGNORED`. The value for
    #   `automaticResponseAction` is only required when
    #   `automaticResponseStatus` is set to `ENABLED`. The default value for
    #   `overrideCustomerWebaclClassic` is `false`. For other resource types
    #   that you can protect with a Shield Advanced policy, this
    #   `ManagedServiceData` configuration is an empty string.
    # - Example: `THIRD_PARTY_FIREWALL` Replace `THIRD_PARTY_FIREWALL_NAME`
    #   with the name of the third-party firewall. `"{
    #   "type":"THIRD_PARTY_FIREWALL",
    #   "thirdPartyFirewall":"THIRD_PARTY_FIREWALL_NAME",
    #   "thirdPartyFirewallConfig":{
    #   "thirdPartyFirewallPolicyList":["global-1"] },
    #   "firewallDeploymentModel":{ "distributedFirewallDeploymentModel":{
    #   "distributedFirewallOrchestrationConfig":{
    #   "firewallCreationConfig":{ "endpointLocation":{
    #   "availabilityZoneConfigList":[ {
    #   "availabilityZoneName":"${AvailabilityZone}" } ] } },
    #   "allowedIPV4CidrList":[ ] } } } }"`
    # - Example: `WAFV2` - Account takeover prevention, Bot Control managed
    #   rule groups, optimize unassociated web ACL, and rule action override
    #   `"{\"type\":\"WAFV2\",\"preProcessRuleGroups\":[{\"ruleGroupArn\":null,\"overrideAction\":{\"type\":\"NONE\"},\"managedRuleGroupIdentifier\":{\"versionEnabled\":null,\"version\":null,\"vendorName\":\"AWS\",\"managedRuleGroupName\":\"AWSManagedRulesATPRuleSet\",\"managedRuleGroupConfigs\":[{\"awsmanagedRulesATPRuleSet\":{\"loginPath\":\"/loginpath\",\"requestInspection\":{\"payloadType\":\"FORM_ENCODED|JSON\",\"usernameField\":{\"identifier\":\"/form/username\"},\"passwordField\":{\"identifier\":\"/form/password\"}}}}]},\"ruleGroupType\":\"ManagedRuleGroup\",\"excludeRules\":[],\"sampledRequestsEnabled\":true},{\"ruleGroupArn\":null,\"overrideAction\":{\"type\":\"NONE\"},\"managedRuleGroupIdentifier\":{\"versionEnabled\":null,\"version\":null,\"vendorName\":\"AWS\",\"managedRuleGroupName\":\"AWSManagedRulesBotControlRuleSet\",\"managedRuleGroupConfigs\":[{\"awsmanagedRulesBotControlRuleSet\":{\"inspectionLevel\":\"TARGETED|COMMON\"}}]},\"ruleGroupType\":\"ManagedRuleGroup\",\"excludeRules\":[],\"sampledRequestsEnabled\":true,\"ruleActionOverrides\":[{\"name\":\"Rule1\",\"actionToUse\":{\"allow|block|count|captcha|challenge\":{}}},{\"name\":\"Rule2\",\"actionToUse\":{\"allow|block|count|captcha|challenge\":{}}}]}],\"postProcessRuleGroups\":[],\"defaultAction\":{\"type\":\"ALLOW\"},\"customRequestHandling\":null,\"customResponse\":null,\"overrideCustomerWebACLAssociation\":false,\"loggingConfiguration\":null,\"sampledRequestsEnabledForDefaultActions\":true,\"optimizeUnassociatedWebACL\":true}"`
    #   Bot Control - For information about
    #   `AWSManagedRulesBotControlRuleSet` managed rule groups, see
    #   [AWSManagedRulesBotControlRuleSet](https://docs.aws.amazon.com/waf/latest/APIReference/API_AWSManagedRulesBotControlRuleSet.html)
    #   in the *WAF API Reference*.
    # - Fraud Control account takeover prevention (ATP) - For information
    #   about the properties available for `AWSManagedRulesATPRuleSet`
    #   managed rule groups, see
    #   [AWSManagedRulesATPRuleSet](https://docs.aws.amazon.com/waf/latest/APIReference/API_AWSManagedRulesATPRuleSet.html)
    #   in the *WAF API Reference*.
    # - Optimize unassociated web ACL - If you set
    #   `optimizeUnassociatedWebACL` to `true`, Firewall Manager creates web
    #   ACLs in accounts within the policy scope if the web ACLs will be
    #   used by at least one resource. Firewall Manager creates web ACLs in
    #   the accounts within policy scope only if the web ACLs will be used
    #   by at least one resource. If at any time an account comes into
    #   policy scope, Firewall Manager automatically creates a web ACL in
    #   the account if at least one resource will use the web ACL. Upon
    #   enablement, Firewall Manager performs a one-time cleanup of unused
    #   web ACLs in your account. The cleanup process can take several
    #   hours. If a resource leaves policy scope after Firewall Manager
    #   creates a web ACL, Firewall Manager disassociates the resource from
    #   the web ACL, but won't clean up the unused web ACL. Firewall Manager
    #   only cleans up unused web ACLs when you first enable management of
    #   unused web ACLs in a policy. If you set `optimizeUnassociatedWebACL`
    #   to `false` Firewall Manager doesn't manage unused web ACLs, and
    #   Firewall Manager automatically creates an empty web ACL in each
    #   account that's within policy scope.
    # - Rule action overrides - Firewall Manager supports rule action
    #   overrides only for managed rule groups. To configure a
    #   `RuleActionOverrides` add the `Name` of the rule to override, and
    #   `ActionToUse`, which is the new action to use for the rule. For
    #   information about using rule action override, see
    #   [RuleActionOverride](https://docs.aws.amazon.com/waf/latest/APIReference/API_RuleActionOverride.html)
    #   in the *WAF API Reference*.
    #
    # Example: `WAFV2` - `CAPTCHA` and `Challenge` configs
    #
    # `"{\"type\":\"WAFV2\",\"preProcessRuleGroups\":[{\"ruleGroupArn\":null,\"overrideAction\":{\"type\":\"NONE\"},\"managedRuleGroupIdentifier\":{\"versionEnabled\":null,\"version\":null,\"vendorName\":\"AWS\",\"managedRuleGroupName\":\"AWSManagedRulesAdminProtectionRuleSet\"},\"ruleGroupType\":\"ManagedRuleGroup\",\"excludeRules\":[],\"sampledRequestsEnabled\":true}],\"postProcessRuleGroups\":[],\"defaultAction\":{\"type\":\"ALLOW\"},\"customRequestHandling\":null,\"customResponse\":null,\"overrideCustomerWebACLAssociation\":false,\"loggingConfiguration\":null,\"sampledRequestsEnabledForDefaultActions\":true,\"captchaConfig\":{\"immunityTimeProperty\":{\"immunityTime\":500}},\"challengeConfig\":{\"immunityTimeProperty\":{\"immunityTime\":800}},\"tokenDomains\":[\"google.com\",\"amazon.com\"],\"associationConfig\":{\"requestBody\":{\"CLOUDFRONT\":{\"defaultSizeInspectionLimit\":\"KB_16\"}}}}"`
    #
    # - `CAPTCHA` and `Challenge` configs - If you update the policy's
    #   values for `associationConfig`, `captchaConfig`, `challengeConfig`,
    #   or `tokenDomains`, Firewall Manager will overwrite your local web
    #   ACLs to contain the new value(s). However, if you don't update the
    #   policy's `associationConfig`, `captchaConfig`, `challengeConfig`, or
    #   `tokenDomains` values, the values in your local web ACLs will remain
    #   unchanged. For information about association configs, see
    #   [AssociationConfig](https://docs.aws.amazon.com/waf/latest/APIReference/API_AssociationConfig.html).
    #   For information about CAPTCHA and Challenge configs, see
    #   [CaptchaConfig](https://docs.aws.amazon.com/waf/latest/APIReference/API_CaptchaConfig.html)
    #   and
    #   [ChallengeConfig](https://docs.aws.amazon.com/waf/latest/APIReference/API_ChallengeConfig.html)
    #   in the *WAF API Reference*.
    # - `defaultSizeInspectionLimit` - Specifies the maximum size of the web
    #   request body component that an associated Amazon CloudFront
    #   distribution should send to WAF for inspection. For more
    #   information, see
    #   [DefaultSizeInspectionLimit](https://docs.aws.amazon.com/waf/latest/APIReference/API_RequestBodyAssociatedResourceTypeConfig.html#WAF-Type-RequestBodyAssociatedResourceTypeConfig-DefaultSizeInspectionLimit)
    #   in the *WAF API Reference*.
    #
    # Example: `WAFV2` - Firewall Manager support for WAF managed rule group
    # versioning
    #
    # `"{\"preProcessRuleGroups\":[{\"ruleGroupType\":\"ManagedRuleGroup\",\"overrideAction\":{\"type\":\"NONE\"},\"sampledRequestsEnabled\":true,\"managedRuleGroupIdentifier\":{\"managedRuleGroupName\":\"AWSManagedRulesAdminProtectionRuleSet\",\"vendorName\":\"AWS\",\"managedRuleGroupConfigs\":null}}],\"postProcessRuleGroups\":[],\"defaultAction\":{\"type\":\"ALLOW\"},\"customRequestHandling\":null,\"tokenDomains\":null,\"customResponse\":null,\"type\":\"WAFV2\",\"overrideCustomerWebACLAssociation\":false,\"sampledRequestsEnabledForDefaultActions\":true,\"optimizeUnassociatedWebACL\":true,\"webACLSource\":\"RETROFIT_EXISTING\"}"`
    #
    # To use a specific version of a WAF managed rule group in your Firewall
    # Manager policy, you must set `versionEnabled` to `true`, and set
    # `version` to the version you'd like to use. If you don't set
    # `versionEnabled` to `true`, or if you omit `versionEnabled`, then
    # Firewall Manager uses the default version of the WAF managed rule
    # group.
    #
    # Example: `WAFV2` - Logging configurations
    #
    # `"{\"type\":\"WAFV2\",\"preProcessRuleGroups\":[{\"ruleGroupArn\":null,
    # \"overrideAction\":{\"type\":\"NONE\"},\"managedRuleGroupIdentifier\":
    # {\"versionEnabled\":null,\"version\":null,\"vendorName\":\"AWS\",
    # \"managedRuleGroupName\":\"AWSManagedRulesAdminProtectionRuleSet\"}
    # ,\"ruleGroupType\":\"ManagedRuleGroup\",\"excludeRules\":[],
    # \"sampledRequestsEnabled\":true}],\"postProcessRuleGroups\":[],
    # \"defaultAction\":{\"type\":\"ALLOW\"},\"customRequestHandling\"
    # :null,\"customResponse\":null,\"overrideCustomerWebACLAssociation\"
    # :false,\"loggingConfiguration\":{\"logDestinationConfigs\":
    # [\"arn:aws:s3:::aws-waf-logs-example-bucket\"]
    # ,\"redactedFields\":[],\"loggingFilterConfigs\":{\"defaultBehavior\":\"KEEP\",
    # \"filters\":[{\"behavior\":\"KEEP\",\"requirement\":\"MEETS_ALL\",
    # \"conditions\":[{\"actionCondition\":\"CAPTCHA\"},{\"actionCondition\":
    # \"CHALLENGE\"},
    # {\"actionCondition\":\"EXCLUDED_AS_COUNT\"}]}]}},\"sampledRequestsEnabledForDefaultActions\":true}"`
    #
    # Firewall Manager supports Amazon Kinesis Data Firehose and Amazon S3
    # as the `logDestinationConfigs` in your `loggingConfiguration`. For
    # information about WAF logging configurations, see
    # [LoggingConfiguration](https://docs.aws.amazon.com/waf/latest/APIReference/API_LoggingConfiguration.html)
    # in the *WAF API Reference*
    #
    # In the `loggingConfiguration`, you can specify one
    # `logDestinationConfigs`. Optionally provide as many as 20
    # `redactedFields`. The `RedactedFieldType` must be one of `URI`,
    # `QUERY_STRING`, `HEADER`, or `METHOD`.
    #
    # Example: `WAF Classic`
    #
    # `"{\"ruleGroups\":[{\"id\":\"78cb36c0-1b5e-4d7d-82b2-cf48d3ad9659\",\"overrideAction\":{\"type\":\"NONE\"}}],\"overrideCustomerWebACLAssociation\":true,\"defaultAction\":{\"type\":\"ALLOW\"},\"type\":\"WAF\"}"`
    member managed_service_data : ::String, "ManagedServiceData"

    # Contains the settings to configure a network ACL policy, a Network
    # Firewall firewall policy deployment model, or a third-party firewall
    # policy.
    member policy_option : AWS::FMS::PolicyOption, "PolicyOption"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::SecurityServiceType, SecurityServiceType,
    {Waf, "WAF", ""},
    {Wafv2, "WAFV2", ""},
    {ShieldAdvanced, "SHIELD_ADVANCED", ""},
    {SecurityGroupsCommon, "SECURITY_GROUPS_COMMON", ""},
    {SecurityGroupsContentAudit, "SECURITY_GROUPS_CONTENT_AUDIT", ""},
    {SecurityGroupsUsageAudit, "SECURITY_GROUPS_USAGE_AUDIT", ""},
    {NetworkFirewall, "NETWORK_FIREWALL", ""},
    {DnsFirewall, "DNS_FIREWALL", ""},
    {ThirdPartyFirewall, "THIRD_PARTY_FIREWALL", ""},
    {ImportNetworkFirewall, "IMPORT_NETWORK_FIREWALL", ""},
    {NetworkAclCommon, "NETWORK_ACL_COMMON", ""},
  )

  # Configuration settings for the handling of the stateful rule groups in a
  # Network Firewall firewall policy.
  class StatefulEngineOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates how to manage the order of stateful rule evaluation for the
    # policy. Stateful rules are provided to the rule engine as Suricata
    # compatible strings, and Suricata evaluates them based on certain
    # settings. For more information, see [Evaluation order for stateful
    # rules](https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-rule-evaluation-order.html)
    # in the *Network Firewall Developer Guide*.
    #
    # Default: `DEFAULT_ACTION_ORDER`
    member rule_order : (AWS::FMS::RuleOrder | ::String), "RuleOrder", converter: AWS::FMS::Converters::RuleOrder

    # Indicates how Network Firewall should handle traffic when a network
    # connection breaks midstream.
    #
    # - `DROP` - Fail closed and drop all subsequent traffic going to the
    #   firewall.
    # - `CONTINUE` - Continue to apply rules to subsequent traffic without
    #   context from traffic before the break. This impacts the behavior of
    #   rules that depend on context. For example, with a stateful rule that
    #   drops HTTP traffic, Network Firewall won't match subsequent traffic
    #   because the it won't have the context from session initialization,
    #   which defines the application layer protocol as HTTP. However, a
    #   TCP-layer rule using a `flow:stateless` rule would still match, and
    #   so would the `aws:drop_strict` default action.
    # - `REJECT` - Fail closed and drop all subsequent traffic going to the
    #   firewall. With this option, Network Firewall also sends a TCP reject
    #   packet back to the client so the client can immediately establish a
    #   new session. With the new session, Network Firewall will have
    #   context and will apply rules appropriately. For applications that
    #   are reliant on long-lived TCP connections that trigger Gateway Load
    #   Balancer idle timeouts, this is the recommended setting.
    # - `FMS_IGNORE` - Firewall Manager doesn't monitor or modify the
    #   Network Firewall stream exception policy settings.
    #
    # For more information, see [Stream exception policy in your firewall
    # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/stream-exception-policy.html)
    # in the *Network Firewall Developer Guide*.
    #
    # Default: `FMS_IGNORE`
    member stream_exception_policy : (AWS::FMS::StreamExceptionPolicy | ::String), "StreamExceptionPolicy", converter: AWS::FMS::Converters::StreamExceptionPolicy

    define_shape_methods
  end

  # Network Firewall stateful rule group, used in a
  # NetworkFirewallPolicyDescription.
  class StatefulRuleGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the rule group.
    member rule_group_name : ::String, "RuleGroupName"

    # The resource ID of the rule group.
    member resource_id : ::String, "ResourceId"

    # An integer setting that indicates the order in which to run the
    # stateful rule groups in a single Network Firewall firewall policy.
    # This setting only applies to firewall policies that specify the
    # `STRICT_ORDER` rule order in the stateful engine options settings.
    #
    # Network Firewall evalutes each stateful rule group against a packet
    # starting with the group that has the lowest priority setting. You must
    # ensure that the priority settings are unique within each policy. For
    # information about
    #
    # You can change the priority settings of your rule groups at any time.
    # To make it easier to insert rule groups later, number them so there's
    # a wide range in between, for example use 100, 200, and so on.
    member priority : ::Int32, "Priority"

    # The action that allows the policy owner to override the behavior of
    # the rule group within a policy.
    member override : AWS::FMS::NetworkFirewallStatefulRuleGroupOverride, "Override"

    define_shape_methods
  end

  # Network Firewall stateless rule group, used in a
  # NetworkFirewallPolicyDescription.
  class StatelessRuleGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the rule group.
    member rule_group_name : ::String, "RuleGroupName"

    # The resource ID of the rule group.
    member resource_id : ::String, "ResourceId"

    # The priority of the rule group. Network Firewall evaluates the
    # stateless rule groups in a firewall policy starting from the lowest
    # priority setting.
    member priority : ::Int32, "Priority"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::StreamExceptionPolicy, StreamExceptionPolicy,
    {Drop, "DROP", ""},
    {Continue, "CONTINUE", ""},
    {Reject, "REJECT", ""},
    {FmsIgnore, "FMS_IGNORE", ""},
  )

  # A collection of key:value pairs associated with an Amazon Web Services
  # resource. The key:value pair can be anything you define. Typically, the
  # tag key represents a category (such as "environment") and the tag value
  # represents a specific value within that category (such as "test,"
  # "development," or "production"). You can add up to 50 tags to each
  # Amazon Web Services resource.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Part of the key:value pair that defines a tag. You can use a tag key
    # to describe a category of information, such as "customer." Tag keys
    # are case-sensitive.
    member key : ::String, "Key", required: true

    # **Required.**
    # Part of the key:value pair that defines a tag. You can use a tag value
    # to describe a specific value within a category, such as "companyA" or
    # "companyB." Tag values are case-sensitive.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to return tags for. The
    # Firewall Manager resources that support tagging are policies,
    # applications lists, and protocols lists.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to add to the resource.
    member tag_list : ::Array(AWS::FMS::Tag), "TagList", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::TargetType, TargetType,
    {Gateway, "GATEWAY", ""},
    {CarrierGateway, "CARRIER_GATEWAY", ""},
    {Instance, "INSTANCE", ""},
    {LocalGateway, "LOCAL_GATEWAY", ""},
    {NatGateway, "NAT_GATEWAY", ""},
    {NetworkInterface, "NETWORK_INTERFACE", ""},
    {VpcEndpoint, "VPC_ENDPOINT", ""},
    {VpcPeeringConnection, "VPC_PEERING_CONNECTION", ""},
    {EgressOnlyInternetGateway, "EGRESS_ONLY_INTERNET_GATEWAY", ""},
    {TransitGateway, "TRANSIT_GATEWAY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FMS::ThirdPartyFirewall, ThirdPartyFirewall,
    {PaloAltoNetworksCloudNgfw, "PALO_ALTO_NETWORKS_CLOUD_NGFW", ""},
    {FortigateCloudNativeFirewall, "FORTIGATE_CLOUD_NATIVE_FIREWALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FMS::ThirdPartyFirewallAssociationStatus, ThirdPartyFirewallAssociationStatus,
    {Onboarding, "ONBOARDING", ""},
    {OnboardComplete, "ONBOARD_COMPLETE", ""},
    {Offboarding, "OFFBOARDING", ""},
    {OffboardComplete, "OFFBOARD_COMPLETE", ""},
    {NotExist, "NOT_EXIST", ""},
  )

  # Configures the third-party firewall's firewall policy.
  class ThirdPartyFirewallFirewallPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the specified firewall policy.
    member firewall_policy_id : ::String, "FirewallPolicyId"

    # The name of the specified firewall policy.
    member firewall_policy_name : ::String, "FirewallPolicyName"

    define_shape_methods
  end

  # The violation details for a third-party firewall that's not associated
  # with an Firewall Manager managed route table.
  class ThirdPartyFirewallMissingExpectedRouteTableViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the third-party firewall or VPC resource that's causing the
    # violation.
    member violation_target : ::String, "ViolationTarget"

    # The resource ID of the VPC associated with a fireawll subnet that's
    # causing the violation.
    member vpc : ::String, "VPC"

    # The Availability Zone of the firewall subnet that's causing the
    # violation.
    member availability_zone : ::String, "AvailabilityZone"

    # The resource ID of the current route table that's associated with the
    # subnet, if one is available.
    member current_route_table : ::String, "CurrentRouteTable"

    # The resource ID of the route table that should be associated with the
    # subnet.
    member expected_route_table : ::String, "ExpectedRouteTable"

    define_shape_methods
  end

  # The violation details about a third-party firewall's subnet that doesn't
  # have a Firewall Manager managed firewall in its VPC.
  class ThirdPartyFirewallMissingFirewallViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the third-party firewall that's causing the violation.
    member violation_target : ::String, "ViolationTarget"

    # The resource ID of the VPC associated with a third-party firewall.
    member vpc : ::String, "VPC"

    # The Availability Zone of the third-party firewall that's causing the
    # violation.
    member availability_zone : ::String, "AvailabilityZone"

    # The reason the resource is causing this violation, if a reason is
    # available.
    member target_violation_reason : ::String, "TargetViolationReason"

    define_shape_methods
  end

  # The violation details for a third-party firewall for an Availability
  # Zone that's missing the Firewall Manager managed subnet.
  class ThirdPartyFirewallMissingSubnetViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the third-party firewall or VPC resource that's causing the
    # violation.
    member violation_target : ::String, "ViolationTarget"

    # The resource ID of the VPC associated with a subnet that's causing the
    # violation.
    member vpc : ::String, "VPC"

    # The Availability Zone of a subnet that's causing the violation.
    member availability_zone : ::String, "AvailabilityZone"

    # The reason the resource is causing the violation, if a reason is
    # available.
    member target_violation_reason : ::String, "TargetViolationReason"

    define_shape_methods
  end

  # Configures the deployment model for the third-party firewall.
  class ThirdPartyFirewallPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defines the deployment model to use for the third-party firewall
    # policy.
    member firewall_deployment_model : (AWS::FMS::FirewallDeploymentModel | ::String), "FirewallDeploymentModel", converter: AWS::FMS::Converters::FirewallDeploymentModel

    define_shape_methods
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to return tags for. The
    # Firewall Manager resources that support tagging are policies,
    # applications lists, and protocols lists.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Violations for a resource based on the specified Firewall Manager policy
  # and Amazon Web Services account.
  class ViolationDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Firewall Manager policy that the violation details were
    # requested for.
    member policy_id : ::String, "PolicyId", required: true

    # **Required.**
    # The Amazon Web Services account that the violation details were
    # requested for.
    member member_account : ::String, "MemberAccount", required: true

    # **Required.**
    # The resource ID that the violation details were requested for.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The resource type that the violation details were requested for.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # List of violations for the requested resource.
    member resource_violations : ::Array(AWS::FMS::ResourceViolation), "ResourceViolations", required: true

    # The `ResourceTag` objects associated with the resource.
    member resource_tags : ::Array(AWS::FMS::Tag), "ResourceTags"

    # Brief description for the requested resource.
    member resource_description : ::String, "ResourceDescription"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FMS::ViolationReason, ViolationReason,
    {WebAclMissingRuleGroup, "WEB_ACL_MISSING_RULE_GROUP", ""},
    {ResourceMissingWebAcl, "RESOURCE_MISSING_WEB_ACL", ""},
    {ResourceIncorrectWebAcl, "RESOURCE_INCORRECT_WEB_ACL", ""},
    {ResourceMissingShieldProtection, "RESOURCE_MISSING_SHIELD_PROTECTION", ""},
    {ResourceMissingWebaclOrShieldProtection, "RESOURCE_MISSING_WEB_ACL_OR_SHIELD_PROTECTION", ""},
    {ResourceMissingSecurityGroup, "RESOURCE_MISSING_SECURITY_GROUP", ""},
    {ResourceViolatesAuditSecurityGroup, "RESOURCE_VIOLATES_AUDIT_SECURITY_GROUP", ""},
    {SecurityGroupUnused, "SECURITY_GROUP_UNUSED", ""},
    {SecurityGroupRedundant, "SECURITY_GROUP_REDUNDANT", ""},
    {FmsCreatedSecurityGroupEdited, "FMS_CREATED_SECURITY_GROUP_EDITED", ""},
    {MissingFirewall, "MISSING_FIREWALL", ""},
    {MissingFirewallSubnetInaz, "MISSING_FIREWALL_SUBNET_IN_AZ", ""},
    {MissingExpectedRouteTable, "MISSING_EXPECTED_ROUTE_TABLE", ""},
    {NetworkFirewallPolicyModified, "NETWORK_FIREWALL_POLICY_MODIFIED", ""},
    {FirewallSubnetIsOutOfScope, "FIREWALL_SUBNET_IS_OUT_OF_SCOPE", ""},
    {InternetGatewayMissingExpectedRoute, "INTERNET_GATEWAY_MISSING_EXPECTED_ROUTE", ""},
    {FirewallSubnetMissingExpectedRoute, "FIREWALL_SUBNET_MISSING_EXPECTED_ROUTE", ""},
    {UnexpectedFirewallRoutes, "UNEXPECTED_FIREWALL_ROUTES", ""},
    {UnexpectedTargetGatewayRoutes, "UNEXPECTED_TARGET_GATEWAY_ROUTES", ""},
    {TrafficInspectionCrossesAzBoundary, "TRAFFIC_INSPECTION_CROSSES_AZ_BOUNDARY", ""},
    {InvalidRouteConfiguration, "INVALID_ROUTE_CONFIGURATION", ""},
    {MissingTargetGateway, "MISSING_TARGET_GATEWAY", ""},
    {InternetTrafficNotInspected, "INTERNET_TRAFFIC_NOT_INSPECTED", ""},
    {BlackHoleRouteDetected, "BLACK_HOLE_ROUTE_DETECTED", ""},
    {BlackHoleRouteDetectedInFirewallSubnet, "BLACK_HOLE_ROUTE_DETECTED_IN_FIREWALL_SUBNET", ""},
    {ResourceMissingDnsFirewall, "RESOURCE_MISSING_DNS_FIREWALL", ""},
    {RouteHasOutOfScopeEndpoint, "ROUTE_HAS_OUT_OF_SCOPE_ENDPOINT", ""},
    {FirewallSubnetMissingVpcEndpoint, "FIREWALL_SUBNET_MISSING_VPCE_ENDPOINT", ""},
    {InvalidNetworkAclEntry, "INVALID_NETWORK_ACL_ENTRY", ""},
    {WebAclConfigurationOrScopeOfUse, "WEB_ACL_CONFIGURATION_OR_SCOPE_OF_USE", ""},
  )

  # The violation details for a web ACL whose configuration is incompatible
  # with the Firewall Manager policy.
  class WebACLHasIncompatibleConfigurationViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the web ACL.
    member web_acl_arn : ::String, "WebACLArn"

    # Information about the problems that Firewall Manager encountered with
    # the web ACL configuration.
    member description : ::String, "Description"

    define_shape_methods
  end

  # The violation details for a web ACL that's associated with at least one
  # resource that's out of scope of the Firewall Manager policy.
  class WebACLHasOutOfScopeResourcesViolation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the web ACL.
    member web_acl_arn : ::String, "WebACLArn"

    # An array of Amazon Resource Name (ARN) for the resources that are out
    # of scope of the policy and are associated with the web ACL.
    member out_of_scope_resource_list : ::Array(::String), "OutOfScopeResourceList"

    define_shape_methods
  end
end
