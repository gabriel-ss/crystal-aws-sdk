require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ComputeOptimizerAutomation
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Contains information about an Amazon Web Services account's enrollment
  # and association status with Compute Optimizer Automation.
  class AccountInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Amazon Web Services account.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The enrollment status of the account: Active, Inactive, Pending, or
    # Failed.
    member status : (AWS::ComputeOptimizerAutomation::EnrollmentStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::EnrollmentStatus, required: true

    # **Required.**
    # Specifies whether the management account can create Automation rules
    # that implement optimization actions for this account.
    member organization_rule_mode : (AWS::ComputeOptimizerAutomation::OrganizationRuleMode | ::String), "organizationRuleMode", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationRuleMode, required: true

    # **Required.**
    # The timestamp when the account's Automation enrollment status was last
    # updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Information about the source of the account's effective organization
    # rule mode.
    member organization_rule_mode_source : AWS::ComputeOptimizerAutomation::OrganizationRuleModeSource, "organizationRuleModeSource"

    # The reason for the current Automation enrollment status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  class AssociateAccountsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IDs of the member accounts to associate. You can specify up to 50
    # account IDs.
    member account_ids : ::Array(::String), "accountIds", required: true

    # A unique identifier to ensure idempotency of the request. Valid for 30
    # minutes after creation.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateAccountsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IDs of the member accounts that were successfully associated.
    member account_ids : ::Array(::String), "accountIds"

    # Any errors that occurred during the association process.
    member errors : ::Array(::String), "errors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::AutoEnrollMemberAccounts, AutoEnrollMemberAccounts,
    {All, "All", ""},
    {None, "None", ""},
  )

  # Contains information about an automation event.
  class AutomationEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the automation event.
    member event_id : ::String, "eventId"

    # A description of the automation event.
    member event_description : ::String, "eventDescription"

    # The type of automation event.
    member event_type : (AWS::ComputeOptimizerAutomation::EventType | ::String), "eventType", converter: AWS::ComputeOptimizerAutomation::Converters::EventType

    # The current status of the automation event.
    member event_status : (AWS::ComputeOptimizerAutomation::EventStatus | ::String), "eventStatus", converter: AWS::ComputeOptimizerAutomation::Converters::EventStatus

    # The reason for the current event status.
    member event_status_reason : ::String, "eventStatusReason"

    # The Amazon Resource Name (ARN) of the resource affected by the
    # automation event.
    member resource_arn : ::String, "resourceArn"

    # The ID of the resource affected by the automation event.
    member resource_id : ::String, "resourceId"

    # The ID of the recommended action associated with this automation
    # event.
    member recommended_action_id : ::String, "recommendedActionId"

    # The Amazon Web Services account ID associated with the automation
    # event.
    member account_id : ::String, "accountId"

    # The Amazon Web Services Region where the automation event occurred.
    member region : ::String, "region"

    # The ID of the automation rule that triggered this event.
    member rule_id : ::String, "ruleId"

    # The type of resource affected by the automation event.
    member resource_type : (AWS::ComputeOptimizerAutomation::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizerAutomation::Converters::ResourceType

    # The timestamp when the automation event was created.
    member created_timestamp : ::Time, "createdTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the automation event completed.
    member completed_timestamp : ::Time, "completedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The estimated monthly cost savings associated with this automation
    # event.
    member estimated_monthly_savings : AWS::ComputeOptimizerAutomation::EstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # A filter to apply when listing automation events.
  class AutomationEventFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the filter to apply.
    member name : (AWS::ComputeOptimizerAutomation::AutomationEventFilterName | ::String), "name", converter: AWS::ComputeOptimizerAutomation::Converters::AutomationEventFilterName, required: true

    # **Required.**
    # The values to use for the specified filter. For the `ResourceType`,
    # `EventType`, and `EventStatus` filters, the value that you specify
    # must exactly match the corresponding field of the automation event,
    # including case. For example, specify `Complete`, not `complete`.
    # Wildcards aren't supported. An asterisk (`*`) or a question mark (`?`)
    # in a value matches only that literal character.
    #
    # Valid values for the `EventStatus` filter are `Ready`, `InProgress`,
    # `Complete`, `Failed`, `Cancelled`, `RollbackReady`,
    # `RollbackInProgress`, `RollbackComplete`, and `RollbackFailed`.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::AutomationEventFilterName, AutomationEventFilterName,
    {AccountId, "AccountId", ""},
    {ResourceType, "ResourceType", ""},
    {EventType, "EventType", ""},
    {EventStatus, "EventStatus", ""},
  )

  # Contains information about a step in an automation event.
  class AutomationEventStep
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the automation event this step belongs to.
    member event_id : ::String, "eventId"

    # The unique identifier for this step.
    member step_id : ::String, "stepId"

    # The type of step.
    member step_type : (AWS::ComputeOptimizerAutomation::StepType | ::String), "stepType", converter: AWS::ComputeOptimizerAutomation::Converters::StepType

    # The current status of the step.
    member step_status : (AWS::ComputeOptimizerAutomation::StepStatus | ::String), "stepStatus", converter: AWS::ComputeOptimizerAutomation::Converters::StepStatus

    # The unique identifier of the resource being acted upon in this step.
    member resource_id : ::String, "resourceId"

    # The timestamp when this automation event step started execution.
    member start_timestamp : ::Time, "startTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when this automation event step completed execution.
    member completed_timestamp : ::Time, "completedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    member estimated_monthly_savings : AWS::ComputeOptimizerAutomation::EstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # A summary of automation events grouped by specified dimensions.
  class AutomationEventSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The key identifier for this summary grouping.
    member key : ::String, "key"

    # The dimensions used to group this summary, such as event status.
    member dimensions : ::Array(AWS::ComputeOptimizerAutomation::SummaryDimension), "dimensions"

    # The time period covered by this summary, with inclusive start time and
    # exclusive end time.
    member time_period : AWS::ComputeOptimizerAutomation::TimePeriod, "timePeriod"

    # The aggregated totals for this summary, including event count and
    # estimated savings.
    member total : AWS::ComputeOptimizerAutomation::SummaryTotals, "total"

    define_shape_methods
  end

  # Represents a complete automation rule configuration including criteria,
  # schedule, and execution settings.
  class AutomationRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the automation rule.
    member rule_arn : ::String, "ruleArn"

    # The unique identifier of the automation rule.
    member rule_id : ::String, "ruleId"

    # The name of the automation rule.
    member name : ::String, "name"

    # A description of the automation rule.
    member description : ::String, "description"

    # The type of automation rule (OrganizationRule or AccountRule).
    member rule_type : (AWS::ComputeOptimizerAutomation::RuleType | ::String), "ruleType", converter: AWS::ComputeOptimizerAutomation::Converters::RuleType

    # The revision number of the automation rule.
    member rule_revision : ::Int64, "ruleRevision"

    # The 12-digit Amazon Web Services account ID that owns this automation
    # rule.
    member account_id : ::String, "accountId"

    # Configuration settings for organization-wide rules.
    member organization_configuration : AWS::ComputeOptimizerAutomation::OrganizationConfiguration, "organizationConfiguration"

    # A string representation of a decimal number between 0 and 1 (having up
    # to 30 digits after the decimal point) that determines the priority of
    # the rule. When multiple rules match the same recommended action,
    # Compute Optimizer assigns the action to the rule with the lowest
    # priority value (highest priority), even if that rule is scheduled to
    # run later than other matching rules.
    member priority : ::String, "priority"

    # List of recommended action types that this rule can execute.
    member recommended_action_types : ::Array((AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String)), "recommendedActionTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType)

    # The schedule configuration for when the automation rule should
    # execute.
    member schedule : AWS::ComputeOptimizerAutomation::Schedule, "schedule"

    # The current status of the automation rule (Active or Inactive).
    member status : (AWS::ComputeOptimizerAutomation::RuleStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::RuleStatus

    # The timestamp when the automation rule was created.
    member created_timestamp : ::Time, "createdTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the automation rule was last updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::AutomationRuleFilterName, AutomationRuleFilterName,
    {Name, "Name", ""},
    {RecommendedActionType, "RecommendedActionType", ""},
    {Status, "Status", ""},
    {RuleType, "RuleType", ""},
    {OrganizationConfigurationRuleApplyOrder, "OrganizationConfigurationRuleApplyOrder", ""},
    {AccountId, "AccountId", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::ComparisonOperator, ComparisonOperator,
    {StringEquals, "StringEquals", ""},
    {StringNotEquals, "StringNotEquals", ""},
    {StringEqualsIgnoreCase, "StringEqualsIgnoreCase", ""},
    {StringNotEqualsIgnoreCase, "StringNotEqualsIgnoreCase", ""},
    {StringLike, "StringLike", ""},
    {StringNotLike, "StringNotLike", ""},
    {NumericEquals, "NumericEquals", ""},
    {NumericNotEquals, "NumericNotEquals", ""},
    {NumericLessThan, "NumericLessThan", ""},
    {NumericLessThanEquals, "NumericLessThanEquals", ""},
    {NumericGreaterThan, "NumericGreaterThan", ""},
    {NumericGreaterThanEquals, "NumericGreaterThanEquals", ""},
    {StringEqualsIfExists, "StringEqualsIfExists", ""},
    {StringNotEqualsIfExists, "StringNotEqualsIfExists", ""},
    {StringEqualsIgnoreCaseIfExists, "StringEqualsIgnoreCaseIfExists", ""},
    {StringNotEqualsIgnoreCaseIfExists, "StringNotEqualsIgnoreCaseIfExists", ""},
    {StringLikeIfExists, "StringLikeIfExists", ""},
    {StringNotLikeIfExists, "StringNotLikeIfExists", ""},
    {NumericEqualsIfExists, "NumericEqualsIfExists", ""},
    {NumericNotEqualsIfExists, "NumericNotEqualsIfExists", ""},
    {NumericLessThanIfExists, "NumericLessThanIfExists", ""},
    {NumericLessThanEqualsIfExists, "NumericLessThanEqualsIfExists", ""},
    {NumericGreaterThanIfExists, "NumericGreaterThanIfExists", ""},
    {NumericGreaterThanEqualsIfExists, "NumericGreaterThanEqualsIfExists", ""},
  )

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with a concurrent change to the same resource.
  # Retry the request.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateAutomationRuleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the automation rule.
    member name : ::String, "name", required: true

    # A description of the automation rule.
    member description : ::String, "description"

    # **Required.**
    # The type of rule.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can set the
    # ruleType to be OrganizationRule.
    member rule_type : (AWS::ComputeOptimizerAutomation::RuleType | ::String), "ruleType", converter: AWS::ComputeOptimizerAutomation::Converters::RuleType, required: true

    # Configuration for organization-level rules. Required for
    # OrganizationRule type.
    member organization_configuration : AWS::ComputeOptimizerAutomation::OrganizationConfiguration, "organizationConfiguration"

    # A string representation of a decimal number between 0 and 1 (having up
    # to 30 digits after the decimal point) that determines the priority of
    # the rule. When multiple rules match the same recommended action,
    # Compute Optimizer assigns the action to the rule with the lowest
    # priority value (highest priority), even if that rule is scheduled to
    # run later than other matching rules.
    member priority : ::String, "priority"

    # **Required.**
    # The types of recommended actions this rule will automate.
    member recommended_action_types : ::Array((AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String)), "recommendedActionTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType), required: true

    # A set of conditions that specify which recommended action qualify for
    # implementation. When a rule is active and a recommended action matches
    # these criteria, Compute Optimizer implements the action at the
    # scheduled run time.
    member criteria : AWS::ComputeOptimizerAutomation::Criteria, "criteria"

    # **Required.**
    # The schedule for when the rule should run.
    member schedule : AWS::ComputeOptimizerAutomation::Schedule, "schedule", required: true

    # **Required.**
    # The status of the rule
    member status : (AWS::ComputeOptimizerAutomation::RuleStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::RuleStatus, required: true

    # The tags to associate with the rule.
    member tags : ::Array(AWS::ComputeOptimizerAutomation::Tag), "tags"

    # A unique identifier to ensure idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAutomationRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the created rule.
    member rule_arn : ::String, "ruleArn"

    # The unique identifier of the created rule.
    member rule_id : ::String, "ruleId"

    # The name of the automation rule. Must be 1-128 characters long and
    # contain only alphanumeric characters, underscores, and hyphens.
    member name : ::String, "name"

    # A description of the automation rule. Can be up to 1024 characters
    # long and contain alphanumeric characters, underscores, hyphens,
    # spaces, and certain special characters.
    member description : ::String, "description"

    # The type of automation rule. Can be either OrganizationRule for
    # organization-wide rules or AccountRule for account-specific rules.
    member rule_type : (AWS::ComputeOptimizerAutomation::RuleType | ::String), "ruleType", converter: AWS::ComputeOptimizerAutomation::Converters::RuleType

    # The revision number of the automation rule. This is incremented each
    # time the rule is updated.
    member rule_revision : ::Int64, "ruleRevision"

    # Configuration settings for organization-wide rules, including rule
    # application order and target account IDs.
    member organization_configuration : AWS::ComputeOptimizerAutomation::OrganizationConfiguration, "organizationConfiguration"

    # The priority level of the automation rule, used to determine execution
    # order when multiple rules apply to the same resource.
    member priority : ::String, "priority"

    # List of recommended action types that this rule can execute, such as
    # SnapshotAndDeleteUnattachedEbsVolume or UpgradeEbsVolumeType.
    member recommended_action_types : ::Array((AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String)), "recommendedActionTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType)

    member criteria : AWS::ComputeOptimizerAutomation::Criteria, "criteria"

    # The schedule configuration for when the automation rule should
    # execute, including cron expression, timezone, and execution window.
    member schedule : AWS::ComputeOptimizerAutomation::Schedule, "schedule"

    # The current status of the automation rule. Can be Active or Inactive.
    member status : (AWS::ComputeOptimizerAutomation::RuleStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::RuleStatus

    # A list of key-value pairs used to categorize and organize the
    # automation rule. Maximum of 200 tags allowed.
    member tags : ::Array(AWS::ComputeOptimizerAutomation::Tag), "tags"

    # The timestamp when the automation rule was created.
    member created_timestamp : ::Time, "createdTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A set of conditions that specify which recommended action qualify for
  # implementation. When a rule is active and a recommended action matches
  # these criteria, Compute Optimizer implements the action at the scheduled
  # run time. You can specify up to 20 conditions per filter criteria and 20
  # values per condition.
  class Criteria
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter criteria for Amazon Web Services regions where resources must
    # be located.
    member region : ::Array(AWS::ComputeOptimizerAutomation::StringCriteriaCondition), "region"

    # Filter criteria for specific resource ARNs to include or exclude.
    member resource_arn : ::Array(AWS::ComputeOptimizerAutomation::StringCriteriaCondition), "resourceArn"

    # Filter criteria for EBS volume types, such as gp2, gp3, io1, io2, st1,
    # or sc1.
    member ebs_volume_type : ::Array(AWS::ComputeOptimizerAutomation::StringCriteriaCondition), "ebsVolumeType"

    # Filter criteria for EBS volume sizes in gibibytes (GiB).
    member ebs_volume_size_in_gib : ::Array(AWS::ComputeOptimizerAutomation::IntegerCriteriaCondition), "ebsVolumeSizeInGib"

    # Filter criteria for estimated monthly cost savings from the
    # recommended action.
    member estimated_monthly_savings : ::Array(AWS::ComputeOptimizerAutomation::DoubleCriteriaCondition), "estimatedMonthlySavings"

    # Filter criteria for resource tags, allowing filtering by tag key and
    # value combinations.
    member resource_tag : ::Array(AWS::ComputeOptimizerAutomation::ResourceTagsCriteriaCondition), "resourceTag"

    # Filter criteria for the lookback period in days used to analyze
    # resource utilization.
    member look_back_period_in_days : ::Array(AWS::ComputeOptimizerAutomation::IntegerCriteriaCondition), "lookBackPeriodInDays"

    # Filter criteria indicating whether the recommended action requires a
    # resource restart. Valid values are `true` and `false`. Values are
    # case-sensitive unless you use an `IgnoreCase` comparison operator. For
    # example, `StringEquals` with the value `False` matches no recommended
    # actions.
    member restart_needed : ::Array(AWS::ComputeOptimizerAutomation::StringCriteriaCondition), "restartNeeded"

    define_shape_methods
  end

  class DeleteAutomationRuleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the rule to delete.
    member rule_arn : ::String, "ruleArn", required: true

    # **Required.**
    # The revision number of the rule to delete.
    member rule_revision : ::Int64, "ruleRevision", required: true

    # A unique identifier to ensure idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAutomationRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteOrganizationEnrollmentConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The account, organizational unit (OU), or organization root whose
    # organization enrollment configuration you want to delete.
    member target : AWS::ComputeOptimizerAutomation::OrganizationTarget::Type, "target", converter: AWS::ComputeOptimizerAutomation::OrganizationTarget, required: true

    # **Required.**
    # The organization enrollment configuration types to delete from the
    # target.
    member configuration_types : ::Array((AWS::ComputeOptimizerAutomation::OrganizationEnrollmentConfigurationType | ::String)), "configurationTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::OrganizationEnrollmentConfigurationType), required: true

    # A unique identifier to ensure idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteOrganizationEnrollmentConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateAccountsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IDs of the member accounts to disassociate.
    member account_ids : ::Array(::String), "accountIds", required: true

    # A unique identifier to ensure idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateAccountsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IDs of the member accounts that were successfully disassociated.
    member account_ids : ::Array(::String), "accountIds"

    # Any errors that occurred during the disassociation process.
    member errors : ::Array(::String), "errors"

    define_shape_methods
  end

  # Defines a condition for filtering based on double/floating-point numeric
  # values with comparison operators.
  class DoubleCriteriaCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The comparison operator used to evaluate the attribute against the
    # specified values. Only operators that begin with `Numeric` are valid.
    # Any other operator returns an `InvalidParameterValueException`.
    member comparison : (AWS::ComputeOptimizerAutomation::ComparisonOperator | ::String), "comparison", converter: AWS::ComputeOptimizerAutomation::Converters::ComparisonOperator

    # The list of double values to compare against using the specified
    # comparison operator.
    member values : ::Array(::Float64), "values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  # Represents an Amazon EBS volume with its configuration and snapshot
  # usage information.
  class EbsVolume
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration details of the EBS volume, including type, size,
    # IOPS, and throughput.
    member configuration : AWS::ComputeOptimizerAutomation::EbsVolumeConfiguration, "configuration"

    define_shape_methods
  end

  # Configuration details for an Amazon EBS volume.
  class EbsVolumeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The EBS volume type, such as gp2, gp3, io1, io2, st1, or sc1.
    member type_ : ::String, "type"

    # The size of the EBS volume in gibibytes (GiB).
    member size_in_gib : ::Int32, "sizeInGib"

    # The number of I/O operations per second (IOPS) provisioned for the
    # volume.
    member iops : ::Int32, "iops"

    # The throughput in MiB/s provisioned for the volume (applicable to gp3,
    # io1, and io2bx volumes).
    member throughput : ::Int32, "throughput"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::EnrollmentStatus, EnrollmentStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
    {Pending, "Pending", ""},
    {Failed, "Failed", ""},
  )

  # Contains information about estimated monthly cost savings.
  class EstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The currency of the estimated savings.
    member currency : ::String, "currency", required: true

    # **Required.**
    # The estimated monthly savings before applying any discounts.
    member before_discount_savings : ::Float64, "beforeDiscountSavings", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The estimated monthly savings after applying any discounts.
    member after_discount_savings : ::Float64, "afterDiscountSavings", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The mode used to calculate savings, either BeforeDiscount or
    # AfterDiscount.
    member savings_estimation_mode : (AWS::ComputeOptimizerAutomation::SavingsEstimationMode | ::String), "savingsEstimationMode", converter: AWS::ComputeOptimizerAutomation::Converters::SavingsEstimationMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::EventStatus, EventStatus,
    {Ready, "Ready", ""},
    {InProgress, "InProgress", ""},
    {Complete, "Complete", ""},
    {Failed, "Failed", ""},
    {Cancelled, "Cancelled", ""},
    {RollbackReady, "RollbackReady", ""},
    {RollbackInProgress, "RollbackInProgress", ""},
    {RollbackComplete, "RollbackComplete", ""},
    {RollbackFailed, "RollbackFailed", ""},
  )

  # Event type enumeration
  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::EventType, EventType,
    {SnapshotAndDeleteUnattachedEbsVolume, "SnapshotAndDeleteUnattachedEbsVolume", ""},
    {UpgradeEbsVolumeType, "UpgradeEbsVolumeType", ""},
  )

  # A filter used to narrow down results based on specific criteria.
  class Filter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the filter field to apply.
    member name : (AWS::ComputeOptimizerAutomation::AutomationRuleFilterName | ::String), "name", converter: AWS::ComputeOptimizerAutomation::Converters::AutomationRuleFilterName, required: true

    # **Required.**
    # The list of values to filter by for the specified filter field.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # You are not authorized to perform this action.
  class ForbiddenException < ServiceError
    cbor_error ForbiddenExceptionPayload, message: message
  end

  class GetAutomationEventRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the automation event to retrieve.
    member event_id : ::String, "eventId", required: true

    define_shape_methods
  end

  class GetAutomationEventResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the automation event to retrieve.
    member event_id : ::String, "eventId"

    # A description of the automation event.
    member event_description : ::String, "eventDescription"

    # The type of automation event.
    member event_type : (AWS::ComputeOptimizerAutomation::EventType | ::String), "eventType", converter: AWS::ComputeOptimizerAutomation::Converters::EventType

    # The current status of the automation event.
    member event_status : (AWS::ComputeOptimizerAutomation::EventStatus | ::String), "eventStatus", converter: AWS::ComputeOptimizerAutomation::Converters::EventStatus

    # The reason for the current event status.
    member event_status_reason : ::String, "eventStatusReason"

    # The Amazon Resource Name (ARN) of the resource affected by the
    # automation event.
    member resource_arn : ::String, "resourceArn"

    # The ID of the resource affected by the automation event.
    member resource_id : ::String, "resourceId"

    # The ID of the recommended action associated with this automation
    # event.
    member recommended_action_id : ::String, "recommendedActionId"

    # The Amazon Web Services account ID associated with the automation
    # event.
    member account_id : ::String, "accountId"

    # The Amazon Web Services Region where the automation event occurred.
    member region : ::String, "region"

    # The ID of the automation rule that triggered this event.
    member rule_id : ::String, "ruleId"

    # The type of resource affected by the automation event.
    member resource_type : (AWS::ComputeOptimizerAutomation::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizerAutomation::Converters::ResourceType

    # The timestamp when the automation event was created.
    member created_timestamp : ::Time, "createdTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the automation event completed.
    member completed_timestamp : ::Time, "completedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    member estimated_monthly_savings : AWS::ComputeOptimizerAutomation::EstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  class GetAutomationRuleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the rule to retrieve.
    member rule_arn : ::String, "ruleArn", required: true

    define_shape_methods
  end

  class GetAutomationRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the automation rule.
    member rule_arn : ::String, "ruleArn"

    # The unique identifier of the automation rule.
    member rule_id : ::String, "ruleId"

    # The name of the automation rule.
    member name : ::String, "name"

    # A description of the automation rule.
    member description : ::String, "description"

    # The type of automation rule.
    member rule_type : (AWS::ComputeOptimizerAutomation::RuleType | ::String), "ruleType", converter: AWS::ComputeOptimizerAutomation::Converters::RuleType

    # The revision number of the automation rule.
    member rule_revision : ::Int64, "ruleRevision"

    # The 12-digit Amazon Web Services account ID that owns this automation
    # rule.
    member account_id : ::String, "accountId"

    member organization_configuration : AWS::ComputeOptimizerAutomation::OrganizationConfiguration, "organizationConfiguration"

    # A string representation of a decimal number between 0 and 1 (having up
    # to 30 digits after the decimal point) that determines the priority of
    # the rule.
    member priority : ::String, "priority"

    # List of recommended action types that this rule can execute.
    member recommended_action_types : ::Array((AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String)), "recommendedActionTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType)

    member criteria : AWS::ComputeOptimizerAutomation::Criteria, "criteria"

    member schedule : AWS::ComputeOptimizerAutomation::Schedule, "schedule"

    # The current status of the automation rule (Active or Inactive).
    member status : (AWS::ComputeOptimizerAutomation::RuleStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::RuleStatus

    # The tags associated with the automation rule.
    member tags : ::Array(AWS::ComputeOptimizerAutomation::Tag), "tags"

    # The timestamp when the automation rule was created.
    member created_timestamp : ::Time, "createdTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the automation rule was last updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetEnrollmentConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetEnrollmentConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The current enrollment status.
    member status : (AWS::ComputeOptimizerAutomation::EnrollmentStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::EnrollmentStatus, required: true

    # The reason for the current enrollment status.
    member status_reason : ::String, "statusReason"

    # Specifies whether the management account can create Automation rules
    # that implement optimization actions for this account.
    member organization_rule_mode : (AWS::ComputeOptimizerAutomation::OrganizationRuleMode | ::String), "organizationRuleMode", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationRuleMode

    # The timestamp of the last update to the enrollment configuration.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether an organization enrollment configuration on your
    # account, or inherited from a parent OU or the organization root,
    # enables Automation for your member account. Associations made using
    # `AssociateAccounts` don't affect this status. This field is returned
    # for organization member accounts, including delegated administrators.
    # It's omitted for management accounts and accounts that aren't in an
    # organization.
    member organization_enrollment_configuration_status : (AWS::ComputeOptimizerAutomation::OrganizationEnrollmentConfigurationStatus | ::String), "organizationEnrollmentConfigurationStatus", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationEnrollmentConfigurationStatus

    define_shape_methods
  end

  struct IdempotencyTokenInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified client token is already in use.
  class IdempotencyTokenInUseException < ServiceError
    cbor_error IdempotencyTokenInUseExceptionPayload, message: message
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception thrown when the same client token is used with different
  # parameters, indicating a mismatch in idempotent request parameters.
  class IdempotentParameterMismatchException < ServiceError
    cbor_error IdempotentParameterMismatchExceptionPayload, message: message
  end

  # Defines a condition for filtering based on integer values with
  # comparison operators.
  class IntegerCriteriaCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The comparison operator used to evaluate the attribute against the
    # specified values. Only operators that begin with `Numeric` are valid.
    # Any other operator returns an `InvalidParameterValueException`.
    member comparison : (AWS::ComputeOptimizerAutomation::ComparisonOperator | ::String), "comparison", converter: AWS::ComputeOptimizerAutomation::Converters::ComparisonOperator

    # The list of integer values to compare against using the specified
    # comparison operator.
    member values : ::Array(::Int32), "values"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error occurred while processing the request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  struct InvalidParameterValueExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more parameter values are not valid.
  class InvalidParameterValueException < ServiceError
    cbor_error InvalidParameterValueExceptionPayload, message: message
  end

  class ListAccountsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAccountsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of accounts in your organization enrolled in Compute
    # Optimizer
    member accounts : ::Array(AWS::ComputeOptimizerAutomation::AccountInfo), "accounts", required: true

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationEventStepsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the automation event.
    member event_id : ::String, "eventId", required: true

    # The maximum number of automation event steps to return in a single
    # response. If you don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults"

    # A token used for pagination to retrieve the next set of results when
    # the response is truncated.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationEventStepsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of steps for the specified automation event.
    member automation_event_steps : ::Array(AWS::ComputeOptimizerAutomation::AutomationEventStep), "automationEventSteps"

    # A token used for pagination. If present, indicates there are more
    # results available and can be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationEventSummariesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filters to apply to the list of automation event summaries.
    member filters : ::Array(AWS::ComputeOptimizerAutomation::AutomationEventFilter), "filters"

    # The organizational unit (OU) or organization root IDs to use to filter
    # the results. The response includes event summaries for accounts in the
    # specified OUs and their child OUs. Only the management account or a
    # delegated administrator can specify this parameter.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The start date for filtering automation event summaries, inclusive.
    # Events created on or after this date will be included.
    member start_date_inclusive : ::String, "startDateInclusive"

    # The end date for filtering automation event summaries, exclusive.
    # Events created before this date will be included.
    member end_date_exclusive : ::String, "endDateExclusive"

    # The maximum number of automation event summaries to return in a single
    # response. If you don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults"

    # A token used for pagination to retrieve the next set of results when
    # the response is truncated.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationEventSummariesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of automation event summaries that match the specified
    # criteria.
    member automation_event_summaries : ::Array(AWS::ComputeOptimizerAutomation::AutomationEventSummary), "automationEventSummaries"

    # A token used for pagination. If present, indicates there are more
    # results available and can be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationEventsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filters to apply to the list of automation events.
    member filters : ::Array(AWS::ComputeOptimizerAutomation::AutomationEventFilter), "filters"

    # The organizational unit (OU) or organization root IDs to use to filter
    # the results. The response includes events for accounts in the
    # specified OUs and their child OUs. Only the management account or a
    # delegated administrator can specify this parameter.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The start of the time range to query for events.
    member start_time_inclusive : ::Time, "startTimeInclusive", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time range to query for events.
    member end_time_exclusive : ::Time, "endTimeExclusive", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of automation events to return in a single
    # response. If you don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of automation events that match the specified criteria.
    member automation_events : ::Array(AWS::ComputeOptimizerAutomation::AutomationEvent), "automationEvents"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationRulePreviewRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of rule.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can set the
    # ruleType to be OrganizationRule.
    member rule_type : (AWS::ComputeOptimizerAutomation::RuleType | ::String), "ruleType", converter: AWS::ComputeOptimizerAutomation::Converters::RuleType, required: true

    # The organizational scope for the rule preview. This parameter is
    # required when `ruleType` is `OrganizationRule`. Don't specify it when
    # `ruleType` is `AccountRule`.
    member organization_scope : AWS::ComputeOptimizerAutomation::OrganizationScope, "organizationScope"

    # **Required.**
    # The types of recommended actions to include in the preview.
    member recommended_action_types : ::Array((AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String)), "recommendedActionTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType), required: true

    # A set of conditions that specify which recommended action qualify for
    # implementation. When a rule is active and a recommended action matches
    # these criteria, Compute Optimizer implements the action at the
    # scheduled run time.
    member criteria : AWS::ComputeOptimizerAutomation::Criteria, "criteria"

    # The maximum number of automation rule preview results to return in a
    # single response. If you don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults"

    # A token used for pagination to retrieve the next set of results when
    # the response is truncated.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationRulePreviewResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of actions that would be taken based on the specified
    # criteria.
    member preview_results : ::Array(AWS::ComputeOptimizerAutomation::PreviewResult), "previewResults"

    # A token used for pagination. If present, indicates there are more
    # results available and can be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationRulePreviewSummariesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of rule.
    member rule_type : (AWS::ComputeOptimizerAutomation::RuleType | ::String), "ruleType", converter: AWS::ComputeOptimizerAutomation::Converters::RuleType, required: true

    # The organizational scope for the rule preview. This parameter is
    # required when `ruleType` is `OrganizationRule`. Don't specify it when
    # `ruleType` is `AccountRule`.
    member organization_scope : AWS::ComputeOptimizerAutomation::OrganizationScope, "organizationScope"

    # **Required.**
    # The types of recommended actions to include in the preview.
    member recommended_action_types : ::Array((AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String)), "recommendedActionTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType), required: true

    member criteria : AWS::ComputeOptimizerAutomation::Criteria, "criteria"

    # The maximum number of automation rule preview summaries to return in a
    # single response. If you don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults"

    # A token used for pagination to retrieve the next set of results when
    # the response is truncated.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationRulePreviewSummariesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of automation rule preview summaries that match the specified
    # criteria.
    member preview_result_summaries : ::Array(AWS::ComputeOptimizerAutomation::PreviewResultSummary), "previewResultSummaries"

    # A token used for pagination. If present, indicates there are more
    # results available and can be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filters to apply to the list of automation rules.
    member filters : ::Array(AWS::ComputeOptimizerAutomation::Filter), "filters"

    # The maximum number of automation rules to return in a single response.
    # If you don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults"

    # A token used for pagination to retrieve the next set of results when
    # the response is truncated.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomationRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of automation rules that match the specified criteria.
    member automation_rules : ::Array(AWS::ComputeOptimizerAutomation::AutomationRule), "automationRules"

    # A token used for pagination. If present, indicates there are more
    # results available and can be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOrganizationEnrollmentConfigurationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The target type to use to filter the results. If you specify
    # `OrganizationalUnit`, the results also include configurations stored
    # on the organization root. If you don't specify a target type, the
    # operation returns configurations for every target type.
    member target_type : (AWS::ComputeOptimizerAutomation::OrganizationTargetType | ::String), "targetType", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationTargetType

    # The maximum number of organization enrollment configurations to return
    # in a single response. If you don't specify a value, the default is
    # 1,000.
    member max_results : ::Int32, "maxResults"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOrganizationEnrollmentConfigurationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The organization enrollment configurations stored on each target in
    # this page of results.
    member organization_enrollment_configurations : ::Array(AWS::ComputeOptimizerAutomation::OrganizationEnrollmentConfiguration), "organizationEnrollmentConfigurations", required: true

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOrganizationalUnitsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The organizational unit (OU) or organization root IDs to return. If
    # you don't specify this parameter, the operation returns the
    # organization root and every OU.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The maximum number of organizational units to return in a single
    # response. If you don't specify a value, the default is 1,000.
    member max_results : ::Int32, "maxResults"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOrganizationalUnitsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The organizational units and organization root returned in this page
    # of results, including the organization rule mode that applies to each.
    member organizational_units : ::Array(AWS::ComputeOptimizerAutomation::OrganizationalUnitInfo), "organizationalUnits", required: true

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendedActionSummariesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of filters to apply when retrieving recommended action
    # summaries. Filters can be based on resource type, action type, account
    # ID, and other criteria.
    member filters : ::Array(AWS::ComputeOptimizerAutomation::RecommendedActionFilter), "filters"

    # The organizational unit (OU) or organization root IDs to use to filter
    # the results. The response includes recommended action summaries for
    # accounts in the specified OUs and their child OUs. Only the management
    # account or a delegated administrator can specify this parameter.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The maximum number of recommended action summaries to return in a
    # single response. If you don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults"

    # A token used for pagination to retrieve the next set of results when
    # the response is truncated.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendedActionSummariesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The summary of recommended actions that match the specified criteria.
    member recommended_action_summaries : ::Array(AWS::ComputeOptimizerAutomation::RecommendedActionSummary), "recommendedActionSummaries"

    # A token used for pagination. If present, indicates there are more
    # results available and can be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendedActionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filters to apply to the list of recommended actions.
    member filters : ::Array(AWS::ComputeOptimizerAutomation::RecommendedActionFilter), "filters"

    # The organizational unit (OU) or organization root IDs to use to filter
    # the results. The response includes recommended actions for accounts in
    # the specified OUs and their child OUs. Only the management account or
    # a delegated administrator can specify this parameter.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The maximum number of recommended actions to return in a single
    # response. If you don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults"

    # A token used for pagination to retrieve the next set of results when
    # the response is truncated.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendedActionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of recommended actions that match the specified criteria.
    member recommended_actions : ::Array(AWS::ComputeOptimizerAutomation::RecommendedAction), "recommendedActions"

    # A token used for pagination. If present, indicates there are more
    # results available and can be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource to list tags for.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of tags associated with the specified resource.
    member tags : ::Array(AWS::ComputeOptimizerAutomation::Tag), "tags"

    define_shape_methods
  end

  struct NotManagementAccountExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation can only be performed by an organization's management
  # account or a delegated administrator.
  class NotManagementAccountException < ServiceError
    cbor_error NotManagementAccountExceptionPayload, message: message
  end

  struct OptInRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The account must be opted in to Compute Optimizer Automation before
  # performing this action.
  class OptInRequiredException < ServiceError
    cbor_error OptInRequiredExceptionPayload, message: message
  end

  # Configuration settings that define the scope of an organization-wide
  # automation rule. Each organizational unit (OU) list can contain up to
  # 150 OUs or organization roots, and each account list can contain up to
  # 50 accounts. Each included OU or organization root must have an
  # effective organization rule mode of `AnyAllowed`. Exclusions take
  # precedence over inclusions. An account that is in an included OU and is
  # also excluded is excluded. The rule doesn't apply to the management
  # account when the account is reached through an OU or the organization
  # root.
  class OrganizationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies when organization rules should be applied relative to
    # account rules.
    member rule_apply_order : (AWS::ComputeOptimizerAutomation::RuleApplyOrder | ::String), "ruleApplyOrder", converter: AWS::ComputeOptimizerAutomation::Converters::RuleApplyOrder

    # The specific Amazon Web Services account IDs where the organization
    # rule should be applied. You can specify up to 50 account IDs.
    member account_ids : ::Array(::String), "accountIds"

    # The organizational unit (OU) or organization root IDs to include in
    # the organization rule scope. The rule applies to accounts in the
    # specified OUs and their child OUs. You can specify up to 150 IDs.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The organizational unit (OU) or organization root IDs to exclude from
    # the organization rule scope. The rule doesn't apply to accounts in the
    # specified OUs or their child OUs. You can specify up to 150 IDs.
    member excluded_organizational_unit_ids : ::Array(::String), "excludedOrganizationalUnitIds"

    # The Amazon Web Services account IDs to exclude from the organization
    # rule scope. You can specify up to 50 account IDs. An excluded account
    # remains excluded even if it is in an included OU.
    member excluded_account_ids : ::Array(::String), "excludedAccountIds"

    define_shape_methods
  end

  # An organization enrollment configuration sets the organization rule mode
  # on an account, organizational unit (OU), or the organization root and
  # enables Automation for affected member accounts that have opted in to
  # Compute Optimizer.
  class OrganizationEnrollmentConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the account, organizational unit (OU), or organization root
    # on which the configuration is stored.
    member target_id : ::String, "targetId", required: true

    # **Required.**
    # The type of target on which the configuration is stored.
    member target_type : (AWS::ComputeOptimizerAutomation::OrganizationTargetType | ::String), "targetType", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationTargetType, required: true

    # The organization rule mode set on the target by the organization
    # enrollment configuration.
    member organization_rule_mode : (AWS::ComputeOptimizerAutomation::OrganizationRuleMode | ::String), "organizationRuleMode", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationRuleMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::OrganizationEnrollmentConfigurationStatus, OrganizationEnrollmentConfigurationStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::OrganizationEnrollmentConfigurationType, OrganizationEnrollmentConfigurationType,
    {OrganizationRuleMode, "OrganizationRuleMode", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::OrganizationRuleMode, OrganizationRuleMode,
    {AnyAllowed, "AnyAllowed", ""},
    {NoneAllowed, "NoneAllowed", ""},
  )

  # Information about the source of an effective organization rule mode.
  class OrganizationRuleModeSource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # How the effective organization rule mode is supplied.
    #
    # - `Applied` - An organization enrollment configuration is on this
    #   organizational unit or account.
    # - `Inherited` - The organization enrollment configuration is on the
    #   parent organizational unit or root.
    # - `Direct` - The organization rule mode is set on the account itself,
    #   with no organization enrollment configuration applied.
    # - `Default` - No organization enrollment configuration applies, so the
    #   organization rule mode is None allowed.
    member source_type : (AWS::ComputeOptimizerAutomation::OrganizationRuleModeSourceType | ::String), "sourceType", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationRuleModeSourceType, required: true

    # The ID of the account, organizational unit (OU), or organization root
    # that has the organization enrollment configuration. This field is
    # omitted when `sourceType` is `Direct` or `Default`.
    member source_target_id : ::String, "sourceTargetId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::OrganizationRuleModeSourceType, OrganizationRuleModeSourceType,
    {Applied, "Applied", ""},
    {Inherited, "Inherited", ""},
    {Direct, "Direct", ""},
    {Default, "Default", ""},
  )

  # Defines the scope for organization-level rules when previewing matching
  # actions.
  class OrganizationScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of Amazon Web Services account IDs to include in the organization
    # scope.
    member account_ids : ::Array(::String), "accountIds"

    # The organizational unit (OU) or organization root IDs to include in
    # the preview scope. The preview includes accounts in the specified OUs
    # and their child OUs.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The organizational unit (OU) or organization root IDs to exclude from
    # the preview scope. The preview doesn't include accounts in the
    # specified OUs or their child OUs.
    member excluded_organizational_unit_ids : ::Array(::String), "excludedOrganizationalUnitIds"

    # The Amazon Web Services account IDs to exclude from the preview scope.
    member excluded_account_ids : ::Array(::String), "excludedAccountIds"

    define_shape_methods
  end

  # An account, organizational unit (OU), or organization root to which an
  # organization enrollment configuration applies. The management account
  # can't be specified as an account target.
  module OrganizationTarget
    module Readers
      define_variant_readers(
        {as_account_id, Variants::AccountId, ::String},
        {as_organizational_unit_id, Variants::OrganizationalUnitId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The ID of the member account to target. You can't specify the
      # management account.
      class AccountId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_account_id, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("accountId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The ID of the organizational unit (OU) or organization root to target.
      class OrganizationalUnitId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_organizational_unit_id, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("organizationalUnitId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::AccountId | Variants::OrganizationalUnitId | Unknown

    define_variant_factories(
      {account_id, AccountId, ::String},
      {organizational_unit_id, OrganizationalUnitId, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "accountId"            then Variants::AccountId.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "organizationalUnitId" then Variants::OrganizationalUnitId.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                             (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("OrganizationTarget", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("OrganizationTarget", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::OrganizationTargetType, OrganizationTargetType,
    {Account, "Account", ""},
    {OrganizationalUnit, "OrganizationalUnit", ""},
  )

  # Information about an organizational unit (OU) or the organization root,
  # including whether an applicable organization enrollment configuration
  # enables Automation for member accounts and the effective organization
  # rule mode.
  class OrganizationalUnitInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the organizational unit (OU) or organization root.
    member organizational_unit_id : ::String, "organizationalUnitId", required: true

    # **Required.**
    # Whether an applicable organization enrollment configuration enables
    # Automation for eligible member accounts beneath the organizational
    # unit (OU) or organization root.
    #
    # - `All` - An organization enrollment configuration applies and enables
    #   Automation for affected member accounts, including accounts that
    #   join later. This value applies to configurations with either
    #   `AnyAllowed` or `NoneAllowed`.
    # - `None` - No organization enrollment configuration applies, so
    #   Automation isn't enabled by an organization enrollment
    #   configuration.
    member auto_enroll_member_accounts : (AWS::ComputeOptimizerAutomation::AutoEnrollMemberAccounts | ::String), "autoEnrollMemberAccounts", converter: AWS::ComputeOptimizerAutomation::Converters::AutoEnrollMemberAccounts, required: true

    # **Required.**
    # The effective organization rule mode for the organizational unit or
    # organization root.
    member organization_rule_mode : (AWS::ComputeOptimizerAutomation::OrganizationRuleMode | ::String), "organizationRuleMode", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationRuleMode, required: true

    # **Required.**
    # Information about the source of the effective organization rule mode.
    member organization_rule_mode_source : AWS::ComputeOptimizerAutomation::OrganizationRuleModeSource, "organizationRuleModeSource", required: true

    define_shape_methods
  end

  # Contains the results of previewing an automation rule against available
  # recommendations.
  class PreviewResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the recommended action being previewed.
    member recommended_action_id : ::String, "recommendedActionId"

    # The Amazon Resource Name (ARN) of the resource affected by the
    # recommended action.
    member resource_arn : ::String, "resourceArn"

    # The ID of the resource affected by the recommended action.
    member resource_id : ::String, "resourceId"

    # The Amazon Web Services account ID associated with the resource.
    member account_id : ::String, "accountId"

    # The Amazon Web Services Region where the resource is located.
    member region : ::String, "region"

    # The type of resource being evaluated.
    member resource_type : (AWS::ComputeOptimizerAutomation::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizerAutomation::Converters::ResourceType

    # The number of days of historical data used to analyze the resource.
    member look_back_period_in_days : ::Int32, "lookBackPeriodInDays"

    # The type of recommended action being previewed.
    member recommended_action_type : (AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String), "recommendedActionType", converter: AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType

    # A summary of the resource's current configuration.
    member current_resource_summary : ::String, "currentResourceSummary"

    member current_resource_details : AWS::ComputeOptimizerAutomation::ResourceDetails::Type, "currentResourceDetails", converter: AWS::ComputeOptimizerAutomation::ResourceDetails

    # A summary of the resource's recommended configuration.
    member recommended_resource_summary : ::String, "recommendedResourceSummary"

    member recommended_resource_details : AWS::ComputeOptimizerAutomation::ResourceDetails::Type, "recommendedResourceDetails", converter: AWS::ComputeOptimizerAutomation::ResourceDetails

    # Indicates whether implementing the recommended action requires a
    # resource restart.
    member restart_needed : ::Bool, "restartNeeded"

    member estimated_monthly_savings : AWS::ComputeOptimizerAutomation::EstimatedMonthlySavings, "estimatedMonthlySavings"

    # The tags associated with the resource.
    member resource_tags : ::Array(AWS::ComputeOptimizerAutomation::Tag), "resourceTags"

    define_shape_methods
  end

  # Contains a summary of preview results for an automation rule.
  class PreviewResultSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key identifier for this preview result summary.
    member key : ::String, "key", required: true

    # **Required.**
    member total : AWS::ComputeOptimizerAutomation::RulePreviewTotal, "total", required: true

    define_shape_methods
  end

  class PutOrganizationEnrollmentConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The account, organizational unit (OU), or organization root on which
    # to create or update the organization enrollment configuration. You
    # can't specify the management account.
    member target : AWS::ComputeOptimizerAutomation::OrganizationTarget::Type, "target", converter: AWS::ComputeOptimizerAutomation::OrganizationTarget, required: true

    # The organization rule mode to set on the target. An organization
    # enrollment configuration with either `AnyAllowed` or `NoneAllowed`
    # enables Automation for affected member accounts. `AnyAllowed` permits
    # organization rules to apply to those accounts, while `NoneAllowed`
    # doesn't.
    member organization_rule_mode : (AWS::ComputeOptimizerAutomation::OrganizationRuleMode | ::String), "organizationRuleMode", converter: AWS::ComputeOptimizerAutomation::Converters::OrganizationRuleMode

    # A unique identifier to ensure idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutOrganizationEnrollmentConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains information about a recommended action that can be applied to
  # optimize an Amazon Web Services resource.
  class RecommendedAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the recommended action.
    member recommended_action_id : ::String, "recommendedActionId"

    # The Amazon Resource Name (ARN) of the resource that the recommendation
    # applies to.
    member resource_arn : ::String, "resourceArn"

    # The ID of the resource that the recommendation applies to.
    member resource_id : ::String, "resourceId"

    # The Amazon Web Services account ID that owns the resource.
    member account_id : ::String, "accountId"

    # The Amazon Web Services Region where the resource is located.
    member region : ::String, "region"

    # The type of resource being evaluated.
    member resource_type : (AWS::ComputeOptimizerAutomation::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizerAutomation::Converters::ResourceType

    # The number of days of historical data used to generate the
    # recommendation.
    member look_back_period_in_days : ::Int32, "lookBackPeriodInDays"

    # The type of action being recommended.
    member recommended_action_type : (AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String), "recommendedActionType", converter: AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType

    # A summary of the resource's current configuration.
    member current_resource_summary : ::String, "currentResourceSummary"

    member current_resource_details : AWS::ComputeOptimizerAutomation::ResourceDetails::Type, "currentResourceDetails", converter: AWS::ComputeOptimizerAutomation::ResourceDetails

    # A summary of the resource's recommended configuration.
    member recommended_resource_summary : ::String, "recommendedResourceSummary"

    member recommended_resource_details : AWS::ComputeOptimizerAutomation::ResourceDetails::Type, "recommendedResourceDetails", converter: AWS::ComputeOptimizerAutomation::ResourceDetails

    # Indicates whether implementing the recommended action requires a
    # resource restart.
    member restart_needed : ::Bool, "restartNeeded"

    member estimated_monthly_savings : AWS::ComputeOptimizerAutomation::EstimatedMonthlySavings, "estimatedMonthlySavings"

    # The tags associated with the resource.
    member resource_tags : ::Array(AWS::ComputeOptimizerAutomation::Tag), "resourceTags"

    define_shape_methods
  end

  # A filter used to narrow down recommended action results based on
  # specific criteria. If a filter has more than one value, a recommended
  # action matches the filter when it matches any of the values. If you
  # specify more than one filter, a recommended action must match all of the
  # filters.
  class RecommendedActionFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the filter field to apply.
    member name : (AWS::ComputeOptimizerAutomation::RecommendedActionFilterName | ::String), "name", converter: AWS::ComputeOptimizerAutomation::Converters::RecommendedActionFilterName, required: true

    # **Required.**
    # The list of values to filter by for the specified filter name.
    # Wildcards aren't supported. An asterisk (`*`) or a question mark (`?`)
    # in a value matches only that literal character. How a value is matched
    # depends on the filter name:
    #
    # ResourceType, RecommendedActionType, ResourceId, and AccountId
    #
    # The value that you specify must exactly match the corresponding field
    # of the recommended action, including case. For example, specify
    # `EbsVolume`, not `ebsvolume`.
    #
    # CurrentResourceDetailsEbsVolumeType
    #
    # Matches when the value appears anywhere in the current resource
    # details of the recommended action, which include the volume type,
    # size, IOPS, and throughput. Matching is case sensitive, and a partial
    # value also matches. For example, `gp` matches both `gp2` and `gp3`
    # volumes, and `100` matches any volume whose size, IOPS, or throughput
    # contains 100. To filter by volume type, specify the complete volume
    # type, such as `gp3` or `io2`.
    #
    # ResourceTagsKey and ResourceTagsValue
    #
    # Matches when the value appears anywhere in the tags of the resource.
    # Both filter names search every tag key and tag value. Matching is case
    # sensitive, and a partial value also matches. For example, a
    # `ResourceTagsKey` value of `test` matches a resource that has a tag
    # value of `test`.
    #
    # LookBackPeriodInDays
    #
    # Matches when the lookback period of the recommended action equals the
    # value. Specify a number of days, such as `14`.
    #
    # RestartNeeded
    #
    # Matches recommended actions based on whether implementing them
    # requires a resource restart. Specify `true` or `false`.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::RecommendedActionFilterName, RecommendedActionFilterName,
    {ResourceType, "ResourceType", ""},
    {RecommendedActionType, "RecommendedActionType", ""},
    {ResourceId, "ResourceId", ""},
    {LookBackPeriodInDays, "LookBackPeriodInDays", ""},
    {CurrentResourceDetailsEbsVolumeType, "CurrentResourceDetailsEbsVolumeType", ""},
    {ResourceTagsKey, "ResourceTagsKey", ""},
    {ResourceTagsValue, "ResourceTagsValue", ""},
    {AccountId, "AccountId", ""},
    {RestartNeeded, "RestartNeeded", ""},
  )

  # Summary information about recommended actions, grouped by specific
  # criteria with totals and counts.
  class RecommendedActionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The grouping key used to categorize the recommended actions in this
    # summary.
    member key : ::String, "key", required: true

    # **Required.**
    # Aggregate totals for the recommended actions in this group, including
    # count and estimated savings.
    member total : AWS::ComputeOptimizerAutomation::RecommendedActionTotal, "total", required: true

    define_shape_methods
  end

  # Aggregate totals for a group of recommended actions, including count and
  # estimated monthly savings.
  class RecommendedActionTotal
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The total number of recommended actions in this group.
    member recommended_action_count : ::Int32, "recommendedActionCount", required: true

    # **Required.**
    member estimated_monthly_savings : AWS::ComputeOptimizerAutomation::EstimatedMonthlySavings, "estimatedMonthlySavings", required: true

    define_shape_methods
  end

  # Recommended action type enumeration
  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::RecommendedActionType, RecommendedActionType,
    {SnapshotAndDeleteUnattachedEbsVolume, "SnapshotAndDeleteUnattachedEbsVolume", ""},
    {UpgradeEbsVolumeType, "UpgradeEbsVolumeType", ""},
  )

  # Detailed configuration information for a specific Amazon Web Services
  # resource, with type-specific details.
  module ResourceDetails
    module Readers
      define_variant_readers(
        {as_ebs_volume, Variants::EbsVolume, AWS::ComputeOptimizerAutomation::EbsVolume},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Detailed configuration information specific to EBS volumes, including
      # volume type, size, IOPS, and throughput settings.
      class EbsVolume
        getter value : AWS::ComputeOptimizerAutomation::EbsVolume

        def initialize(@value : AWS::ComputeOptimizerAutomation::EbsVolume)
        end

        include Readers
        override_variant_reader(as_ebs_volume, AWS::ComputeOptimizerAutomation::EbsVolume)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ebsVolume")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::EbsVolume | Unknown

    define_variant_factories(
      {ebs_volume, EbsVolume, AWS::ComputeOptimizerAutomation::EbsVolume},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "ebsVolume" then Variants::EbsVolume.new(::AWS::Core::CBOR.read_value(decoder, AWS::ComputeOptimizerAutomation::EbsVolume))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ResourceDetails", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ResourceDetails", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # Criteria condition for filtering resources based on their tags,
  # including comparison operators and values.
  class ResourceTagsCriteriaCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The comparison operator used to evaluate the attribute against the
    # specified values. Only operators that begin with `String` are valid.
    # Any other operator returns an `InvalidParameterValueException`.
    member comparison : (AWS::ComputeOptimizerAutomation::ComparisonOperator | ::String), "comparison", converter: AWS::ComputeOptimizerAutomation::Converters::ComparisonOperator

    # The tag key to use for comparison when filtering resources.
    member key : ::String, "key"

    # List of tag values to compare against when filtering resources.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::ResourceType, ResourceType,
    {EbsVolume, "EbsVolume", ""},
  )

  class RollbackAutomationEventRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the automation event to roll back.
    member event_id : ::String, "eventId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Must be 1-64 characters long and contain
    # only alphanumeric characters, underscores, and hyphens.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RollbackAutomationEventResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the automation event being rolled back.
    member event_id : ::String, "eventId"

    # The current status of the rollback operation.
    member event_status : (AWS::ComputeOptimizerAutomation::EventStatus | ::String), "eventStatus", converter: AWS::ComputeOptimizerAutomation::Converters::EventStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::RuleApplyOrder, RuleApplyOrder,
    {BeforeAccountRules, "BeforeAccountRules", ""},
    {AfterAccountRules, "AfterAccountRules", ""},
  )

  # Aggregate totals for automation rule preview results, including count
  # and estimated savings.
  class RulePreviewTotal
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The total number of recommended actions matching the rule preview
    # configuration.
    member recommended_action_count : ::Int32, "recommendedActionCount", required: true

    # **Required.**
    member estimated_monthly_savings : AWS::ComputeOptimizerAutomation::EstimatedMonthlySavings, "estimatedMonthlySavings", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::RuleStatus, RuleStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::RuleType, RuleType,
    {OrganizationalRule, "OrganizationRule", ""},
    {AccountRule, "AccountRule", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::SavingsEstimationMode, SavingsEstimationMode,
    {BeforeDiscount, "BeforeDiscount", ""},
    {AfterDiscount, "AfterDiscount", ""},
  )

  # Configuration for scheduling when automation rules should execute,
  # including timing and execution windows.
  class Schedule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The expression that defines when the schedule runs. `cron` expression
    # is supported. A `cron` expression consists of six fields separated by
    # white spaces: (`minutes` `hours` `day_of_month` `month` `day_of_week`
    # `year`)
    #
    # **Note:**
    #
    # You can schedule rules to run at most once per day. Your cron
    # expression must use specific values (not wildcards) for the minutes
    # and hours fields. For example: (`30 12 * * *`) runs daily at 12:30 PM
    # UTC.
    member schedule_expression : ::String, "scheduleExpression"

    # The timezone to use when interpreting the schedule expression.
    member schedule_expression_timezone : ::String, "scheduleExpressionTimezone"

    # The time window in minutes during which the automation rule can start
    # implementing recommended actions.
    member execution_window_in_minutes : ::Int32, "executionWindowInMinutes"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed service quotas.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  struct ServiceUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The service is temporarily unavailable.
  class ServiceUnavailableException < ServiceError
    cbor_error ServiceUnavailableExceptionPayload, message: message
  end

  class StartAutomationEventRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the recommended action to automate.
    member recommended_action_id : ::String, "recommendedActionId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Must be 1-64 characters long and contain
    # only alphanumeric characters, underscores, and hyphens.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartAutomationEventResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the recommended action being automated.
    member recommended_action_id : ::String, "recommendedActionId"

    # The ID of the automation event.
    member event_id : ::String, "eventId"

    # The current status of the automation event.
    member event_status : (AWS::ComputeOptimizerAutomation::EventStatus | ::String), "eventStatus", converter: AWS::ComputeOptimizerAutomation::Converters::EventStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::StepStatus, StepStatus,
    {Ready, "Ready", ""},
    {InProgress, "InProgress", ""},
    {Complete, "Complete", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::StepType, StepType,
    {CreateEbsSnapshot, "CreateEbsSnapshot", ""},
    {DeleteEbsVolume, "DeleteEbsVolume", ""},
    {ModifyEbsVolume, "ModifyEbsVolume", ""},
    {CreateEbsVolume, "CreateEbsVolume", ""},
  )

  # Criteria condition for filtering based on string values, including
  # comparison operators and target values.
  class StringCriteriaCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The comparison operator used to evaluate the attribute against the
    # specified values. Only operators that begin with `String` are valid.
    # Any other operator returns an `InvalidParameterValueException`.
    member comparison : (AWS::ComputeOptimizerAutomation::ComparisonOperator | ::String), "comparison", converter: AWS::ComputeOptimizerAutomation::Converters::ComparisonOperator

    # List of string values to compare against when applying the criteria
    # condition.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # A key-value pair used to categorize and group summary data for analysis
  # and reporting.
  class SummaryDimension
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The dimension key used for categorizing summary data.
    member key : (AWS::ComputeOptimizerAutomation::SummaryDimensionKey | ::String), "key", converter: AWS::ComputeOptimizerAutomation::Converters::SummaryDimensionKey, required: true

    # **Required.**
    # The specific value for this dimension key used in the summary
    # grouping.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizerAutomation::SummaryDimensionKey, SummaryDimensionKey,
    {EventStatus, "EventStatus", ""},
  )

  # Aggregate totals for automation events, including counts and estimated
  # savings.
  class SummaryTotals
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The total number of automation events in this summary group.
    member automation_event_count : ::Int32, "automationEventCount"

    member estimated_monthly_savings : AWS::ComputeOptimizerAutomation::EstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # A key-value pair used to categorize and organize Amazon Web Services
  # resources and automation rules.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag key, which can be up to 128 characters long.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag value, which can be up to 256 characters long.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource to tag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The revision number of the automation rule to tag. This ensures you're
    # tagging the correct version of the rule.
    member rule_revision : ::Int64, "ruleRevision", required: true

    # **Required.**
    # The tags to add to the resource.
    member tags : ::Array(AWS::ComputeOptimizerAutomation::Tag), "tags", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Must be 1-64 characters long and contain
    # only alphanumeric characters, underscores, and hyphens.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # Defines a time range with inclusive start time and exclusive end time
  # for filtering and analysis.
  class TimePeriod
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The start time of the period, inclusive. Events at or after this time
    # are included.
    member start_time_inclusive : ::Time, "startTimeInclusive", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the period, exclusive. Events before this time are
    # included.
    member end_time_exclusive : ::Time, "endTimeExclusive", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource to untag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The revision number of the automation rule to untag. This ensures
    # you're untagging the correct version of the rule.
    member rule_revision : ::Int64, "ruleRevision", required: true

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Must be 1-64 characters long and contain
    # only alphanumeric characters, underscores, and hyphens.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateAutomationRuleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the rule to update.
    member rule_arn : ::String, "ruleArn", required: true

    # **Required.**
    # The revision number of the rule to update.
    member rule_revision : ::Int64, "ruleRevision", required: true

    # The updated name of the automation rule. Must be 1-128 characters long
    # and contain only alphanumeric characters, underscores, and hyphens.
    member name : ::String, "name"

    # The updated description of the automation rule. Can be up to 1024
    # characters long and contain alphanumeric characters, underscores,
    # hyphens, spaces, and certain special characters.
    member description : ::String, "description"

    # The updated type of automation rule. Can be either OrganizationRule
    # for organization-wide rules or AccountRule for account-specific rules.
    member rule_type : (AWS::ComputeOptimizerAutomation::RuleType | ::String), "ruleType", converter: AWS::ComputeOptimizerAutomation::Converters::RuleType

    # Updated configuration settings for organization-wide rules, including
    # rule application order and target account IDs.
    member organization_configuration : AWS::ComputeOptimizerAutomation::OrganizationConfiguration, "organizationConfiguration"

    # The updated priority level of the automation rule, used to determine
    # execution order when multiple rules apply to the same resource.
    member priority : ::String, "priority"

    # Updated list of recommended action types that this rule can execute,
    # such as SnapshotAndDeleteUnattachedEbsVolume or UpgradeEbsVolumeType.
    member recommended_action_types : ::Array((AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String)), "recommendedActionTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType)

    member criteria : AWS::ComputeOptimizerAutomation::Criteria, "criteria"

    # The updated schedule configuration for when the automation rule should
    # execute, including cron expression, timezone, and execution window.
    member schedule : AWS::ComputeOptimizerAutomation::Schedule, "schedule"

    # The updated status of the automation rule. Can be Active or Inactive.
    member status : (AWS::ComputeOptimizerAutomation::RuleStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::RuleStatus

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Must be 1-64 characters long and contain
    # only alphanumeric characters, underscores, and hyphens.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAutomationRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the updated rule.
    member rule_arn : ::String, "ruleArn"

    # The new revision number of the updated rule.
    member rule_revision : ::Int64, "ruleRevision"

    # The updated name of the automation rule.
    member name : ::String, "name"

    # The updated description of the automation rule.
    member description : ::String, "description"

    # The updated type of automation rule.
    member rule_type : (AWS::ComputeOptimizerAutomation::RuleType | ::String), "ruleType", converter: AWS::ComputeOptimizerAutomation::Converters::RuleType

    # The updated organization configuration settings.
    member organization_configuration : AWS::ComputeOptimizerAutomation::OrganizationConfiguration, "organizationConfiguration"

    # The updated priority level of the automation rule.
    member priority : ::String, "priority"

    # The updated list of recommended action types.
    member recommended_action_types : ::Array((AWS::ComputeOptimizerAutomation::RecommendedActionType | ::String)), "recommendedActionTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizerAutomation::Converters::RecommendedActionType)

    member criteria : AWS::ComputeOptimizerAutomation::Criteria, "criteria"

    # The updated schedule configuration.
    member schedule : AWS::ComputeOptimizerAutomation::Schedule, "schedule"

    # The updated status of the automation rule.
    member status : (AWS::ComputeOptimizerAutomation::RuleStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::RuleStatus

    # The timestamp when the automation rule was originally created.
    member created_timestamp : ::Time, "createdTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the automation rule was last updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateEnrollmentConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The desired enrollment status.
    #
    # - Active - Enables the Automation feature for your account.
    # - Inactive - Disables the Automation feature for your account and
    #   stops all of your automation rules. If you opt in again later, all
    #   rules will be inactive, and you must enable the rules you want to
    #   run. You must wait at least 24 hours after opting out to opt in
    #   again.
    #
    # **Note:**
    #
    # The `Pending` and `Failed` options can't be used to update the
    # enrollment status of an account. They are returned in the response of
    # a request to update the enrollment status of an account.
    #
    # If you are a member account, you can't disable Automation while an
    # organization enrollment configuration applies. If no organization
    # enrollment configuration applies, you also can't disable Automation
    # while your organization rule mode is `AnyAllowed`. Ask your
    # administrator to delete the organization enrollment configuration or
    # disassociate your account, as applicable.
    member status : (AWS::ComputeOptimizerAutomation::EnrollmentStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::EnrollmentStatus, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Must be 1-64 characters long and contain
    # only alphanumeric characters, underscores, and hyphens.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateEnrollmentConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The updated enrollment status.
    member status : (AWS::ComputeOptimizerAutomation::EnrollmentStatus | ::String), "status", converter: AWS::ComputeOptimizerAutomation::Converters::EnrollmentStatus, required: true

    # **Required.**
    # The timestamp when the enrollment configuration was last updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the updated enrollment status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end
end
