require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Shield
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSShield_20160616", "shield", config, sdk_id: "Shield")
    end

    # Authorizes the Shield Response Team (SRT) to access the specified
    # Amazon S3 bucket containing log data such as Application Load Balancer
    # access logs, CloudFront logs, or logs from third party sources. You
    # can associate up to 10 Amazon S3 buckets with your subscription.
    #
    # To use the services of the SRT and make an `AssociateDRTLogBucket`
    # request, you must be subscribed to the [Business Support
    # plan](http://aws.amazon.com/premiumsupport/business-support/) or the
    # [Enterprise Support
    # plan](http://aws.amazon.com/premiumsupport/enterprise-support/).
    cbor_operation associate_drt_log_bucket, "AssociateDRTLogBucket", ::AWS::Shield::AssociateDRTLogBucketRequest, ::AWS::Shield::AssociateDRTLogBucketResponse,
      errors: [AccessDeniedForDependencyException, InternalErrorException, InvalidOperationException, InvalidParameterException, LimitsExceededException, NoAssociatedRoleException, OptimisticLockException, ResourceNotFoundException]

    # Authorizes the Shield Response Team (SRT) using the specified role, to
    # access your Amazon Web Services account to assist with DDoS attack
    # mitigation during potential attacks. This enables the SRT to inspect
    # your WAF configuration and create or update WAF rules and web ACLs.
    #
    # You can associate only one `RoleArn` with your subscription. If you
    # submit an `AssociateDRTRole` request for an account that already has
    # an associated role, the new `RoleArn` will replace the existing
    # `RoleArn`.
    #
    # Prior to making the `AssociateDRTRole` request, you must attach the
    # `AWSShieldDRTAccessPolicy` managed policy to the role that you'll
    # specify in the request. You can access this policy in the IAM console
    # at
    # [AWSShieldDRTAccessPolicy](https://console.aws.amazon.com/iam/home?#/policies/arn:aws:iam::aws:policy/service-role/AWSShieldDRTAccessPolicy).
    # For more information see [Adding and removing IAM identity
    # permissions](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_manage-attach-detach.html).
    # The role must also trust the service principal
    # `drt.shield.amazonaws.com`. For more information, see [IAM JSON policy
    # elements:
    # Principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html).
    #
    # The SRT will have access only to your WAF and Shield resources. By
    # submitting this request, you authorize the SRT to inspect your WAF and
    # Shield configuration and create and update WAF rules and web ACLs on
    # your behalf. The SRT takes these actions only if explicitly authorized
    # by you.
    #
    # You must have the `iam:PassRole` permission to make an
    # `AssociateDRTRole` request. For more information, see [Granting a user
    # permissions to pass a role to an Amazon Web Services
    # service](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_passrole.html).
    #
    # To use the services of the SRT and make an `AssociateDRTRole` request,
    # you must be subscribed to the [Business Support
    # plan](http://aws.amazon.com/premiumsupport/business-support/) or the
    # [Enterprise Support
    # plan](http://aws.amazon.com/premiumsupport/enterprise-support/).
    cbor_operation associate_drt_role, "AssociateDRTRole", ::AWS::Shield::AssociateDRTRoleRequest, ::AWS::Shield::AssociateDRTRoleResponse,
      errors: [AccessDeniedForDependencyException, InternalErrorException, InvalidOperationException, InvalidParameterException, OptimisticLockException, ResourceNotFoundException]

    # Adds health-based detection to the Shield Advanced protection for a
    # resource. Shield Advanced health-based detection uses the health of
    # your Amazon Web Services resource to improve responsiveness and
    # accuracy in attack detection and response.
    #
    # You define the health check in Route 53 and then associate it with
    # your Shield Advanced protection. For more information, see [Shield
    # Advanced Health-Based
    # Detection](https://docs.aws.amazon.com/waf/latest/developerguide/ddos-overview.html#ddos-advanced-health-check-option)
    # in the *WAF Developer Guide*.
    cbor_operation associate_health_check, "AssociateHealthCheck", ::AWS::Shield::AssociateHealthCheckRequest, ::AWS::Shield::AssociateHealthCheckResponse,
      errors: [InternalErrorException, InvalidParameterException, InvalidResourceException, LimitsExceededException, OptimisticLockException, ResourceNotFoundException]

    # Initializes proactive engagement and sets the list of contacts for the
    # Shield Response Team (SRT) to use. You must provide at least one phone
    # number in the emergency contact list.
    #
    # After you have initialized proactive engagement using this call, to
    # disable or enable proactive engagement, use the calls
    # `DisableProactiveEngagement` and `EnableProactiveEngagement`.
    #
    # **Note:**
    #
    # This call defines the list of email addresses and phone numbers that
    # the SRT can use to contact you for escalations to the SRT and to
    # initiate proactive customer support.
    #
    # The contacts that you provide in the request replace any contacts that
    # were already defined. If you already have contacts defined and want to
    # use them, retrieve the list using `DescribeEmergencyContactSettings`
    # and then provide it to this call.
    cbor_operation associate_proactive_engagement_details, "AssociateProactiveEngagementDetails", ::AWS::Shield::AssociateProactiveEngagementDetailsRequest, ::AWS::Shield::AssociateProactiveEngagementDetailsResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidParameterException, OptimisticLockException, ResourceNotFoundException]

    # Enables Shield Advanced for a specific Amazon Web Services resource.
    # The resource can be an Amazon CloudFront distribution, Amazon
    # Route 53 hosted zone, Global Accelerator standard accelerator,
    # Elastic IP Address, Application Load Balancer, or a Classic Load
    # Balancer. You can protect Amazon EC2 instances and Network Load
    # Balancers by association with protected Amazon EC2 Elastic IP
    # addresses.
    #
    # You can add protection to only a single resource with each
    # `CreateProtection` request. You can add protection to multiple
    # resources at once through the Shield Advanced console at
    # [https://console.aws.amazon.com/wafv2/shieldv2#/](https://console.aws.amazon.com/wafv2/shieldv2#/).
    # For more information see [Getting Started with Shield
    # Advanced](https://docs.aws.amazon.com/waf/latest/developerguide/getting-started-ddos.html)
    # and [Adding Shield Advanced protection to Amazon Web Services
    # resources](https://docs.aws.amazon.com/waf/latest/developerguide/configure-new-protection.html).
    cbor_operation create_protection, "CreateProtection", ::AWS::Shield::CreateProtectionRequest, ::AWS::Shield::CreateProtectionResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidParameterException, InvalidResourceException, LimitsExceededException, OptimisticLockException, ResourceAlreadyExistsException, ResourceNotFoundException]

    # Creates a grouping of protected resources so they can be handled as a
    # collective. This resource grouping improves the accuracy of detection
    # and reduces false positives.
    cbor_operation create_protection_group, "CreateProtectionGroup", ::AWS::Shield::CreateProtectionGroupRequest, ::AWS::Shield::CreateProtectionGroupResponse,
      errors: [InternalErrorException, InvalidParameterException, LimitsExceededException, OptimisticLockException, ResourceAlreadyExistsException, ResourceNotFoundException]

    # Activates Shield Advanced for an account.
    #
    # **Note:**
    #
    # For accounts that are members of an Organizations organization, Shield
    # Advanced subscriptions are billed against the organization's payer
    # account, regardless of whether the payer account itself is subscribed.
    #
    # When you initially create a subscription, your subscription is set to
    # be automatically renewed at the end of the existing subscription
    # period. You can change this by submitting an `UpdateSubscription`
    # request.
    cbor_operation create_subscription, "CreateSubscription", ::AWS::Shield::CreateSubscriptionRequest, ::AWS::Shield::CreateSubscriptionResponse,
      errors: [InternalErrorException, ResourceAlreadyExistsException]

    # Deletes an Shield Advanced Protection.
    cbor_operation delete_protection, "DeleteProtection", ::AWS::Shield::DeleteProtectionRequest, ::AWS::Shield::DeleteProtectionResponse,
      errors: [InternalErrorException, OptimisticLockException, ResourceNotFoundException]

    # Removes the specified protection group.
    cbor_operation delete_protection_group, "DeleteProtectionGroup", ::AWS::Shield::DeleteProtectionGroupRequest, ::AWS::Shield::DeleteProtectionGroupResponse,
      errors: [InternalErrorException, OptimisticLockException, ResourceNotFoundException]

    # **Deprecated.**
    #
    # Removes Shield Advanced from an account. Shield Advanced requires a
    # 1-year subscription commitment. You cannot delete a subscription prior
    # to the completion of that commitment.
    @[Deprecated("deprecated")]
    cbor_operation delete_subscription, "DeleteSubscription", ::AWS::Shield::DeleteSubscriptionRequest, ::AWS::Shield::DeleteSubscriptionResponse,
      errors: [InternalErrorException, LockedSubscriptionException, ResourceNotFoundException]

    # Describes the details of a DDoS attack.
    cbor_operation describe_attack, "DescribeAttack", ::AWS::Shield::DescribeAttackRequest, ::AWS::Shield::DescribeAttackResponse,
      errors: [AccessDeniedException, InternalErrorException]

    # Provides information about the number and type of attacks Shield has
    # detected in the last year for all resources that belong to your
    # account, regardless of whether you've defined Shield protections for
    # them. This operation is available to Shield customers as well as to
    # Shield Advanced customers.
    #
    # The operation returns data for the time range of midnight UTC, one
    # year ago, to midnight UTC, today. For example, if the current time is
    # `2020-10-26 15:39:32 PDT`, equal to `2020-10-26 22:39:32 UTC`, then
    # the time range for the attack data returned is from `2019-10-26
    # 00:00:00 UTC` to `2020-10-26 00:00:00 UTC`.
    #
    # The time range indicates the period covered by the attack statistics
    # data items.
    cbor_operation describe_attack_statistics, "DescribeAttackStatistics", ::AWS::Shield::DescribeAttackStatisticsRequest, ::AWS::Shield::DescribeAttackStatisticsResponse,
      errors: [InternalErrorException]

    # Returns the current role and list of Amazon S3 log buckets used by the
    # Shield Response Team (SRT) to access your Amazon Web Services account
    # while assisting with attack mitigation.
    cbor_operation describe_drt_access, "DescribeDRTAccess", ::AWS::Shield::DescribeDRTAccessRequest, ::AWS::Shield::DescribeDRTAccessResponse,
      errors: [InternalErrorException, ResourceNotFoundException]

    # A list of email addresses and phone numbers that the Shield Response
    # Team (SRT) can use to contact you if you have proactive engagement
    # enabled, for escalations to the SRT and to initiate proactive customer
    # support.
    cbor_operation describe_emergency_contact_settings, "DescribeEmergencyContactSettings", ::AWS::Shield::DescribeEmergencyContactSettingsRequest, ::AWS::Shield::DescribeEmergencyContactSettingsResponse,
      errors: [InternalErrorException, ResourceNotFoundException]

    # Lists the details of a Protection object.
    cbor_operation describe_protection, "DescribeProtection", ::AWS::Shield::DescribeProtectionRequest, ::AWS::Shield::DescribeProtectionResponse,
      errors: [InternalErrorException, InvalidParameterException, ResourceNotFoundException]

    # Returns the specification for the specified protection group.
    cbor_operation describe_protection_group, "DescribeProtectionGroup", ::AWS::Shield::DescribeProtectionGroupRequest, ::AWS::Shield::DescribeProtectionGroupResponse,
      errors: [InternalErrorException, ResourceNotFoundException]

    # Provides details about the Shield Advanced subscription for an
    # account.
    cbor_operation describe_subscription, "DescribeSubscription", ::AWS::Shield::DescribeSubscriptionRequest, ::AWS::Shield::DescribeSubscriptionResponse,
      errors: [InternalErrorException, ResourceNotFoundException]

    # Disable the Shield Advanced automatic application layer DDoS
    # mitigation feature for the protected resource. This stops Shield
    # Advanced from creating, verifying, and applying WAF rules for attacks
    # that it detects for the resource.
    cbor_operation disable_application_layer_automatic_response, "DisableApplicationLayerAutomaticResponse", ::AWS::Shield::DisableApplicationLayerAutomaticResponseRequest, ::AWS::Shield::DisableApplicationLayerAutomaticResponseResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidParameterException, OptimisticLockException, ResourceNotFoundException]

    # Removes authorization from the Shield Response Team (SRT) to notify
    # contacts about escalations to the SRT and to initiate proactive
    # customer support.
    cbor_operation disable_proactive_engagement, "DisableProactiveEngagement", ::AWS::Shield::DisableProactiveEngagementRequest, ::AWS::Shield::DisableProactiveEngagementResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidParameterException, OptimisticLockException, ResourceNotFoundException]

    # Removes the Shield Response Team's (SRT) access to the specified
    # Amazon S3 bucket containing the logs that you shared previously.
    cbor_operation disassociate_drt_log_bucket, "DisassociateDRTLogBucket", ::AWS::Shield::DisassociateDRTLogBucketRequest, ::AWS::Shield::DisassociateDRTLogBucketResponse,
      errors: [AccessDeniedForDependencyException, InternalErrorException, InvalidOperationException, NoAssociatedRoleException, OptimisticLockException, ResourceNotFoundException]

    # Removes the Shield Response Team's (SRT) access to your Amazon Web
    # Services account.
    cbor_operation disassociate_drt_role, "DisassociateDRTRole", ::AWS::Shield::DisassociateDRTRoleRequest, ::AWS::Shield::DisassociateDRTRoleResponse,
      errors: [InternalErrorException, InvalidOperationException, OptimisticLockException, ResourceNotFoundException]

    # Removes health-based detection from the Shield Advanced protection for
    # a resource. Shield Advanced health-based detection uses the health of
    # your Amazon Web Services resource to improve responsiveness and
    # accuracy in attack detection and response.
    #
    # You define the health check in Route 53 and then associate or
    # disassociate it with your Shield Advanced protection. For more
    # information, see [Shield Advanced Health-Based
    # Detection](https://docs.aws.amazon.com/waf/latest/developerguide/ddos-overview.html#ddos-advanced-health-check-option)
    # in the *WAF Developer Guide*.
    cbor_operation disassociate_health_check, "DisassociateHealthCheck", ::AWS::Shield::DisassociateHealthCheckRequest, ::AWS::Shield::DisassociateHealthCheckResponse,
      errors: [InternalErrorException, InvalidParameterException, InvalidResourceException, OptimisticLockException, ResourceNotFoundException]

    # Enable the Shield Advanced automatic application layer DDoS mitigation
    # for the protected resource.
    #
    # **Note:**
    #
    # This feature is available for Amazon CloudFront distributions and
    # Application Load Balancers only.
    #
    # This causes Shield Advanced to create, verify, and apply WAF rules for
    # DDoS attacks that it detects for the resource. Shield Advanced applies
    # the rules in a Shield rule group inside the web ACL that you've
    # associated with the resource. For information about how automatic
    # mitigation works and the requirements for using it, see [Shield
    # Advanced automatic application layer DDoS
    # mitigation](https://docs.aws.amazon.com/waf/latest/developerguide/ddos-advanced-automatic-app-layer-response.html).
    #
    # **Note:**
    #
    # Don't use this action to make changes to automatic mitigation settings
    # when it's already enabled for a resource. Instead, use
    # UpdateApplicationLayerAutomaticResponse.
    #
    # To use this feature, you must associate a web ACL with the protected
    # resource. The web ACL must be created using the latest version of WAF
    # (v2). You can associate the web ACL through the Shield Advanced
    # console at
    # [https://console.aws.amazon.com/wafv2/shieldv2#/](https://console.aws.amazon.com/wafv2/shieldv2#/).
    # For more information, see [Getting Started with Shield
    # Advanced](https://docs.aws.amazon.com/waf/latest/developerguide/getting-started-ddos.html).
    # You can also associate the web ACL to the resource through the WAF
    # console or the WAF API, but you must manage Shield Advanced automatic
    # mitigation through Shield Advanced. For information about WAF, see
    # [WAF Developer
    # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/).
    cbor_operation enable_application_layer_automatic_response, "EnableApplicationLayerAutomaticResponse", ::AWS::Shield::EnableApplicationLayerAutomaticResponseRequest, ::AWS::Shield::EnableApplicationLayerAutomaticResponseResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidParameterException, LimitsExceededException, OptimisticLockException, ResourceNotFoundException]

    # Authorizes the Shield Response Team (SRT) to use email and phone to
    # notify contacts about escalations to the SRT and to initiate proactive
    # customer support.
    cbor_operation enable_proactive_engagement, "EnableProactiveEngagement", ::AWS::Shield::EnableProactiveEngagementRequest, ::AWS::Shield::EnableProactiveEngagementResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidParameterException, OptimisticLockException, ResourceNotFoundException]

    # Returns the `SubscriptionState`, either `Active` or `Inactive`.
    cbor_operation get_subscription_state, "GetSubscriptionState", ::AWS::Shield::GetSubscriptionStateRequest, ::AWS::Shield::GetSubscriptionStateResponse,
      errors: [InternalErrorException]

    # Returns all ongoing DDoS attacks or all DDoS attacks during a
    # specified time period.
    cbor_operation list_attacks, "ListAttacks", ::AWS::Shield::ListAttacksRequest, ::AWS::Shield::ListAttacksResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidParameterException]

    # Retrieves ProtectionGroup objects for the account. You can retrieve
    # all protection groups or you can provide filtering criteria and
    # retrieve just the subset of protection groups that match the criteria.
    cbor_operation list_protection_groups, "ListProtectionGroups", ::AWS::Shield::ListProtectionGroupsRequest, ::AWS::Shield::ListProtectionGroupsResponse,
      errors: [InternalErrorException, InvalidPaginationTokenException, ResourceNotFoundException]

    # Retrieves Protection objects for the account. You can retrieve all
    # protections or you can provide filtering criteria and retrieve just
    # the subset of protections that match the criteria.
    cbor_operation list_protections, "ListProtections", ::AWS::Shield::ListProtectionsRequest, ::AWS::Shield::ListProtectionsResponse,
      errors: [InternalErrorException, InvalidPaginationTokenException, ResourceNotFoundException]

    # Retrieves the resources that are included in the protection group.
    cbor_operation list_resources_in_protection_group, "ListResourcesInProtectionGroup", ::AWS::Shield::ListResourcesInProtectionGroupRequest, ::AWS::Shield::ListResourcesInProtectionGroupResponse,
      errors: [InternalErrorException, InvalidPaginationTokenException, ResourceNotFoundException]

    # Gets information about Amazon Web Services tags for a specified Amazon
    # Resource Name (ARN) in Shield.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Shield::ListTagsForResourceRequest, ::AWS::Shield::ListTagsForResourceResponse,
      errors: [InternalErrorException, InvalidResourceException, ResourceNotFoundException]

    # Adds or updates tags for a resource in Shield.
    cbor_operation tag_resource, "TagResource", ::AWS::Shield::TagResourceRequest, ::AWS::Shield::TagResourceResponse,
      errors: [InternalErrorException, InvalidParameterException, InvalidResourceException, ResourceNotFoundException]

    # Removes tags from a resource in Shield.
    cbor_operation untag_resource, "UntagResource", ::AWS::Shield::UntagResourceRequest, ::AWS::Shield::UntagResourceResponse,
      errors: [InternalErrorException, InvalidParameterException, InvalidResourceException, ResourceNotFoundException]

    # Updates an existing Shield Advanced automatic application layer DDoS
    # mitigation configuration for the specified resource.
    cbor_operation update_application_layer_automatic_response, "UpdateApplicationLayerAutomaticResponse", ::AWS::Shield::UpdateApplicationLayerAutomaticResponseRequest, ::AWS::Shield::UpdateApplicationLayerAutomaticResponseResponse,
      errors: [InternalErrorException, InvalidOperationException, InvalidParameterException, OptimisticLockException, ResourceNotFoundException]

    # Updates the details of the list of email addresses and phone numbers
    # that the Shield Response Team (SRT) can use to contact you if you have
    # proactive engagement enabled, for escalations to the SRT and to
    # initiate proactive customer support.
    cbor_operation update_emergency_contact_settings, "UpdateEmergencyContactSettings", ::AWS::Shield::UpdateEmergencyContactSettingsRequest, ::AWS::Shield::UpdateEmergencyContactSettingsResponse,
      errors: [InternalErrorException, InvalidParameterException, OptimisticLockException, ResourceNotFoundException]

    # Updates an existing protection group. A protection group is a grouping
    # of protected resources so they can be handled as a collective. This
    # resource grouping improves the accuracy of detection and reduces false
    # positives.
    cbor_operation update_protection_group, "UpdateProtectionGroup", ::AWS::Shield::UpdateProtectionGroupRequest, ::AWS::Shield::UpdateProtectionGroupResponse,
      errors: [InternalErrorException, InvalidParameterException, OptimisticLockException, ResourceNotFoundException]

    # Updates the details of an existing subscription. Only enter values for
    # parameters you want to change. Empty parameters are not updated.
    #
    # **Note:**
    #
    # For accounts that are members of an Organizations organization, Shield
    # Advanced subscriptions are billed against the organization's payer
    # account, regardless of whether the payer account itself is subscribed.
    cbor_operation update_subscription, "UpdateSubscription", ::AWS::Shield::UpdateSubscriptionRequest, ::AWS::Shield::UpdateSubscriptionResponse,
      errors: [InternalErrorException, InvalidParameterException, LockedSubscriptionException, OptimisticLockException, ResourceNotFoundException]

    def list_attacks_pages(input : ListAttacksRequest) : ::Iterator(ListAttacksResponse)
      Paginators::ListAttacks.new(self, input)
    end

    define_kwargs_overload(:list_attacks_pages, ListAttacksRequest, ::Iterator(ListAttacksResponse))

    def list_attacks_each_item(input : ListAttacksRequest) : ::Iterator(AttackSummary)
      list_attacks_pages(input).flat_map do |page|
        page.attack_summaries || ::Array(AttackSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attacks_each_item, ListAttacksRequest, ::Iterator(AttackSummary))

    def list_protection_groups_pages(input : ListProtectionGroupsRequest) : ::Iterator(ListProtectionGroupsResponse)
      Paginators::ListProtectionGroups.new(self, input)
    end

    define_kwargs_overload(:list_protection_groups_pages, ListProtectionGroupsRequest, ::Iterator(ListProtectionGroupsResponse))

    def list_protection_groups_each_item(input : ListProtectionGroupsRequest) : ::Iterator(ProtectionGroup)
      list_protection_groups_pages(input).flat_map do |page|
        page.protection_groups || ::Array(ProtectionGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protection_groups_each_item, ListProtectionGroupsRequest, ::Iterator(ProtectionGroup))

    def list_protections_pages(input : ListProtectionsRequest) : ::Iterator(ListProtectionsResponse)
      Paginators::ListProtections.new(self, input)
    end

    define_kwargs_overload(:list_protections_pages, ListProtectionsRequest, ::Iterator(ListProtectionsResponse))

    def list_protections_each_item(input : ListProtectionsRequest) : ::Iterator(Protection)
      list_protections_pages(input).flat_map do |page|
        page.protections || ::Array(Protection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protections_each_item, ListProtectionsRequest, ::Iterator(Protection))

    def list_resources_in_protection_group_pages(input : ListResourcesInProtectionGroupRequest) : ::Iterator(ListResourcesInProtectionGroupResponse)
      Paginators::ListResourcesInProtectionGroup.new(self, input)
    end

    define_kwargs_overload(:list_resources_in_protection_group_pages, ListResourcesInProtectionGroupRequest, ::Iterator(ListResourcesInProtectionGroupResponse))

    def list_resources_in_protection_group_each_item(input : ListResourcesInProtectionGroupRequest) : ::Iterator(::String)
      list_resources_in_protection_group_pages(input).flat_map do |page|
        page.resource_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_in_protection_group_each_item, ListResourcesInProtectionGroupRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :associate_drt_log_bucket, input: AssociateDRTLogBucketRequest, output: AssociateDRTLogBucketResponse, kind: :request},
      {name: :associate_drt_role, input: AssociateDRTRoleRequest, output: AssociateDRTRoleResponse, kind: :request},
      {name: :associate_health_check, input: AssociateHealthCheckRequest, output: AssociateHealthCheckResponse, kind: :request},
      {name: :associate_proactive_engagement_details, input: AssociateProactiveEngagementDetailsRequest, output: AssociateProactiveEngagementDetailsResponse, kind: :request},
      {name: :create_protection, input: CreateProtectionRequest, output: CreateProtectionResponse, kind: :request},
      {name: :create_protection_group, input: CreateProtectionGroupRequest, output: CreateProtectionGroupResponse, kind: :request},
      {name: :create_subscription, input: CreateSubscriptionRequest, output: CreateSubscriptionResponse, kind: :request},
      {name: :delete_protection, input: DeleteProtectionRequest, output: DeleteProtectionResponse, kind: :request},
      {name: :delete_protection_group, input: DeleteProtectionGroupRequest, output: DeleteProtectionGroupResponse, kind: :request},
      {name: :delete_subscription, input: DeleteSubscriptionRequest, output: DeleteSubscriptionResponse, kind: :request},
      {name: :describe_attack, input: DescribeAttackRequest, output: DescribeAttackResponse, kind: :request},
      {name: :describe_attack_statistics, input: DescribeAttackStatisticsRequest, output: DescribeAttackStatisticsResponse, kind: :request},
      {name: :describe_drt_access, input: DescribeDRTAccessRequest, output: DescribeDRTAccessResponse, kind: :request},
      {name: :describe_emergency_contact_settings, input: DescribeEmergencyContactSettingsRequest, output: DescribeEmergencyContactSettingsResponse, kind: :request},
      {name: :describe_protection, input: DescribeProtectionRequest, output: DescribeProtectionResponse, kind: :request},
      {name: :describe_protection_group, input: DescribeProtectionGroupRequest, output: DescribeProtectionGroupResponse, kind: :request},
      {name: :describe_subscription, input: DescribeSubscriptionRequest, output: DescribeSubscriptionResponse, kind: :request},
      {name: :disable_application_layer_automatic_response, input: DisableApplicationLayerAutomaticResponseRequest, output: DisableApplicationLayerAutomaticResponseResponse, kind: :request},
      {name: :disable_proactive_engagement, input: DisableProactiveEngagementRequest, output: DisableProactiveEngagementResponse, kind: :request},
      {name: :disassociate_drt_log_bucket, input: DisassociateDRTLogBucketRequest, output: DisassociateDRTLogBucketResponse, kind: :request},
      {name: :disassociate_drt_role, input: DisassociateDRTRoleRequest, output: DisassociateDRTRoleResponse, kind: :request},
      {name: :disassociate_health_check, input: DisassociateHealthCheckRequest, output: DisassociateHealthCheckResponse, kind: :request},
      {name: :enable_application_layer_automatic_response, input: EnableApplicationLayerAutomaticResponseRequest, output: EnableApplicationLayerAutomaticResponseResponse, kind: :request},
      {name: :enable_proactive_engagement, input: EnableProactiveEngagementRequest, output: EnableProactiveEngagementResponse, kind: :request},
      {name: :get_subscription_state, input: GetSubscriptionStateRequest, output: GetSubscriptionStateResponse, kind: :request},
      {name: :list_attacks, input: ListAttacksRequest, output: ListAttacksResponse, kind: :request},
      {name: :list_protection_groups, input: ListProtectionGroupsRequest, output: ListProtectionGroupsResponse, kind: :request},
      {name: :list_protections, input: ListProtectionsRequest, output: ListProtectionsResponse, kind: :request},
      {name: :list_resources_in_protection_group, input: ListResourcesInProtectionGroupRequest, output: ListResourcesInProtectionGroupResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_application_layer_automatic_response, input: UpdateApplicationLayerAutomaticResponseRequest, output: UpdateApplicationLayerAutomaticResponseResponse, kind: :request},
      {name: :update_emergency_contact_settings, input: UpdateEmergencyContactSettingsRequest, output: UpdateEmergencyContactSettingsResponse, kind: :request},
      {name: :update_protection_group, input: UpdateProtectionGroupRequest, output: UpdateProtectionGroupResponse, kind: :request},
      {name: :update_subscription, input: UpdateSubscriptionRequest, output: UpdateSubscriptionResponse, kind: :request},
    }
  end
end
