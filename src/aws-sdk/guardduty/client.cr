require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::GuardDuty
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("guardduty", config, sdk_id: "GuardDuty")
    end

    # Accepts the invitation to be a member account and get monitored by a
    # GuardDuty administrator account that sent the invitation.
    rest_operation accept_administrator_invitation, "AcceptAdministratorInvitation", ::AWS::GuardDuty::AcceptAdministratorInvitationRequest, ::AWS::GuardDuty::AcceptAdministratorInvitationResponse, "POST", "/detector/{DetectorId}/administrator", path_shape: "AcceptAdministratorInvitationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # **Deprecated.** This operation is deprecated, use
    # AcceptAdministratorInvitation instead
    #
    # Accepts the invitation to be monitored by a GuardDuty administrator
    # account.
    @[Deprecated("This operation is deprecated, use AcceptAdministratorInvitation instead")]
    rest_operation accept_invitation, "AcceptInvitation", ::AWS::GuardDuty::AcceptInvitationRequest, ::AWS::GuardDuty::AcceptInvitationResponse, "POST", "/detector/{DetectorId}/master", path_shape: "AcceptInvitationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Archives GuardDuty findings that are specified by the list of finding
    # IDs.
    #
    # **Note:**
    #
    # Only the administrator account can archive findings. Member accounts
    # don't have permission to archive findings from their accounts.
    rest_operation archive_findings, "ArchiveFindings", ::AWS::GuardDuty::ArchiveFindingsRequest, ::AWS::GuardDuty::ArchiveFindingsResponse, "POST", "/detector/{DetectorId}/findings/archive", path_shape: "ArchiveFindingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Enables a custom detection rule for your account by creating an
    # association. You specify the rule and the mode in which it operates.
    rest_operation create_custom_detection_rule_association, "CreateCustomDetectionRuleAssociation", ::AWS::GuardDuty::CreateCustomDetectionRuleAssociationRequest, ::AWS::GuardDuty::CreateCustomDetectionRuleAssociationResponse, "POST", "/custom-detection-rule/association",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerErrorException, ResourceNotFoundException],
      idempotency_token: true

    # Creates an organization-level configuration that enables a custom
    # detection rule across your organization. This operation is available
    # only to the delegated administrator account.
    rest_operation create_custom_detection_rule_org_configuration, "CreateCustomDetectionRuleOrgConfiguration", ::AWS::GuardDuty::CreateCustomDetectionRuleOrgConfigurationRequest, ::AWS::GuardDuty::CreateCustomDetectionRuleOrgConfigurationResponse, "POST", "/custom-detection-rule/org-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerErrorException, ResourceNotFoundException],
      idempotency_token: true

    # Creates a single GuardDuty detector. A detector is a resource that
    # represents the GuardDuty service. To start using GuardDuty, you must
    # create a detector in each Region where you enable the service. You can
    # have only one detector per account per Region. All data sources are
    # enabled in a new detector by default.
    #
    # - When you don't specify any `features`, with an exception to
    #   `RUNTIME_MONITORING`, all the optional features are enabled by
    #   default.
    # - When you specify some of the `features`, any feature that is not
    #   specified in the API call gets enabled by default, with an exception
    #   to `RUNTIME_MONITORING`.
    #
    # Specifying both EKS Runtime Monitoring (`EKS_RUNTIME_MONITORING`) and
    # Runtime Monitoring (`RUNTIME_MONITORING`) will cause an error. You can
    # add only one of these two features because Runtime Monitoring already
    # includes the threat detection for Amazon EKS resources. For more
    # information, see [Runtime
    # Monitoring](https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html).
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation create_detector, "CreateDetector", ::AWS::GuardDuty::CreateDetectorRequest, ::AWS::GuardDuty::CreateDetectorResponse, "POST", "/detector",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException],
      idempotency_token: true

    # Creates a filter using the specified finding criteria. The maximum
    # number of saved filters per Amazon Web Services account per Region is
    # 100. For more information, see [Quotas for
    # GuardDuty](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_limits.html).
    rest_operation create_filter, "CreateFilter", ::AWS::GuardDuty::CreateFilterRequest, ::AWS::GuardDuty::CreateFilterResponse, "POST", "/detector/{DetectorId}/filter", path_shape: "CreateFilterRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException],
      idempotency_token: true

    # This API is currently available as a preview. During the preview, you
    # can initiate up to 10 investigations per account per day, with a total
    # limit of 100 investigations per account. This feature is available in
    # the following Amazon Web Services Regions: US East (N. Virginia), US
    # East (Ohio), US West (Oregon), Canada (Central), Europe (Frankfurt),
    # Europe (Ireland), Europe (London), Europe (Paris), Europe (Stockholm),
    # and Asia Pacific (Tokyo).
    #
    # Initiates a GuardDuty investigation that automatically analyzes
    # security findings, correlates related activity, performs account-level
    # analysis, and produces a structured investigation summary with
    # recommended next steps.
    #
    # Only the administrator account can create an investigation. Member
    # accounts don't have permission to create investigations from their
    # accounts.
    #
    # To use this operation, the `AI_ANALYST` feature must be enabled on
    # your detector.
    #
    # This feature uses Amazon Bedrock models that leverage Cross-Region
    # Inference (CRIS), which automatically selects the optimal Amazon Web
    # Services Region within your geography to process the investigation
    # analysis and generate the investigation report. This maximizes
    # available compute resources, model availability, and delivers the best
    # customer experience. Your data remains stored only in the Region where
    # the investigation request originates, however, investigation data and
    # summary results may be processed outside that Region. All data is
    # transmitted encrypted across Amazon's secure network. For more
    # information, see [GuardDuty
    # Investigation](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-investigation.html).
    rest_operation create_investigation, "CreateInvestigation", ::AWS::GuardDuty::CreateInvestigationRequest, ::AWS::GuardDuty::CreateInvestigationResponse, "POST", "/detector/{DetectorId}/investigation", path_shape: "CreateInvestigationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException],
      idempotency_token: true

    # Creates a new IPSet, which is called a trusted IP list in the console
    # user interface. An IPSet is a list of IP addresses that are trusted
    # for secure communication with Amazon Web Services infrastructure and
    # applications. GuardDuty doesn't generate findings for IP addresses
    # that are included in IPSets. Only users from the administrator account
    # can use this operation.
    rest_operation create_ip_set, "CreateIPSet", ::AWS::GuardDuty::CreateIPSetRequest, ::AWS::GuardDuty::CreateIPSetResponse, "POST", "/detector/{DetectorId}/ipset", path_shape: "CreateIPSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException],
      idempotency_token: true

    # Creates a new Malware Protection plan for the protected resource.
    #
    # When you create a Malware Protection plan, the Amazon Web Services
    # service terms for GuardDuty Malware Protection apply. For more
    # information, see [Amazon Web Services service terms for GuardDuty
    # Malware
    # Protection](http://aws.amazon.com/service-terms/#87._Amazon_GuardDuty).
    rest_operation create_malware_protection_plan, "CreateMalwareProtectionPlan", ::AWS::GuardDuty::CreateMalwareProtectionPlanRequest, ::AWS::GuardDuty::CreateMalwareProtectionPlanResponse, "POST", "/malware-protection-plan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerErrorException],
      idempotency_token: true

    # Creates member accounts of the current Amazon Web Services account by
    # specifying a list of Amazon Web Services account IDs. This step is a
    # prerequisite for managing the associated member accounts either by
    # invitation or through an organization.
    #
    # As a delegated administrator, using `CreateMembers` will enable
    # GuardDuty in the added member accounts, with the exception of the
    # organization delegated administrator account. A delegated
    # administrator must enable GuardDuty prior to being added as a member.
    #
    # When you use CreateMembers as an Organizations delegated
    # administrator, GuardDuty applies your organization's auto-enable
    # settings to the member accounts in this request, irrespective of the
    # accounts being new or existing members. For more information about the
    # existing auto-enable settings for your organization, see
    # [DescribeOrganizationConfiguration](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DescribeOrganizationConfiguration.html).
    #
    # If you disassociate a member account that was added by invitation, the
    # member account details obtained from this API, including the
    # associated email addresses, will be retained. This is done so that the
    # delegated administrator can invoke the
    # [InviteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html)
    # API without the need to invoke the CreateMembers API again. To remove
    # the details associated with a member account, the delegated
    # administrator must invoke the
    # [DeleteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html)
    # API.
    #
    # When the member accounts added through Organizations are later
    # disassociated, you (administrator) can't invite them by calling the
    # InviteMembers API. You can create an association with these member
    # accounts again only by calling the CreateMembers API.
    rest_operation create_members, "CreateMembers", ::AWS::GuardDuty::CreateMembersRequest, ::AWS::GuardDuty::CreateMembersResponse, "POST", "/detector/{DetectorId}/member", path_shape: "CreateMembersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Creates a publishing destination where you can export your GuardDuty
    # findings. Before you start exporting the findings, the destination
    # resource must exist.
    rest_operation create_publishing_destination, "CreatePublishingDestination", ::AWS::GuardDuty::CreatePublishingDestinationRequest, ::AWS::GuardDuty::CreatePublishingDestinationResponse, "POST", "/detector/{DetectorId}/publishingDestination", path_shape: "CreatePublishingDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException],
      idempotency_token: true

    # Generates sample findings of types specified by the list of finding
    # types. If 'NULL' is specified for `findingTypes`, the API generates
    # sample findings of all supported finding types.
    rest_operation create_sample_findings, "CreateSampleFindings", ::AWS::GuardDuty::CreateSampleFindingsRequest, ::AWS::GuardDuty::CreateSampleFindingsResponse, "POST", "/detector/{DetectorId}/findings/create", path_shape: "CreateSampleFindingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Creates a new threat entity set. In a threat entity set, you can
    # provide known malicious threat entities for your Amazon Web Services
    # environment. GuardDuty generates findings based on the entries in the
    # threat entity sets. Only users of the administrator account can manage
    # entity sets, which automatically apply to member accounts.
    rest_operation create_threat_entity_set, "CreateThreatEntitySet", ::AWS::GuardDuty::CreateThreatEntitySetRequest, ::AWS::GuardDuty::CreateThreatEntitySetResponse, "POST", "/detector/{DetectorId}/threatentityset", path_shape: "CreateThreatEntitySetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException],
      idempotency_token: true

    # Creates a new ThreatIntelSet. ThreatIntelSets consist of known
    # malicious IP addresses. GuardDuty generates findings based on
    # ThreatIntelSets. Only users of the administrator account can use this
    # operation.
    rest_operation create_threat_intel_set, "CreateThreatIntelSet", ::AWS::GuardDuty::CreateThreatIntelSetRequest, ::AWS::GuardDuty::CreateThreatIntelSetResponse, "POST", "/detector/{DetectorId}/threatintelset", path_shape: "CreateThreatIntelSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException],
      idempotency_token: true

    # Creates a new trusted entity set. In the trusted entity set, you can
    # provide IP addresses and domains that you believe are secure for
    # communication in your Amazon Web Services environment. GuardDuty will
    # not generate findings for the entries that are specified in a trusted
    # entity set. At any given time, you can have only one trusted entity
    # set.
    #
    # Only users of the administrator account can manage the entity sets,
    # which automatically apply to member accounts.
    rest_operation create_trusted_entity_set, "CreateTrustedEntitySet", ::AWS::GuardDuty::CreateTrustedEntitySetRequest, ::AWS::GuardDuty::CreateTrustedEntitySetResponse, "POST", "/detector/{DetectorId}/trustedentityset", path_shape: "CreateTrustedEntitySetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException],
      idempotency_token: true

    # Declines invitations sent to the current member account by Amazon Web
    # Services accounts specified by their account IDs.
    rest_operation decline_invitations, "DeclineInvitations", ::AWS::GuardDuty::DeclineInvitationsRequest, ::AWS::GuardDuty::DeclineInvitationsResponse, "POST", "/invitation/decline",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Disables a custom detection rule by deleting its association. This
    # operation is idempotent.
    rest_operation delete_custom_detection_rule_association, "DeleteCustomDetectionRuleAssociation", ::AWS::GuardDuty::DeleteCustomDetectionRuleAssociationRequest, ::AWS::GuardDuty::DeleteCustomDetectionRuleAssociationResponse, "DELETE", "/custom-detection-rule/rule/{RuleId}/association/{AssociationId}", path_shape: "DeleteCustomDetectionRuleAssociationRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Deletes the organization-level configuration for a custom detection
    # rule. This operation is available only to the delegated administrator
    # account.
    rest_operation delete_custom_detection_rule_org_configuration, "DeleteCustomDetectionRuleOrgConfiguration", ::AWS::GuardDuty::DeleteCustomDetectionRuleOrgConfigurationRequest, ::AWS::GuardDuty::DeleteCustomDetectionRuleOrgConfigurationResponse, "DELETE", "/custom-detection-rule/org-configuration/{RuleId}", path_shape: "DeleteCustomDetectionRuleOrgConfigurationRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerErrorException, ResourceNotFoundException]

    # Deletes an Amazon GuardDuty detector that is specified by the detector
    # ID.
    rest_operation delete_detector, "DeleteDetector", ::AWS::GuardDuty::DeleteDetectorRequest, ::AWS::GuardDuty::DeleteDetectorResponse, "DELETE", "/detector/{DetectorId}", path_shape: "DeleteDetectorRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Deletes the filter specified by the filter name.
    rest_operation delete_filter, "DeleteFilter", ::AWS::GuardDuty::DeleteFilterRequest, ::AWS::GuardDuty::DeleteFilterResponse, "DELETE", "/detector/{DetectorId}/filter/{FilterName}", path_shape: "DeleteFilterRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Deletes invitations sent to the current member account by Amazon Web
    # Services accounts specified by their account IDs.
    rest_operation delete_invitations, "DeleteInvitations", ::AWS::GuardDuty::DeleteInvitationsRequest, ::AWS::GuardDuty::DeleteInvitationsResponse, "POST", "/invitation/delete",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Deletes the IPSet specified by the `ipSetId`. IPSets are called
    # trusted IP lists in the console user interface.
    rest_operation delete_ip_set, "DeleteIPSet", ::AWS::GuardDuty::DeleteIPSetRequest, ::AWS::GuardDuty::DeleteIPSetResponse, "DELETE", "/detector/{DetectorId}/ipset/{IpSetId}", path_shape: "DeleteIPSetRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Deletes the Malware Protection plan ID associated with the Malware
    # Protection plan resource. Use this API only when you no longer want to
    # protect the resource associated with this Malware Protection plan ID.
    rest_operation delete_malware_protection_plan, "DeleteMalwareProtectionPlan", ::AWS::GuardDuty::DeleteMalwareProtectionPlanRequest, nil, "DELETE", "/malware-protection-plan/{MalwareProtectionPlanId}", return_type: Nil, path_shape: "DeleteMalwareProtectionPlanRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Deletes GuardDuty member accounts (to the current GuardDuty
    # administrator account) specified by the account IDs.
    #
    # With `autoEnableOrganizationMembers` configuration for your
    # organization set to `ALL`, you'll receive an error if you attempt to
    # disable GuardDuty for a member account in your organization.
    rest_operation delete_members, "DeleteMembers", ::AWS::GuardDuty::DeleteMembersRequest, ::AWS::GuardDuty::DeleteMembersResponse, "POST", "/detector/{DetectorId}/member/delete", path_shape: "DeleteMembersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Deletes the publishing definition with the specified `destinationId`.
    rest_operation delete_publishing_destination, "DeletePublishingDestination", ::AWS::GuardDuty::DeletePublishingDestinationRequest, ::AWS::GuardDuty::DeletePublishingDestinationResponse, "DELETE", "/detector/{DetectorId}/publishingDestination/{DestinationId}", path_shape: "DeletePublishingDestinationRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Deletes the threat entity set that is associated with the specified
    # `threatEntitySetId`.
    rest_operation delete_threat_entity_set, "DeleteThreatEntitySet", ::AWS::GuardDuty::DeleteThreatEntitySetRequest, ::AWS::GuardDuty::DeleteThreatEntitySetResponse, "DELETE", "/detector/{DetectorId}/threatentityset/{ThreatEntitySetId}", path_shape: "DeleteThreatEntitySetRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Deletes the ThreatIntelSet specified by the ThreatIntelSet ID.
    rest_operation delete_threat_intel_set, "DeleteThreatIntelSet", ::AWS::GuardDuty::DeleteThreatIntelSetRequest, ::AWS::GuardDuty::DeleteThreatIntelSetResponse, "DELETE", "/detector/{DetectorId}/threatintelset/{ThreatIntelSetId}", path_shape: "DeleteThreatIntelSetRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Deletes the trusted entity set that is associated with the specified
    # `trustedEntitySetId`.
    rest_operation delete_trusted_entity_set, "DeleteTrustedEntitySet", ::AWS::GuardDuty::DeleteTrustedEntitySetRequest, ::AWS::GuardDuty::DeleteTrustedEntitySetResponse, "DELETE", "/detector/{DetectorId}/trustedentityset/{TrustedEntitySetId}", path_shape: "DeleteTrustedEntitySetRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns a list of malware scans. Each member account can view the
    # malware scans for their own accounts. An administrator can view the
    # malware scans for all the member accounts.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation describe_malware_scans, "DescribeMalwareScans", ::AWS::GuardDuty::DescribeMalwareScansRequest, ::AWS::GuardDuty::DescribeMalwareScansResponse, "POST", "/detector/{DetectorId}/malware-scans", path_shape: "DescribeMalwareScansRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns information about the account selected as the delegated
    # administrator for GuardDuty.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation describe_organization_configuration, "DescribeOrganizationConfiguration", ::AWS::GuardDuty::DescribeOrganizationConfigurationRequest, ::AWS::GuardDuty::DescribeOrganizationConfigurationResponse, "GET", "/detector/{DetectorId}/admin", path_shape: "DescribeOrganizationConfigurationRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns information about the publishing destination specified by the
    # provided `destinationId`.
    rest_operation describe_publishing_destination, "DescribePublishingDestination", ::AWS::GuardDuty::DescribePublishingDestinationRequest, ::AWS::GuardDuty::DescribePublishingDestinationResponse, "GET", "/detector/{DetectorId}/publishingDestination/{DestinationId}", path_shape: "DescribePublishingDestinationRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Removes the existing GuardDuty delegated administrator of the
    # organization. Only the organization's management account can run this
    # API operation.
    rest_operation disable_organization_admin_account, "DisableOrganizationAdminAccount", ::AWS::GuardDuty::DisableOrganizationAdminAccountRequest, ::AWS::GuardDuty::DisableOrganizationAdminAccountResponse, "POST", "/admin/disable",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Disassociates the current GuardDuty member account from its
    # administrator account.
    #
    # When you disassociate an invited member from a GuardDuty delegated
    # administrator, the member account details obtained from the
    # [CreateMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html)
    # API, including the associated email addresses, are retained. This is
    # done so that the delegated administrator can invoke the
    # [InviteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html)
    # API without the need to invoke the CreateMembers API again. To remove
    # the details associated with a member account, the delegated
    # administrator must invoke the
    # [DeleteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html)
    # API.
    #
    # With `autoEnableOrganizationMembers` configuration for your
    # organization set to `ALL`, you'll receive an error if you attempt to
    # disable GuardDuty in a member account.
    rest_operation disassociate_from_administrator_account, "DisassociateFromAdministratorAccount", ::AWS::GuardDuty::DisassociateFromAdministratorAccountRequest, ::AWS::GuardDuty::DisassociateFromAdministratorAccountResponse, "POST", "/detector/{DetectorId}/administrator/disassociate", path_shape: "DisassociateFromAdministratorAccountRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # **Deprecated.** This operation is deprecated, use
    # DisassociateFromAdministratorAccount instead
    #
    # Disassociates the current GuardDuty member account from its
    # administrator account.
    #
    # When you disassociate an invited member from a GuardDuty delegated
    # administrator, the member account details obtained from the
    # [CreateMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html)
    # API, including the associated email addresses, are retained. This is
    # done so that the delegated administrator can invoke the
    # [InviteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html)
    # API without the need to invoke the CreateMembers API again. To remove
    # the details associated with a member account, the delegated
    # administrator must invoke the
    # [DeleteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html)
    # API.
    @[Deprecated("This operation is deprecated, use DisassociateFromAdministratorAccount instead")]
    rest_operation disassociate_from_master_account, "DisassociateFromMasterAccount", ::AWS::GuardDuty::DisassociateFromMasterAccountRequest, ::AWS::GuardDuty::DisassociateFromMasterAccountResponse, "POST", "/detector/{DetectorId}/master/disassociate", path_shape: "DisassociateFromMasterAccountRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Disassociates GuardDuty member accounts (from the current
    # administrator account) specified by the account IDs.
    #
    # When you disassociate an invited member from a GuardDuty delegated
    # administrator, the member account details obtained from the
    # [CreateMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html)
    # API, including the associated email addresses, are retained. This is
    # done so that the delegated administrator can invoke the
    # [InviteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html)
    # API without the need to invoke the CreateMembers API again. To remove
    # the details associated with a member account, the delegated
    # administrator must invoke the
    # [DeleteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html)
    # API.
    #
    # With `autoEnableOrganizationMembers` configuration for your
    # organization set to `ALL`, you'll receive an error if you attempt to
    # disassociate a member account before removing them from your
    # organization.
    #
    # If you disassociate a member account that was added by invitation, the
    # member account details obtained from this API, including the
    # associated email addresses, will be retained. This is done so that the
    # delegated administrator can invoke the
    # [InviteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html)
    # API without the need to invoke the CreateMembers API again. To remove
    # the details associated with a member account, the delegated
    # administrator must invoke the
    # [DeleteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html)
    # API.
    #
    # When the member accounts added through Organizations are later
    # disassociated, you (administrator) can't invite them by calling the
    # InviteMembers API. You can create an association with these member
    # accounts again only by calling the CreateMembers API.
    rest_operation disassociate_members, "DisassociateMembers", ::AWS::GuardDuty::DisassociateMembersRequest, ::AWS::GuardDuty::DisassociateMembersResponse, "POST", "/detector/{DetectorId}/member/disassociate", path_shape: "DisassociateMembersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Designates an Amazon Web Services account within the organization as
    # your GuardDuty delegated administrator. Only the organization's
    # management account can run this API operation.
    rest_operation enable_organization_admin_account, "EnableOrganizationAdminAccount", ::AWS::GuardDuty::EnableOrganizationAdminAccountRequest, ::AWS::GuardDuty::EnableOrganizationAdminAccountResponse, "POST", "/admin/enable",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Provides the details of the GuardDuty administrator account associated
    # with the current GuardDuty member account.
    #
    # Based on the type of account that runs this API, the following list
    # shows how the API behavior varies:
    #
    # - When the GuardDuty administrator account runs this API, it will
    #   return success (`HTTP 200`) but no content.
    # - When a member account runs this API, it will return the details of
    #   the GuardDuty administrator account that is associated with this
    #   calling member account.
    # - When an individual account (not associated with an organization)
    #   runs this API, it will return success (`HTTP 200`) but no content.
    rest_operation get_administrator_account, "GetAdministratorAccount", ::AWS::GuardDuty::GetAdministratorAccountRequest, ::AWS::GuardDuty::GetAdministratorAccountResponse, "GET", "/detector/{DetectorId}/administrator", path_shape: "GetAdministratorAccountRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves aggregated statistics for your account. If you are a
    # GuardDuty administrator, you can retrieve the statistics for all the
    # resources associated with the active member accounts in your
    # organization who have enabled Runtime Monitoring and have the
    # GuardDuty security agent running on their resources.
    rest_operation get_coverage_statistics, "GetCoverageStatistics", ::AWS::GuardDuty::GetCoverageStatisticsRequest, ::AWS::GuardDuty::GetCoverageStatisticsResponse, "POST", "/detector/{DetectorId}/coverage/statistics", path_shape: "GetCoverageStatisticsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns details for a custom detection rule in GuardDuty, including
    # its detection logic.
    rest_operation get_custom_detection_rule, "GetCustomDetectionRule", ::AWS::GuardDuty::GetCustomDetectionRuleRequest, ::AWS::GuardDuty::GetCustomDetectionRuleResponse, "GET", "/custom-detection-rule/rule/{RuleId}", path_shape: "GetCustomDetectionRuleRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Returns details for a custom detection rule association.
    rest_operation get_custom_detection_rule_association, "GetCustomDetectionRuleAssociation", ::AWS::GuardDuty::GetCustomDetectionRuleAssociationRequest, ::AWS::GuardDuty::GetCustomDetectionRuleAssociationResponse, "GET", "/custom-detection-rule/rule/{RuleId}/association/{AssociationId}", path_shape: "GetCustomDetectionRuleAssociationRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Returns the organization-level configuration for a custom detection
    # rule.
    rest_operation get_custom_detection_rule_org_configuration, "GetCustomDetectionRuleOrgConfiguration", ::AWS::GuardDuty::GetCustomDetectionRuleOrgConfigurationRequest, ::AWS::GuardDuty::GetCustomDetectionRuleOrgConfigurationResponse, "GET", "/custom-detection-rule/org-configuration/{RuleId}", path_shape: "GetCustomDetectionRuleOrgConfigurationRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Retrieves a GuardDuty detector specified by the detectorId.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation get_detector, "GetDetector", ::AWS::GuardDuty::GetDetectorRequest, ::AWS::GuardDuty::GetDetectorResponse, "GET", "/detector/{DetectorId}", path_shape: "GetDetectorRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns the details of the filter specified by the filter name.
    rest_operation get_filter, "GetFilter", ::AWS::GuardDuty::GetFilterRequest, ::AWS::GuardDuty::GetFilterResponse, "GET", "/detector/{DetectorId}/filter/{FilterName}", path_shape: "GetFilterRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Describes Amazon GuardDuty findings specified by finding IDs.
    rest_operation get_findings, "GetFindings", ::AWS::GuardDuty::GetFindingsRequest, ::AWS::GuardDuty::GetFindingsResponse, "POST", "/detector/{DetectorId}/findings/get", path_shape: "GetFindingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException],
      traits: {response_contains_sensitive: true}

    # Lists GuardDuty findings statistics for the specified detector ID.
    #
    # You must provide either `findingStatisticTypes` or `groupBy`
    # parameter, and not both. You can use the `maxResults` and `orderBy`
    # parameters only when using `groupBy`.
    #
    # There might be regional differences because some flags might not be
    # available in all the Regions where GuardDuty is currently supported.
    # For more information, see [Regions and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation get_findings_statistics, "GetFindingsStatistics", ::AWS::GuardDuty::GetFindingsStatisticsRequest, ::AWS::GuardDuty::GetFindingsStatisticsResponse, "POST", "/detector/{DetectorId}/findings/statistics", path_shape: "GetFindingsStatisticsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # This API is currently available as a preview. This feature is
    # available in the following Amazon Web Services Regions: US East (N.
    # Virginia), US East (Ohio), US West (Oregon), Canada (Central), Europe
    # (Frankfurt), Europe (Ireland), Europe (London), Europe (Paris), Europe
    # (Stockholm), and Asia Pacific (Tokyo).
    #
    # Retrieves the results and status of a specific GuardDuty
    # investigation.
    #
    # GuardDuty returns the results, including the summary and the scope of
    # the investigation, only when the investigation status is `COMPLETED`.
    # By default, GuardDuty returns the summary as text in `Summary`. To
    # return a typed summary in `SummaryData` instead, set `SummaryFormat`
    # to `STRUCTURED`.
    #
    # An administrator account can retrieve any investigation within the
    # organization. Member accounts can only retrieve investigations that
    # belong to them.
    rest_operation get_investigation, "GetInvestigation", ::AWS::GuardDuty::GetInvestigationRequest, ::AWS::GuardDuty::GetInvestigationResponse, "GET", "/detector/{DetectorId}/investigation/{InvestigationId}", path_shape: "GetInvestigationRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Returns the count of all GuardDuty membership invitations that were
    # sent to the current member account except the currently accepted
    # invitation.
    rest_operation get_invitations_count, "GetInvitationsCount", ::AWS::GuardDuty::GetInvitationsCountRequest, ::AWS::GuardDuty::GetInvitationsCountResponse, "GET", "/invitation/count",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves the IPSet specified by the `ipSetId`.
    rest_operation get_ip_set, "GetIPSet", ::AWS::GuardDuty::GetIPSetRequest, ::AWS::GuardDuty::GetIPSetResponse, "GET", "/detector/{DetectorId}/ipset/{IpSetId}", path_shape: "GetIPSetRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves the Malware Protection plan details associated with a
    # Malware Protection plan ID.
    rest_operation get_malware_protection_plan, "GetMalwareProtectionPlan", ::AWS::GuardDuty::GetMalwareProtectionPlanRequest, ::AWS::GuardDuty::GetMalwareProtectionPlanResponse, "GET", "/malware-protection-plan/{MalwareProtectionPlanId}", path_shape: "GetMalwareProtectionPlanRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Retrieves the detailed information for a specific malware scan. Each
    # member account can view the malware scan details for their own
    # account. An administrator can view malware scan details for all
    # accounts in the organization.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation get_malware_scan, "GetMalwareScan", ::AWS::GuardDuty::GetMalwareScanRequest, ::AWS::GuardDuty::GetMalwareScanResponse, "GET", "/malware-scan/{ScanId}", path_shape: "GetMalwareScanRequest",
      errors: [BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Returns the details of the malware scan settings.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation get_malware_scan_settings, "GetMalwareScanSettings", ::AWS::GuardDuty::GetMalwareScanSettingsRequest, ::AWS::GuardDuty::GetMalwareScanSettingsResponse, "GET", "/detector/{DetectorId}/malware-scan-settings", path_shape: "GetMalwareScanSettingsRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # **Deprecated.** This operation is deprecated, use
    # GetAdministratorAccount instead
    #
    # Provides the details for the GuardDuty administrator account
    # associated with the current GuardDuty member account.
    @[Deprecated("This operation is deprecated, use GetAdministratorAccount instead")]
    rest_operation get_master_account, "GetMasterAccount", ::AWS::GuardDuty::GetMasterAccountRequest, ::AWS::GuardDuty::GetMasterAccountResponse, "GET", "/detector/{DetectorId}/master", path_shape: "GetMasterAccountRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Describes which data sources are enabled for the member account's
    # detector.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation get_member_detectors, "GetMemberDetectors", ::AWS::GuardDuty::GetMemberDetectorsRequest, ::AWS::GuardDuty::GetMemberDetectorsResponse, "POST", "/detector/{DetectorId}/member/detector/get", path_shape: "GetMemberDetectorsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves GuardDuty member accounts (of the current GuardDuty
    # administrator account) specified by the account IDs.
    rest_operation get_members, "GetMembers", ::AWS::GuardDuty::GetMembersRequest, ::AWS::GuardDuty::GetMembersResponse, "POST", "/detector/{DetectorId}/member/get", path_shape: "GetMembersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException],
      traits: {response_contains_sensitive: true}

    # Retrieves how many active member accounts have each feature enabled
    # within GuardDuty. Only a delegated GuardDuty administrator of an
    # organization can run this API.
    #
    # When you create a new organization, it might take up to 24 hours to
    # generate the statistics for the entire organization.
    rest_operation get_organization_statistics, "GetOrganizationStatistics", nil, ::AWS::GuardDuty::GetOrganizationStatisticsResponse, "GET", "/organization/statistics",
      errors: [BadRequestException, InternalServerErrorException]

    # Provides the number of days left for each data source used in the free
    # trial period.
    rest_operation get_remaining_free_trial_days, "GetRemainingFreeTrialDays", ::AWS::GuardDuty::GetRemainingFreeTrialDaysRequest, ::AWS::GuardDuty::GetRemainingFreeTrialDaysResponse, "POST", "/detector/{DetectorId}/freeTrial/daysRemaining", path_shape: "GetRemainingFreeTrialDaysRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves the threat entity set associated with the specified
    # `threatEntitySetId`.
    rest_operation get_threat_entity_set, "GetThreatEntitySet", ::AWS::GuardDuty::GetThreatEntitySetRequest, ::AWS::GuardDuty::GetThreatEntitySetResponse, "GET", "/detector/{DetectorId}/threatentityset/{ThreatEntitySetId}", path_shape: "GetThreatEntitySetRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves the ThreatIntelSet that is specified by the ThreatIntelSet
    # ID.
    rest_operation get_threat_intel_set, "GetThreatIntelSet", ::AWS::GuardDuty::GetThreatIntelSetRequest, ::AWS::GuardDuty::GetThreatIntelSetResponse, "GET", "/detector/{DetectorId}/threatintelset/{ThreatIntelSetId}", path_shape: "GetThreatIntelSetRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves the trusted entity set associated with the specified
    # `trustedEntitySetId`.
    rest_operation get_trusted_entity_set, "GetTrustedEntitySet", ::AWS::GuardDuty::GetTrustedEntitySetRequest, ::AWS::GuardDuty::GetTrustedEntitySetResponse, "GET", "/detector/{DetectorId}/trustedentityset/{TrustedEntitySetId}", path_shape: "GetTrustedEntitySetRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists Amazon GuardDuty usage statistics over the last 30 days for the
    # specified detector ID. For newly enabled detectors or data sources,
    # the cost returned will include only the usage so far under 30 days.
    # This may differ from the cost metrics in the console, which project
    # usage over 30 days to provide a monthly cost estimate. For more
    # information, see [Understanding How Usage Costs are
    # Calculated](https://docs.aws.amazon.com/guardduty/latest/ug/monitoring_costs.html#usage-calculations).
    rest_operation get_usage_statistics, "GetUsageStatistics", ::AWS::GuardDuty::GetUsageStatisticsRequest, ::AWS::GuardDuty::GetUsageStatisticsResponse, "POST", "/detector/{DetectorId}/usage/statistics", path_shape: "GetUsageStatisticsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Invites Amazon Web Services accounts to become members of an
    # organization administered by the Amazon Web Services account that
    # invokes this API. If you are using Amazon Web Services Organizations
    # to manage your GuardDuty environment, this step is not needed. For
    # more information, see [Managing accounts with
    # organizations](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_organizations.html).
    #
    # To invite Amazon Web Services accounts, the first step is to ensure
    # that GuardDuty has been enabled in the potential member accounts. You
    # can now invoke this API to add accounts by invitation. The invited
    # accounts can either accept or decline the invitation from their
    # GuardDuty accounts. Each invited Amazon Web Services account can
    # choose to accept the invitation from only one Amazon Web Services
    # account. For more information, see [Managing GuardDuty accounts by
    # invitation](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_invitations.html).
    #
    # After the invite has been accepted and you choose to disassociate a
    # member account (by using
    # [DisassociateMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DisassociateMembers.html))
    # from your account, the details of the member account obtained by
    # invoking
    # [CreateMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html),
    # including the associated email addresses, will be retained. This is
    # done so that you can invoke InviteMembers without the need to invoke
    # [CreateMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html)
    # again. To remove the details associated with a member account, you
    # must also invoke
    # [DeleteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html).
    #
    # If you disassociate a member account that was added by invitation, the
    # member account details obtained from this API, including the
    # associated email addresses, will be retained. This is done so that the
    # delegated administrator can invoke the
    # [InviteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html)
    # API without the need to invoke the CreateMembers API again. To remove
    # the details associated with a member account, the delegated
    # administrator must invoke the
    # [DeleteMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html)
    # API.
    #
    # When the member accounts added through Organizations are later
    # disassociated, you (administrator) can't invite them by calling the
    # InviteMembers API. You can create an association with these member
    # accounts again only by calling the CreateMembers API.
    rest_operation invite_members, "InviteMembers", ::AWS::GuardDuty::InviteMembersRequest, ::AWS::GuardDuty::InviteMembersResponse, "POST", "/detector/{DetectorId}/member/invite", path_shape: "InviteMembersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists coverage details for your GuardDuty account. If you're a
    # GuardDuty administrator, you can retrieve all resources associated
    # with the active member accounts in your organization.
    #
    # Make sure the accounts have Runtime Monitoring enabled and GuardDuty
    # agent running on their resources.
    rest_operation list_coverage, "ListCoverage", ::AWS::GuardDuty::ListCoverageRequest, ::AWS::GuardDuty::ListCoverageResponse, "POST", "/detector/{DetectorId}/coverage", path_shape: "ListCoverageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns all custom detection rule associations for your account. You
    # can filter by rule ID and mode.
    rest_operation list_custom_detection_rule_associations, "ListCustomDetectionRuleAssociations", ::AWS::GuardDuty::ListCustomDetectionRuleAssociationsRequest, ::AWS::GuardDuty::ListCustomDetectionRuleAssociationsResponse, "GET", "/custom-detection-rule/association",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Returns all organization-level configurations for custom detection
    # rules. You can filter the results by status.
    rest_operation list_custom_detection_rule_org_configurations, "ListCustomDetectionRuleOrgConfigurations", ::AWS::GuardDuty::ListCustomDetectionRuleOrgConfigurationsRequest, ::AWS::GuardDuty::ListCustomDetectionRuleOrgConfigurationsResponse, "GET", "/custom-detection-rule/org-configuration",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Returns all available custom detection rules in GuardDuty. You can
    # filter the results by data source, severity, tactic, technique, and
    # service.
    rest_operation list_custom_detection_rules, "ListCustomDetectionRules", ::AWS::GuardDuty::ListCustomDetectionRulesRequest, ::AWS::GuardDuty::ListCustomDetectionRulesResponse, "POST", "/custom-detection-rule/rule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Lists detectorIds of all the existing Amazon GuardDuty detector
    # resources.
    rest_operation list_detectors, "ListDetectors", ::AWS::GuardDuty::ListDetectorsRequest, ::AWS::GuardDuty::ListDetectorsResponse, "GET", "/detector",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns a paginated list of the current filters.
    rest_operation list_filters, "ListFilters", ::AWS::GuardDuty::ListFiltersRequest, ::AWS::GuardDuty::ListFiltersResponse, "GET", "/detector/{DetectorId}/filter", path_shape: "ListFiltersRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists GuardDuty findings for the specified detector ID.
    #
    # There might be regional differences because some flags might not be
    # available in all the Regions where GuardDuty is currently supported.
    # For more information, see [Regions and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation list_findings, "ListFindings", ::AWS::GuardDuty::ListFindingsRequest, ::AWS::GuardDuty::ListFindingsResponse, "POST", "/detector/{DetectorId}/findings", path_shape: "ListFindingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # This API is currently available as a preview. This feature is
    # available in the following Amazon Web Services Regions: US East (N.
    # Virginia), US East (Ohio), US West (Oregon), Canada (Central), Europe
    # (Frankfurt), Europe (Ireland), Europe (London), Europe (Paris), Europe
    # (Stockholm), and Asia Pacific (Tokyo).
    #
    # Returns the records for a specific GuardDuty investigation. Each
    # record is one step in the reasoning that GuardDuty followed to reach
    # the results of the investigation.
    #
    # An administrator account can list the records of any investigation
    # within the organization. Member accounts can only list the records of
    # investigations that belong to them.
    rest_operation list_investigation_records, "ListInvestigationRecords", ::AWS::GuardDuty::ListInvestigationRecordsRequest, ::AWS::GuardDuty::ListInvestigationRecordsResponse, "POST", "/detector/{DetectorId}/investigation/records", path_shape: "ListInvestigationRecordsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # This API is currently available as a preview. This feature is
    # available in the following Amazon Web Services Regions: US East (N.
    # Virginia), US East (Ohio), US West (Oregon), Canada (Central), Europe
    # (Frankfurt), Europe (Ireland), Europe (London), Europe (Paris), Europe
    # (Stockholm), and Asia Pacific (Tokyo).
    #
    # Returns a list of investigations associated with the specified
    # GuardDuty detector. You can filter the investigations by status, risk
    # level, confidence, finding ID, and investigation type, and sort them
    # by start time, end time, status, risk level, or confidence.
    #
    # An administrator account sees all investigations across the
    # organization. Member accounts see only the investigations that belong
    # to them.
    rest_operation list_investigations, "ListInvestigations", ::AWS::GuardDuty::ListInvestigationsRequest, ::AWS::GuardDuty::ListInvestigationsResponse, "POST", "/detector/{DetectorId}/investigation/list", path_shape: "ListInvestigationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Lists all GuardDuty membership invitations that were sent to the
    # current Amazon Web Services account.
    rest_operation list_invitations, "ListInvitations", ::AWS::GuardDuty::ListInvitationsRequest, ::AWS::GuardDuty::ListInvitationsResponse, "GET", "/invitation",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists the IPSets of the GuardDuty service specified by the detector
    # ID. If you use this operation from a member account, the IPSets
    # returned are the IPSets from the associated administrator account.
    rest_operation list_ip_sets, "ListIPSets", ::AWS::GuardDuty::ListIPSetsRequest, ::AWS::GuardDuty::ListIPSetsResponse, "GET", "/detector/{DetectorId}/ipset", path_shape: "ListIPSetsRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists the Malware Protection plan IDs associated with the protected
    # resources in your Amazon Web Services account.
    rest_operation list_malware_protection_plans, "ListMalwareProtectionPlans", ::AWS::GuardDuty::ListMalwareProtectionPlansRequest, ::AWS::GuardDuty::ListMalwareProtectionPlansResponse, "GET", "/malware-protection-plan",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Returns a list of malware scans. Each member account can view the
    # malware scans for their own accounts. An administrator can view the
    # malware scans for all of its members' accounts.
    rest_operation list_malware_scans, "ListMalwareScans", ::AWS::GuardDuty::ListMalwareScansRequest, ::AWS::GuardDuty::ListMalwareScansResponse, "POST", "/malware-scan",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists details about all member accounts for the current GuardDuty
    # administrator account.
    rest_operation list_members, "ListMembers", ::AWS::GuardDuty::ListMembersRequest, ::AWS::GuardDuty::ListMembersResponse, "GET", "/detector/{DetectorId}/member", path_shape: "ListMembersRequest",
      errors: [BadRequestException, InternalServerErrorException],
      traits: {response_contains_sensitive: true}

    # Lists the accounts designated as GuardDuty delegated administrators.
    # Only the organization's management account can run this API operation.
    rest_operation list_organization_admin_accounts, "ListOrganizationAdminAccounts", ::AWS::GuardDuty::ListOrganizationAdminAccountsRequest, ::AWS::GuardDuty::ListOrganizationAdminAccountsResponse, "GET", "/admin",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns a list of publishing destinations associated with the
    # specified `detectorId`.
    rest_operation list_publishing_destinations, "ListPublishingDestinations", ::AWS::GuardDuty::ListPublishingDestinationsRequest, ::AWS::GuardDuty::ListPublishingDestinationsResponse, "GET", "/detector/{DetectorId}/publishingDestination", path_shape: "ListPublishingDestinationsRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists tags for a resource. Tagging is currently supported for
    # detectors, finding filters, IP sets, threat intel sets, and publishing
    # destination, with a limit of 50 tags per resource. When invoked, this
    # operation returns all assigned tags for a given resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::GuardDuty::ListTagsForResourceRequest, ::AWS::GuardDuty::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Lists the threat entity sets associated with the specified GuardDuty
    # detector ID. If you use this operation from a member account, the
    # threat entity sets that are returned as a response, belong to the
    # administrator account.
    rest_operation list_threat_entity_sets, "ListThreatEntitySets", ::AWS::GuardDuty::ListThreatEntitySetsRequest, ::AWS::GuardDuty::ListThreatEntitySetsResponse, "GET", "/detector/{DetectorId}/threatentityset", path_shape: "ListThreatEntitySetsRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists the ThreatIntelSets of the GuardDuty service specified by the
    # detector ID. If you use this operation from a member account, the
    # ThreatIntelSets associated with the administrator account are
    # returned.
    rest_operation list_threat_intel_sets, "ListThreatIntelSets", ::AWS::GuardDuty::ListThreatIntelSetsRequest, ::AWS::GuardDuty::ListThreatIntelSetsResponse, "GET", "/detector/{DetectorId}/threatintelset", path_shape: "ListThreatIntelSetsRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Lists the trusted entity sets associated with the specified GuardDuty
    # detector ID. If you use this operation from a member account, the
    # trusted entity sets that are returned as a response, belong to the
    # administrator account.
    rest_operation list_trusted_entity_sets, "ListTrustedEntitySets", ::AWS::GuardDuty::ListTrustedEntitySetsRequest, ::AWS::GuardDuty::ListTrustedEntitySetsResponse, "GET", "/detector/{DetectorId}/trustedentityset", path_shape: "ListTrustedEntitySetsRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Initiates a malware scan for a specific S3 object. This API allows you
    # to perform on-demand malware scanning of individual objects in S3
    # buckets that have Malware Protection for S3 enabled.
    #
    # When you use this API, the Amazon Web Services service terms for
    # GuardDuty Malware Protection apply. For more information, see [Amazon
    # Web Services service terms for GuardDuty Malware
    # Protection](http://aws.amazon.com/service-terms/#87._Amazon_GuardDuty).
    rest_operation send_object_malware_scan, "SendObjectMalwareScan", ::AWS::GuardDuty::SendObjectMalwareScanRequest, ::AWS::GuardDuty::SendObjectMalwareScanResponse, "POST", "/object-malware-scan/send",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Initiates the malware scan. Invoking this API will automatically
    # create the [Service-linked
    # role](https://docs.aws.amazon.com/guardduty/latest/ug/slr-permissions-malware-protection.html)
    # in the corresponding account if the resourceArn belongs to an EC2
    # instance.
    #
    # When the malware scan starts, you can use the associated scan ID to
    # track the status of the scan. For more information, see
    # [ListMalwareScans](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListMalwareScans.html)
    # and
    # [GetMalwareScan](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_GetMalwareScan.html).
    #
    # When you use this API, the Amazon Web Services service terms for
    # GuardDuty Malware Protection apply. For more information, see [Amazon
    # Web Services service terms for GuardDuty Malware
    # Protection](http://aws.amazon.com/service-terms/#87._Amazon_GuardDuty).
    rest_operation start_malware_scan, "StartMalwareScan", ::AWS::GuardDuty::StartMalwareScanRequest, ::AWS::GuardDuty::StartMalwareScanResponse, "POST", "/malware-scan/start",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerErrorException],
      idempotency_token: true

    # Turns on GuardDuty monitoring of the specified member accounts. Use
    # this operation to restart monitoring of accounts that you stopped
    # monitoring with the
    # [StopMonitoringMembers](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_StopMonitoringMembers.html)
    # operation.
    rest_operation start_monitoring_members, "StartMonitoringMembers", ::AWS::GuardDuty::StartMonitoringMembersRequest, ::AWS::GuardDuty::StartMonitoringMembersResponse, "POST", "/detector/{DetectorId}/member/start", path_shape: "StartMonitoringMembersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Stops GuardDuty monitoring for the specified member accounts. Use the
    # `StartMonitoringMembers` operation to restart monitoring for those
    # accounts.
    #
    # With `autoEnableOrganizationMembers` configuration for your
    # organization set to `ALL`, you'll receive an error if you attempt to
    # stop monitoring the member accounts in your organization.
    rest_operation stop_monitoring_members, "StopMonitoringMembers", ::AWS::GuardDuty::StopMonitoringMembersRequest, ::AWS::GuardDuty::StopMonitoringMembersResponse, "POST", "/detector/{DetectorId}/member/stop", path_shape: "StopMonitoringMembersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Adds tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::GuardDuty::TagResourceRequest, ::AWS::GuardDuty::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Unarchives GuardDuty findings specified by the `findingIds`.
    rest_operation unarchive_findings, "UnarchiveFindings", ::AWS::GuardDuty::UnarchiveFindingsRequest, ::AWS::GuardDuty::UnarchiveFindingsResponse, "POST", "/detector/{DetectorId}/findings/unarchive", path_shape: "UnarchiveFindingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::GuardDuty::UntagResourceRequest, ::AWS::GuardDuty::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Updates the mode of an existing custom detection rule association.
    rest_operation update_custom_detection_rule_association, "UpdateCustomDetectionRuleAssociation", ::AWS::GuardDuty::UpdateCustomDetectionRuleAssociationRequest, ::AWS::GuardDuty::UpdateCustomDetectionRuleAssociationResponse, "PUT", "/custom-detection-rule/rule/{RuleId}/association/{AssociationId}", path_shape: "UpdateCustomDetectionRuleAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerErrorException, ResourceNotFoundException]

    # Updates the organization-level configuration for a custom detection
    # rule, including the mode and include/exclude account lists.
    rest_operation update_custom_detection_rule_org_configuration, "UpdateCustomDetectionRuleOrgConfiguration", ::AWS::GuardDuty::UpdateCustomDetectionRuleOrgConfigurationRequest, ::AWS::GuardDuty::UpdateCustomDetectionRuleOrgConfigurationResponse, "PUT", "/custom-detection-rule/org-configuration/{RuleId}", path_shape: "UpdateCustomDetectionRuleOrgConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerErrorException, ResourceNotFoundException]

    # Updates the GuardDuty detector specified by the detector ID.
    #
    # Specifying both EKS Runtime Monitoring (`EKS_RUNTIME_MONITORING`) and
    # Runtime Monitoring (`RUNTIME_MONITORING`) will cause an error. You can
    # add only one of these two features because Runtime Monitoring already
    # includes the threat detection for Amazon EKS resources. For more
    # information, see [Runtime
    # Monitoring](https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html).
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation update_detector, "UpdateDetector", ::AWS::GuardDuty::UpdateDetectorRequest, ::AWS::GuardDuty::UpdateDetectorResponse, "POST", "/detector/{DetectorId}", path_shape: "UpdateDetectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Updates the filter specified by the filter name.
    rest_operation update_filter, "UpdateFilter", ::AWS::GuardDuty::UpdateFilterRequest, ::AWS::GuardDuty::UpdateFilterResponse, "POST", "/detector/{DetectorId}/filter/{FilterName}", path_shape: "UpdateFilterRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Marks the specified GuardDuty findings as useful or not useful.
    rest_operation update_findings_feedback, "UpdateFindingsFeedback", ::AWS::GuardDuty::UpdateFindingsFeedbackRequest, ::AWS::GuardDuty::UpdateFindingsFeedbackResponse, "POST", "/detector/{DetectorId}/findings/feedback", path_shape: "UpdateFindingsFeedbackRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Updates the IPSet specified by the IPSet ID.
    rest_operation update_ip_set, "UpdateIPSet", ::AWS::GuardDuty::UpdateIPSetRequest, ::AWS::GuardDuty::UpdateIPSetResponse, "POST", "/detector/{DetectorId}/ipset/{IpSetId}", path_shape: "UpdateIPSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Updates an existing Malware Protection plan resource.
    rest_operation update_malware_protection_plan, "UpdateMalwareProtectionPlan", ::AWS::GuardDuty::UpdateMalwareProtectionPlanRequest, nil, "PATCH", "/malware-protection-plan/{MalwareProtectionPlanId}", return_type: Nil, path_shape: "UpdateMalwareProtectionPlanRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, ResourceNotFoundException]

    # Updates the malware scan settings.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation update_malware_scan_settings, "UpdateMalwareScanSettings", ::AWS::GuardDuty::UpdateMalwareScanSettingsRequest, ::AWS::GuardDuty::UpdateMalwareScanSettingsResponse, "POST", "/detector/{DetectorId}/malware-scan-settings", path_shape: "UpdateMalwareScanSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Contains information on member accounts to be updated.
    #
    # Specifying both EKS Runtime Monitoring (`EKS_RUNTIME_MONITORING`) and
    # Runtime Monitoring (`RUNTIME_MONITORING`) will cause an error. You can
    # add only one of these two features because Runtime Monitoring already
    # includes the threat detection for Amazon EKS resources. For more
    # information, see [Runtime
    # Monitoring](https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html).
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation update_member_detectors, "UpdateMemberDetectors", ::AWS::GuardDuty::UpdateMemberDetectorsRequest, ::AWS::GuardDuty::UpdateMemberDetectorsResponse, "POST", "/detector/{DetectorId}/member/detector/update", path_shape: "UpdateMemberDetectorsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Configures the delegated administrator account with the provided
    # values. You must provide a value for either
    # `autoEnableOrganizationMembers` or `autoEnable`, but not both.
    #
    # Specifying both EKS Runtime Monitoring (`EKS_RUNTIME_MONITORING`) and
    # Runtime Monitoring (`RUNTIME_MONITORING`) will cause an error. You can
    # add only one of these two features because Runtime Monitoring already
    # includes the threat detection for Amazon EKS resources. For more
    # information, see [Runtime
    # Monitoring](https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html).
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    rest_operation update_organization_configuration, "UpdateOrganizationConfiguration", ::AWS::GuardDuty::UpdateOrganizationConfigurationRequest, ::AWS::GuardDuty::UpdateOrganizationConfigurationResponse, "POST", "/detector/{DetectorId}/admin", path_shape: "UpdateOrganizationConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Updates information about the publishing destination specified by the
    # `destinationId`.
    rest_operation update_publishing_destination, "UpdatePublishingDestination", ::AWS::GuardDuty::UpdatePublishingDestinationRequest, ::AWS::GuardDuty::UpdatePublishingDestinationResponse, "POST", "/detector/{DetectorId}/publishingDestination/{DestinationId}", path_shape: "UpdatePublishingDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Updates the threat entity set associated with the specified
    # `threatEntitySetId`.
    rest_operation update_threat_entity_set, "UpdateThreatEntitySet", ::AWS::GuardDuty::UpdateThreatEntitySetRequest, ::AWS::GuardDuty::UpdateThreatEntitySetResponse, "POST", "/detector/{DetectorId}/threatentityset/{ThreatEntitySetId}", path_shape: "UpdateThreatEntitySetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Updates the ThreatIntelSet specified by the ThreatIntelSet ID.
    rest_operation update_threat_intel_set, "UpdateThreatIntelSet", ::AWS::GuardDuty::UpdateThreatIntelSetRequest, ::AWS::GuardDuty::UpdateThreatIntelSetResponse, "POST", "/detector/{DetectorId}/threatintelset/{ThreatIntelSetId}", path_shape: "UpdateThreatIntelSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException]

    # Updates the trusted entity set associated with the specified
    # `trustedEntitySetId`.
    rest_operation update_trusted_entity_set, "UpdateTrustedEntitySet", ::AWS::GuardDuty::UpdateTrustedEntitySetRequest, ::AWS::GuardDuty::UpdateTrustedEntitySetResponse, "POST", "/detector/{DetectorId}/trustedentityset/{TrustedEntitySetId}", path_shape: "UpdateTrustedEntitySetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    def describe_malware_scans_pages(input : DescribeMalwareScansRequest) : ::Iterator(DescribeMalwareScansResponse)
      Paginators::DescribeMalwareScans.new(self, input)
    end

    define_kwargs_overload(:describe_malware_scans_pages, DescribeMalwareScansRequest, ::Iterator(DescribeMalwareScansResponse))

    def describe_malware_scans_each_item(input : DescribeMalwareScansRequest) : ::Iterator(Scan)
      describe_malware_scans_pages(input).flat_map do |page|
        page.scans || ::Array(Scan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_malware_scans_each_item, DescribeMalwareScansRequest, ::Iterator(Scan))

    def describe_organization_configuration_pages(input : DescribeOrganizationConfigurationRequest) : ::Iterator(DescribeOrganizationConfigurationResponse)
      Paginators::DescribeOrganizationConfiguration.new(self, input)
    end

    define_kwargs_overload(:describe_organization_configuration_pages, DescribeOrganizationConfigurationRequest, ::Iterator(DescribeOrganizationConfigurationResponse))

    def describe_organization_configuration_each_item(input : DescribeOrganizationConfigurationRequest) : ::Iterator(OrganizationFeatureConfigurationResult)
      describe_organization_configuration_pages(input).flat_map do |page|
        page.features || ::Array(OrganizationFeatureConfigurationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_organization_configuration_each_item, DescribeOrganizationConfigurationRequest, ::Iterator(OrganizationFeatureConfigurationResult))

    def get_usage_statistics_pages(input : GetUsageStatisticsRequest) : ::Iterator(GetUsageStatisticsResponse)
      Paginators::GetUsageStatistics.new(self, input)
    end

    define_kwargs_overload(:get_usage_statistics_pages, GetUsageStatisticsRequest, ::Iterator(GetUsageStatisticsResponse))

    def list_coverage_pages(input : ListCoverageRequest) : ::Iterator(ListCoverageResponse)
      Paginators::ListCoverage.new(self, input)
    end

    define_kwargs_overload(:list_coverage_pages, ListCoverageRequest, ::Iterator(ListCoverageResponse))

    def list_coverage_each_item(input : ListCoverageRequest) : ::Iterator(CoverageResource)
      list_coverage_pages(input).flat_map do |page|
        page.resources || ::Array(CoverageResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_coverage_each_item, ListCoverageRequest, ::Iterator(CoverageResource))

    def list_custom_detection_rule_associations_pages(input : ListCustomDetectionRuleAssociationsRequest) : ::Iterator(ListCustomDetectionRuleAssociationsResponse)
      Paginators::ListCustomDetectionRuleAssociations.new(self, input)
    end

    define_kwargs_overload(:list_custom_detection_rule_associations_pages, ListCustomDetectionRuleAssociationsRequest, ::Iterator(ListCustomDetectionRuleAssociationsResponse))

    def list_custom_detection_rule_associations_each_item(input : ListCustomDetectionRuleAssociationsRequest) : ::Iterator(AssociationSummary)
      list_custom_detection_rule_associations_pages(input).flat_map do |page|
        page.rule_associations || ::Array(AssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_detection_rule_associations_each_item, ListCustomDetectionRuleAssociationsRequest, ::Iterator(AssociationSummary))

    def list_custom_detection_rule_org_configurations_pages(input : ListCustomDetectionRuleOrgConfigurationsRequest) : ::Iterator(ListCustomDetectionRuleOrgConfigurationsResponse)
      Paginators::ListCustomDetectionRuleOrgConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_custom_detection_rule_org_configurations_pages, ListCustomDetectionRuleOrgConfigurationsRequest, ::Iterator(ListCustomDetectionRuleOrgConfigurationsResponse))

    def list_custom_detection_rule_org_configurations_each_item(input : ListCustomDetectionRuleOrgConfigurationsRequest) : ::Iterator(DetectionRuleOrgConfigurationSummary)
      list_custom_detection_rule_org_configurations_pages(input).flat_map do |page|
        page.configurations || ::Array(DetectionRuleOrgConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_detection_rule_org_configurations_each_item, ListCustomDetectionRuleOrgConfigurationsRequest, ::Iterator(DetectionRuleOrgConfigurationSummary))

    def list_custom_detection_rules_pages(input : ListCustomDetectionRulesRequest) : ::Iterator(ListCustomDetectionRulesResponse)
      Paginators::ListCustomDetectionRules.new(self, input)
    end

    define_kwargs_overload(:list_custom_detection_rules_pages, ListCustomDetectionRulesRequest, ::Iterator(ListCustomDetectionRulesResponse))

    def list_custom_detection_rules_each_item(input : ListCustomDetectionRulesRequest) : ::Iterator(RuleSummary)
      list_custom_detection_rules_pages(input).flat_map do |page|
        page.rules || ::Array(RuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_detection_rules_each_item, ListCustomDetectionRulesRequest, ::Iterator(RuleSummary))

    def list_detectors_pages(input : ListDetectorsRequest) : ::Iterator(ListDetectorsResponse)
      Paginators::ListDetectors.new(self, input)
    end

    define_kwargs_overload(:list_detectors_pages, ListDetectorsRequest, ::Iterator(ListDetectorsResponse))

    def list_detectors_each_item(input : ListDetectorsRequest) : ::Iterator(::String)
      list_detectors_pages(input).flat_map do |page|
        page.detector_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_detectors_each_item, ListDetectorsRequest, ::Iterator(::String))

    def list_filters_pages(input : ListFiltersRequest) : ::Iterator(ListFiltersResponse)
      Paginators::ListFilters.new(self, input)
    end

    define_kwargs_overload(:list_filters_pages, ListFiltersRequest, ::Iterator(ListFiltersResponse))

    def list_filters_each_item(input : ListFiltersRequest) : ::Iterator(::String)
      list_filters_pages(input).flat_map do |page|
        page.filter_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_filters_each_item, ListFiltersRequest, ::Iterator(::String))

    def list_findings_pages(input : ListFindingsRequest) : ::Iterator(ListFindingsResponse)
      Paginators::ListFindings.new(self, input)
    end

    define_kwargs_overload(:list_findings_pages, ListFindingsRequest, ::Iterator(ListFindingsResponse))

    def list_findings_each_item(input : ListFindingsRequest) : ::Iterator(::String)
      list_findings_pages(input).flat_map do |page|
        page.finding_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_each_item, ListFindingsRequest, ::Iterator(::String))

    def list_investigation_records_pages(input : ListInvestigationRecordsRequest) : ::Iterator(ListInvestigationRecordsResponse)
      Paginators::ListInvestigationRecords.new(self, input)
    end

    define_kwargs_overload(:list_investigation_records_pages, ListInvestigationRecordsRequest, ::Iterator(ListInvestigationRecordsResponse))

    def list_investigation_records_each_item(input : ListInvestigationRecordsRequest) : ::Iterator(InvestigationRecord)
      list_investigation_records_pages(input).flat_map do |page|
        page.records || ::Array(InvestigationRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_investigation_records_each_item, ListInvestigationRecordsRequest, ::Iterator(InvestigationRecord))

    def list_investigations_pages(input : ListInvestigationsRequest) : ::Iterator(ListInvestigationsResponse)
      Paginators::ListInvestigations.new(self, input)
    end

    define_kwargs_overload(:list_investigations_pages, ListInvestigationsRequest, ::Iterator(ListInvestigationsResponse))

    def list_investigations_each_item(input : ListInvestigationsRequest) : ::Iterator(InvestigationSummary)
      list_investigations_pages(input).flat_map do |page|
        page.investigations || ::Array(InvestigationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_investigations_each_item, ListInvestigationsRequest, ::Iterator(InvestigationSummary))

    def list_invitations_pages(input : ListInvitationsRequest) : ::Iterator(ListInvitationsResponse)
      Paginators::ListInvitations.new(self, input)
    end

    define_kwargs_overload(:list_invitations_pages, ListInvitationsRequest, ::Iterator(ListInvitationsResponse))

    def list_invitations_each_item(input : ListInvitationsRequest) : ::Iterator(Invitation)
      list_invitations_pages(input).flat_map do |page|
        page.invitations || ::Array(Invitation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invitations_each_item, ListInvitationsRequest, ::Iterator(Invitation))

    def list_ip_sets_pages(input : ListIPSetsRequest) : ::Iterator(ListIPSetsResponse)
      Paginators::ListIPSets.new(self, input)
    end

    define_kwargs_overload(:list_ip_sets_pages, ListIPSetsRequest, ::Iterator(ListIPSetsResponse))

    def list_ip_sets_each_item(input : ListIPSetsRequest) : ::Iterator(::String)
      list_ip_sets_pages(input).flat_map do |page|
        page.ip_set_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ip_sets_each_item, ListIPSetsRequest, ::Iterator(::String))

    def list_malware_scans_pages(input : ListMalwareScansRequest) : ::Iterator(ListMalwareScansResponse)
      Paginators::ListMalwareScans.new(self, input)
    end

    define_kwargs_overload(:list_malware_scans_pages, ListMalwareScansRequest, ::Iterator(ListMalwareScansResponse))

    def list_malware_scans_each_item(input : ListMalwareScansRequest) : ::Iterator(MalwareScan)
      list_malware_scans_pages(input).flat_map do |page|
        page.scans || ::Array(MalwareScan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_malware_scans_each_item, ListMalwareScansRequest, ::Iterator(MalwareScan))

    def list_members_pages(input : ListMembersRequest) : ::Iterator(ListMembersResponse)
      Paginators::ListMembers.new(self, input)
    end

    define_kwargs_overload(:list_members_pages, ListMembersRequest, ::Iterator(ListMembersResponse))

    def list_members_each_item(input : ListMembersRequest) : ::Iterator(Member)
      list_members_pages(input).flat_map do |page|
        page.members || ::Array(Member?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_members_each_item, ListMembersRequest, ::Iterator(Member))

    def list_organization_admin_accounts_pages(input : ListOrganizationAdminAccountsRequest) : ::Iterator(ListOrganizationAdminAccountsResponse)
      Paginators::ListOrganizationAdminAccounts.new(self, input)
    end

    define_kwargs_overload(:list_organization_admin_accounts_pages, ListOrganizationAdminAccountsRequest, ::Iterator(ListOrganizationAdminAccountsResponse))

    def list_organization_admin_accounts_each_item(input : ListOrganizationAdminAccountsRequest) : ::Iterator(AdminAccount)
      list_organization_admin_accounts_pages(input).flat_map do |page|
        page.admin_accounts || ::Array(AdminAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_admin_accounts_each_item, ListOrganizationAdminAccountsRequest, ::Iterator(AdminAccount))

    def list_publishing_destinations_pages(input : ListPublishingDestinationsRequest) : ::Iterator(ListPublishingDestinationsResponse)
      Paginators::ListPublishingDestinations.new(self, input)
    end

    define_kwargs_overload(:list_publishing_destinations_pages, ListPublishingDestinationsRequest, ::Iterator(ListPublishingDestinationsResponse))

    def list_publishing_destinations_each_item(input : ListPublishingDestinationsRequest) : ::Iterator(Destination)
      list_publishing_destinations_pages(input).flat_map do |page|
        page.destinations || ::Array(Destination?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_publishing_destinations_each_item, ListPublishingDestinationsRequest, ::Iterator(Destination))

    def list_threat_entity_sets_pages(input : ListThreatEntitySetsRequest) : ::Iterator(ListThreatEntitySetsResponse)
      Paginators::ListThreatEntitySets.new(self, input)
    end

    define_kwargs_overload(:list_threat_entity_sets_pages, ListThreatEntitySetsRequest, ::Iterator(ListThreatEntitySetsResponse))

    def list_threat_entity_sets_each_item(input : ListThreatEntitySetsRequest) : ::Iterator(::String)
      list_threat_entity_sets_pages(input).flat_map do |page|
        page.threat_entity_set_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_threat_entity_sets_each_item, ListThreatEntitySetsRequest, ::Iterator(::String))

    def list_threat_intel_sets_pages(input : ListThreatIntelSetsRequest) : ::Iterator(ListThreatIntelSetsResponse)
      Paginators::ListThreatIntelSets.new(self, input)
    end

    define_kwargs_overload(:list_threat_intel_sets_pages, ListThreatIntelSetsRequest, ::Iterator(ListThreatIntelSetsResponse))

    def list_threat_intel_sets_each_item(input : ListThreatIntelSetsRequest) : ::Iterator(::String)
      list_threat_intel_sets_pages(input).flat_map do |page|
        page.threat_intel_set_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_threat_intel_sets_each_item, ListThreatIntelSetsRequest, ::Iterator(::String))

    def list_trusted_entity_sets_pages(input : ListTrustedEntitySetsRequest) : ::Iterator(ListTrustedEntitySetsResponse)
      Paginators::ListTrustedEntitySets.new(self, input)
    end

    define_kwargs_overload(:list_trusted_entity_sets_pages, ListTrustedEntitySetsRequest, ::Iterator(ListTrustedEntitySetsResponse))

    def list_trusted_entity_sets_each_item(input : ListTrustedEntitySetsRequest) : ::Iterator(::String)
      list_trusted_entity_sets_pages(input).flat_map do |page|
        page.trusted_entity_set_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trusted_entity_sets_each_item, ListTrustedEntitySetsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :accept_administrator_invitation, input: AcceptAdministratorInvitationRequest, output: AcceptAdministratorInvitationResponse, kind: :request},
      {name: :accept_invitation, input: AcceptInvitationRequest, output: AcceptInvitationResponse, kind: :request},
      {name: :archive_findings, input: ArchiveFindingsRequest, output: ArchiveFindingsResponse, kind: :request},
      {name: :create_custom_detection_rule_association, input: CreateCustomDetectionRuleAssociationRequest, output: CreateCustomDetectionRuleAssociationResponse, kind: :request},
      {name: :create_custom_detection_rule_org_configuration, input: CreateCustomDetectionRuleOrgConfigurationRequest, output: CreateCustomDetectionRuleOrgConfigurationResponse, kind: :request},
      {name: :create_detector, input: CreateDetectorRequest, output: CreateDetectorResponse, kind: :request},
      {name: :create_filter, input: CreateFilterRequest, output: CreateFilterResponse, kind: :request},
      {name: :create_investigation, input: CreateInvestigationRequest, output: CreateInvestigationResponse, kind: :request},
      {name: :create_ip_set, input: CreateIPSetRequest, output: CreateIPSetResponse, kind: :request},
      {name: :create_malware_protection_plan, input: CreateMalwareProtectionPlanRequest, output: CreateMalwareProtectionPlanResponse, kind: :request},
      {name: :create_members, input: CreateMembersRequest, output: CreateMembersResponse, kind: :request},
      {name: :create_publishing_destination, input: CreatePublishingDestinationRequest, output: CreatePublishingDestinationResponse, kind: :request},
      {name: :create_sample_findings, input: CreateSampleFindingsRequest, output: CreateSampleFindingsResponse, kind: :request},
      {name: :create_threat_entity_set, input: CreateThreatEntitySetRequest, output: CreateThreatEntitySetResponse, kind: :request},
      {name: :create_threat_intel_set, input: CreateThreatIntelSetRequest, output: CreateThreatIntelSetResponse, kind: :request},
      {name: :create_trusted_entity_set, input: CreateTrustedEntitySetRequest, output: CreateTrustedEntitySetResponse, kind: :request},
      {name: :decline_invitations, input: DeclineInvitationsRequest, output: DeclineInvitationsResponse, kind: :request},
      {name: :delete_custom_detection_rule_association, input: DeleteCustomDetectionRuleAssociationRequest, output: DeleteCustomDetectionRuleAssociationResponse, kind: :request},
      {name: :delete_custom_detection_rule_org_configuration, input: DeleteCustomDetectionRuleOrgConfigurationRequest, output: DeleteCustomDetectionRuleOrgConfigurationResponse, kind: :request},
      {name: :delete_detector, input: DeleteDetectorRequest, output: DeleteDetectorResponse, kind: :request},
      {name: :delete_filter, input: DeleteFilterRequest, output: DeleteFilterResponse, kind: :request},
      {name: :delete_invitations, input: DeleteInvitationsRequest, output: DeleteInvitationsResponse, kind: :request},
      {name: :delete_ip_set, input: DeleteIPSetRequest, output: DeleteIPSetResponse, kind: :request},
      {name: :delete_malware_protection_plan, input: DeleteMalwareProtectionPlanRequest, output: Nil, kind: :request},
      {name: :delete_members, input: DeleteMembersRequest, output: DeleteMembersResponse, kind: :request},
      {name: :delete_publishing_destination, input: DeletePublishingDestinationRequest, output: DeletePublishingDestinationResponse, kind: :request},
      {name: :delete_threat_entity_set, input: DeleteThreatEntitySetRequest, output: DeleteThreatEntitySetResponse, kind: :request},
      {name: :delete_threat_intel_set, input: DeleteThreatIntelSetRequest, output: DeleteThreatIntelSetResponse, kind: :request},
      {name: :delete_trusted_entity_set, input: DeleteTrustedEntitySetRequest, output: DeleteTrustedEntitySetResponse, kind: :request},
      {name: :describe_malware_scans, input: DescribeMalwareScansRequest, output: DescribeMalwareScansResponse, kind: :request},
      {name: :describe_organization_configuration, input: DescribeOrganizationConfigurationRequest, output: DescribeOrganizationConfigurationResponse, kind: :request},
      {name: :describe_publishing_destination, input: DescribePublishingDestinationRequest, output: DescribePublishingDestinationResponse, kind: :request},
      {name: :disable_organization_admin_account, input: DisableOrganizationAdminAccountRequest, output: DisableOrganizationAdminAccountResponse, kind: :request},
      {name: :disassociate_from_administrator_account, input: DisassociateFromAdministratorAccountRequest, output: DisassociateFromAdministratorAccountResponse, kind: :request},
      {name: :disassociate_from_master_account, input: DisassociateFromMasterAccountRequest, output: DisassociateFromMasterAccountResponse, kind: :request},
      {name: :disassociate_members, input: DisassociateMembersRequest, output: DisassociateMembersResponse, kind: :request},
      {name: :enable_organization_admin_account, input: EnableOrganizationAdminAccountRequest, output: EnableOrganizationAdminAccountResponse, kind: :request},
      {name: :get_administrator_account, input: GetAdministratorAccountRequest, output: GetAdministratorAccountResponse, kind: :request},
      {name: :get_coverage_statistics, input: GetCoverageStatisticsRequest, output: GetCoverageStatisticsResponse, kind: :request},
      {name: :get_custom_detection_rule, input: GetCustomDetectionRuleRequest, output: GetCustomDetectionRuleResponse, kind: :request},
      {name: :get_custom_detection_rule_association, input: GetCustomDetectionRuleAssociationRequest, output: GetCustomDetectionRuleAssociationResponse, kind: :request},
      {name: :get_custom_detection_rule_org_configuration, input: GetCustomDetectionRuleOrgConfigurationRequest, output: GetCustomDetectionRuleOrgConfigurationResponse, kind: :request},
      {name: :get_detector, input: GetDetectorRequest, output: GetDetectorResponse, kind: :request},
      {name: :get_filter, input: GetFilterRequest, output: GetFilterResponse, kind: :request},
      {name: :get_findings, input: GetFindingsRequest, output: GetFindingsResponse, kind: :request},
      {name: :get_findings_statistics, input: GetFindingsStatisticsRequest, output: GetFindingsStatisticsResponse, kind: :request},
      {name: :get_investigation, input: GetInvestigationRequest, output: GetInvestigationResponse, kind: :request},
      {name: :get_invitations_count, input: GetInvitationsCountRequest, output: GetInvitationsCountResponse, kind: :request},
      {name: :get_ip_set, input: GetIPSetRequest, output: GetIPSetResponse, kind: :request},
      {name: :get_malware_protection_plan, input: GetMalwareProtectionPlanRequest, output: GetMalwareProtectionPlanResponse, kind: :request},
      {name: :get_malware_scan, input: GetMalwareScanRequest, output: GetMalwareScanResponse, kind: :request},
      {name: :get_malware_scan_settings, input: GetMalwareScanSettingsRequest, output: GetMalwareScanSettingsResponse, kind: :request},
      {name: :get_master_account, input: GetMasterAccountRequest, output: GetMasterAccountResponse, kind: :request},
      {name: :get_member_detectors, input: GetMemberDetectorsRequest, output: GetMemberDetectorsResponse, kind: :request},
      {name: :get_members, input: GetMembersRequest, output: GetMembersResponse, kind: :request},
      {name: :get_organization_statistics, input: ::Nil, output: GetOrganizationStatisticsResponse, kind: :unit_input},
      {name: :get_remaining_free_trial_days, input: GetRemainingFreeTrialDaysRequest, output: GetRemainingFreeTrialDaysResponse, kind: :request},
      {name: :get_threat_entity_set, input: GetThreatEntitySetRequest, output: GetThreatEntitySetResponse, kind: :request},
      {name: :get_threat_intel_set, input: GetThreatIntelSetRequest, output: GetThreatIntelSetResponse, kind: :request},
      {name: :get_trusted_entity_set, input: GetTrustedEntitySetRequest, output: GetTrustedEntitySetResponse, kind: :request},
      {name: :get_usage_statistics, input: GetUsageStatisticsRequest, output: GetUsageStatisticsResponse, kind: :request},
      {name: :invite_members, input: InviteMembersRequest, output: InviteMembersResponse, kind: :request},
      {name: :list_coverage, input: ListCoverageRequest, output: ListCoverageResponse, kind: :request},
      {name: :list_custom_detection_rule_associations, input: ListCustomDetectionRuleAssociationsRequest, output: ListCustomDetectionRuleAssociationsResponse, kind: :request},
      {name: :list_custom_detection_rule_org_configurations, input: ListCustomDetectionRuleOrgConfigurationsRequest, output: ListCustomDetectionRuleOrgConfigurationsResponse, kind: :request},
      {name: :list_custom_detection_rules, input: ListCustomDetectionRulesRequest, output: ListCustomDetectionRulesResponse, kind: :request},
      {name: :list_detectors, input: ListDetectorsRequest, output: ListDetectorsResponse, kind: :request},
      {name: :list_filters, input: ListFiltersRequest, output: ListFiltersResponse, kind: :request},
      {name: :list_findings, input: ListFindingsRequest, output: ListFindingsResponse, kind: :request},
      {name: :list_investigation_records, input: ListInvestigationRecordsRequest, output: ListInvestigationRecordsResponse, kind: :request},
      {name: :list_investigations, input: ListInvestigationsRequest, output: ListInvestigationsResponse, kind: :request},
      {name: :list_invitations, input: ListInvitationsRequest, output: ListInvitationsResponse, kind: :request},
      {name: :list_ip_sets, input: ListIPSetsRequest, output: ListIPSetsResponse, kind: :request},
      {name: :list_malware_protection_plans, input: ListMalwareProtectionPlansRequest, output: ListMalwareProtectionPlansResponse, kind: :request},
      {name: :list_malware_scans, input: ListMalwareScansRequest, output: ListMalwareScansResponse, kind: :request},
      {name: :list_members, input: ListMembersRequest, output: ListMembersResponse, kind: :request},
      {name: :list_organization_admin_accounts, input: ListOrganizationAdminAccountsRequest, output: ListOrganizationAdminAccountsResponse, kind: :request},
      {name: :list_publishing_destinations, input: ListPublishingDestinationsRequest, output: ListPublishingDestinationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_threat_entity_sets, input: ListThreatEntitySetsRequest, output: ListThreatEntitySetsResponse, kind: :request},
      {name: :list_threat_intel_sets, input: ListThreatIntelSetsRequest, output: ListThreatIntelSetsResponse, kind: :request},
      {name: :list_trusted_entity_sets, input: ListTrustedEntitySetsRequest, output: ListTrustedEntitySetsResponse, kind: :request},
      {name: :send_object_malware_scan, input: SendObjectMalwareScanRequest, output: SendObjectMalwareScanResponse, kind: :request},
      {name: :start_malware_scan, input: StartMalwareScanRequest, output: StartMalwareScanResponse, kind: :request},
      {name: :start_monitoring_members, input: StartMonitoringMembersRequest, output: StartMonitoringMembersResponse, kind: :request},
      {name: :stop_monitoring_members, input: StopMonitoringMembersRequest, output: StopMonitoringMembersResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :unarchive_findings, input: UnarchiveFindingsRequest, output: UnarchiveFindingsResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_custom_detection_rule_association, input: UpdateCustomDetectionRuleAssociationRequest, output: UpdateCustomDetectionRuleAssociationResponse, kind: :request},
      {name: :update_custom_detection_rule_org_configuration, input: UpdateCustomDetectionRuleOrgConfigurationRequest, output: UpdateCustomDetectionRuleOrgConfigurationResponse, kind: :request},
      {name: :update_detector, input: UpdateDetectorRequest, output: UpdateDetectorResponse, kind: :request},
      {name: :update_filter, input: UpdateFilterRequest, output: UpdateFilterResponse, kind: :request},
      {name: :update_findings_feedback, input: UpdateFindingsFeedbackRequest, output: UpdateFindingsFeedbackResponse, kind: :request},
      {name: :update_ip_set, input: UpdateIPSetRequest, output: UpdateIPSetResponse, kind: :request},
      {name: :update_malware_protection_plan, input: UpdateMalwareProtectionPlanRequest, output: Nil, kind: :request},
      {name: :update_malware_scan_settings, input: UpdateMalwareScanSettingsRequest, output: UpdateMalwareScanSettingsResponse, kind: :request},
      {name: :update_member_detectors, input: UpdateMemberDetectorsRequest, output: UpdateMemberDetectorsResponse, kind: :request},
      {name: :update_organization_configuration, input: UpdateOrganizationConfigurationRequest, output: UpdateOrganizationConfigurationResponse, kind: :request},
      {name: :update_publishing_destination, input: UpdatePublishingDestinationRequest, output: UpdatePublishingDestinationResponse, kind: :request},
      {name: :update_threat_entity_set, input: UpdateThreatEntitySetRequest, output: UpdateThreatEntitySetResponse, kind: :request},
      {name: :update_threat_intel_set, input: UpdateThreatIntelSetRequest, output: UpdateThreatIntelSetResponse, kind: :request},
      {name: :update_trusted_entity_set, input: UpdateTrustedEntitySetRequest, output: UpdateTrustedEntitySetResponse, kind: :request},
    }
  end
end
