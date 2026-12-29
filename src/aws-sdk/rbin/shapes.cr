require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Rbin
  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::Rbin::ConflictExceptionReason | ::String), "Reason", converter: AWS::Rbin::Converters::ConflictExceptionReason

    define_shape_methods
  end

  # The specified retention rule lock request can't be completed.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Rbin::ConflictExceptionReason, ConflictExceptionReason,
    {InvalidRuleState, "INVALID_RULE_STATE", ""},
  )

  class CreateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the retention period for which the retention rule is
    # to retain resources.
    member retention_period : AWS::Rbin::RetentionPeriod, "RetentionPeriod", required: true

    # The retention rule description.
    member description : ::String, "Description"

    # Information about the tags to assign to the retention rule.
    member tags : ::Array(AWS::Rbin::Tag), "Tags"

    # **Required.**
    # The resource type to be retained by the retention rule. Currently,
    # only EBS volumes, EBS snapshots, and EBS-backed AMIs are supported.
    #
    # - To retain EBS volumes, specify `EBS_VOLUME`.
    # - To retain EBS snapshots, specify `EBS_SNAPSHOT`
    # - To retain EBS-backed AMIs, specify `EC2_IMAGE`.
    member resource_type : (AWS::Rbin::ResourceType | ::String), "ResourceType", converter: AWS::Rbin::Converters::ResourceType, required: true

    # [Tag-level retention rules only] Specifies the resource tags to use to
    # identify resources that are to be retained by a tag-level retention
    # rule. For tag-level retention rules, only deleted resources, of the
    # specified resource type, that have one or more of the specified tag
    # key and value pairs are retained. If a resource is deleted, but it
    # does not have any of the specified tag key and value pairs, it is
    # immediately deleted without being retained by the retention rule.
    #
    # You can add the same tag key and value pair to a maximum or five
    # retention rules.
    #
    # To create a Region-level retention rule, omit this parameter. A
    # Region-level retention rule does not have any resource tags specified.
    # It retains all deleted resources of the specified resource type in the
    # Region in which the rule is created, even if the resources are not
    # tagged.
    member resource_tags : ::Array(AWS::Rbin::ResourceTag), "ResourceTags"

    # Information about the retention rule lock configuration.
    member lock_configuration : AWS::Rbin::LockConfiguration, "LockConfiguration"

    # [Region-level retention rules only] Specifies the exclusion tags to
    # use to identify resources that are to be excluded, or ignored, by a
    # Region-level retention rule. Resources that have any of these tags are
    # not retained by the retention rule upon deletion.
    #
    # You can't specify exclusion tags for tag-level retention rules.
    member exclude_resource_tags : ::Array(AWS::Rbin::ResourceTag), "ExcludeResourceTags"

    define_shape_methods
  end

  class CreateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier"

    member retention_period : AWS::Rbin::RetentionPeriod, "RetentionPeriod"

    # The retention rule description.
    member description : ::String, "Description"

    # Information about the tags assigned to the retention rule.
    member tags : ::Array(AWS::Rbin::Tag), "Tags"

    # The resource type retained by the retention rule.
    member resource_type : (AWS::Rbin::ResourceType | ::String), "ResourceType", converter: AWS::Rbin::Converters::ResourceType

    # [Tag-level retention rules only] Information about the resource tags
    # used to identify resources that are retained by the retention rule.
    member resource_tags : ::Array(AWS::Rbin::ResourceTag), "ResourceTags"

    # The state of the retention rule. Only retention rules that are in the
    # `available` state retain resources.
    member status : (AWS::Rbin::RuleStatus | ::String), "Status", converter: AWS::Rbin::Converters::RuleStatus

    # Information about the retention rule lock configuration.
    member lock_configuration : AWS::Rbin::LockConfiguration, "LockConfiguration"

    # [Region-level retention rules only] The lock state for the retention
    # rule.
    #
    # - `locked` - The retention rule is locked and can't be modified or
    #   deleted.
    # - `pending_unlock` - The retention rule has been unlocked but it is
    #   still within the unlock delay period. The retention rule can be
    #   modified or deleted only after the unlock delay period has expired.
    # - `unlocked` - The retention rule is unlocked and it can be modified
    #   or deleted by any user with the required permissions.
    # - `null` - The retention rule has never been locked. Once a retention
    #   rule has been locked, it can transition between the `locked` and
    #   `unlocked` states only; it can never transition back to `null`.
    member lock_state : (AWS::Rbin::LockState | ::String), "LockState", converter: AWS::Rbin::Converters::LockState

    # The Amazon Resource Name (ARN) of the retention rule.
    member rule_arn : ::String, "RuleArn"

    # [Region-level retention rules only] Information about the exclusion
    # tags used to identify resources that are to be excluded, or ignored,
    # by the retention rule.
    member exclude_resource_tags : ::Array(AWS::Rbin::ResourceTag), "ExcludeResourceTags"

    define_shape_methods
  end

  class DeleteRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier"

    # The retention rule description.
    member description : ::String, "Description"

    # The resource type retained by the retention rule.
    member resource_type : (AWS::Rbin::ResourceType | ::String), "ResourceType", converter: AWS::Rbin::Converters::ResourceType

    # Information about the retention period for which the retention rule is
    # to retain resources.
    member retention_period : AWS::Rbin::RetentionPeriod, "RetentionPeriod"

    # [Tag-level retention rules only] Information about the resource tags
    # used to identify resources that are retained by the retention rule.
    member resource_tags : ::Array(AWS::Rbin::ResourceTag), "ResourceTags"

    # The state of the retention rule. Only retention rules that are in the
    # `available` state retain resources.
    member status : (AWS::Rbin::RuleStatus | ::String), "Status", converter: AWS::Rbin::Converters::RuleStatus

    # Information about the retention rule lock configuration.
    member lock_configuration : AWS::Rbin::LockConfiguration, "LockConfiguration"

    # [Region-level retention rules only] The lock state for the retention
    # rule.
    #
    # - `locked` - The retention rule is locked and can't be modified or
    #   deleted.
    # - `pending_unlock` - The retention rule has been unlocked but it is
    #   still within the unlock delay period. The retention rule can be
    #   modified or deleted only after the unlock delay period has expired.
    # - `unlocked` - The retention rule is unlocked and it can be modified
    #   or deleted by any user with the required permissions.
    # - `null` - The retention rule has never been locked. Once a retention
    #   rule has been locked, it can transition between the `locked` and
    #   `unlocked` states only; it can never transition back to `null`.
    member lock_state : (AWS::Rbin::LockState | ::String), "LockState", converter: AWS::Rbin::Converters::LockState

    # The date and time at which the unlock delay is set to expire. Only
    # returned for retention rules that have been unlocked and that are
    # still within the unlock delay period.
    member lock_end_time : ::Time, "LockEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the retention rule.
    member rule_arn : ::String, "RuleArn"

    # [Region-level retention rules only] Information about the exclusion
    # tags used to identify resources that are to be excluded, or ignored,
    # by the retention rule.
    member exclude_resource_tags : ::Array(AWS::Rbin::ResourceTag), "ExcludeResourceTags"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service could not respond to the request due to an internal problem.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `NextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The resource type retained by the retention rule. Only retention rules
    # that retain the specified resource type are listed. Currently, only
    # EBS volumes, EBS snapshots, and EBS-backed AMIs are supported.
    #
    # - To list retention rules that retain EBS volumes, specify
    #   `EBS_VOLUME`.
    # - To list retention rules that retain EBS snapshots, specify
    #   `EBS_SNAPSHOT`.
    # - To list retention rules that retain EBS-backed AMIs, specify
    #   `EC2_IMAGE`.
    member resource_type : (AWS::Rbin::ResourceType | ::String), "ResourceType", converter: AWS::Rbin::Converters::ResourceType, required: true

    # [Tag-level retention rules only] Information about the resource tags
    # used to identify resources that are retained by the retention rule.
    member resource_tags : ::Array(AWS::Rbin::ResourceTag), "ResourceTags"

    # The lock state of the retention rules to list. Only retention rules
    # with the specified lock state are returned.
    member lock_state : (AWS::Rbin::LockState | ::String), "LockState", converter: AWS::Rbin::Converters::LockState

    # [Region-level retention rules only] Information about the exclusion
    # tags used to identify resources that are to be excluded, or ignored,
    # by the retention rule.
    member exclude_resource_tags : ::Array(AWS::Rbin::ResourceTag), "ExcludeResourceTags"

    define_shape_methods
  end

  class ListRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the retention rules.
    member rules : ::Array(AWS::Rbin::RuleSummary), "Rules"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the retention rule.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the tags assigned to the retention rule.
    member tags : ::Array(AWS::Rbin::Tag), "Tags"

    define_shape_methods
  end

  # Information about a retention rule lock configuration.
  class LockConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the retention rule unlock delay.
    member unlock_delay : AWS::Rbin::UnlockDelay, "UnlockDelay", required: true

    define_shape_methods
  end

  class LockRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # Information about the retention rule lock configuration.
    member lock_configuration : AWS::Rbin::LockConfiguration, "LockConfiguration", required: true

    define_shape_methods
  end

  class LockRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier"

    # The retention rule description.
    member description : ::String, "Description"

    # The resource type retained by the retention rule.
    member resource_type : (AWS::Rbin::ResourceType | ::String), "ResourceType", converter: AWS::Rbin::Converters::ResourceType

    member retention_period : AWS::Rbin::RetentionPeriod, "RetentionPeriod"

    # [Tag-level retention rules only] Information about the resource tags
    # used to identify resources that are retained by the retention rule.
    member resource_tags : ::Array(AWS::Rbin::ResourceTag), "ResourceTags"

    # The state of the retention rule. Only retention rules that are in the
    # `available` state retain resources.
    member status : (AWS::Rbin::RuleStatus | ::String), "Status", converter: AWS::Rbin::Converters::RuleStatus

    # Information about the retention rule lock configuration.
    member lock_configuration : AWS::Rbin::LockConfiguration, "LockConfiguration"

    # [Region-level retention rules only] The lock state for the retention
    # rule.
    #
    # - `locked` - The retention rule is locked and can't be modified or
    #   deleted.
    # - `pending_unlock` - The retention rule has been unlocked but it is
    #   still within the unlock delay period. The retention rule can be
    #   modified or deleted only after the unlock delay period has expired.
    # - `unlocked` - The retention rule is unlocked and it can be modified
    #   or deleted by any user with the required permissions.
    # - `null` - The retention rule has never been locked. Once a retention
    #   rule has been locked, it can transition between the `locked` and
    #   `unlocked` states only; it can never transition back to `null`.
    member lock_state : (AWS::Rbin::LockState | ::String), "LockState", converter: AWS::Rbin::Converters::LockState

    # The Amazon Resource Name (ARN) of the retention rule.
    member rule_arn : ::String, "RuleArn"

    # [Region-level retention rules only] Information about the exclusion
    # tags used to identify resources that are to be excluded, or ignored,
    # by the retention rule.
    member exclude_resource_tags : ::Array(AWS::Rbin::ResourceTag), "ExcludeResourceTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rbin::LockState, LockState,
    {Locked, "locked", ""},
    {PendingUnlock, "pending_unlock", ""},
    {Unlocked, "unlocked", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::Rbin::ResourceNotFoundExceptionReason | ::String), "Reason", converter: AWS::Rbin::Converters::ResourceNotFoundExceptionReason

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Rbin::ResourceNotFoundExceptionReason, ResourceNotFoundExceptionReason,
    {RuleNotFound, "RULE_NOT_FOUND", ""},
  )

  # [Tag-level retention rules only] Information about the resource tags
  # used to identify resources that are retained by the retention rule.
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key.
    member resource_tag_key : ::String, "ResourceTagKey", required: true

    # The tag value.
    member resource_tag_value : ::String, "ResourceTagValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rbin::ResourceType, ResourceType,
    {EbsSnapshot, "EBS_SNAPSHOT", ""},
    {Ec2Image, "EC2_IMAGE", ""},
    {EbsVolume, "EBS_VOLUME", ""},
  )

  # Information about the retention period for which the retention rule is
  # to retain resources.
  class RetentionPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The period value for which the retention rule is to retain resources,
    # measured in days. The supported retention periods are:
    #
    # - EBS volumes: 1 - 7 days
    # - EBS snapshots and EBS-backed AMIs: 1 - 365 days
    member retention_period_value : ::Int32, "RetentionPeriodValue", required: true

    # **Required.**
    # The unit of time in which the retention period is measured. Currently,
    # only `DAYS` is supported.
    member retention_period_unit : (AWS::Rbin::RetentionPeriodUnit | ::String), "RetentionPeriodUnit", converter: AWS::Rbin::Converters::RetentionPeriodUnit, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rbin::RetentionPeriodUnit, RetentionPeriodUnit,
    {Days, "DAYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Rbin::RuleStatus, RuleStatus,
    {Pending, "pending", ""},
    {Available, "available", ""},
  )

  # Information about a Recycle Bin retention rule.
  class RuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier"

    # The retention rule description.
    member description : ::String, "Description"

    # Information about the retention period for which the retention rule is
    # to retain resources.
    member retention_period : AWS::Rbin::RetentionPeriod, "RetentionPeriod"

    # [Region-level retention rules only] The lock state for the retention
    # rule.
    #
    # - `locked` - The retention rule is locked and can't be modified or
    #   deleted.
    # - `pending_unlock` - The retention rule has been unlocked but it is
    #   still within the unlock delay period. The retention rule can be
    #   modified or deleted only after the unlock delay period has expired.
    # - `unlocked` - The retention rule is unlocked and it can be modified
    #   or deleted by any user with the required permissions.
    # - `null` - The retention rule has never been locked. Once a retention
    #   rule has been locked, it can transition between the `locked` and
    #   `unlocked` states only; it can never transition back to `null`.
    member lock_state : (AWS::Rbin::LockState | ::String), "LockState", converter: AWS::Rbin::Converters::LockState

    # The Amazon Resource Name (ARN) of the retention rule.
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::Rbin::ServiceQuotaExceededExceptionReason | ::String), "Reason", converter: AWS::Rbin::Converters::ServiceQuotaExceededExceptionReason

    define_shape_methods
  end

  # The request would cause a service quota for the number of tags per
  # resource to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Rbin::ServiceQuotaExceededExceptionReason, ServiceQuotaExceededExceptionReason,
    {ServiceQuotaExceeded, "SERVICE_QUOTA_EXCEEDED", ""},
  )

  # Information about the tags to assign to the retention rule.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the retention rule.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Information about the tags to assign to the retention rule.
    member tags : ::Array(AWS::Rbin::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about the retention rule unlock delay. The unlock delay is
  # the period after which a retention rule can be modified or edited after
  # it has been unlocked by a user with the required permissions. The
  # retention rule can't be modified or deleted during the unlock delay.
  class UnlockDelay
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unlock delay period, measured in the unit specified for
    # **UnlockDelayUnit**.
    member unlock_delay_value : ::Int32, "UnlockDelayValue", required: true

    # **Required.**
    # The unit of time in which to measure the unlock delay. Currently, the
    # unlock delay can be measured only in days.
    member unlock_delay_unit : (AWS::Rbin::UnlockDelayUnit | ::String), "UnlockDelayUnit", converter: AWS::Rbin::Converters::UnlockDelayUnit, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rbin::UnlockDelayUnit, UnlockDelayUnit,
    {Days, "DAYS", ""},
  )

  class UnlockRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class UnlockRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier"

    # The retention rule description.
    member description : ::String, "Description"

    # The resource type retained by the retention rule.
    member resource_type : (AWS::Rbin::ResourceType | ::String), "ResourceType", converter: AWS::Rbin::Converters::ResourceType

    member retention_period : AWS::Rbin::RetentionPeriod, "RetentionPeriod"

    # [Tag-level retention rules only] Information about the resource tags
    # used to identify resources that are retained by the retention rule.
    member resource_tags : ::Array(AWS::Rbin::ResourceTag), "ResourceTags"

    # The state of the retention rule. Only retention rules that are in the
    # `available` state retain resources.
    member status : (AWS::Rbin::RuleStatus | ::String), "Status", converter: AWS::Rbin::Converters::RuleStatus

    # Information about the retention rule lock configuration.
    member lock_configuration : AWS::Rbin::LockConfiguration, "LockConfiguration"

    # [Region-level retention rules only] The lock state for the retention
    # rule.
    #
    # - `locked` - The retention rule is locked and can't be modified or
    #   deleted.
    # - `pending_unlock` - The retention rule has been unlocked but it is
    #   still within the unlock delay period. The retention rule can be
    #   modified or deleted only after the unlock delay period has expired.
    # - `unlocked` - The retention rule is unlocked and it can be modified
    #   or deleted by any user with the required permissions.
    # - `null` - The retention rule has never been locked. Once a retention
    #   rule has been locked, it can transition between the `locked` and
    #   `unlocked` states only; it can never transition back to `null`.
    member lock_state : (AWS::Rbin::LockState | ::String), "LockState", converter: AWS::Rbin::Converters::LockState

    # The date and time at which the unlock delay is set to expire. Only
    # returned for retention rules that have been unlocked and that are
    # still within the unlock delay period.
    member lock_end_time : ::Time, "LockEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the retention rule.
    member rule_arn : ::String, "RuleArn"

    # [Region-level retention rules only] Information about the exclusion
    # tags used to identify resources that are to be excluded, or ignored,
    # by the retention rule.
    member exclude_resource_tags : ::Array(AWS::Rbin::ResourceTag), "ExcludeResourceTags"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the retention rule.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys of the tags to unassign. All tags that have the specified
    # tag key are unassigned.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # Information about the retention period for which the retention rule is
    # to retain resources.
    member retention_period : AWS::Rbin::RetentionPeriod, "RetentionPeriod"

    # The retention rule description.
    member description : ::String, "Description"

    # **Note:**
    #
    # This parameter is currently not supported. You can't update a
    # retention rule's resource type after creation.
    member resource_type : (AWS::Rbin::ResourceType | ::String), "ResourceType", converter: AWS::Rbin::Converters::ResourceType

    # [Tag-level retention rules only] Specifies the resource tags to use to
    # identify resources that are to be retained by a tag-level retention
    # rule. For tag-level retention rules, only deleted resources, of the
    # specified resource type, that have one or more of the specified tag
    # key and value pairs are retained. If a resource is deleted, but it
    # does not have any of the specified tag key and value pairs, it is
    # immediately deleted without being retained by the retention rule.
    #
    # You can add the same tag key and value pair to a maximum or five
    # retention rules.
    #
    # To create a Region-level retention rule, omit this parameter. A
    # Region-level retention rule does not have any resource tags specified.
    # It retains all deleted resources of the specified resource type in the
    # Region in which the rule is created, even if the resources are not
    # tagged.
    member resource_tags : ::Array(AWS::Rbin::ResourceTag), "ResourceTags"

    # [Region-level retention rules only] Specifies the exclusion tags to
    # use to identify resources that are to be excluded, or ignored, by a
    # Region-level retention rule. Resources that have any of these tags are
    # not retained by the retention rule upon deletion.
    #
    # You can't specify exclusion tags for tag-level retention rules.
    member exclude_resource_tags : ::Array(AWS::Rbin::ResourceTag), "ExcludeResourceTags"

    define_shape_methods
  end

  class UpdateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the retention rule.
    member identifier : ::String, "Identifier"

    member retention_period : AWS::Rbin::RetentionPeriod, "RetentionPeriod"

    # The retention rule description.
    member description : ::String, "Description"

    # The resource type retained by the retention rule.
    member resource_type : (AWS::Rbin::ResourceType | ::String), "ResourceType", converter: AWS::Rbin::Converters::ResourceType

    # [Tag-level retention rules only] Information about the resource tags
    # used to identify resources that are retained by the retention rule.
    member resource_tags : ::Array(AWS::Rbin::ResourceTag), "ResourceTags"

    # The state of the retention rule. Only retention rules that are in the
    # `available` state retain resources.
    member status : (AWS::Rbin::RuleStatus | ::String), "Status", converter: AWS::Rbin::Converters::RuleStatus

    # [Region-level retention rules only] The lock state for the retention
    # rule.
    #
    # - `locked` - The retention rule is locked and can't be modified or
    #   deleted.
    # - `pending_unlock` - The retention rule has been unlocked but it is
    #   still within the unlock delay period. The retention rule can be
    #   modified or deleted only after the unlock delay period has expired.
    # - `unlocked` - The retention rule is unlocked and it can be modified
    #   or deleted by any user with the required permissions.
    # - `null` - The retention rule has never been locked. Once a retention
    #   rule has been locked, it can transition between the `locked` and
    #   `unlocked` states only; it can never transition back to `null`.
    member lock_state : (AWS::Rbin::LockState | ::String), "LockState", converter: AWS::Rbin::Converters::LockState

    # The date and time at which the unlock delay is set to expire. Only
    # returned for retention rules that have been unlocked and that are
    # still within the unlock delay period.
    member lock_end_time : ::Time, "LockEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the retention rule.
    member rule_arn : ::String, "RuleArn"

    # [Region-level retention rules only] Information about the exclusion
    # tags used to identify resources that are to be excluded, or ignored,
    # by the retention rule.
    member exclude_resource_tags : ::Array(AWS::Rbin::ResourceTag), "ExcludeResourceTags"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::Rbin::ValidationExceptionReason | ::String), "Reason", converter: AWS::Rbin::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # One or more of the parameters in the request is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Rbin::ValidationExceptionReason, ValidationExceptionReason,
    {InvalidPageToken, "INVALID_PAGE_TOKEN", ""},
    {InvalidParameterValue, "INVALID_PARAMETER_VALUE", ""},
  )
end
