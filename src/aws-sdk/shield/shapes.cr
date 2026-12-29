require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Shield
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that indicates the specified `AttackId` does not exist, or the
  # requester does not have the appropriate permissions to access the
  # `AttackId`.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  struct AccessDeniedForDependencyExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # In order to grant the necessary access to the Shield Response Team (SRT)
  # the user submitting the request must have the `iam:PassRole` permission.
  # This error indicates the user did not have the appropriate permissions.
  # For more information, see [Granting a User Permissions to Pass a Role to
  # an Amazon Web Services
  # Service](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_passrole.html).
  class AccessDeniedForDependencyException < ServiceError
    cbor_error AccessDeniedForDependencyExceptionPayload, message: message
  end

  # The automatic application layer DDoS mitigation settings for a
  # Protection. This configuration determines whether Shield Advanced
  # automatically manages rules in the web ACL in order to respond to
  # application layer events that Shield Advanced determines to be DDoS
  # attacks.
  class ApplicationLayerAutomaticResponseConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Indicates whether automatic application layer DDoS mitigation is
    # enabled for the protection.
    member status : (AWS::Shield::ApplicationLayerAutomaticResponseStatus | ::String), "Status", converter: AWS::Shield::Converters::ApplicationLayerAutomaticResponseStatus, required: true

    # **Required.**
    # Specifies the action setting that Shield Advanced should use in the
    # WAF rules that it creates on behalf of the protected resource in
    # response to DDoS attacks. You specify this as part of the
    # configuration for the automatic application layer DDoS mitigation
    # feature, when you enable or update automatic mitigation. Shield
    # Advanced creates the WAF rules in a Shield Advanced-managed rule
    # group, inside the web ACL that you have associated with the resource.
    member action : AWS::Shield::ResponseAction, "Action", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::ApplicationLayerAutomaticResponseStatus, ApplicationLayerAutomaticResponseStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class AssociateDRTLogBucketRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 bucket that contains the logs that you want to share.
    member log_bucket : ::String, "LogBucket", required: true

    define_shape_methods
  end

  class AssociateDRTLogBucketResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateDRTRoleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the role the SRT will use to access
    # your Amazon Web Services account.
    #
    # Prior to making the `AssociateDRTRole` request, you must attach the
    # [AWSShieldDRTAccessPolicy](https://console.aws.amazon.com/iam/home?#/policies/arn:aws:iam::aws:policy/service-role/AWSShieldDRTAccessPolicy)
    # managed policy to this role. For more information see [Attaching and
    # Detaching IAM Policies](
    # https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_manage-attach-detach.html).
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  class AssociateDRTRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateHealthCheckRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier (ID) for the Protection object to add the health
    # check association to.
    member protection_id : ::String, "ProtectionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the health check to associate with
    # the protection.
    member health_check_arn : ::String, "HealthCheckArn", required: true

    define_shape_methods
  end

  class AssociateHealthCheckResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateProactiveEngagementDetailsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of email addresses and phone numbers that the Shield Response
    # Team (SRT) can use to contact you for escalations to the SRT and to
    # initiate proactive customer support.
    #
    # To enable proactive engagement, the contact list must include at least
    # one phone number.
    #
    # **Note:**
    #
    # The contacts that you provide here replace any contacts that were
    # already defined. If you already have contacts defined and want to use
    # them, retrieve the list using `DescribeEmergencyContactSettings` and
    # then provide it here.
    member emergency_contact_list : ::Array(AWS::Shield::EmergencyContact), "EmergencyContactList", required: true

    define_shape_methods
  end

  class AssociateProactiveEngagementDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The details of a DDoS attack.
  class AttackDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier (ID) of the attack.
    member attack_id : ::String, "AttackId"

    # The ARN (Amazon Resource Name) of the resource that was attacked.
    member resource_arn : ::String, "ResourceArn"

    # If applicable, additional detail about the resource being attacked,
    # for example, IP address or URL.
    member sub_resources : ::Array(AWS::Shield::SubResourceSummary), "SubResources"

    # The time the attack started, in Unix time in seconds.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the attack ended, in Unix time in seconds.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # List of counters that describe the attack for the specified time
    # period.
    member attack_counters : ::Array(AWS::Shield::SummarizedCounter), "AttackCounters"

    # The array of objects that provide details of the Shield event.
    #
    # For infrastructure layer events (L3 and L4 events), you can view
    # metrics for top contributors in Amazon CloudWatch metrics. For more
    # information, see [Shield metrics and
    # alarms](https://docs.aws.amazon.com/waf/latest/developerguide/monitoring-cloudwatch.html#set-ddos-alarms)
    # in the *WAF Developer Guide*.
    member attack_properties : ::Array(AWS::Shield::AttackProperty), "AttackProperties"

    # List of mitigation actions taken for the attack.
    member mitigations : ::Array(AWS::Shield::Mitigation), "Mitigations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::AttackLayer, AttackLayer,
    {Network, "NETWORK", ""},
    {Application, "APPLICATION", ""},
  )

  # Details of a Shield event. This is provided as part of an AttackDetail.
  class AttackProperty
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of Shield event that was observed. `NETWORK` indicates layer
    # 3 and layer 4 events and `APPLICATION` indicates layer 7 events.
    #
    # For infrastructure layer events (L3 and L4 events), you can view
    # metrics for top contributors in Amazon CloudWatch metrics. For more
    # information, see [Shield metrics and
    # alarms](https://docs.aws.amazon.com/waf/latest/developerguide/monitoring-cloudwatch.html#set-ddos-alarms)
    # in the *WAF Developer Guide*.
    member attack_layer : (AWS::Shield::AttackLayer | ::String), "AttackLayer", converter: AWS::Shield::Converters::AttackLayer

    # Defines the Shield event property information that is provided. The
    # `WORDPRESS_PINGBACK_REFLECTOR` and `WORDPRESS_PINGBACK_SOURCE` values
    # are valid only for WordPress reflective pingback events.
    member attack_property_identifier : (AWS::Shield::AttackPropertyIdentifier | ::String), "AttackPropertyIdentifier", converter: AWS::Shield::Converters::AttackPropertyIdentifier

    # Contributor objects for the top five contributors to a Shield event. A
    # contributor is a source of traffic that Shield Advanced identifies as
    # responsible for some or all of an event.
    member top_contributors : ::Array(AWS::Shield::Contributor), "TopContributors"

    # The unit used for the `Contributor` `Value` property.
    member unit : (AWS::Shield::Unit | ::String), "Unit", converter: AWS::Shield::Converters::Unit

    # The total contributions made to this Shield event by all contributors.
    member total : ::Int64, "Total", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::AttackPropertyIdentifier, AttackPropertyIdentifier,
    {DestinationUrl, "DESTINATION_URL", ""},
    {Referrer, "REFERRER", ""},
    {SourceAsn, "SOURCE_ASN", ""},
    {SourceCountry, "SOURCE_COUNTRY", ""},
    {SourceIpAddress, "SOURCE_IP_ADDRESS", ""},
    {SourceUserAgent, "SOURCE_USER_AGENT", ""},
    {WordpressPingbackReflector, "WORDPRESS_PINGBACK_REFLECTOR", ""},
    {WordpressPingbackSource, "WORDPRESS_PINGBACK_SOURCE", ""},
  )

  # A single attack statistics data record. This is returned by
  # DescribeAttackStatistics along with a time range indicating the time
  # period that the attack statistics apply to.
  class AttackStatisticsDataItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of attacks detected during the time period. This is always
    # present, but might be zero.
    member attack_count : ::Int64, "AttackCount", default: 0_i64, required: true

    # Information about the volume of attacks during the time period. If the
    # accompanying `AttackCount` is zero, this setting might be empty.
    member attack_volume : AWS::Shield::AttackVolume, "AttackVolume"

    define_shape_methods
  end

  # Summarizes all DDoS attacks for a specified time period.
  class AttackSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier (ID) of the attack.
    member attack_id : ::String, "AttackId"

    # The ARN (Amazon Resource Name) of the resource that was attacked.
    member resource_arn : ::String, "ResourceArn"

    # The start time of the attack, in Unix time in seconds.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the attack, in Unix time in seconds.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The list of attacks for a specified time period.
    member attack_vectors : ::Array(AWS::Shield::AttackVectorDescription), "AttackVectors"

    define_shape_methods
  end

  # Describes the attack.
  class AttackVectorDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The attack type. Valid values:
    #
    # - UDP_TRAFFIC
    # - UDP_FRAGMENT
    # - GENERIC_UDP_REFLECTION
    # - DNS_REFLECTION
    # - NTP_REFLECTION
    # - CHARGEN_REFLECTION
    # - SSDP_REFLECTION
    # - PORT_MAPPER
    # - RIP_REFLECTION
    # - SNMP_REFLECTION
    # - MSSQL_REFLECTION
    # - NET_BIOS_REFLECTION
    # - SYN_FLOOD
    # - ACK_FLOOD
    # - REQUEST_FLOOD
    # - HTTP_REFLECTION
    # - UDS_REFLECTION
    # - MEMCACHED_REFLECTION
    member vector_type : ::String, "VectorType", required: true

    define_shape_methods
  end

  # Information about the volume of attacks during the time period, included
  # in an AttackStatisticsDataItem. If the accompanying `AttackCount` in the
  # statistics object is zero, this setting might be empty.
  class AttackVolume
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A statistics object that uses bits per second as the unit. This is
    # included for network level attacks.
    member bits_per_second : AWS::Shield::AttackVolumeStatistics, "BitsPerSecond"

    # A statistics object that uses packets per second as the unit. This is
    # included for network level attacks.
    member packets_per_second : AWS::Shield::AttackVolumeStatistics, "PacketsPerSecond"

    # A statistics object that uses requests per second as the unit. This is
    # included for application level attacks, and is only available for
    # accounts that are subscribed to Shield Advanced.
    member requests_per_second : AWS::Shield::AttackVolumeStatistics, "RequestsPerSecond"

    define_shape_methods
  end

  # Statistics objects for the various data types in AttackVolume.
  class AttackVolumeStatistics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The maximum attack volume observed for the given unit.
    member max : ::Float64, "Max", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::AutoRenew, AutoRenew,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies that Shield Advanced should configure its WAF rules with the
  # WAF `Block` action.
  #
  # This is only used in the context of the `ResponseAction` setting.
  #
  # JSON specification: `"Block": {}`
  class BlockAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # A contributor to the attack and their contribution.
  class Contributor
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the contributor. The type of name that you'll find here
    # depends on the `AttackPropertyIdentifier` setting in the
    # `AttackProperty` where this contributor is defined. For example, if
    # the `AttackPropertyIdentifier` is `SOURCE_COUNTRY`, the `Name` could
    # be `United States`.
    member name : ::String, "Name"

    # The contribution of this contributor expressed in Protection units.
    # For example `10,000`.
    member value : ::Int64, "Value", default: 0_i64

    define_shape_methods
  end

  # Specifies that Shield Advanced should configure its WAF rules with the
  # WAF `Count` action.
  #
  # This is only used in the context of the `ResponseAction` setting.
  #
  # JSON specification: `"Count": {}`
  class CountAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateProtectionGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the protection group. You use this to identify the
    # protection group in lists and to manage the protection group, for
    # example to update, delete, or describe it.
    member protection_group_id : ::String, "ProtectionGroupId", required: true

    # **Required.**
    # Defines how Shield combines resource data for the group in order to
    # detect, mitigate, and report events.
    #
    # - Sum - Use the total traffic across the group. This is a good choice
    #   for most cases. Examples include Elastic IP addresses for EC2
    #   instances that scale manually or automatically.
    # - Mean - Use the average of the traffic across the group. This is a
    #   good choice for resources that share traffic uniformly. Examples
    #   include accelerators and load balancers.
    # - Max - Use the highest traffic from each resource. This is useful for
    #   resources that don't share traffic and for resources that share that
    #   traffic in a non-uniform way. Examples include Amazon CloudFront and
    #   origin resources for CloudFront distributions.
    member aggregation : (AWS::Shield::ProtectionGroupAggregation | ::String), "Aggregation", converter: AWS::Shield::Converters::ProtectionGroupAggregation, required: true

    # **Required.**
    # The criteria to use to choose the protected resources for inclusion in
    # the group. You can include all resources that have protections,
    # provide a list of resource Amazon Resource Names (ARNs), or include
    # all resources of a specified resource type.
    member pattern : (AWS::Shield::ProtectionGroupPattern | ::String), "Pattern", converter: AWS::Shield::Converters::ProtectionGroupPattern, required: true

    # The resource type to include in the protection group. All protected
    # resources of this type are included in the protection group. Newly
    # protected resources of this type are automatically added to the group.
    # You must set this when you set `Pattern` to `BY_RESOURCE_TYPE` and you
    # must not set it for any other `Pattern` setting.
    member resource_type : (AWS::Shield::ProtectedResourceType | ::String), "ResourceType", converter: AWS::Shield::Converters::ProtectedResourceType

    # The Amazon Resource Names (ARNs) of the resources to include in the
    # protection group. You must set this when you set `Pattern` to
    # `ARBITRARY` and you must not set it for any other `Pattern` setting.
    member members : ::Array(::String), "Members"

    # One or more tag key-value pairs for the protection group.
    member tags : ::Array(AWS::Shield::Tag), "Tags"

    define_shape_methods
  end

  class CreateProtectionGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateProtectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Friendly name for the `Protection` you are creating.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) of the resource to be protected.
    #
    # The ARN should be in one of the following formats:
    #
    # - For an Application Load Balancer:
    #   `arn:aws:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id`
    # - For an Elastic Load Balancer (Classic Load Balancer):
    #   `arn:aws:elasticloadbalancing:region:account-id:loadbalancer/load-balancer-name`
    # - For an Amazon CloudFront distribution:
    #   `arn:aws:cloudfront::account-id:distribution/distribution-id`
    # - For an Global Accelerator standard accelerator:
    #   `arn:aws:globalaccelerator::account-id:accelerator/accelerator-id`
    # - For Amazon Route 53: `arn:aws:route53:::hostedzone/hosted-zone-id`
    # - For an Elastic IP address:
    #   `arn:aws:ec2:region:account-id:eip-allocation/allocation-id`
    member resource_arn : ::String, "ResourceArn", required: true

    # One or more tag key-value pairs for the Protection object that is
    # created.
    member tags : ::Array(AWS::Shield::Tag), "Tags"

    define_shape_methods
  end

  class CreateProtectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier (ID) for the Protection object that is created.
    member protection_id : ::String, "ProtectionId"

    define_shape_methods
  end

  class CreateSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteProtectionGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the protection group. You use this to identify the
    # protection group in lists and to manage the protection group, for
    # example to update, delete, or describe it.
    member protection_group_id : ::String, "ProtectionGroupId", required: true

    define_shape_methods
  end

  class DeleteProtectionGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteProtectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier (ID) for the Protection object to be deleted.
    member protection_id : ::String, "ProtectionId", required: true

    define_shape_methods
  end

  class DeleteProtectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # **Deprecated.**
  class DeleteSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # **Deprecated.**
  class DeleteSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeAttackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier (ID) for the attack.
    member attack_id : ::String, "AttackId", required: true

    define_shape_methods
  end

  class DescribeAttackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The attack that you requested.
    member attack : AWS::Shield::AttackDetail, "Attack"

    define_shape_methods
  end

  class DescribeAttackStatisticsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeAttackStatisticsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The time range of the attack.
    member time_range : AWS::Shield::TimeRange, "TimeRange", required: true

    # **Required.**
    # The data that describes the attacks detected during the time period.
    member data_items : ::Array(AWS::Shield::AttackStatisticsDataItem), "DataItems", required: true

    define_shape_methods
  end

  class DescribeDRTAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeDRTAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the role the SRT used to access your
    # Amazon Web Services account.
    member role_arn : ::String, "RoleArn"

    # The list of Amazon S3 buckets accessed by the SRT.
    member log_bucket_list : ::Array(::String), "LogBucketList"

    define_shape_methods
  end

  class DescribeEmergencyContactSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeEmergencyContactSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of email addresses and phone numbers that the Shield Response
    # Team (SRT) can use to contact you if you have proactive engagement
    # enabled, for escalations to the SRT and to initiate proactive customer
    # support.
    member emergency_contact_list : ::Array(AWS::Shield::EmergencyContact), "EmergencyContactList"

    define_shape_methods
  end

  class DescribeProtectionGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the protection group. You use this to identify the
    # protection group in lists and to manage the protection group, for
    # example to update, delete, or describe it.
    member protection_group_id : ::String, "ProtectionGroupId", required: true

    define_shape_methods
  end

  class DescribeProtectionGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A grouping of protected resources that you and Shield Advanced can
    # monitor as a collective. This resource grouping improves the accuracy
    # of detection and reduces false positives.
    member protection_group : AWS::Shield::ProtectionGroup, "ProtectionGroup", required: true

    define_shape_methods
  end

  class DescribeProtectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier (ID) for the Protection object to describe. You
    # must provide either the `ResourceArn` of the protected resource or the
    # `ProtectionID` of the protection, but not both.
    member protection_id : ::String, "ProtectionId"

    # The ARN (Amazon Resource Name) of the protected Amazon Web Services
    # resource. You must provide either the `ResourceArn` of the protected
    # resource or the `ProtectionID` of the protection, but not both.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  class DescribeProtectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Protection that you requested.
    member protection : AWS::Shield::Protection, "Protection"

    define_shape_methods
  end

  class DescribeSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Shield Advanced subscription details for an account.
    member subscription : AWS::Shield::Subscription, "Subscription"

    define_shape_methods
  end

  class DisableApplicationLayerAutomaticResponseRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN (Amazon Resource Name) of the protected resource.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DisableApplicationLayerAutomaticResponseResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisableProactiveEngagementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisableProactiveEngagementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateDRTLogBucketRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 bucket that contains the logs that you want to share.
    member log_bucket : ::String, "LogBucket", required: true

    define_shape_methods
  end

  class DisassociateDRTLogBucketResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateDRTRoleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateDRTRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateHealthCheckRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier (ID) for the Protection object to remove the
    # health check association from.
    member protection_id : ::String, "ProtectionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the health check that is associated
    # with the protection.
    member health_check_arn : ::String, "HealthCheckArn", required: true

    define_shape_methods
  end

  class DisassociateHealthCheckResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contact information that the SRT can use to contact you if you have
  # proactive engagement enabled, for escalations to the SRT and to initiate
  # proactive customer support.
  class EmergencyContact
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email address for the contact.
    member email_address : ::String, "EmailAddress", required: true

    # The phone number for the contact.
    member phone_number : ::String, "PhoneNumber"

    # Additional notes regarding the contact.
    member contact_notes : ::String, "ContactNotes"

    define_shape_methods
  end

  class EnableApplicationLayerAutomaticResponseRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN (Amazon Resource Name) of the protected resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Specifies the action setting that Shield Advanced should use in the
    # WAF rules that it creates on behalf of the protected resource in
    # response to DDoS attacks. You specify this as part of the
    # configuration for the automatic application layer DDoS mitigation
    # feature, when you enable or update automatic mitigation. Shield
    # Advanced creates the WAF rules in a Shield Advanced-managed rule
    # group, inside the web ACL that you have associated with the resource.
    member action : AWS::Shield::ResponseAction, "Action", required: true

    define_shape_methods
  end

  class EnableApplicationLayerAutomaticResponseResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class EnableProactiveEngagementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class EnableProactiveEngagementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetSubscriptionStateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetSubscriptionStateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of the subscription.
    member subscription_state : (AWS::Shield::SubscriptionState | ::String), "SubscriptionState", converter: AWS::Shield::Converters::SubscriptionState, required: true

    define_shape_methods
  end

  # Narrows the set of protections that the call retrieves. You can retrieve
  # a single protection by providing its name or the ARN (Amazon Resource
  # Name) of its protected resource. You can also retrieve all protections
  # for a specific resource type. You can provide up to one criteria per
  # filter type. Shield Advanced returns protections that exactly match all
  # of the filter criteria that you provide.
  class InclusionProtectionFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN (Amazon Resource Name) of the resource whose protection you
    # want to retrieve.
    member resource_arns : ::Array(::String), "ResourceArns"

    # The name of the protection that you want to retrieve.
    member protection_names : ::Array(::String), "ProtectionNames"

    # The type of protected resource whose protections you want to retrieve.
    member resource_types : ::Array((AWS::Shield::ProtectedResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::Shield::Converters::ProtectedResourceType)

    define_shape_methods
  end

  # Narrows the set of protection groups that the call retrieves. You can
  # retrieve a single protection group by its name and you can retrieve all
  # protection groups that are configured with a specific pattern,
  # aggregation, or resource type. You can provide up to one criteria per
  # filter type. Shield Advanced returns the protection groups that exactly
  # match all of the search criteria that you provide.
  class InclusionProtectionGroupFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the protection group that you want to retrieve.
    member protection_group_ids : ::Array(::String), "ProtectionGroupIds"

    # The pattern specification of the protection groups that you want to
    # retrieve.
    member patterns : ::Array((AWS::Shield::ProtectionGroupPattern | ::String)), "Patterns", converter: ::JSON::ArrayConverter(AWS::Shield::Converters::ProtectionGroupPattern)

    # The resource type configuration of the protection groups that you want
    # to retrieve. In the protection group configuration, you specify the
    # resource type when you set the group's `Pattern` to
    # `BY_RESOURCE_TYPE`.
    member resource_types : ::Array((AWS::Shield::ProtectedResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::Shield::Converters::ProtectedResourceType)

    # The aggregation setting of the protection groups that you want to
    # retrieve.
    member aggregations : ::Array((AWS::Shield::ProtectionGroupAggregation | ::String)), "Aggregations", converter: ::JSON::ArrayConverter(AWS::Shield::Converters::ProtectionGroupAggregation)

    define_shape_methods
  end

  struct InternalErrorExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that indicates that a problem occurred with the service
  # infrastructure. You can retry the request.
  class InternalErrorException < ServiceError
    cbor_error InternalErrorExceptionPayload, message: message
  end

  struct InvalidOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that indicates that the operation would not cause any change
  # to occur.
  class InvalidOperationException < ServiceError
    cbor_error InvalidOperationExceptionPayload, message: message
  end

  struct InvalidPaginationTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that indicates that the `NextToken` specified in the request
  # is invalid. Submit the request using the `NextToken` value that was
  # returned in the prior response.
  class InvalidPaginationTokenException < ServiceError
    cbor_error InvalidPaginationTokenExceptionPayload, message: message
  end

  struct InvalidParameterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    # Additional information about the exception.
    member reason : (AWS::Shield::ValidationExceptionReason | ::String), "reason", converter: AWS::Shield::Converters::ValidationExceptionReason

    # Fields that caused the exception.
    member fields : ::Array(AWS::Shield::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # Exception that indicates that the parameters passed to the API are
  # invalid. If available, this exception includes details in additional
  # properties.
  class InvalidParameterException < ServiceError
    cbor_error InvalidParameterExceptionPayload, message: message
  end

  struct InvalidResourceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that indicates that the resource is invalid. You might not
  # have access to the resource, or the resource might not exist.
  class InvalidResourceException < ServiceError
    cbor_error InvalidResourceExceptionPayload, message: message
  end

  # Specifies how many protections of a given type you can create.
  class Limit
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of protection.
    member type_ : ::String, "Type"

    # The maximum number of protections that can be created for the
    # specified `Type`.
    member max : ::Int64, "Max", default: 0_i64

    define_shape_methods
  end

  struct LimitsExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    # The type of limit that would be exceeded.
    member type_ : ::String, "Type"

    # The threshold that would be exceeded.
    member limit : ::Int64, "Limit"

    define_shape_methods
  end

  # Exception that indicates that the operation would exceed a limit.
  class LimitsExceededException < ServiceError
    cbor_error LimitsExceededExceptionPayload, message: message
  end

  class ListAttacksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARNs (Amazon Resource Names) of the resources that were attacked.
    # If you leave this blank, all applicable resources for this account
    # will be included.
    member resource_arns : ::Array(::String), "ResourceArns"

    # The start of the time period for the attacks. This is a `timestamp`
    # type. The request syntax listing for this call indicates a `number`
    # type, but you can provide the time in any valid [timestamp
    # format](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-types.html#parameter-type-timestamp)
    # setting.
    member start_time : AWS::Shield::TimeRange, "StartTime"

    # The end of the time period for the attacks. This is a `timestamp`
    # type. The request syntax listing for this call indicates a `number`
    # type, but you can provide the time in any valid [timestamp
    # format](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-types.html#parameter-type-timestamp)
    # setting.
    member end_time : AWS::Shield::TimeRange, "EndTime"

    # When you request a list of objects from Shield Advanced, if the
    # response does not include all of the remaining available objects,
    # Shield Advanced includes a `NextToken` value in the response. You can
    # retrieve the next batch of objects by requesting the list again and
    # providing the token that was returned by the prior call in your
    # request.
    #
    # You can indicate the maximum number of objects that you want Shield
    # Advanced to return for a single call with the `MaxResults` setting.
    # Shield Advanced will not return more than `MaxResults` objects, but
    # may return fewer, even if more objects are still available.
    #
    # Whenever more objects remain that Shield Advanced has not yet returned
    # to you, the response will include a `NextToken` value.
    #
    # On your first call to a list operation, leave this setting empty.
    member next_token : ::String, "NextToken"

    # The greatest number of objects that you want Shield Advanced to return
    # to the list request. Shield Advanced might return fewer objects than
    # you indicate in this setting, even if more objects are available. If
    # there are more objects remaining, Shield Advanced will always also
    # return a `NextToken` value in the response.
    #
    # The default setting is 20.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAttacksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The attack information for the specified time range.
    member attack_summaries : ::Array(AWS::Shield::AttackSummary), "AttackSummaries"

    # When you request a list of objects from Shield Advanced, if the
    # response does not include all of the remaining available objects,
    # Shield Advanced includes a `NextToken` value in the response. You can
    # retrieve the next batch of objects by requesting the list again and
    # providing the token that was returned by the prior call in your
    # request.
    #
    # You can indicate the maximum number of objects that you want Shield
    # Advanced to return for a single call with the `MaxResults` setting.
    # Shield Advanced will not return more than `MaxResults` objects, but
    # may return fewer, even if more objects are still available.
    #
    # Whenever more objects remain that Shield Advanced has not yet returned
    # to you, the response will include a `NextToken` value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProtectionGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects from Shield Advanced, if the
    # response does not include all of the remaining available objects,
    # Shield Advanced includes a `NextToken` value in the response. You can
    # retrieve the next batch of objects by requesting the list again and
    # providing the token that was returned by the prior call in your
    # request.
    #
    # You can indicate the maximum number of objects that you want Shield
    # Advanced to return for a single call with the `MaxResults` setting.
    # Shield Advanced will not return more than `MaxResults` objects, but
    # may return fewer, even if more objects are still available.
    #
    # Whenever more objects remain that Shield Advanced has not yet returned
    # to you, the response will include a `NextToken` value.
    #
    # On your first call to a list operation, leave this setting empty.
    member next_token : ::String, "NextToken"

    # The greatest number of objects that you want Shield Advanced to return
    # to the list request. Shield Advanced might return fewer objects than
    # you indicate in this setting, even if more objects are available. If
    # there are more objects remaining, Shield Advanced will always also
    # return a `NextToken` value in the response.
    #
    # The default setting is 20.
    member max_results : ::Int32, "MaxResults"

    # Narrows the set of protection groups that the call retrieves. You can
    # retrieve a single protection group by its name and you can retrieve
    # all protection groups that are configured with specific pattern or
    # aggregation settings. You can provide up to one criteria per filter
    # type. Shield Advanced returns the protection groups that exactly match
    # all of the search criteria that you provide.
    member inclusion_filters : AWS::Shield::InclusionProtectionGroupFilters, "InclusionFilters"

    define_shape_methods
  end

  class ListProtectionGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member protection_groups : ::Array(AWS::Shield::ProtectionGroup), "ProtectionGroups", required: true

    # When you request a list of objects from Shield Advanced, if the
    # response does not include all of the remaining available objects,
    # Shield Advanced includes a `NextToken` value in the response. You can
    # retrieve the next batch of objects by requesting the list again and
    # providing the token that was returned by the prior call in your
    # request.
    #
    # You can indicate the maximum number of objects that you want Shield
    # Advanced to return for a single call with the `MaxResults` setting.
    # Shield Advanced will not return more than `MaxResults` objects, but
    # may return fewer, even if more objects are still available.
    #
    # Whenever more objects remain that Shield Advanced has not yet returned
    # to you, the response will include a `NextToken` value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProtectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects from Shield Advanced, if the
    # response does not include all of the remaining available objects,
    # Shield Advanced includes a `NextToken` value in the response. You can
    # retrieve the next batch of objects by requesting the list again and
    # providing the token that was returned by the prior call in your
    # request.
    #
    # You can indicate the maximum number of objects that you want Shield
    # Advanced to return for a single call with the `MaxResults` setting.
    # Shield Advanced will not return more than `MaxResults` objects, but
    # may return fewer, even if more objects are still available.
    #
    # Whenever more objects remain that Shield Advanced has not yet returned
    # to you, the response will include a `NextToken` value.
    #
    # On your first call to a list operation, leave this setting empty.
    member next_token : ::String, "NextToken"

    # The greatest number of objects that you want Shield Advanced to return
    # to the list request. Shield Advanced might return fewer objects than
    # you indicate in this setting, even if more objects are available. If
    # there are more objects remaining, Shield Advanced will always also
    # return a `NextToken` value in the response.
    #
    # The default setting is 20.
    member max_results : ::Int32, "MaxResults"

    # Narrows the set of protections that the call retrieves. You can
    # retrieve a single protection by providing its name or the ARN (Amazon
    # Resource Name) of its protected resource. You can also retrieve all
    # protections for a specific resource type. You can provide up to one
    # criteria per filter type. Shield Advanced returns protections that
    # exactly match all of the filter criteria that you provide.
    member inclusion_filters : AWS::Shield::InclusionProtectionFilters, "InclusionFilters"

    define_shape_methods
  end

  class ListProtectionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The array of enabled Protection objects.
    member protections : ::Array(AWS::Shield::Protection), "Protections"

    # When you request a list of objects from Shield Advanced, if the
    # response does not include all of the remaining available objects,
    # Shield Advanced includes a `NextToken` value in the response. You can
    # retrieve the next batch of objects by requesting the list again and
    # providing the token that was returned by the prior call in your
    # request.
    #
    # You can indicate the maximum number of objects that you want Shield
    # Advanced to return for a single call with the `MaxResults` setting.
    # Shield Advanced will not return more than `MaxResults` objects, but
    # may return fewer, even if more objects are still available.
    #
    # Whenever more objects remain that Shield Advanced has not yet returned
    # to you, the response will include a `NextToken` value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcesInProtectionGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the protection group. You use this to identify the
    # protection group in lists and to manage the protection group, for
    # example to update, delete, or describe it.
    member protection_group_id : ::String, "ProtectionGroupId", required: true

    # When you request a list of objects from Shield Advanced, if the
    # response does not include all of the remaining available objects,
    # Shield Advanced includes a `NextToken` value in the response. You can
    # retrieve the next batch of objects by requesting the list again and
    # providing the token that was returned by the prior call in your
    # request.
    #
    # You can indicate the maximum number of objects that you want Shield
    # Advanced to return for a single call with the `MaxResults` setting.
    # Shield Advanced will not return more than `MaxResults` objects, but
    # may return fewer, even if more objects are still available.
    #
    # Whenever more objects remain that Shield Advanced has not yet returned
    # to you, the response will include a `NextToken` value.
    #
    # On your first call to a list operation, leave this setting empty.
    member next_token : ::String, "NextToken"

    # The greatest number of objects that you want Shield Advanced to return
    # to the list request. Shield Advanced might return fewer objects than
    # you indicate in this setting, even if more objects are available. If
    # there are more objects remaining, Shield Advanced will always also
    # return a `NextToken` value in the response.
    #
    # The default setting is 20.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListResourcesInProtectionGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Names (ARNs) of the resources that are included in
    # the protection group.
    member resource_arns : ::Array(::String), "ResourceArns", required: true

    # When you request a list of objects from Shield Advanced, if the
    # response does not include all of the remaining available objects,
    # Shield Advanced includes a `NextToken` value in the response. You can
    # retrieve the next batch of objects by requesting the list again and
    # providing the token that was returned by the prior call in your
    # request.
    #
    # You can indicate the maximum number of objects that you want Shield
    # Advanced to return for a single call with the `MaxResults` setting.
    # Shield Advanced will not return more than `MaxResults` objects, but
    # may return fewer, even if more objects are still available.
    #
    # Whenever more objects remain that Shield Advanced has not yet returned
    # to you, the response will include a `NextToken` value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to get tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of tag key and value pairs associated with the specified
    # resource.
    member tags : ::Array(AWS::Shield::Tag), "Tags"

    define_shape_methods
  end

  struct LockedSubscriptionExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # You are trying to update a subscription that has not yet completed the
  # 1-year commitment. You can change the `AutoRenew` parameter during the
  # last 30 days of your subscription. This exception indicates that you are
  # attempting to change `AutoRenew` prior to that period.
  class LockedSubscriptionException < ServiceError
    cbor_error LockedSubscriptionExceptionPayload, message: message
  end

  # The mitigation applied to a DDoS attack.
  class Mitigation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the mitigation taken for this attack.
    member mitigation_name : ::String, "MitigationName"

    define_shape_methods
  end

  struct NoAssociatedRoleExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The ARN of the role that you specified does not exist.
  class NoAssociatedRoleException < ServiceError
    cbor_error NoAssociatedRoleExceptionPayload, message: message
  end

  struct OptimisticLockExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that indicates that the resource state has been modified by
  # another client. Retrieve the resource and then retry your request.
  class OptimisticLockException < ServiceError
    cbor_error OptimisticLockExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::ProactiveEngagementStatus, ProactiveEngagementStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Pending, "PENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Shield::ProtectedResourceType, ProtectedResourceType,
    {CloudfrontDistribution, "CLOUDFRONT_DISTRIBUTION", ""},
    {Route53HostedZone, "ROUTE_53_HOSTED_ZONE", ""},
    {ElasticIpAllocation, "ELASTIC_IP_ALLOCATION", ""},
    {ClassicLoadBalancer, "CLASSIC_LOAD_BALANCER", ""},
    {ApplicationLoadBalancer, "APPLICATION_LOAD_BALANCER", ""},
    {GlobalAccelerator, "GLOBAL_ACCELERATOR", ""},
  )

  # An object that represents a resource that is under DDoS protection.
  class Protection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier (ID) of the protection.
    member id : ::String, "Id"

    # The name of the protection. For example, `My CloudFront
    # distributions`.
    member name : ::String, "Name"

    # The ARN (Amazon Resource Name) of the Amazon Web Services resource
    # that is protected.
    member resource_arn : ::String, "ResourceArn"

    # The unique identifier (ID) for the Route 53 health check that's
    # associated with the protection.
    member health_check_ids : ::Array(::String), "HealthCheckIds"

    # The ARN (Amazon Resource Name) of the protection.
    member protection_arn : ::String, "ProtectionArn"

    # The automatic application layer DDoS mitigation settings for the
    # protection. This configuration determines whether Shield Advanced
    # automatically manages rules in the web ACL in order to respond to
    # application layer events that Shield Advanced determines to be DDoS
    # attacks.
    member application_layer_automatic_response_configuration : AWS::Shield::ApplicationLayerAutomaticResponseConfiguration, "ApplicationLayerAutomaticResponseConfiguration"

    define_shape_methods
  end

  # A grouping of protected resources that you and Shield Advanced can
  # monitor as a collective. This resource grouping improves the accuracy of
  # detection and reduces false positives.
  class ProtectionGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the protection group. You use this to identify the
    # protection group in lists and to manage the protection group, for
    # example to update, delete, or describe it.
    member protection_group_id : ::String, "ProtectionGroupId", required: true

    # **Required.**
    # Defines how Shield combines resource data for the group in order to
    # detect, mitigate, and report events.
    #
    # - Sum - Use the total traffic across the group. This is a good choice
    #   for most cases. Examples include Elastic IP addresses for EC2
    #   instances that scale manually or automatically.
    # - Mean - Use the average of the traffic across the group. This is a
    #   good choice for resources that share traffic uniformly. Examples
    #   include accelerators and load balancers.
    # - Max - Use the highest traffic from each resource. This is useful for
    #   resources that don't share traffic and for resources that share that
    #   traffic in a non-uniform way. Examples include Amazon CloudFront
    #   distributions and origin resources for CloudFront distributions.
    member aggregation : (AWS::Shield::ProtectionGroupAggregation | ::String), "Aggregation", converter: AWS::Shield::Converters::ProtectionGroupAggregation, required: true

    # **Required.**
    # The criteria to use to choose the protected resources for inclusion in
    # the group. You can include all resources that have protections,
    # provide a list of resource ARNs (Amazon Resource Names), or include
    # all resources of a specified resource type.
    member pattern : (AWS::Shield::ProtectionGroupPattern | ::String), "Pattern", converter: AWS::Shield::Converters::ProtectionGroupPattern, required: true

    # **Required.**
    # The ARNs (Amazon Resource Names) of the resources to include in the
    # protection group. You must set this when you set `Pattern` to
    # `ARBITRARY` and you must not set it for any other `Pattern` setting.
    member members : ::Array(::String), "Members", required: true

    # The resource type to include in the protection group. All protected
    # resources of this type are included in the protection group. You must
    # set this when you set `Pattern` to `BY_RESOURCE_TYPE` and you must not
    # set it for any other `Pattern` setting.
    member resource_type : (AWS::Shield::ProtectedResourceType | ::String), "ResourceType", converter: AWS::Shield::Converters::ProtectedResourceType

    # The ARN (Amazon Resource Name) of the protection group.
    member protection_group_arn : ::String, "ProtectionGroupArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::ProtectionGroupAggregation, ProtectionGroupAggregation,
    {Sum, "SUM", ""},
    {Mean, "MEAN", ""},
    {Max, "MAX", ""},
  )

  # Limits settings on protection groups with arbitrary pattern type.
  class ProtectionGroupArbitraryPatternLimits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The maximum number of resources you can specify for a single arbitrary
    # pattern in a protection group.
    member max_members : ::Int64, "MaxMembers", default: 0_i64, required: true

    define_shape_methods
  end

  # Limits settings on protection groups for your subscription.
  class ProtectionGroupLimits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The maximum number of protection groups that you can have at one time.
    member max_protection_groups : ::Int64, "MaxProtectionGroups", default: 0_i64, required: true

    # **Required.**
    # Limits settings by pattern type in the protection groups for your
    # subscription.
    member pattern_type_limits : AWS::Shield::ProtectionGroupPatternTypeLimits, "PatternTypeLimits", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::ProtectionGroupPattern, ProtectionGroupPattern,
    {All, "ALL", ""},
    {Arbitrary, "ARBITRARY", ""},
    {ByResourceType, "BY_RESOURCE_TYPE", ""},
  )

  # Limits settings by pattern type in the protection groups for your
  # subscription.
  class ProtectionGroupPatternTypeLimits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Limits settings on protection groups with arbitrary pattern type.
    member arbitrary_pattern_limits : AWS::Shield::ProtectionGroupArbitraryPatternLimits, "ArbitraryPatternLimits", required: true

    define_shape_methods
  end

  # Limits settings on protections for your subscription.
  class ProtectionLimits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The maximum number of resource types that you can specify in a
    # protection.
    member protected_resource_type_limits : ::Array(AWS::Shield::Limit), "ProtectedResourceTypeLimits", required: true

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    # The type of resource that already exists.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Exception indicating the specified resource already exists. If
  # available, this exception includes details in additional properties.
  class ResourceAlreadyExistsException < ServiceError
    cbor_error ResourceAlreadyExistsExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    # Type of resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Exception indicating the specified resource does not exist. If
  # available, this exception includes details in additional properties.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # Specifies the action setting that Shield Advanced should use in the WAF
  # rules that it creates on behalf of the protected resource in response to
  # DDoS attacks. You specify this as part of the configuration for the
  # automatic application layer DDoS mitigation feature, when you enable or
  # update automatic mitigation. Shield Advanced creates the WAF rules in a
  # Shield Advanced-managed rule group, inside the web ACL that you have
  # associated with the resource.
  class ResponseAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies that Shield Advanced should configure its WAF rules with the
    # WAF `Block` action.
    #
    # You must specify exactly one action, either `Block` or `Count`.
    member block : AWS::Shield::BlockAction, "Block"

    # Specifies that Shield Advanced should configure its WAF rules with the
    # WAF `Count` action.
    #
    # You must specify exactly one action, either `Block` or `Count`.
    member count : AWS::Shield::CountAction, "Count"

    define_shape_methods
  end

  # The attack information for the specified SubResource.
  class SubResourceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The `SubResource` type.
    member type_ : (AWS::Shield::SubResourceType | ::String), "Type", converter: AWS::Shield::Converters::SubResourceType

    # The unique identifier (ID) of the `SubResource`.
    member id : ::String, "Id"

    # The list of attack types and associated counters.
    member attack_vectors : ::Array(AWS::Shield::SummarizedAttackVector), "AttackVectors"

    # The counters that describe the details of the attack.
    member counters : ::Array(AWS::Shield::SummarizedCounter), "Counters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::SubResourceType, SubResourceType,
    {Ip, "IP", ""},
    {Url, "URL", ""},
  )

  # Information about the Shield Advanced subscription for an account.
  class Subscription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Limits settings for your subscription.
    member subscription_limits : AWS::Shield::SubscriptionLimits, "SubscriptionLimits", required: true

    # The start time of the subscription, in Unix time in seconds.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time your subscription will end.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The length, in seconds, of the Shield Advanced subscription for the
    # account.
    member time_commitment_in_seconds : ::Int64, "TimeCommitmentInSeconds", default: 0_i64

    # If `ENABLED`, the subscription will be automatically renewed at the
    # end of the existing subscription period.
    #
    # When you initally create a subscription, `AutoRenew` is set to
    # `ENABLED`. You can change this by submitting an `UpdateSubscription`
    # request. If the `UpdateSubscription` request does not included a value
    # for `AutoRenew`, the existing value for `AutoRenew` remains unchanged.
    member auto_renew : (AWS::Shield::AutoRenew | ::String), "AutoRenew", converter: AWS::Shield::Converters::AutoRenew

    # Specifies how many protections of a given type you can create.
    member limits : ::Array(AWS::Shield::Limit), "Limits"

    # If `ENABLED`, the Shield Response Team (SRT) will use email and phone
    # to notify contacts about escalations to the SRT and to initiate
    # proactive customer support.
    #
    # If `PENDING`, you have requested proactive engagement and the request
    # is pending. The status changes to `ENABLED` when your request is fully
    # processed.
    #
    # If `DISABLED`, the SRT will not proactively notify contacts about
    # escalations or to initiate proactive customer support.
    member proactive_engagement_status : (AWS::Shield::ProactiveEngagementStatus | ::String), "ProactiveEngagementStatus", converter: AWS::Shield::Converters::ProactiveEngagementStatus

    # The ARN (Amazon Resource Name) of the subscription.
    member subscription_arn : ::String, "SubscriptionArn"

    define_shape_methods
  end

  # Limits settings for your subscription.
  class SubscriptionLimits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Limits settings on protections for your subscription.
    member protection_limits : AWS::Shield::ProtectionLimits, "ProtectionLimits", required: true

    # **Required.**
    # Limits settings on protection groups for your subscription.
    member protection_group_limits : AWS::Shield::ProtectionGroupLimits, "ProtectionGroupLimits", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::SubscriptionState, SubscriptionState,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # A summary of information about the attack.
  class SummarizedAttackVector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The attack type, for example, SNMP reflection or SYN flood.
    member vector_type : ::String, "VectorType", required: true

    # The list of counters that describe the details of the attack.
    member vector_counters : ::Array(AWS::Shield::SummarizedCounter), "VectorCounters"

    define_shape_methods
  end

  # The counter that describes a DDoS attack.
  class SummarizedCounter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The counter name.
    member name : ::String, "Name"

    # The maximum value of the counter for a specified time period.
    member max : ::Float64, "Max", default: 0.0, converter: AWS::JSON::Float64Converter

    # The average value of the counter for a specified time period.
    member average : ::Float64, "Average", default: 0.0, converter: AWS::JSON::Float64Converter

    # The total of counter values for a specified time period.
    member sum : ::Float64, "Sum", default: 0.0, converter: AWS::JSON::Float64Converter

    # The number of counters for a specified time period.
    member n : ::Int32, "N", default: 0

    # The unit of the counters.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  # A tag associated with an Amazon Web Services resource. Tags are
  # key:value pairs that you can use to categorize and manage your
  # resources, for purposes like billing or other management. Typically, the
  # tag key represents a category, such as "environment", and the tag value
  # represents a specific value within that category, such as "test,"
  # "development," or "production". Or you might set the tag key to
  # "customer" and the value to the customer name or ID. You can specify one
  # or more tags to add to each Amazon Web Services resource, up to 50 tags
  # for a resource.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Part of the key:value pair that defines a tag. You can use a tag key
    # to describe a category of information, such as "customer." Tag keys
    # are case-sensitive.
    member key : ::String, "Key"

    # Part of the key:value pair that defines a tag. You can use a tag value
    # to describe a specific value within a category, such as "companyA" or
    # "companyB." Tag values are case-sensitive.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to add or
    # update tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tags that you want to modify or add to the resource.
    member tags : ::Array(AWS::Shield::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The time range.
  class TimeRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The start time, in Unix time in seconds.
    member from_inclusive : ::Time, "FromInclusive", converter: AWS::JSON::EpochSecondsConverter

    # The end time, in Unix time in seconds.
    member to_exclusive : ::Time, "ToExclusive", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::Unit, Unit,
    {Bits, "BITS", ""},
    {Bytes, "BYTES", ""},
    {Packets, "PACKETS", ""},
    {Requests, "REQUESTS", ""},
  )

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to remove
    # tags from.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag key for each tag that you want to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateApplicationLayerAutomaticResponseRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN (Amazon Resource Name) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Specifies the action setting that Shield Advanced should use in the
    # WAF rules that it creates on behalf of the protected resource in
    # response to DDoS attacks. You specify this as part of the
    # configuration for the automatic application layer DDoS mitigation
    # feature, when you enable or update automatic mitigation. Shield
    # Advanced creates the WAF rules in a Shield Advanced-managed rule
    # group, inside the web ACL that you have associated with the resource.
    member action : AWS::Shield::ResponseAction, "Action", required: true

    define_shape_methods
  end

  class UpdateApplicationLayerAutomaticResponseResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateEmergencyContactSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of email addresses and phone numbers that the Shield Response
    # Team (SRT) can use to contact you if you have proactive engagement
    # enabled, for escalations to the SRT and to initiate proactive customer
    # support.
    #
    # If you have proactive engagement enabled, the contact list must
    # include at least one phone number.
    member emergency_contact_list : ::Array(AWS::Shield::EmergencyContact), "EmergencyContactList"

    define_shape_methods
  end

  class UpdateEmergencyContactSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateProtectionGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the protection group. You use this to identify the
    # protection group in lists and to manage the protection group, for
    # example to update, delete, or describe it.
    member protection_group_id : ::String, "ProtectionGroupId", required: true

    # **Required.**
    # Defines how Shield combines resource data for the group in order to
    # detect, mitigate, and report events.
    #
    # - Sum - Use the total traffic across the group. This is a good choice
    #   for most cases. Examples include Elastic IP addresses for EC2
    #   instances that scale manually or automatically.
    # - Mean - Use the average of the traffic across the group. This is a
    #   good choice for resources that share traffic uniformly. Examples
    #   include accelerators and load balancers.
    # - Max - Use the highest traffic from each resource. This is useful for
    #   resources that don't share traffic and for resources that share that
    #   traffic in a non-uniform way. Examples include Amazon CloudFront
    #   distributions and origin resources for CloudFront distributions.
    member aggregation : (AWS::Shield::ProtectionGroupAggregation | ::String), "Aggregation", converter: AWS::Shield::Converters::ProtectionGroupAggregation, required: true

    # **Required.**
    # The criteria to use to choose the protected resources for inclusion in
    # the group. You can include all resources that have protections,
    # provide a list of resource Amazon Resource Names (ARNs), or include
    # all resources of a specified resource type.
    member pattern : (AWS::Shield::ProtectionGroupPattern | ::String), "Pattern", converter: AWS::Shield::Converters::ProtectionGroupPattern, required: true

    # The resource type to include in the protection group. All protected
    # resources of this type are included in the protection group. You must
    # set this when you set `Pattern` to `BY_RESOURCE_TYPE` and you must not
    # set it for any other `Pattern` setting.
    member resource_type : (AWS::Shield::ProtectedResourceType | ::String), "ResourceType", converter: AWS::Shield::Converters::ProtectedResourceType

    # The Amazon Resource Names (ARNs) of the resources to include in the
    # protection group. You must set this when you set `Pattern` to
    # `ARBITRARY` and you must not set it for any other `Pattern` setting.
    member members : ::Array(::String), "Members"

    define_shape_methods
  end

  class UpdateProtectionGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you initally create a subscription, `AutoRenew` is set to
    # `ENABLED`. If `ENABLED`, the subscription will be automatically
    # renewed at the end of the existing subscription period. You can change
    # this by submitting an `UpdateSubscription` request. If the
    # `UpdateSubscription` request does not included a value for
    # `AutoRenew`, the existing value for `AutoRenew` remains unchanged.
    member auto_renew : (AWS::Shield::AutoRenew | ::String), "AutoRenew", converter: AWS::Shield::Converters::AutoRenew

    define_shape_methods
  end

  class UpdateSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Provides information about a particular parameter passed inside a
  # request that resulted in an exception.
  class ValidationExceptionField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the parameter that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # The message describing why the parameter failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Shield::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )
end
