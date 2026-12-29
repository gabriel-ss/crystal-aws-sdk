require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CostExplorer
  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::AccountScope, AccountScope,
    {Payer, "PAYER", ""},
    {Linked, "LINKED", ""},
  )

  # Details about the analysis.
  class AnalysisDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the Savings Plans purchase analysis.
    member savings_plans_purchase_analysis_details : AWS::CostExplorer::SavingsPlansPurchaseAnalysisDetails, "SavingsPlansPurchaseAnalysisDetails"

    define_shape_methods
  end

  struct AnalysisNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested analysis can't be found.
  class AnalysisNotFoundException < ServiceError
    json_error AnalysisNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::AnalysisStatus, AnalysisStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of the analysis.
  class AnalysisSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The estimated time for when the analysis will complete.
    member estimated_completion_time : ::String, "EstimatedCompletionTime"

    # The completion time of the analysis.
    member analysis_completion_time : ::String, "AnalysisCompletionTime"

    # The start time of the analysis.
    member analysis_started_time : ::String, "AnalysisStartedTime"

    # The status of the analysis.
    member analysis_status : (AWS::CostExplorer::AnalysisStatus | ::String), "AnalysisStatus", converter: AWS::CostExplorer::Converters::AnalysisStatus

    # The error code used for the analysis.
    member error_code : (AWS::CostExplorer::ErrorCode | ::String), "ErrorCode", converter: AWS::CostExplorer::Converters::ErrorCode

    # The analysis ID that's associated with the commitment purchase
    # analysis.
    member analysis_id : ::String, "AnalysisId"

    # The configuration for the commitment purchase analysis.
    member commitment_purchase_analysis_configuration : AWS::CostExplorer::CommitmentPurchaseAnalysisConfiguration, "CommitmentPurchaseAnalysisConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::AnalysisType, AnalysisType,
    {MaxSavings, "MAX_SAVINGS", ""},
    {CustomCommitment, "CUSTOM_COMMITMENT", ""},
    {TargetAverageCoverage, "TARGET_AVERAGE_COVERAGE", ""},
  )

  # An unusual cost pattern. This consists of the detailed metadata and the
  # current status of the anomaly object.
  class Anomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the anomaly.
    member anomaly_id : ::String, "AnomalyId", required: true

    # **Required.**
    # The latest and maximum score for the anomaly.
    member anomaly_score : AWS::CostExplorer::AnomalyScore, "AnomalyScore", required: true

    # **Required.**
    # The dollar impact for the anomaly.
    member impact : AWS::CostExplorer::Impact, "Impact", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the cost monitor that generated
    # this anomaly.
    member monitor_arn : ::String, "MonitorArn", required: true

    # The first day the anomaly is detected.
    member anomaly_start_date : ::String, "AnomalyStartDate"

    # The last day the anomaly is detected.
    member anomaly_end_date : ::String, "AnomalyEndDate"

    # The dimension for the anomaly (for example, an Amazon Web Services
    # service in a service monitor).
    member dimension_value : ::String, "DimensionValue"

    # The list of identified root causes for the anomaly.
    member root_causes : ::Array(AWS::CostExplorer::RootCause), "RootCauses"

    # The feedback value.
    member feedback : (AWS::CostExplorer::AnomalyFeedbackType | ::String), "Feedback", converter: AWS::CostExplorer::Converters::AnomalyFeedbackType

    define_shape_methods
  end

  # The time period for an anomaly.
  class AnomalyDateInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The first date an anomaly was observed.
    member start_date : ::String, "StartDate", required: true

    # The last date an anomaly was observed.
    member end_date : ::String, "EndDate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::AnomalyFeedbackType, AnomalyFeedbackType,
    {Yes, "YES", ""},
    {No, "NO", ""},
    {PlannedActivity, "PLANNED_ACTIVITY", ""},
  )

  # This object continuously inspects your account's cost data for
  # anomalies. It's based on `MonitorType` and `MonitorSpecification`. The
  # content consists of detailed metadata and the current status of the
  # monitor object.
  class AnomalyMonitor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", required: true

    # **Required.**
    # The type of the monitor.
    #
    # Set this to `DIMENSIONAL` for an Amazon Web Services managed monitor.
    # Amazon Web Services managed monitors automatically track up to the top
    # 5,000 values by cost within a dimension of your choosing. Each
    # dimension value is evaluated independently. If you start incurring
    # cost in a new value of your chosen dimension, it will automatically be
    # analyzed by an Amazon Web Services managed monitor.
    #
    # Set this to `CUSTOM` for a customer managed monitor. Customer managed
    # monitors let you select specific dimension values that get monitored
    # in aggregate.
    #
    # For more information about monitor types, see [Monitor
    # types](https://docs.aws.amazon.com/cost-management/latest/userguide/getting-started-ad.html#monitor-type-def)
    # in the *Billing and Cost Management User Guide*.
    member monitor_type : (AWS::CostExplorer::MonitorType | ::String), "MonitorType", converter: AWS::CostExplorer::Converters::MonitorType, required: true

    # The Amazon Resource Name (ARN) value.
    member monitor_arn : ::String, "MonitorArn"

    # The date when the monitor was created.
    member creation_date : ::String, "CreationDate"

    # The date when the monitor was last updated.
    member last_updated_date : ::String, "LastUpdatedDate"

    # The date when the monitor last evaluated for anomalies.
    member last_evaluated_date : ::String, "LastEvaluatedDate"

    # For customer managed monitors, do not specify this field.
    #
    # For Amazon Web Services managed monitors, this field controls which
    # cost dimension is automatically analyzed by the monitor. For `TAG` and
    # `COST_CATEGORY` dimensions, you must also specify MonitorSpecification
    # to configure the specific tag or cost category key to analyze.
    member monitor_dimension : (AWS::CostExplorer::MonitorDimension | ::String), "MonitorDimension", converter: AWS::CostExplorer::Converters::MonitorDimension

    # An
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object used to control what costs the monitor analyzes for anomalies.
    #
    # For Amazon Web Services managed monitors:
    #
    # - If MonitorDimension is `SERVICE` or `LINKED_ACCOUNT`, do not specify
    #   this field
    # - If MonitorDimension is `TAG`, set this field to `{ "Tags": { "Key":
    #   "your tag key" } }`
    # - If MonitorDimension is `COST_CATEGORY`, set this field to `{
    #   "CostCategories": { "Key": "your cost category key" } }`
    #
    # For customer managed monitors:
    #
    # - To track linked accounts, set this field to `{ "Dimensions": {
    #   "Key": "LINKED_ACCOUNT", "Values": [ "your list of up to 10 account
    #   IDs" ] } }`
    # - To track cost allocation tags, set this field to `{ "Tags": { "Key":
    #   "your tag key", "Values": [ "your list of up to 10 tag values" ] }
    #   }`
    # - To track cost categories, set this field to`{ "CostCategories": {
    #   "Key": "your cost category key", "Values": [ "your cost category
    #   value" ] } }`
    member monitor_specification : AWS::CostExplorer::Expression, "MonitorSpecification"

    # The value for evaluated dimensions.
    member dimensional_value_count : ::Int32, "DimensionalValueCount", default: 0

    define_shape_methods
  end

  # Quantifies the anomaly. The higher score means that it's more anomalous.
  class AnomalyScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum score that's observed during the `AnomalyDateInterval`.
    member max_score : ::Float64, "MaxScore", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The last observed score.
    member current_score : ::Float64, "CurrentScore", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # An `AnomalySubscription` resource (also referred to as an alert
  # subscription) sends notifications about specific anomalies that meet an
  # alerting criteria defined by you.
  #
  # You can specify the frequency of the alerts and the subscribers to
  # notify.
  #
  # Anomaly subscriptions can be associated with one or more
  # [`AnomalyMonitor`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html)
  # resources, and they only send notifications about anomalies detected by
  # those associated monitors. You can also configure a threshold to further
  # control which anomalies are included in the notifications.
  #
  # Anomalies that don’t exceed the chosen threshold and therefore don’t
  # trigger notifications from an anomaly subscription will still be
  # available on the console and from the
  # [`GetAnomalies`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetAnomalies.html)
  # API.
  class AnomalySubscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of cost anomaly monitors.
    member monitor_arn_list : ::Array(::String), "MonitorArnList", required: true

    # **Required.**
    # A list of subscribers to notify.
    member subscribers : ::Array(AWS::CostExplorer::Subscriber), "Subscribers", required: true

    # **Required.**
    # The frequency that anomaly notifications are sent. Notifications are
    # sent either over email (for DAILY and WEEKLY frequencies) or SNS (for
    # IMMEDIATE frequency). For more information, see [Creating an Amazon
    # SNS topic for anomaly
    # notifications](https://docs.aws.amazon.com/cost-management/latest/userguide/ad-SNS.html).
    member frequency : (AWS::CostExplorer::AnomalySubscriptionFrequency | ::String), "Frequency", converter: AWS::CostExplorer::Converters::AnomalySubscriptionFrequency, required: true

    # **Required.**
    # The name for the subscription.
    member subscription_name : ::String, "SubscriptionName", required: true

    # The `AnomalySubscription` Amazon Resource Name (ARN).
    member subscription_arn : ::String, "SubscriptionArn"

    # Your unique account identifier.
    member account_id : ::String, "AccountId"

    # **Deprecated.** Threshold has been deprecated in favor of
    # ThresholdExpression
    #
    # (deprecated)
    #
    # An absolute dollar value that must be exceeded by the anomaly's total
    # impact (see
    # [Impact](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html)
    # for more details) for an anomaly notification to be generated.
    #
    # This field has been deprecated. To specify a threshold, use
    # ThresholdExpression. Continued use of Threshold will be treated as
    # shorthand syntax for a ThresholdExpression.
    #
    # One of Threshold or ThresholdExpression is required for this resource.
    # You cannot specify both.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter

    # An
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object used to specify the anomalies that you want to generate alerts
    # for. This supports dimensions and nested expressions. The supported
    # dimensions are `ANOMALY_TOTAL_IMPACT_ABSOLUTE` and
    # `ANOMALY_TOTAL_IMPACT_PERCENTAGE`, corresponding to an anomaly’s
    # TotalImpact and TotalImpactPercentage, respectively (see
    # [Impact](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html)
    # for more details). The supported nested expression types are `AND` and
    # `OR`. The match option `GREATER_THAN_OR_EQUAL` is required. Values
    # must be numbers between 0 and 10,000,000,000 in string format.
    #
    # One of Threshold or ThresholdExpression is required for this resource.
    # You cannot specify both.
    #
    # The following are examples of valid ThresholdExpressions:
    #
    # - Absolute threshold: `{ "Dimensions": { "Key":
    #   "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }`
    # - Percentage threshold: `{ "Dimensions": { "Key":
    #   "ANOMALY_TOTAL_IMPACT_PERCENTAGE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }`
    # - `AND` two thresholds together: `{ "And": [ { "Dimensions": { "Key":
    #   "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }, { "Dimensions":
    #   { "Key": "ANOMALY_TOTAL_IMPACT_PERCENTAGE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } } ] }`
    # - `OR` two thresholds together: `{ "Or": [ { "Dimensions": { "Key":
    #   "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }, { "Dimensions":
    #   { "Key": "ANOMALY_TOTAL_IMPACT_PERCENTAGE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } } ] }`
    member threshold_expression : AWS::CostExplorer::Expression, "ThresholdExpression"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::AnomalySubscriptionFrequency, AnomalySubscriptionFrequency,
    {Daily, "DAILY", ""},
    {Immediate, "IMMEDIATE", ""},
    {Weekly, "WEEKLY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::ApproximationDimension, ApproximationDimension,
    {Service, "SERVICE", ""},
    {Resource, "RESOURCE", ""},
  )

  struct BackfillLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The error that's returned when a backfill request is already in progress
  # or was made less than 24 hours ago. Wait until the current request
  # finishes and 24 hours have passed since your last request, then try
  # again.
  class BackfillLimitExceededException < ServiceError
    json_error BackfillLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct BillExpirationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested report expired. Update the date interval and try again.
  class BillExpirationException < ServiceError
    json_error BillExpirationExceptionPayload, message: message, message_key: "Message"
  end

  struct BillingViewHealthStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The billing view status must be `HEALTHY` to perform this action. Try
  # again when the status is `HEALTHY`.
  class BillingViewHealthStatusException < ServiceError
    json_error BillingViewHealthStatusExceptionPayload, message: message, message_key: "Message"
  end

  # The configuration for the commitment purchase analysis.
  class CommitmentPurchaseAnalysisConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for the Savings Plans purchase analysis.
    member savings_plans_purchase_analysis_configuration : AWS::CostExplorer::SavingsPlansPurchaseAnalysisConfiguration, "SavingsPlansPurchaseAnalysisConfiguration"

    define_shape_methods
  end

  # Contains cost or usage metric values for comparing two time periods.
  # Each value includes amounts for the baseline and comparison time
  # periods, their difference, and the unit of measurement.
  class ComparisonMetricValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The numeric value for the baseline time period measurement.
    member baseline_time_period_amount : ::String, "BaselineTimePeriodAmount"

    # The numeric value for the comparison time period measurement.
    member comparison_time_period_amount : ::String, "ComparisonTimePeriodAmount"

    # The calculated difference between `ComparisonTimePeriodAmount` and
    # `BaselineTimePeriodAmount`.
    member difference : ::String, "Difference"

    # The unit of measurement applicable to all numeric values in this
    # comparison.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::Context, Context,
    {CostAndUsage, "COST_AND_USAGE", ""},
    {Reservations, "RESERVATIONS", ""},
    {SavingsPlans, "SAVINGS_PLANS", ""},
  )

  # The cost allocation tag structure. This includes detailed metadata for
  # the `CostAllocationTag` object.
  class CostAllocationTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key for the cost allocation tag.
    member tag_key : ::String, "TagKey", required: true

    # **Required.**
    # The tag type depends on the key:
    #
    # AWSGenerated
    #
    # The key starts with `aws:`. Amazon Web Services defines and applies
    # these tags to supported Amazon Web Services resources for cost
    # allocation purposes.
    #
    # UserDefined
    #
    # The key doesn't start with `aws:`.
    member type_ : (AWS::CostExplorer::CostAllocationTagType | ::String), "Type", converter: AWS::CostExplorer::Converters::CostAllocationTagType, required: true

    # **Required.**
    # The status of a cost allocation tag.
    member status : (AWS::CostExplorer::CostAllocationTagStatus | ::String), "Status", converter: AWS::CostExplorer::Converters::CostAllocationTagStatus, required: true

    # The tag status last changed on this date. This field is empty if the
    # tag status has never changed.
    member last_updated_date : ::String, "LastUpdatedDate"

    # The last month that the tag was used on an Amazon Web Services
    # resource.
    member last_used_date : ::String, "LastUsedDate"

    define_shape_methods
  end

  # The cost allocation tag backfill request structure that contains
  # metadata and details of a certain backfill.
  class CostAllocationTagBackfillRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date the backfill starts from.
    member backfill_from : ::String, "BackfillFrom"

    # The time when the backfill was requested.
    member requested_at : ::String, "RequestedAt"

    # The backfill completion time.
    member completed_at : ::String, "CompletedAt"

    # The status of the cost allocation tag backfill request.
    member backfill_status : (AWS::CostExplorer::CostAllocationTagBackfillStatus | ::String), "BackfillStatus", converter: AWS::CostExplorer::Converters::CostAllocationTagBackfillStatus

    # The time when the backfill status was last updated.
    member last_updated_at : ::String, "LastUpdatedAt"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostAllocationTagBackfillStatus, CostAllocationTagBackfillStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostAllocationTagStatus, CostAllocationTagStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  # The cost allocation tag status. The status of a key can either be active
  # or inactive.
  class CostAllocationTagStatusEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key identifies the cost allocation tag. Use the key exactly as
    # `ListCostAllocationTags` returns it. Tag keys are case sensitive, and
    # some tag types have a prefix in the key.
    member tag_key : ::String, "TagKey", required: true

    # **Required.**
    # The status of a cost allocation tag.
    member status : (AWS::CostExplorer::CostAllocationTagStatus | ::String), "Status", converter: AWS::CostExplorer::Converters::CostAllocationTagStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostAllocationTagType, CostAllocationTagType,
    {AwsGenerated, "AWSGenerated", ""},
    {UserDefined, "UserDefined", ""},
  )

  # Represents a comparison of cost and usage metrics between two time
  # periods.
  class CostAndUsageComparison
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_and_usage_selector : AWS::CostExplorer::Expression, "CostAndUsageSelector"

    # A mapping of metric names to their comparison values.
    member metrics : ::Hash(::String, AWS::CostExplorer::ComparisonMetricValue), "Metrics"

    define_shape_methods
  end

  # The structure of Cost Categories. This includes detailed metadata and
  # the set of rules for the `CostCategory` object.
  class CostCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn", required: true

    # **Required.**
    # The effective start date of your cost category.
    member effective_start : ::String, "EffectiveStart", required: true

    # **Required.**
    member name : ::String, "Name", required: true

    # **Required.**
    member rule_version : (AWS::CostExplorer::CostCategoryRuleVersion | ::String), "RuleVersion", converter: AWS::CostExplorer::Converters::CostCategoryRuleVersion, required: true

    # **Required.**
    # The rules are processed in order. If there are multiple rules that
    # match the line item, then the first rule to match is used to determine
    # that cost category value.
    member rules : ::Array(AWS::CostExplorer::CostCategoryRule), "Rules", required: true

    # The effective end date of your cost category.
    member effective_end : ::String, "EffectiveEnd"

    # The split charge rules that are used to allocate your charges between
    # your cost category values.
    member split_charge_rules : ::Array(AWS::CostExplorer::CostCategorySplitChargeRule), "SplitChargeRules"

    # The list of processing statuses for Cost Management products for a
    # specific cost category.
    member processing_status : ::Array(AWS::CostExplorer::CostCategoryProcessingStatus), "ProcessingStatus"

    member default_value : ::String, "DefaultValue"

    define_shape_methods
  end

  # When you create or update a cost category, you can define the
  # `CostCategoryRule` rule type as `INHERITED_VALUE`. This rule type adds
  # the flexibility to define a rule that dynamically inherits the cost
  # category value from the dimension value that's defined by
  # `CostCategoryInheritedValueDimension`. For example, suppose that you
  # want to dynamically group costs that are based on the value of a
  # specific tag key. First, choose an inherited value rule type, and then
  # choose the tag dimension and specify the tag key to use.
  class CostCategoryInheritedValueDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dimension that's used to group costs.
    #
    # If you specify `LINKED_ACCOUNT_NAME`, the cost category value is based
    # on account name. If you specify `TAG`, the cost category value is
    # based on the value of the specified tag key.
    member dimension_name : (AWS::CostExplorer::CostCategoryInheritedValueDimensionName | ::String), "DimensionName", converter: AWS::CostExplorer::Converters::CostCategoryInheritedValueDimensionName

    # The key to extract cost category values. When `DimensionName` is
    # `TAG`, you must specify `DimensionKey` as the tag key. The tag key can
    # be up to 128 characters. Don't specify `DimensionKey` when
    # `DimensionName` is `LINKED_ACCOUNT_NAME`.
    member dimension_key : ::String, "DimensionKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostCategoryInheritedValueDimensionName, CostCategoryInheritedValueDimensionName,
    {LinkedAccountName, "LINKED_ACCOUNT_NAME", ""},
    {Tag, "TAG", ""},
  )

  # The list of processing statuses for Cost Management products for a
  # specific cost category.
  class CostCategoryProcessingStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Cost Management product name of the applied status.
    member component : (AWS::CostExplorer::CostCategoryStatusComponent | ::String), "Component", converter: AWS::CostExplorer::Converters::CostCategoryStatusComponent

    # The process status for a specific cost category.
    member status : (AWS::CostExplorer::CostCategoryStatus | ::String), "Status", converter: AWS::CostExplorer::Converters::CostCategoryStatus

    define_shape_methods
  end

  # A reference to a cost category containing only enough information to
  # identify the Cost Category.
  #
  # You can use this information to retrieve the full cost category
  # information using `DescribeCostCategoryDefinition`.
  class CostCategoryReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn"

    member name : ::String, "Name"

    # The cost category's effective start date.
    member effective_start : ::String, "EffectiveStart"

    # The cost category's effective end date.
    member effective_end : ::String, "EffectiveEnd"

    # The number of rules that are associated with a specific cost category.
    member number_of_rules : ::Int32, "NumberOfRules", default: 0

    # The list of processing statuses for Cost Management products for a
    # specific cost category.
    member processing_status : ::Array(AWS::CostExplorer::CostCategoryProcessingStatus), "ProcessingStatus"

    # A list of unique cost category values in a specific cost category.
    member values : ::Array(::String), "Values"

    member default_value : ::String, "DefaultValue"

    # The resource types supported by a specific cost category. The valid
    # values are `billing:rispgroupsharing`, `billing:billingview`,
    # `billing:creditsharing`, `billing:benefitlevelsharing`, and
    # `billing:benefitgroupsharing`.
    member supported_resource_types : ::Array(::String), "SupportedResourceTypes"

    define_shape_methods
  end

  # A reference to a cost category association that contains information on
  # an associated resource.
  class CostCategoryResourceAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for an associated resource. For benefit level
    # sharing, the ARN is `arn:aws:billing:::benefitlevelsharing///` or
    # `arn:aws:billing:::benefitlevelsharing/credit/`. For a Reserved
    # Instance, is the management account. For a Savings Plan, it's the
    # account that owns the Savings Plan. For benefit group sharing, the ARN
    # is `arn:aws:billing:::benefitgroupsharing//`.
    member resource_arn : ::String, "ResourceArn"

    member cost_category_name : ::String, "CostCategoryName"

    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn"

    define_shape_methods
  end

  # Rules are processed in order. If there are multiple rules that match the
  # line item, then the first rule to match is used to determine that cost
  # category value.
  class CostCategoryRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cost category value that Amazon Web Services assigns to a cost
    # when the cost matches the `Rule` expression. You must specify `Value`
    # for `REGULAR` rules. Don't specify it for `INHERITED_VALUE` rules.
    # These rules take their value from `InheritedValue`.
    member value : ::String, "Value"

    # An
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object used to categorize costs. This supports dimensions, tags, cost
    # categories, product attributes, and nested expressions. You must
    # specify `Rule` for `REGULAR` rules. Don't specify it for
    # `INHERITED_VALUE` rules.
    #
    # The supported dimensions are `LINKED_ACCOUNT`, `LINKED_ACCOUNT_NAME`,
    # `SERVICE`, `SERVICE_CODE`, `RECORD_TYPE`, `REGION`, `USAGE_TYPE`, and
    # `BILLING_ENTITY`.
    #
    # `SERVICE` is the service name that Amazon Web Services Cost Explorer
    # shows, such as `EC2 - Other`. `SERVICE_CODE` is the product code as
    # shown in the Amazon Web Services Cost and Usage Report, such as
    # `AmazonEC2`. They are separate dimensions.
    #
    # Tags, cost categories, product attributes, and the
    # `LINKED_ACCOUNT_NAME`, `SERVICE`, and `USAGE_TYPE` dimensions support
    # the `CONTAINS`, `STARTS_WITH`, and `ENDS_WITH` match options. Only
    # tags support the `ABSENT` match option.
    #
    # For the product attribute keys and how product attribute conditions
    # match, see [Product
    # attributes](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-product-attributes)
    # in the *Billing and Cost Management User Guide*.
    #
    # For more information about supported dimensions and operations, see
    # [Supported
    # dimensions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-dimensions)
    # and [Supported
    # operations](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-ops)
    # in the *Billing and Cost Management User Guide*.
    #
    # `RECORD_TYPE` is a dimension used for Cost Explorer APIs, and is also
    # supported for cost category expressions. This dimension uses different
    # terms, depending on whether you're using the console or API/JSON
    # editor. For a detailed comparison, see [Term
    # Comparisons](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-terms)
    # in the *Billing and Cost Management User Guide*.
    member rule : AWS::CostExplorer::Expression, "Rule"

    # The value the line item is categorized as if the line item contains
    # the matched dimension.
    member inherited_value : AWS::CostExplorer::CostCategoryInheritedValueDimension, "InheritedValue"

    # You can define the `CostCategoryRule` rule type as either `REGULAR` or
    # `INHERITED_VALUE`. The `INHERITED_VALUE` rule type adds the
    # flexibility to define a rule that dynamically inherits the cost
    # category value. This value is from the dimension value that's defined
    # by `CostCategoryInheritedValueDimension`. For example, suppose that
    # you want to costs to be dynamically grouped based on the value of a
    # specific tag key. First, choose an inherited value rule type, and then
    # choose the tag dimension and specify the tag key to use.
    member type_ : (AWS::CostExplorer::CostCategoryRuleType | ::String), "Type", converter: AWS::CostExplorer::Converters::CostCategoryRuleType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostCategoryRuleType, CostCategoryRuleType,
    {Regular, "REGULAR", ""},
    {InheritedValue, "INHERITED_VALUE", ""},
  )

  # The rule schema version in this particular cost category.
  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostCategoryRuleVersion, CostCategoryRuleVersion,
    {CostCategoryExpressionv1, "CostCategoryExpression.v1", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostCategorySplitChargeMethod, CostCategorySplitChargeMethod,
    {Fixed, "FIXED", ""},
    {Proportional, "PROPORTIONAL", ""},
    {Even, "EVEN", ""},
  )

  # Use the split charge rule to split the cost of one cost category value
  # across several other target values.
  class CostCategorySplitChargeRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cost category value that you want to split. That value can't be
    # used as a source or a target in other split charge rules. To indicate
    # uncategorized costs, you can use an empty string as the source.
    member source : ::String, "Source", required: true

    # **Required.**
    # The cost category values that you want to split costs across. These
    # values can't be used as a source in other split charge rules.
    member targets : ::Array(::String), "Targets", required: true

    # **Required.**
    # The method that's used to define how to split your source costs across
    # your targets.
    #
    # `Proportional` – Allocates charges across your targets based on the
    # proportional weighted cost of each target.
    #
    # `Fixed` – Allocates charges across your targets based on your
    # defined allocation percentage.
    #
    # `Even` – Allocates costs evenly across all targets.
    member method : (AWS::CostExplorer::CostCategorySplitChargeMethod | ::String), "Method", converter: AWS::CostExplorer::Converters::CostCategorySplitChargeMethod, required: true

    # The parameters for a split charge method. This is only required for
    # the `FIXED` method.
    #
    # For the `FIXED` method, specify one `ALLOCATION_PERCENTAGES` parameter
    # with one value for each target, in the same order as `Targets`. Each
    # value must be a positive number, and the values must add up to 100.
    # Use `ALLOCATION_PERCENTAGES` only with the `FIXED` method.
    member parameters : ::Array(AWS::CostExplorer::CostCategorySplitChargeRuleParameter), "Parameters"

    define_shape_methods
  end

  # The parameters for a split charge method.
  class CostCategorySplitChargeRuleParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The parameter type.
    member type_ : (AWS::CostExplorer::CostCategorySplitChargeRuleParameterType | ::String), "Type", converter: AWS::CostExplorer::Converters::CostCategorySplitChargeRuleParameterType, required: true

    # **Required.**
    # The parameter values. For `ALLOCATION_PERCENTAGES`, specify one
    # percentage for each target, in the same order as `Targets`. The
    # percentages must add up to 100.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostCategorySplitChargeRuleParameterType, CostCategorySplitChargeRuleParameterType,
    {AllocationPercentages, "ALLOCATION_PERCENTAGES", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostCategoryStatus, CostCategoryStatus,
    {Processing, "PROCESSING", ""},
    {Applied, "APPLIED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::CostCategoryStatusComponent, CostCategoryStatusComponent,
    {CostExplorer, "COST_EXPLORER", ""},
  )

  # The Cost Categories values used for filtering the costs.
  #
  # In operations that support `ABSENT`, such as `GetCostAndUsage`, you can
  # filter on resources that aren't mapped to any Cost Categories. Set
  # `MatchOptions` to `ABSENT` and omit `Key` and `Values`. Not all
  # operations support `ABSENT`. For example, `GetReservationCoverage`,
  # `GetSavingsPlansCoverage`, and cost category rules don't.
  #
  # To filter on resources without a given Cost Categories key, set
  # `MatchOptions` to `ABSENT`, specify the `Key`, and omit `Values`.
  #
  # A `Key` without `Values` doesn't apply `ABSENT`. In Cost Explorer
  # operations such as `GetCostAndUsage`, unless `MatchOptions` includes
  # `ABSENT`, you must specify both `Key` and `Values`, or the request fails
  # with a `ValidationException`.
  #
  # If `MatchOptions` includes `ABSENT` and you also specify `Values`, the
  # request fails with a `ValidationException`.
  class CostCategoryValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member key : ::String, "Key"

    # The specific value of the cost category.
    member values : ::Array(::String), "Values"

    # The match options that you can use to filter your results. The
    # supported values depend on the operation. Refer to the documentation
    # for each specific API to see what is supported. For example,
    # `GetCostAndUsage` supports the following values:
    #
    # - `EQUALS` - Matches values exactly.
    # - `ABSENT` - Matches costs that don't have a value for the key.
    # - `CASE_SENSITIVE` - Matches values with case sensitivity.
    #
    # The default values for `MatchOptions` are `EQUALS` and
    # `CASE_SENSITIVE`.
    member match_options : ::Array((AWS::CostExplorer::MatchOption | ::String)), "MatchOptions", converter: ::JSON::ArrayConverter(AWS::CostExplorer::Converters::MatchOption)

    define_shape_methods
  end

  # Represents a collection of cost drivers and their associated metrics for
  # cost comparison analysis.
  class CostComparisonDriver
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_selector : AWS::CostExplorer::Expression, "CostSelector"

    # A mapping of metric names to their comparison values.
    member metrics : ::Hash(::String, AWS::CostExplorer::ComparisonMetricValue), "Metrics"

    # An array of cost drivers, each representing a cost difference between
    # the baseline and comparison time periods. Each entry also includes a
    # metric delta (for example, usage change) that contributed to the cost
    # variance, along with the identifier and type of change.
    member cost_drivers : ::Array(AWS::CostExplorer::CostDriver), "CostDrivers"

    define_shape_methods
  end

  # Represents factors that contribute to cost variations between the
  # baseline and comparison time periods, including the type of driver, an
  # identifier of the driver, and associated metrics.
  class CostDriver
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category or classification of the cost driver.
    #
    # Values include: BUNDLED_DISCOUNT, CREDIT, OUT_OF_CYCLE_CHARGE, REFUND,
    # RECURRING_RESERVATION_FEE, RESERVATION_USAGE, RI_VOLUME_DISCOUNT,
    # SAVINGS_PLAN_USAGE, SAVINGS_PLAN_RECURRING_FEE, SUPPORT_FEE, TAX,
    # UPFRONT_RESERVATION_FEE, USAGE_CHANGE, COMMITMENT
    member type_ : ::String, "Type"

    # The specific identifier of the cost driver.
    member name : ::String, "Name"

    # A mapping of metric names to their comparison values, measuring the
    # impact of this cost driver.
    member metrics : ::Hash(::String, AWS::CostExplorer::ComparisonMetricValue), "Metrics"

    define_shape_methods
  end

  # The amount of instance usage that a reservation covered.
  class Coverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of instance usage that the reservation covered, in hours.
    member coverage_hours : AWS::CostExplorer::CoverageHours, "CoverageHours"

    # The amount of instance usage that the reservation covered, in
    # normalized units.
    member coverage_normalized_units : AWS::CostExplorer::CoverageNormalizedUnits, "CoverageNormalizedUnits"

    # The cost of the On-Demand Instance usage that reservations didn't
    # cover, at public On-Demand rates.
    member coverage_cost : AWS::CostExplorer::CoverageCost, "CoverageCost"

    define_shape_methods
  end

  # Reservation coverage for a specified period, in hours.
  class CoverageByTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The period that this coverage was used over.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod"

    # The groups of instances that the reservation covered.
    member groups : ::Array(AWS::CostExplorer::ReservationCoverageGroup), "Groups"

    # The total reservation coverage, in hours.
    member total : AWS::CostExplorer::Coverage, "Total"

    define_shape_methods
  end

  # The cost of the On-Demand Instance usage that reservations didn't cover.
  class CoverageCost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cost of the On-Demand Instance usage that reservations didn't
    # cover (the usage in `OnDemandHours`), at public On-Demand rates. It
    # doesn't include Spot usage or usage that Savings Plans covered. This
    # isn't your billed cost. It's 0 for usage that has no public On-Demand
    # rate.
    member on_demand_cost : ::String, "OnDemandCost"

    define_shape_methods
  end

  # How long a running instance either used a reservation or was On-Demand.
  class CoverageHours
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of instance running hours that On-Demand Instances covered.
    member on_demand_hours : ::String, "OnDemandHours"

    # The number of instance running hours that reservations covered.
    member reserved_hours : ::String, "ReservedHours"

    # The total instance usage, in hours.
    member total_running_hours : ::String, "TotalRunningHours"

    # The percentage of instance hours that a reservation covered.
    member coverage_hours_percentage : ::String, "CoverageHoursPercentage"

    define_shape_methods
  end

  # The amount of instance usage, in normalized units. You can use
  # normalized units to see your EC2 usage for multiple sizes of instances
  # in a uniform way. For example, suppose that you run an xlarge instance
  # and a 2xlarge instance. If you run both instances for the same amount of
  # time, the 2xlarge instance uses twice as much of your reservation as the
  # xlarge instance, even though both instances show only one instance-hour.
  # When you use normalized units instead of instance-hours, the xlarge
  # instance used 8 normalized units, and the 2xlarge instance used 16
  # normalized units.
  #
  # For more information, see [Modifying Reserved
  # Instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-modifying.html)
  # in the *Amazon Elastic Compute Cloud User Guide for Linux Instances*.
  class CoverageNormalizedUnits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of normalized units that are covered by On-Demand Instances
    # instead of a reservation.
    member on_demand_normalized_units : ::String, "OnDemandNormalizedUnits"

    # The number of normalized units that a reservation covers.
    member reserved_normalized_units : ::String, "ReservedNormalizedUnits"

    # The total number of normalized units that you used.
    member total_running_normalized_units : ::String, "TotalRunningNormalizedUnits"

    # The percentage of your used instance normalized units that a
    # reservation covers.
    member coverage_normalized_units_percentage : ::String, "CoverageNormalizedUnitsPercentage"

    define_shape_methods
  end

  class CreateAnomalyMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cost anomaly detection monitor object that you want to create.
    member anomaly_monitor : AWS::CostExplorer::AnomalyMonitor, "AnomalyMonitor", required: true

    # An optional list of tags to associate with the specified
    # [`AnomalyMonitor`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html).
    # You can use resource tags to control access to your `monitor` using
    # IAM policies.
    #
    # Each tag consists of a key and a value, and each key must be unique
    # for the resource. The following restrictions apply to resource tags:
    #
    # - Although the maximum number of array members is 200, you can assign
    #   a maximum of 50 user-tags to one resource. The remaining are
    #   reserved for Amazon Web Services use
    # - The maximum length of a key is 128 characters
    # - The maximum length of a value is 256 characters
    # - Keys and values can only contain alphanumeric characters, spaces,
    #   and any of the following: `_.:/=+@-`
    # - Keys and values are case sensitive
    # - Keys and values are trimmed for any leading or trailing whitespaces
    # - Don’t use `aws:` as a prefix for your keys. This prefix is
    #   reserved for Amazon Web Services use
    member resource_tags : ::Array(AWS::CostExplorer::ResourceTag), "ResourceTags"

    define_shape_methods
  end

  class CreateAnomalyMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of your newly created cost anomaly detection
    # monitor.
    member monitor_arn : ::String, "MonitorArn", required: true

    define_shape_methods
  end

  class CreateAnomalySubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cost anomaly subscription object that you want to create.
    member anomaly_subscription : AWS::CostExplorer::AnomalySubscription, "AnomalySubscription", required: true

    # An optional list of tags to associate with the specified
    # [`AnomalySubscription`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html).
    # You can use resource tags to control access to your `subscription`
    # using IAM policies.
    #
    # Each tag consists of a key and a value, and each key must be unique
    # for the resource. The following restrictions apply to resource tags:
    #
    # - Although the maximum number of array members is 200, you can assign
    #   a maximum of 50 user-tags to one resource. The remaining are
    #   reserved for Amazon Web Services use
    # - The maximum length of a key is 128 characters
    # - The maximum length of a value is 256 characters
    # - Keys and values can only contain alphanumeric characters, spaces,
    #   and any of the following: `_.:/=+@-`
    # - Keys and values are case sensitive
    # - Keys and values are trimmed for any leading or trailing whitespaces
    # - Don’t use `aws:` as a prefix for your keys. This prefix is
    #   reserved for Amazon Web Services use
    member resource_tags : ::Array(AWS::CostExplorer::ResourceTag), "ResourceTags"

    define_shape_methods
  end

  class CreateAnomalySubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of your newly created cost anomaly subscription.
    member subscription_arn : ::String, "SubscriptionArn", required: true

    define_shape_methods
  end

  class CreateCostCategoryDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "Name", required: true

    # The cost category's effective start date. It can only be a billing
    # start date (first day of the month). If the date isn't provided, it's
    # the first day of the current month. Dates can't be before the previous
    # twelve months, or in the future.
    member effective_start : ::String, "EffectiveStart"

    # **Required.**
    member rule_version : (AWS::CostExplorer::CostCategoryRuleVersion | ::String), "RuleVersion", converter: AWS::CostExplorer::Converters::CostCategoryRuleVersion, required: true

    # **Required.**
    # The cost category rules used to categorize costs. For more
    # information, see
    # [CostCategoryRule](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html).
    member rules : ::Array(AWS::CostExplorer::CostCategoryRule), "Rules", required: true

    member default_value : ::String, "DefaultValue"

    # The split charge rules used to allocate your charges between your cost
    # category values.
    member split_charge_rules : ::Array(AWS::CostExplorer::CostCategorySplitChargeRule), "SplitChargeRules"

    # An optional list of tags to associate with the specified
    # [`CostCategory`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategory.html).
    # You can use resource tags to control access to your `cost category`
    # using IAM policies.
    #
    # Each tag consists of a key and a value, and each key must be unique
    # for the resource. The following restrictions apply to resource tags:
    #
    # - Although the maximum number of array members is 200, you can assign
    #   a maximum of 50 user-tags to one resource. The remaining are
    #   reserved for Amazon Web Services use
    # - The maximum length of a key is 128 characters
    # - The maximum length of a value is 256 characters
    # - Keys and values can only contain alphanumeric characters, spaces,
    #   and any of the following: `_.:/=+@-`
    # - Keys and values are case sensitive
    # - Keys and values are trimmed for any leading or trailing whitespaces
    # - Don’t use `aws:` as a prefix for your keys. This prefix is
    #   reserved for Amazon Web Services use
    member resource_tags : ::Array(AWS::CostExplorer::ResourceTag), "ResourceTags"

    define_shape_methods
  end

  class CreateCostCategoryDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for your newly created cost category.
    member cost_category_arn : ::String, "CostCategoryArn"

    # The cost category's effective start date. It can only be a billing
    # start date (first day of the month).
    member effective_start : ::String, "EffectiveStart"

    define_shape_methods
  end

  # Context about the current instance.
  class CurrentInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Resource ID of the current instance.
    member resource_id : ::String, "ResourceId"

    # The name that you given an instance. This field shows as blank if you
    # haven't given the instance a name.
    member instance_name : ::String, "InstanceName"

    # Cost allocation resource tags that are applied to the instance.
    member tags : ::Array(AWS::CostExplorer::TagValues), "Tags"

    # Details about the resource and utilization.
    member resource_details : AWS::CostExplorer::ResourceDetails, "ResourceDetails"

    # Utilization information of the current instance during the lookback
    # period.
    member resource_utilization : AWS::CostExplorer::ResourceUtilization, "ResourceUtilization"

    # The number of hours during the lookback period that's covered by
    # reservations.
    member reservation_covered_hours_in_lookback_period : ::String, "ReservationCoveredHoursInLookbackPeriod"

    # The number of hours during the lookback period that's covered by
    # Savings Plans.
    member savings_plans_covered_hours_in_lookback_period : ::String, "SavingsPlansCoveredHoursInLookbackPeriod"

    # The number of hours during the lookback period that's billed at
    # On-Demand rates.
    member on_demand_hours_in_lookback_period : ::String, "OnDemandHoursInLookbackPeriod"

    # The total number of hours that the instance ran during the lookback
    # period.
    member total_running_hours_in_lookback_period : ::String, "TotalRunningHoursInLookbackPeriod"

    # The current On-Demand cost of operating this instance on a monthly
    # basis.
    member monthly_cost : ::String, "MonthlyCost"

    # The currency code that Amazon Web Services used to calculate the costs
    # for this instance.
    member currency_code : ::String, "CurrencyCode"

    define_shape_methods
  end

  struct DataUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested data is unavailable.
  class DataUnavailableException < ServiceError
    json_error DataUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  # The time period of the request.
  class DateInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The beginning of the time period. The start date is inclusive. For
    # example, if `start` is `2017-01-01`, Amazon Web Services retrieves
    # cost and usage data starting at `2017-01-01` up to the end date. The
    # start date must be equal to or no later than the current date to avoid
    # a validation error.
    member start : ::String, "Start", required: true

    # **Required.**
    # The end of the time period. The end date is exclusive. For example, if
    # `end` is `2017-05-01`, Amazon Web Services retrieves cost and usage
    # data from the start date up to, but not including, `2017-05-01`.
    member end_ : ::String, "End", required: true

    define_shape_methods
  end

  class DeleteAnomalyMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the cost anomaly monitor that you want to
    # delete.
    member monitor_arn : ::String, "MonitorArn", required: true

    define_shape_methods
  end

  class DeleteAnomalyMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAnomalySubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the cost anomaly subscription that you want
    # to delete.
    member subscription_arn : ::String, "SubscriptionArn", required: true

    define_shape_methods
  end

  class DeleteAnomalySubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCostCategoryDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn", required: true

    define_shape_methods
  end

  class DeleteCostCategoryDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn"

    # The effective end date of the cost category after you delete it. The
    # deleted cost category doesn't categorize costs after this date.
    member effective_end : ::String, "EffectiveEnd"

    define_shape_methods
  end

  class DescribeCostCategoryDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn", required: true

    # The date when the cost category was effective.
    member effective_on : ::String, "EffectiveOn"

    define_shape_methods
  end

  class DescribeCostCategoryDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_category : AWS::CostExplorer::CostCategory, "CostCategory"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::Dimension, Dimension,
    {Az, "AZ", ""},
    {InstanceType, "INSTANCE_TYPE", ""},
    {LinkedAccount, "LINKED_ACCOUNT", ""},
    {PayerAccount, "PAYER_ACCOUNT", ""},
    {LinkedAccountName, "LINKED_ACCOUNT_NAME", ""},
    {Operation, "OPERATION", ""},
    {PurchaseType, "PURCHASE_TYPE", ""},
    {Region, "REGION", ""},
    {Service, "SERVICE", ""},
    {ServiceCode, "SERVICE_CODE", ""},
    {UsageType, "USAGE_TYPE", ""},
    {UsageTypeGroup, "USAGE_TYPE_GROUP", ""},
    {RecordType, "RECORD_TYPE", ""},
    {OperatingSystem, "OPERATING_SYSTEM", ""},
    {Tenancy, "TENANCY", ""},
    {Scope, "SCOPE", ""},
    {Platform, "PLATFORM", ""},
    {SubscriptionId, "SUBSCRIPTION_ID", ""},
    {LegalEntityName, "LEGAL_ENTITY_NAME", ""},
    {DeploymentOption, "DEPLOYMENT_OPTION", ""},
    {DatabaseEngine, "DATABASE_ENGINE", ""},
    {CacheEngine, "CACHE_ENGINE", ""},
    {InstanceTypeFamily, "INSTANCE_TYPE_FAMILY", ""},
    {BillingEntity, "BILLING_ENTITY", ""},
    {ReservationId, "RESERVATION_ID", ""},
    {ResourceId, "RESOURCE_ID", ""},
    {RightsizingType, "RIGHTSIZING_TYPE", ""},
    {SavingsPlansType, "SAVINGS_PLANS_TYPE", ""},
    {SavingsPlanArn, "SAVINGS_PLAN_ARN", ""},
    {PaymentOption, "PAYMENT_OPTION", ""},
    {AgreementEndDateTimeAfter, "AGREEMENT_END_DATE_TIME_AFTER", ""},
    {AgreementEndDateTimeBefore, "AGREEMENT_END_DATE_TIME_BEFORE", ""},
    {InvoicingEntity, "INVOICING_ENTITY", ""},
    {AnomalyTotalImpactAbsolute, "ANOMALY_TOTAL_IMPACT_ABSOLUTE", ""},
    {AnomalyTotalImpactPercentage, "ANOMALY_TOTAL_IMPACT_PERCENTAGE", ""},
    {ProductAttribute, "PRODUCT_ATTRIBUTE", ""},
    {IdentityCenterUser, "IDENTITY_CENTER_USER", ""},
    {IamPrincipal, "IAM_PRINCIPAL", ""},
    {IdentityCenterGroup, "IDENTITY_CENTER_GROUP", ""},
  )

  # The metadata that you can use to filter and group your results. You can
  # use `GetDimensionValues` to find specific values.
  class DimensionValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the metadata types that you can use to filter and group
    # your results. For example, `AZ` returns a list of Availability Zones.
    #
    # Not all dimensions are supported in each API. Refer to the
    # documentation for each specific API to see what is supported.
    #
    # `LINKED_ACCOUNT_NAME` and `SERVICE_CODE` can only be used in
    # [CostCategoryRule](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html).
    #
    # `ANOMALY_TOTAL_IMPACT_ABSOLUTE` and `ANOMALY_TOTAL_IMPACT_PERCENTAGE`
    # can only be used in
    # [AnomalySubscriptions](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html).
    #
    # Use `PRODUCT_ATTRIBUTE` only as the `Dimension` in
    # `GetDimensionValues`. To filter or group by product attributes, use
    # the `ProductAttributes` field of `Expression` or the
    # `PRODUCT_ATTRIBUTE` group type.
    member key : (AWS::CostExplorer::Dimension | ::String), "Key", converter: AWS::CostExplorer::Converters::Dimension

    # The metadata values that you can use to filter and group your results.
    # You can use `GetDimensionValues` to find specific values.
    member values : ::Array(::String), "Values"

    # The match options that you can use to filter your results.
    #
    # The supported `MatchOptions` values depend on the operation. Refer to
    # the documentation for each specific API to see what is supported. For
    # example, for `Dimensions` filters, `GetCostAndUsage` supports only
    # `EQUALS` and `CASE_SENSITIVE`. Other match options are supported only
    # by specific operations, such as cost category rules and anomaly
    # subscriptions.
    #
    # The default values for `MatchOptions` are `EQUALS` and
    # `CASE_SENSITIVE`.
    member match_options : ::Array((AWS::CostExplorer::MatchOption | ::String)), "MatchOptions", converter: ::JSON::ArrayConverter(AWS::CostExplorer::Converters::MatchOption)

    define_shape_methods
  end

  # The metadata of a specific type that you can use to filter and group
  # your results. You can use `GetDimensionValues` to find specific values.
  class DimensionValuesWithAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of a dimension with a specific attribute.
    member value : ::String, "Value"

    # The attribute that applies to a specific `Dimension`.
    member attributes : ::Hash(::String, ::String), "Attributes"

    define_shape_methods
  end

  # The field that contains a list of disk (local storage) metrics that are
  # associated with the current instance.
  class DiskResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of read operations per second.
    member disk_read_ops_per_second : ::String, "DiskReadOpsPerSecond"

    # The maximum number of write operations per second.
    member disk_write_ops_per_second : ::String, "DiskWriteOpsPerSecond"

    # The maximum read throughput operations per second.
    member disk_read_bytes_per_second : ::String, "DiskReadBytesPerSecond"

    # The maximum write throughput operations per second.
    member disk_write_bytes_per_second : ::String, "DiskWriteBytesPerSecond"

    define_shape_methods
  end

  # The DynamoDB reservations that Amazon Web Services recommends that you
  # purchase.
  class DynamoDBCapacityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The capacity unit of the recommended reservation.
    member capacity_units : ::String, "CapacityUnits"

    # The Amazon Web Services Region of the recommended reservation.
    member region : ::String, "Region"

    define_shape_methods
  end

  # The EBS field that contains a list of EBS metrics that are associated
  # with the current instance.
  class EBSResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of read operations per second.
    member ebs_read_ops_per_second : ::String, "EbsReadOpsPerSecond"

    # The maximum number of write operations per second.
    member ebs_write_ops_per_second : ::String, "EbsWriteOpsPerSecond"

    # The maximum size of read operations per second
    member ebs_read_bytes_per_second : ::String, "EbsReadBytesPerSecond"

    # The maximum size of write operations per second.
    member ebs_write_bytes_per_second : ::String, "EbsWriteBytesPerSecond"

    define_shape_methods
  end

  # Details about the Amazon EC2 reservations that Amazon Web Services
  # recommends that you purchase.
  class EC2InstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance family of the recommended reservation.
    member family : ::String, "Family"

    # The type of instance that Amazon Web Services recommends.
    member instance_type : ::String, "InstanceType"

    # The Amazon Web Services Region of the recommended reservation.
    member region : ::String, "Region"

    # The Availability Zone of the recommended reservation.
    member availability_zone : ::String, "AvailabilityZone"

    # The platform of the recommended reservation. The platform is the
    # specific combination of operating system, license model, and software
    # on an instance.
    member platform : ::String, "Platform"

    # Determines whether the recommended reservation is dedicated or shared.
    member tenancy : ::String, "Tenancy"

    # Determines whether the recommendation is for a current-generation
    # instance.
    member current_generation : ::Bool, "CurrentGeneration", default: false

    # Determines whether the recommended reservation is size flexible.
    member size_flex_eligible : ::Bool, "SizeFlexEligible", default: false

    define_shape_methods
  end

  # Details on the Amazon EC2 Resource.
  class EC2ResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The hourly public On-Demand rate for the instance type.
    member hourly_on_demand_rate : ::String, "HourlyOnDemandRate"

    # The type of Amazon Web Services instance.
    member instance_type : ::String, "InstanceType"

    # The platform of the Amazon Web Services instance. The platform is the
    # specific combination of operating system, license model, and software
    # on an instance.
    member platform : ::String, "Platform"

    # The Amazon Web Services Region of the instance.
    member region : ::String, "Region"

    # The SKU of the product.
    member sku : ::String, "Sku"

    # The memory capacity of the Amazon Web Services instance.
    member memory : ::String, "Memory"

    # The network performance capacity of the Amazon Web Services instance.
    member network_performance : ::String, "NetworkPerformance"

    # The disk storage of the Amazon Web Services instance. This doesn't
    # include EBS storage.
    member storage : ::String, "Storage"

    # The number of VCPU cores in the Amazon Web Services instance type.
    member vcpu : ::String, "Vcpu"

    define_shape_methods
  end

  # Utilization metrics for the instance.
  class EC2ResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum observed or expected CPU utilization of the instance.
    member max_cpu_utilization_percentage : ::String, "MaxCpuUtilizationPercentage"

    # The maximum observed or expected memory utilization of the instance.
    member max_memory_utilization_percentage : ::String, "MaxMemoryUtilizationPercentage"

    # The maximum observed or expected storage utilization of the instance.
    # This doesn't include EBS storage.
    member max_storage_utilization_percentage : ::String, "MaxStorageUtilizationPercentage"

    # The EBS field that contains a list of EBS metrics that are associated
    # with the current instance.
    member ebs_resource_utilization : AWS::CostExplorer::EBSResourceUtilization, "EBSResourceUtilization"

    # The field that contains a list of disk (local storage) metrics that
    # are associated with the current instance.
    member disk_resource_utilization : AWS::CostExplorer::DiskResourceUtilization, "DiskResourceUtilization"

    # The network field that contains a list of network metrics that are
    # associated with the current instance.
    member network_resource_utilization : AWS::CostExplorer::NetworkResourceUtilization, "NetworkResourceUtilization"

    define_shape_methods
  end

  # The Amazon EC2 hardware specifications that you want Amazon Web Services
  # to provide recommendations for.
  class EC2Specification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether you want a recommendation for standard or
    # convertible reservations.
    member offering_class : (AWS::CostExplorer::OfferingClass | ::String), "OfferingClass", converter: AWS::CostExplorer::Converters::OfferingClass

    define_shape_methods
  end

  # Details about the Amazon OpenSearch Service reservations that Amazon Web
  # Services recommends that you purchase.
  class ESInstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The class of instance that Amazon Web Services recommends.
    member instance_class : ::String, "InstanceClass"

    # The size of instance that Amazon Web Services recommends.
    member instance_size : ::String, "InstanceSize"

    # The Amazon Web Services Region of the recommended reservation.
    member region : ::String, "Region"

    # Determines whether the recommendation is for a current-generation
    # instance.
    member current_generation : ::Bool, "CurrentGeneration", default: false

    # Determines whether the recommended reservation is size flexible.
    member size_flex_eligible : ::Bool, "SizeFlexEligible", default: false

    define_shape_methods
  end

  # Details about the Amazon ElastiCache reservations that Amazon Web
  # Services recommends that you purchase.
  class ElastiCacheInstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance family of the recommended reservation.
    member family : ::String, "Family"

    # The type of node that Amazon Web Services recommends.
    member node_type : ::String, "NodeType"

    # The Amazon Web Services Region of the recommended reservation.
    member region : ::String, "Region"

    # The description of the recommended reservation.
    member product_description : ::String, "ProductDescription"

    # Determines whether the recommendation is for a current generation
    # instance.
    member current_generation : ::Bool, "CurrentGeneration", default: false

    # Determines whether the recommended reservation is size flexible.
    member size_flex_eligible : ::Bool, "SizeFlexEligible", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::ErrorCode, ErrorCode,
    {NoUsageFound, "NO_USAGE_FOUND", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {InvalidSavingsPlansToAdd, "INVALID_SAVINGS_PLANS_TO_ADD", ""},
    {InvalidSavingsPlansToExclude, "INVALID_SAVINGS_PLANS_TO_EXCLUDE", ""},
    {InvalidAccountId, "INVALID_ACCOUNT_ID", ""},
  )

  # Use `Expression` to filter in various Cost Explorer APIs.
  #
  # Not all `Expression` types are supported in each API. Refer to the
  # documentation for each specific API to see what is supported.
  #
  # There are two patterns:
  #
  # - Simple dimension values. There are four types of simple dimension
  #   values: `CostCategories`, `Tags`, `Dimensions`, and
  #   `ProductAttributes`. Specify the `CostCategories` field to define a
  #   filter that acts on Cost Categories.
  # - Specify the `Tags` field to define a filter that acts on Cost
  #   Allocation Tags.
  # - Specify the `Dimensions` field to define a filter that acts on the
  #   [`DimensionValues`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html).
  # - Specify the `ProductAttributes` field to define a filter that acts on
  #   the product attributes of supported services, such as Amazon Bedrock.
  #   Only `GetCostAndUsage`, `GetCostAndUsageWithResources`,
  #   `GetDimensionValues` (in the `COST_AND_USAGE` context), `GetTags`,
  #   `GetCostCategories`, and `CostCategoryRule` support
  #   `ProductAttributes`. For the supported services, keys and `SERVICE`
  #   filter rules, see
  #   [`ProductAttributeValues`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html).
  #
  # For each filter type, you can set the dimension name and values for the
  # filters that you plan to use.
  #
  # - For example, you can filter for `REGION==us-east-1 OR
  #   REGION==us-west-1`. For `GetRightsizingRecommendation`, the Region is
  #   a full name (for example, `REGION==US East (N. Virginia)`.
  # - The corresponding `Expression` for this example is as follows: `{
  #   "Dimensions": { "Key": "REGION", "Values": [ "us-east-1", "us-west-1"
  #   ] } }`
  # - As shown in the previous example, lists of dimension values are
  #   combined with `OR` when applying the filter.
  #
  # You can also set different match options to further control how the
  # filter behaves. Not all APIs support match options. Refer to the
  # documentation for each specific API to see what is supported.
  #
  # - For example, you can filter for linked account names that start with
  #   "a".
  # - The corresponding `Expression` for this example is as follows: `{
  #   "Dimensions": { "Key": "LINKED_ACCOUNT_NAME", "MatchOptions": [
  #   "STARTS_WITH" ], "Values": [ "a" ] } }`
  #
  # Compound `Expression` types with logical operations.
  #
  # - You can use multiple `Expression` types and the logical operators
  #   `AND/OR/NOT` to create a list of one or more `Expression` objects. By
  #   doing this, you can filter by more advanced options.
  # - For example, you can filter by `((REGION == us-east-1 OR REGION ==
  #   us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE != DataTransfer)`.
  # - The corresponding `Expression` for this example is as follows: `{
  #   "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values": [
  #   "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName", "Values":
  #   ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key": "USAGE_TYPE",
  #   "Values": ["DataTransfer"] }}} ] }`
  #
  # **Note:**
  #
  # Because each `Expression` can have only one operator, the service
  # returns an error if more than one is specified. The following example
  # shows an `Expression` object that creates an error: `{ "And": [ ... ],
  # "Dimensions": { "Key": "USAGE_TYPE", "Values": [ "DataTransfer" ] } }`
  #
  # The following is an example of the corresponding error message:
  # `"Expression has more than one roots. Only one root operator is allowed
  # for each expression: And, Or, Not, Dimensions, Tags, CostCategories"`
  #
  # **Note:**
  #
  # For the `GetRightsizingRecommendation` action, a combination of OR and
  # NOT isn't supported. OR isn't supported between different dimensions, or
  # dimensions and tags. NOT operators aren't supported. Dimensions are also
  # limited to `LINKED_ACCOUNT`, `REGION`, or `RIGHTSIZING_TYPE`.
  #
  # For the `GetReservationPurchaseRecommendation` action, only NOT is
  # supported. AND and OR aren't supported. Dimensions are limited to
  # `LINKED_ACCOUNT`.
  class Expression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Return results that match either `Dimension` object.
    member or : ::Array(AWS::CostExplorer::Expression), "Or"

    # Return results that match both `Dimension` objects.
    member and : ::Array(AWS::CostExplorer::Expression), "And"

    # Return results that don't match a `Dimension` object.
    member not : AWS::CostExplorer::Expression, "Not"

    # The specific `Dimension` to use for `Expression`.
    member dimensions : AWS::CostExplorer::DimensionValues, "Dimensions"

    # The specific `Tag` to use for `Expression`.
    member tags : AWS::CostExplorer::TagValues, "Tags"

    # The filter that's based on `CostCategory` values.
    member cost_categories : AWS::CostExplorer::CostCategoryValues, "CostCategories"

    # The filter that's based on `ProductAttributeValues`. Use it to filter
    # the costs of supported services, such as Amazon Bedrock, by product
    # attributes. The following operations support this filter:
    # `GetCostAndUsage`, `GetCostAndUsageWithResources`,
    # `GetDimensionValues` (in the `COST_AND_USAGE` context), `GetTags`, and
    # `GetCostCategories`. Cost category rules also support product
    # attributes. For more information, see
    # [CostCategoryRule](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html).
    # For the supported services and keys, see
    # [`ProductAttributeValues`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html).
    member product_attributes : AWS::CostExplorer::ProductAttributeValues, "ProductAttributes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::FindingReasonCode, FindingReasonCode,
    {CpuOverProvisioned, "CPU_OVER_PROVISIONED", ""},
    {CpuUnderProvisioned, "CPU_UNDER_PROVISIONED", ""},
    {MemoryOverProvisioned, "MEMORY_OVER_PROVISIONED", ""},
    {MemoryUnderProvisioned, "MEMORY_UNDER_PROVISIONED", ""},
    {EbsThroughputOverProvisioned, "EBS_THROUGHPUT_OVER_PROVISIONED", ""},
    {EbsThroughputUnderProvisioned, "EBS_THROUGHPUT_UNDER_PROVISIONED", ""},
    {EbsIopsOverProvisioned, "EBS_IOPS_OVER_PROVISIONED", ""},
    {EbsIopsUnderProvisioned, "EBS_IOPS_UNDER_PROVISIONED", ""},
    {NetworkBandwidthOverProvisioned, "NETWORK_BANDWIDTH_OVER_PROVISIONED", ""},
    {NetworkBandwidthUnderProvisioned, "NETWORK_BANDWIDTH_UNDER_PROVISIONED", ""},
    {NetworkPpsOverProvisioned, "NETWORK_PPS_OVER_PROVISIONED", ""},
    {NetworkPpsUnderProvisioned, "NETWORK_PPS_UNDER_PROVISIONED", ""},
    {DiskIopsOverProvisioned, "DISK_IOPS_OVER_PROVISIONED", ""},
    {DiskIopsUnderProvisioned, "DISK_IOPS_UNDER_PROVISIONED", ""},
    {DiskThroughputOverProvisioned, "DISK_THROUGHPUT_OVER_PROVISIONED", ""},
    {DiskThroughputUnderProvisioned, "DISK_THROUGHPUT_UNDER_PROVISIONED", ""},
  )

  # The forecast that's created for your query.
  class ForecastResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The period of time that the forecast covers.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod"

    # The mean value of the forecast.
    member mean_value : ::String, "MeanValue"

    # The lower limit for the prediction interval.
    member prediction_interval_lower_bound : ::String, "PredictionIntervalLowerBound"

    # The upper limit for the prediction interval.
    member prediction_interval_upper_bound : ::String, "PredictionIntervalUpperBound"

    define_shape_methods
  end

  struct GenerationExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A request to generate a recommendation or analysis is already in
  # progress.
  class GenerationExistsException < ServiceError
    json_error GenerationExistsExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::GenerationStatus, GenerationStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
  )

  # The summary of the Savings Plans recommendation generation.
  class GenerationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the ID for this specific recommendation.
    member recommendation_id : ::String, "RecommendationId"

    # Indicates whether the recommendation generation succeeded, is
    # processing, or failed.
    member generation_status : (AWS::CostExplorer::GenerationStatus | ::String), "GenerationStatus", converter: AWS::CostExplorer::Converters::GenerationStatus

    # Indicates the start time of the recommendation generation.
    member generation_started_time : ::String, "GenerationStartedTime"

    # Indicates the completion time of the recommendation generation.
    member generation_completion_time : ::String, "GenerationCompletionTime"

    # Indicates the estimated time for when the recommendation generation
    # will complete.
    member estimated_completion_time : ::String, "EstimatedCompletionTime"

    define_shape_methods
  end

  class GetAnomaliesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves all of the cost anomalies detected for a specific cost
    # anomaly monitor Amazon Resource Name (ARN).
    member monitor_arn : ::String, "MonitorArn"

    # **Required.**
    # Assigns the start and end dates for retrieving cost anomalies. The
    # returned anomaly object will have an `AnomalyEndDate` in the specified
    # time range.
    member date_interval : AWS::CostExplorer::AnomalyDateInterval, "DateInterval", required: true

    # Filters anomaly results by the feedback field on the anomaly object.
    member feedback : (AWS::CostExplorer::AnomalyFeedbackType | ::String), "Feedback", converter: AWS::CostExplorer::Converters::AnomalyFeedbackType

    # Filters anomaly results by the total impact field on the anomaly
    # object. For example, you can filter anomalies `GREATER_THAN 200.00` to
    # retrieve anomalies, with an estimated dollar impact greater than 200.
    member total_impact : AWS::CostExplorer::TotalImpactFilter, "TotalImpact"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    # The number of entries a paginated response contains.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetAnomaliesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of cost anomalies.
    member anomalies : ::Array(AWS::CostExplorer::Anomaly), "Anomalies", required: true

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetAnomalyMonitorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of cost anomaly monitor ARNs.
    member monitor_arn_list : ::Array(::String), "MonitorArnList"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    # The number of entries that a paginated response contains.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetAnomalyMonitorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of cost anomaly monitors that includes the detailed metadata
    # for each monitor.
    member anomaly_monitors : ::Array(AWS::CostExplorer::AnomalyMonitor), "AnomalyMonitors", required: true

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetAnomalySubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of cost anomaly subscription ARNs.
    member subscription_arn_list : ::Array(::String), "SubscriptionArnList"

    # Cost anomaly monitor ARNs.
    member monitor_arn : ::String, "MonitorArn"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    # The number of entries a paginated response contains.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetAnomalySubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of cost anomaly subscriptions that includes the detailed
    # metadata for each one.
    member anomaly_subscriptions : ::Array(AWS::CostExplorer::AnomalySubscription), "AnomalySubscriptions", required: true

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetApproximateUsageRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # How granular you want the data to be. You can enable data at hourly or
    # daily granularity.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity, required: true

    # The service metadata for the service or services you want to query. If
    # not specified, all elements are returned.
    member services : ::Array(::String), "Services"

    # **Required.**
    # The service to evaluate for the usage records. You can choose
    # resource-level data at daily granularity, or hourly granularity with
    # or without resource-level data.
    member approximation_dimension : (AWS::CostExplorer::ApproximationDimension | ::String), "ApproximationDimension", converter: AWS::CostExplorer::Converters::ApproximationDimension, required: true

    define_shape_methods
  end

  class GetApproximateUsageRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service metadata for the service or services in the response.
    member services : ::Hash(::String, ::Int64), "Services"

    # The total number of usage records for all services in the services
    # list.
    member total_records : ::Int64, "TotalRecords", default: 0_i64

    # The lookback period that's used for the estimation.
    member lookback_period : AWS::CostExplorer::DateInterval, "LookbackPeriod"

    define_shape_methods
  end

  class GetCommitmentPurchaseAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis ID that's associated with the commitment purchase
    # analysis.
    member analysis_id : ::String, "AnalysisId", required: true

    define_shape_methods
  end

  class GetCommitmentPurchaseAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The estimated time for when the analysis will complete.
    member estimated_completion_time : ::String, "EstimatedCompletionTime", required: true

    # **Required.**
    # The start time of the analysis.
    member analysis_started_time : ::String, "AnalysisStartedTime", required: true

    # **Required.**
    # The analysis ID that's associated with the commitment purchase
    # analysis.
    member analysis_id : ::String, "AnalysisId", required: true

    # **Required.**
    # The status of the analysis.
    member analysis_status : (AWS::CostExplorer::AnalysisStatus | ::String), "AnalysisStatus", converter: AWS::CostExplorer::Converters::AnalysisStatus, required: true

    # **Required.**
    # The configuration for the commitment purchase analysis.
    member commitment_purchase_analysis_configuration : AWS::CostExplorer::CommitmentPurchaseAnalysisConfiguration, "CommitmentPurchaseAnalysisConfiguration", required: true

    # The completion time of the analysis.
    member analysis_completion_time : ::String, "AnalysisCompletionTime"

    # The error code used for the analysis.
    member error_code : (AWS::CostExplorer::ErrorCode | ::String), "ErrorCode", converter: AWS::CostExplorer::Converters::ErrorCode

    # Details about the analysis.
    member analysis_details : AWS::CostExplorer::AnalysisDetails, "AnalysisDetails"

    define_shape_methods
  end

  class GetCostAndUsageComparisonsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # **Required.**
    # The reference time period for comparison. This time period serves as
    # the baseline against which other cost and usage data will be compared.
    # The interval must start and end on the first day of a month, with a
    # duration of exactly one month.
    member baseline_time_period : AWS::CostExplorer::DateInterval, "BaselineTimePeriod", required: true

    # **Required.**
    # The comparison time period for analysis. This time period's cost and
    # usage data will be compared against the baseline time period. The
    # interval must start and end on the first day of a month, with a
    # duration of exactly one month.
    member comparison_time_period : AWS::CostExplorer::DateInterval, "ComparisonTimePeriod", required: true

    # **Required.**
    # The cost and usage metric to compare. Valid values are
    # `AmortizedCost`, `BlendedCost`, `NetAmortizedCost`,
    # `NetUnblendedCost`, `NormalizedUsageAmount`, `UnblendedCost`, and
    # `UsageQuantity`.
    member metric_for_comparison : ::String, "MetricForComparison", required: true

    member filter : AWS::CostExplorer::Expression, "Filter"

    # You can group results using the attributes `DIMENSION`, `TAG`, and
    # `COST_CATEGORY`.
    member group_by : ::Array(AWS::CostExplorer::GroupDefinition), "GroupBy"

    # The maximum number of results that are returned for the request.
    member max_results : ::Int32, "MaxResults"

    # The token to retrieve the next set of paginated results.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetCostAndUsageComparisonsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of comparison results showing cost and usage metrics between
    # `BaselineTimePeriod` and `ComparisonTimePeriod`.
    member cost_and_usage_comparisons : ::Array(AWS::CostExplorer::CostAndUsageComparison), "CostAndUsageComparisons"

    # A summary of the total cost and usage, comparing amounts between
    # `BaselineTimePeriod` and `ComparisonTimePeriod` and their differences.
    # This total represents the aggregate total across all paginated
    # results, if the response spans multiple pages.
    member total_cost_and_usage : ::Hash(::String, AWS::CostExplorer::ComparisonMetricValue), "TotalCostAndUsage"

    # The token to retrieve the next set of paginated results.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetCostAndUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets the start date and end date for retrieving Amazon Web Services
    # costs. The start date is inclusive, but the end date is exclusive. For
    # example, if `start` is `2017-01-01` and `end` is `2017-05-01`, then
    # the cost and usage data is retrieved from `2017-01-01` up to and
    # including `2017-04-30` but not including `2017-05-01`.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # **Required.**
    # Sets the Amazon Web Services cost granularity to `MONTHLY` or `DAILY`,
    # or `HOURLY`. If `Granularity` isn't set, the response object doesn't
    # include the `Granularity`, either `MONTHLY` or `DAILY`, or `HOURLY`.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity, required: true

    # Filters Amazon Web Services costs by different dimensions. For
    # example, you can specify `SERVICE` and `LINKED_ACCOUNT` and get the
    # costs that are associated with that account's usage of that service.
    # You can nest `Expression` objects to define any combination of
    # dimension filters. For more information, see
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html).
    #
    # Valid values for `MatchOptions` for `Dimensions` are `EQUALS` and
    # `CASE_SENSITIVE`.
    #
    # Valid values for `MatchOptions` for `CostCategories`, `Tags`, and
    # `ProductAttributes` are `EQUALS`, `ABSENT`, and `CASE_SENSITIVE`.
    # Default values are `EQUALS` and `CASE_SENSITIVE`.
    #
    # You can filter by product attributes with or without grouping by them.
    # If you filter or group by product attributes, the results include only
    # the costs of supported services, and a `SERVICE` filter is optional.
    # For more information, see
    # [ProductAttributeValues](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html).
    #
    # If you include a `SERVICE` filter, it must apply to the whole request:
    # combine it with other filters by using `And`, and include it in every
    # branch of an `Or`. A `SERVICE` filter inside `Not` doesn't meet this
    # requirement, and the request fails with a `ValidationException`.
    member filter : AWS::CostExplorer::Expression, "Filter"

    # **Required.**
    # Which metrics are returned in the query. For more information about
    # blended and unblended rates, see [Why does the "blended" annotation
    # appear on some line items in my
    # bill?](http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/).
    #
    # Valid values are `AmortizedCost`, `BlendedCost`, `NetAmortizedCost`,
    # `NetUnblendedCost`, `NormalizedUsageAmount`, `UnblendedCost`,
    # `UsageQuantity`, `BilledCost`, `ContractedCost`, `ListCost`,
    # `PublicEquivalentBilledCost`, `PublicOnDemandCost`, and
    # `EstimatedContractedCost`.
    #
    # `BilledCost`, `ContractedCost`, `ListCost`,
    # `PublicEquivalentBilledCost`, and `PublicOnDemandCost` are cost
    # analytics metrics. They use the same definitions as the cost analytics
    # columns in Cost and Usage Report (CUR) 2.0.
    #
    # `EstimatedContractedCost` is supported only in requests that filter on
    # an artificial intelligence (AI) usage type group with the
    # `USAGE_TYPE_GROUP` dimension, such as `Bedrock: Inference Model
    # (Token)`. These requests can use only the `PublicOnDemandCost`,
    # `EstimatedContractedCost`, and `UsageQuantity` metrics.
    #
    # **Note:**
    #
    # If you return the `UsageQuantity` metric, the service aggregates all
    # usage numbers without taking into account the units. For example, if
    # you aggregate `usageQuantity` across all of Amazon EC2, the results
    # aren't meaningful because Amazon EC2 compute hours and data transfer
    # are measured in different units (for example, hours and GB). To get
    # more meaningful `UsageQuantity` metrics, filter by `UsageType` or
    # `UsageTypeGroups`.
    #
    # `Metrics` is required for `GetCostAndUsage` requests.
    member metrics : ::Array(::String), "Metrics", required: true

    # You can group Amazon Web Services costs using up to two different
    # groups, either dimensions, tag keys, cost categories, product
    # attributes, or any two group by types.
    #
    # Valid values for the `DIMENSION` type are `AZ`, `INSTANCE_TYPE`,
    # `LEGAL_ENTITY_NAME`, `INVOICING_ENTITY`, `LINKED_ACCOUNT`,
    # `OPERATION`, `PLATFORM`, `PURCHASE_TYPE`, `SERVICE`, `TENANCY`,
    # `RECORD_TYPE`, and `USAGE_TYPE`.
    #
    # In requests that filter on an AI usage type group, the `DIMENSION`
    # type also accepts the following values:
    #
    # - IAM_PRINCIPAL – The IAM principal that made your AI requests.
    # - IDENTITY_CENTER_GROUP – The IAM Identity Center group ID on your
    #   AI usage.
    # - IDENTITY_CENTER_USER – The IAM Identity Center user ID on your AI
    #   usage.
    #
    # These requests support only one group. For more information about
    # these values, see `Context` in
    # [GetDimensionValues](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetDimensionValues.html).
    #
    # When you group by the `TAG` type and include a valid tag key, you get
    # all tag values, including empty strings.
    #
    # To group by the `PRODUCT_ATTRIBUTE` type, set `Key` to a product
    # attribute key, such as `model`. For the keys of each supported
    # service, see
    # [ProductAttributeValues](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html).
    # The results include only the costs of supported services, and if you
    # have no such costs, the response contains no groups.
    #
    # In the response, each group key has the format `key$value`, for
    # example, `model$Claude Sonnet 5`. Costs that have no value for the key
    # are in the group `key$`, for example, `model$`. Remove the `key$`
    # prefix before you use a value in a `ProductAttributes` filter. Keys
    # are case-sensitive: if you group by a key that doesn't exist, such as
    # `Model`, all of your costs of supported services are in the group
    # `Model$`.
    member group_by : ::Array(AWS::CostExplorer::GroupDefinition), "GroupBy"

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetCostAndUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of retrievable results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    # The groups that are specified by the `Filter` or `GroupBy` parameters
    # in the request.
    member group_definitions : ::Array(AWS::CostExplorer::GroupDefinition), "GroupDefinitions"

    # The time period that's covered by the results in the response.
    member results_by_time : ::Array(AWS::CostExplorer::ResultByTime), "ResultsByTime"

    # The attributes that apply to a specific dimension value. For example,
    # if the value is a linked account, the attribute is that account name.
    member dimension_value_attributes : ::Array(AWS::CostExplorer::DimensionValuesWithAttributes), "DimensionValueAttributes"

    define_shape_methods
  end

  class GetCostAndUsageWithResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets the start and end dates for retrieving Amazon Web Services costs.
    # The range must be within the last 14 days (the start date cannot be
    # earlier than 14 days ago). The start date is inclusive, but the end
    # date is exclusive. For example, if `start` is `2017-01-01` and `end`
    # is `2017-05-01`, then the cost and usage data is retrieved from
    # `2017-01-01` up to and including `2017-04-30` but not including
    # `2017-05-01`.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # **Required.**
    # Sets the Amazon Web Services cost granularity to `MONTHLY`, `DAILY`,
    # or `HOURLY`. If `Granularity` isn't set, the response object doesn't
    # include the `Granularity`, `MONTHLY`, `DAILY`, or `HOURLY`.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity, required: true

    # **Required.**
    # Filters Amazon Web Services costs by different dimensions. For
    # example, you can specify `SERVICE` and `LINKED_ACCOUNT` and get the
    # costs that are associated with that account's usage of that service.
    # You can nest `Expression` objects to define any combination of
    # dimension filters. For more information, see
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html).
    #
    # The `GetCostAndUsageWithResources` operation requires that you either
    # group by or filter by a `ResourceId`. Resource-level data is available
    # for the services that you opt in to in Cost Management Console
    # preferences.
    #
    # Valid values for `MatchOptions` for `Dimensions` are `EQUALS` and
    # `CASE_SENSITIVE`.
    #
    # Valid values for `MatchOptions` for `CostCategories`, `Tags`, and
    # `ProductAttributes` are `EQUALS`, `ABSENT`, and `CASE_SENSITIVE`.
    # Default values are `EQUALS` and `CASE_SENSITIVE`.
    #
    # If you filter or group by product attributes, the `SERVICE` filter
    # rules are the same as for
    # [GetCostAndUsage](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetCostAndUsage.html).
    member filter : AWS::CostExplorer::Expression, "Filter", required: true

    # Which metrics are returned in the query. For more information about
    # blended and unblended rates, see [Why does the "blended" annotation
    # appear on some line items in my
    # bill?](http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/).
    #
    # Valid values are `AmortizedCost`, `BlendedCost`, `NetAmortizedCost`,
    # `NetUnblendedCost`, `NormalizedUsageAmount`, `UnblendedCost`,
    # `UsageQuantity`, `BilledCost`, `ContractedCost`, `ListCost`,
    # `PublicEquivalentBilledCost`, and `PublicOnDemandCost`.
    #
    # `BilledCost`, `ContractedCost`, `ListCost`,
    # `PublicEquivalentBilledCost`, and `PublicOnDemandCost` are cost
    # analytics metrics. They use the same definitions as the cost analytics
    # columns in Cost and Usage Report (CUR) 2.0.
    #
    # **Note:**
    #
    # If you return the `UsageQuantity` metric, the service aggregates all
    # usage numbers without taking the units into account. For example, if
    # you aggregate `usageQuantity` across all of Amazon EC2, the results
    # aren't meaningful because Amazon EC2 compute hours and data transfer
    # are measured in different units (for example, hour or GB). To get more
    # meaningful `UsageQuantity` metrics, filter by `UsageType` or
    # `UsageTypeGroups`.
    #
    # `Metrics` is required for `GetCostAndUsageWithResources` requests.
    member metrics : ::Array(::String), "Metrics"

    # You can group Amazon Web Services costs using up to two different
    # groups: `DIMENSION`, `TAG`, `COST_CATEGORY`, and `PRODUCT_ATTRIBUTE`.
    #
    # `PRODUCT_ATTRIBUTE` groups work the same way as in
    # [GetCostAndUsage](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetCostAndUsage.html).
    # A `PRODUCT_ATTRIBUTE` group or a `ProductAttributes` filter doesn't
    # meet the requirement to group by or filter by a `ResourceId`.
    member group_by : ::Array(AWS::CostExplorer::GroupDefinition), "GroupBy"

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetCostAndUsageWithResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of retrievable results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    # The groups that are specified by the `Filter` or `GroupBy` parameters
    # in the request.
    member group_definitions : ::Array(AWS::CostExplorer::GroupDefinition), "GroupDefinitions"

    # The time period that's covered by the results in the response.
    member results_by_time : ::Array(AWS::CostExplorer::ResultByTime), "ResultsByTime"

    # The attributes that apply to a specific dimension value. For example,
    # if the value is a linked account, the attribute is that account name.
    member dimension_value_attributes : ::Array(AWS::CostExplorer::DimensionValuesWithAttributes), "DimensionValueAttributes"

    define_shape_methods
  end

  class GetCostCategoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value that you want to search the filter values for.
    #
    # If you don't specify a `CostCategoryName`, `SearchString` is used to
    # filter cost category names that match the `SearchString` pattern. If
    # you specify a `CostCategoryName`, `SearchString` is used to filter
    # cost category values that match the `SearchString` pattern.
    member search_string : ::String, "SearchString"

    # **Required.**
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    member cost_category_name : ::String, "CostCategoryName"

    member filter : AWS::CostExplorer::Expression, "Filter"

    # The value that you sort the data by.
    #
    # The key represents the cost and usage metrics. The following values
    # are supported:
    #
    # - `BlendedCost`
    # - `UnblendedCost`
    # - `AmortizedCost`
    # - `NetAmortizedCost`
    # - `NetUnblendedCost`
    # - `UsageQuantity`
    # - `NormalizedUsageAmount`
    # - `BilledCost`
    # - `ContractedCost`
    # - `ListCost`
    # - `PublicEquivalentBilledCost`
    # - `PublicOnDemandCost`
    #
    # The supported key values for the `SortOrder` value are `ASCENDING` and
    # `DESCENDING`.
    #
    # When you use the `SortBy` value, the `NextPageToken` and
    # `SearchString` key values aren't supported.
    member sort_by : ::Array(AWS::CostExplorer::SortDefinition), "SortBy"

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # The maximum number of objects that are returned for this request. If
    # `MaxResults` isn't specified with the `SortBy` value, the request
    # returns 1000 results as the default value for this parameter.
    #
    # You can use this field only when you specify the `SortBy` value in the
    # request. If you specify a nonzero `MaxResults` without `SortBy`, the
    # request fails with a `ValidationException`.
    #
    # For `GetCostCategories`, MaxResults has an upper quota of 1000.
    member max_results : ::Int32, "MaxResults"

    # If the number of objects that are still available for retrieval
    # exceeds the quota, Amazon Web Services returns a NextPageToken value
    # in the response. To retrieve the next batch of objects, provide the
    # NextPageToken from the previous call in your next request.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetCostCategoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of objects that are returned.
    member return_size : ::Int32, "ReturnSize", required: true

    # **Required.**
    # The total number of objects. When you specify `SortBy`, `TotalSize`
    # equals `ReturnSize`: the number of values that Cost Explorer returns
    # after it applies the `MaxResults` limit, not the number of values that
    # match the request. Without `SortBy`, `TotalSize` can be greater than
    # `ReturnSize`.
    member total_size : ::Int32, "TotalSize", required: true

    # If the number of objects that are still available for retrieval
    # exceeds the quota, Amazon Web Services returns a NextPageToken value
    # in the response. To retrieve the next batch of objects, provide the
    # marker from the prior call in your next request.
    member next_page_token : ::String, "NextPageToken"

    # The names of the cost categories.
    member cost_category_names : ::Array(::String), "CostCategoryNames"

    # The cost category values.
    #
    # If the `CostCategoryName` key isn't specified in the request, the
    # `CostCategoryValues` fields aren't returned.
    member cost_category_values : ::Array(::String), "CostCategoryValues"

    define_shape_methods
  end

  class GetCostComparisonDriversRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # **Required.**
    # The reference time period for comparison. This time period serves as
    # the baseline against which other cost and usage data will be compared.
    # The interval must start and end on the first day of a month, with a
    # duration of exactly one month.
    member baseline_time_period : AWS::CostExplorer::DateInterval, "BaselineTimePeriod", required: true

    # **Required.**
    # The comparison time period for analysis. This time period's cost and
    # usage data will be compared against the baseline time period. The
    # interval must start and end on the first day of a month, with a
    # duration of exactly one month.
    member comparison_time_period : AWS::CostExplorer::DateInterval, "ComparisonTimePeriod", required: true

    # **Required.**
    # The cost and usage metric to compare. Valid values are
    # `AmortizedCost`, `BlendedCost`, `NetAmortizedCost`,
    # `NetUnblendedCost`, `NormalizedUsageAmount`, `UnblendedCost`, and
    # `UsageQuantity`.
    member metric_for_comparison : ::String, "MetricForComparison", required: true

    member filter : AWS::CostExplorer::Expression, "Filter"

    # You can group results using the attributes `DIMENSION`, `TAG`, and
    # `COST_CATEGORY`. Note that `SERVICE` and `USAGE_TYPE` dimensions are
    # automatically included in the cost comparison drivers analysis.
    member group_by : ::Array(AWS::CostExplorer::GroupDefinition), "GroupBy"

    # The maximum number of results that are returned for the request.
    member max_results : ::Int32, "MaxResults"

    # The token to retrieve the next set of paginated results.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetCostComparisonDriversResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of comparison results showing factors that drive significant
    # cost differences between `BaselineTimePeriod` and
    # `ComparisonTimePeriod`.
    member cost_comparison_drivers : ::Array(AWS::CostExplorer::CostComparisonDriver), "CostComparisonDrivers"

    # The token to retrieve the next set of paginated results.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetCostForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The period of time that you want the forecast to cover. The start date
    # must be equal to or no later than the current date to avoid a
    # validation error.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # **Required.**
    # Which metric Cost Explorer uses to create your forecast. For more
    # information about blended and unblended rates, see [Why does the
    # "blended" annotation appear on some line items in my
    # bill?](http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/).
    #
    # Valid values for a `GetCostForecast` call are the following:
    #
    # - AMORTIZED_COST
    # - BLENDED_COST
    # - NET_AMORTIZED_COST
    # - NET_UNBLENDED_COST
    # - UNBLENDED_COST
    member metric : (AWS::CostExplorer::Metric | ::String), "Metric", converter: AWS::CostExplorer::Converters::Metric, required: true

    # **Required.**
    # How granular you want the forecast to be. You can get 3 months of
    # `DAILY` forecasts or 18 months of `MONTHLY` forecasts.
    #
    # The `GetCostForecast` operation supports only `DAILY` and `MONTHLY`
    # granularities.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity, required: true

    # The filters that you want to use to filter your forecast. The
    # `GetCostForecast` API supports filtering by the following dimensions:
    #
    # - `AZ`
    # - `INSTANCE_TYPE`
    # - `LINKED_ACCOUNT`
    # - `OPERATION`
    # - `PURCHASE_TYPE`
    # - `REGION`
    # - `SERVICE`
    # - `USAGE_TYPE`
    # - `USAGE_TYPE_GROUP`
    # - `RECORD_TYPE`
    # - `OPERATING_SYSTEM`
    # - `TENANCY`
    # - `SCOPE`
    # - `PLATFORM`
    # - `SUBSCRIPTION_ID`
    # - `LEGAL_ENTITY_NAME`
    # - `DEPLOYMENT_OPTION`
    # - `DATABASE_ENGINE`
    # - `INSTANCE_TYPE_FAMILY`
    # - `BILLING_ENTITY`
    # - `RESERVATION_ID`
    # - `SAVINGS_PLAN_ARN`
    member filter : AWS::CostExplorer::Expression, "Filter"

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # Cost Explorer always returns the mean forecast as a single point. You
    # can request a prediction interval around the mean by specifying a
    # confidence level. The higher the confidence level, the more confident
    # Cost Explorer is about the actual value falling in the prediction
    # interval. Higher confidence levels result in wider prediction
    # intervals.
    member prediction_interval_level : ::Int32, "PredictionIntervalLevel"

    define_shape_methods
  end

  class GetCostForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # How much you are forecasted to spend over the forecast period, in
    # `USD`.
    member total : AWS::CostExplorer::MetricValue, "Total"

    # The forecasts for your query, in order. For `DAILY` forecasts, this is
    # a list of days. For `MONTHLY` forecasts, this is a list of months.
    member forecast_results_by_time : ::Array(AWS::CostExplorer::ForecastResult), "ForecastResultsByTime"

    define_shape_methods
  end

  class GetDimensionValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value that you want to search the filter values for.
    member search_string : ::String, "SearchString"

    # **Required.**
    # The start date and end date for retrieving the dimension values. The
    # start date is inclusive, but the end date is exclusive. For example,
    # if `start` is `2017-01-01` and `end` is `2017-05-01`, then the cost
    # and usage data is retrieved from `2017-01-01` up to and including
    # `2017-04-30` but not including `2017-05-01`.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # **Required.**
    # The name of the dimension. Each `Dimension` is available for a
    # different `Context`. For more information, see `Context`.
    # `LINK_ACCOUNT_NAME` and `SERVICE_CODE` can only be used in
    # [CostCategoryRule](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/AAPI_CostCategoryRule.html).
    #
    # `PRODUCT_ATTRIBUTE` returns the product attribute keys that are
    # available for your costs of supported services, or the values of the
    # key that you specify in `DimensionKey`. `PRODUCT_ATTRIBUTE` is
    # supported only in the `COST_AND_USAGE` context.
    #
    # `IAM_PRINCIPAL`, `IDENTITY_CENTER_GROUP`, and `IDENTITY_CENTER_USER`
    # return values from your artificial intelligence (AI) usage only.
    member dimension : (AWS::CostExplorer::Dimension | ::String), "Dimension", converter: AWS::CostExplorer::Converters::Dimension, required: true

    # The product attribute key to return values for, such as `model`. If
    # you omit `DimensionKey` or set it to an empty string, the response
    # lists the product attribute keys that are available for your costs of
    # supported services instead. For the supported services, see
    # [ProductAttributeValues](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html).
    #
    # If you specify a key, the response lists the values of that key. If
    # some of your costs have no value for the key, the response includes an
    # empty-string value. Keys are case-sensitive, and a key that doesn't
    # exist returns no values other than an empty string.
    #
    # You can specify `DimensionKey` only when `Dimension` is
    # `PRODUCT_ATTRIBUTE`. If you also specify `SortBy`, `DimensionKey` is
    # required. As a result, you can't list product attribute keys when you
    # use `SortBy`.
    member dimension_key : ::String, "DimensionKey"

    # The context for the call to `GetDimensionValues`. This can be
    # `COST_AND_USAGE`, `RESERVATIONS`, or `SAVINGS_PLANS`. The default
    # value is `COST_AND_USAGE`. If the context is set to `RESERVATIONS`,
    # the resulting dimension values can be used in the
    # `GetReservationUtilization` operation. `GetReservationCoverage`
    # filters match cost and usage data, so use `COST_AND_USAGE` values for
    # them. If the context is set to `SAVINGS_PLANS`, the resulting
    # dimension values can be used in the `GetSavingsPlansUtilization` and
    # `GetSavingsPlansUtilizationDetails` operations. If the context is set
    # to `COST_AND_USAGE`, the resulting dimension values can be used in the
    # `GetCostAndUsage` operation.
    #
    # If you set the context to `COST_AND_USAGE`, you can use the following
    # dimensions for searching:
    #
    # - AZ - The Availability Zone. An example is `us-east-1a`.
    # - BILLING_ENTITY - The Amazon Web Services seller that your account is
    #   with. Possible values are the following: - Amazon Web
    #   Services(Amazon Web Services): The entity that sells Amazon Web
    #   Services services. - AISPL (Amazon Internet Services Pvt. Ltd.): The
    #   local Indian entity that's an acting reseller for Amazon Web
    #   Services services in India. - Amazon Web Services Marketplace: The
    #   entity that supports the sale of solutions that are built on Amazon
    #   Web Services by third-party software providers.
    # - CACHE_ENGINE - The Amazon ElastiCache engine. Examples are `Redis`,
    #   `Valkey`, and `Memcached`.
    # - DEPLOYMENT_OPTION - The scope of Amazon Relational Database Service
    #   deployments. Examples are `Single-AZ` and `Multi-AZ`.
    # - DATABASE_ENGINE - The Amazon Relational Database Service database
    #   engine. Examples are `Aurora MySQL`, `Aurora PostgreSQL`, and
    #   `MySQL`.
    # - INSTANCE_TYPE - The type of Amazon EC2 instance. An example is
    #   `m4.xlarge`.
    # - INSTANCE_TYPE_FAMILY - A family of instance types optimized to fit
    #   different use cases. The value is the family code, such as `m5` or
    #   `c6g` for Amazon EC2. The casing of the code follows each service's
    #   product catalog, for example `R6G` for Amazon Relational Database
    #   Service.
    # - INVOICING_ENTITY - The name of the entity that issues the Amazon Web
    #   Services invoice.
    # - LEGAL_ENTITY_NAME - The name of the organization that sells you
    #   Amazon Web Services services, such as Amazon Web Services.
    # - LINKED_ACCOUNT - The description in the attribute map that includes
    #   the full name of the member account. The value field contains the
    #   Amazon Web Services ID of the member account.
    # - OPERATING_SYSTEM - The operating system. Examples are `Linux/UNIX`,
    #   `Windows (Amazon VPC)`, and `Red Hat Enterprise Linux`.
    # - OPERATION - The action performed. Examples include `RunInstance` and
    #   `CreateBucket`.
    # - PLATFORM - The operating system or platform of the usage. Examples
    #   are `Linux/UNIX`, `Windows (Amazon VPC)`, and `Red Hat Enterprise
    #   Linux`.
    # - PRODUCT_ATTRIBUTE - The product attributes of supported services,
    #   such as the model provider or the model for Amazon Bedrock.
    # - PURCHASE_TYPE - The reservation type of the purchase that this usage
    #   is related to. Examples include `On Demand Instances`, `Standard
    #   Reserved Instances`, `Spot Instances`, and `Savings Plans`.
    # - RESERVATION_ID - The unique identifier for an Amazon Web Services
    #   Reservation Instance.
    # - SAVINGS_PLAN_ARN - The unique identifier for your Savings Plans.
    # - SAVINGS_PLANS_TYPE - Type of Savings Plans. Examples are
    #   `ComputeSavingsPlans` and `EC2InstanceSavingsPlans`.
    # - SERVICE - The Amazon Web Services service such as Amazon DynamoDB.
    # - TENANCY - The tenancy of a resource. Examples are `Shared`,
    #   `Dedicated`, and `Host`.
    # - USAGE_TYPE - The type of usage. An example is DataTransfer-In-Bytes.
    #   The response for the `GetDimensionValues` operation includes a unit
    #   attribute. Examples include GB and Hrs.
    # - USAGE_TYPE_GROUP - The grouping of common usage types. An example is
    #   Amazon EC2: CloudWatch – Alarms. The response for this operation
    #   includes a unit attribute.
    # - REGION - The Amazon Web Services Region.
    # - RECORD_TYPE - The different types of charges such as Reserved
    #   Instance (RI) fees, usage costs, tax refunds, and credits. Examples
    #   include `Usage`, `Credit`, `Tax`, `Recurring`, `Upfront`, and
    #   `Support`.
    # - RESOURCE_ID - The unique identifier of the resource. ResourceId is
    #   an opt-in feature that is available for the last 14 days, for the
    #   services that you opt in to in Cost Management Console preferences.
    # - IAM_PRINCIPAL – The IAM principal that made your AI requests. Cost
    #   Explorer removes the session name from an assumed role, and keeps it
    #   for an IAM Identity Center session.
    # - IDENTITY_CENTER_GROUP – The IAM Identity Center group ID on your
    #   AI usage. Your usage counts under every group that its IAM Identity
    #   Center user belongs to.
    # - IDENTITY_CENTER_USER – The IAM Identity Center user ID on your AI
    #   usage.
    #
    # Dimension values are case-sensitive and must match exactly when you
    # use them in a filter. Use `GetDimensionValues` to list the values that
    # are available for your account.
    #
    # If you set the context to `RESERVATIONS`, you can use the following
    # dimensions for searching:
    #
    # - AZ - The Availability Zone. An example is `us-east-1a`.
    # - INSTANCE_TYPE - The type of Amazon EC2 instance. An example is
    #   `m4.xlarge`.
    # - INSTANCE_TYPE_FAMILY - The family of the instance type. An example
    #   is `m5`.
    # - LINKED_ACCOUNT - The Amazon Web Services ID of the member account.
    #   The `name` attribute contains the full name of the member account.
    # - PLATFORM - The platform of the reservation. For Amazon EC2, examples
    #   are `Linux/UNIX`, `Windows`, and `Red Hat Enterprise Linux`. For
    #   Amazon Relational Database Service and Amazon ElastiCache, the value
    #   is the engine, such as `MySQL` or `Redis`. These values can differ
    #   from the `COST_AND_USAGE` values, for example `Windows` instead of
    #   `Windows (Amazon VPC)`.
    # - REGION - The Amazon Web Services Region.
    # - SCOPE (Utilization only) - The scope of a Reserved Instance (RI).
    #   Values are `Region` and `Availability Zone`.
    # - SERVICE - The Amazon Web Services service of the reservation, such
    #   as Amazon Relational Database Service.
    # - TENANCY - The tenancy of the reservation. Values are `Shared` and
    #   `Dedicated`.
    #
    # If you set the context to `SAVINGS_PLANS`, you can use the following
    # dimensions for searching:
    #
    # - SAVINGS_PLANS_TYPE - Type of Savings Plans. Examples are
    #   `ComputeSavingsPlans`, `EC2InstanceSavingsPlans`,
    #   `SageMakerSavingsPlans`, and `DatabaseSavingsPlans`.
    # - PAYMENT_OPTION - The payment option for the given Savings Plans (for
    #   example, All Upfront)
    # - REGION - The Amazon Web Services Region.
    # - INSTANCE_TYPE_FAMILY - The family of instances (For example, `m5`)
    # - LINKED_ACCOUNT - The Amazon Web Services ID of the member account.
    #   The `name` attribute contains the full name of the member account.
    # - SAVINGS_PLAN_ARN - The unique identifier for your Savings Plans.
    member context : (AWS::CostExplorer::Context | ::String), "Context", converter: AWS::CostExplorer::Converters::Context

    # To filter your results, use an
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object.
    #
    # The supported filter shapes depend on `Context` and on whether you
    # specify `SortBy`:
    #
    # - `COST_AND_USAGE` without `SortBy`: a single `Dimensions`, `Tags`, or
    #   `CostCategories` expression, or one `And` of such expressions. `Or`,
    #   `Not`, and an `And` inside another `And` aren't supported.
    # - `COST_AND_USAGE` with `SortBy`: `And`, `Or`, and `Not` are
    #   supported, nested up to four levels.
    # - `RESERVATIONS` and `SAVINGS_PLANS`: a single `Dimensions`
    #   expression, a `Not` expression that contains one `Dimensions`
    #   expression, or one `And` of such expressions. Each dimension can
    #   appear only once. `Or`, `Tags`, `CostCategories`, and an `And`
    #   inside another `And` aren't supported. For `RESERVATIONS`, don't
    #   specify `MatchOptions`. For `SAVINGS_PLANS`, `MatchOptions` can be
    #   only `EQUALS`, or `EQUALS` and `CASE_SENSITIVE`. `SortBy` isn't
    #   supported in these contexts.
    member filter : AWS::CostExplorer::Expression, "Filter"

    # The value that you want to sort the data by.
    #
    # The key represents cost and usage metrics. The following values are
    # supported:
    #
    # - `BlendedCost`
    # - `UnblendedCost`
    # - `AmortizedCost`
    # - `NetAmortizedCost`
    # - `NetUnblendedCost`
    # - `UsageQuantity`
    # - `NormalizedUsageAmount`
    # - `BilledCost`
    # - `ContractedCost`
    # - `ListCost`
    # - `PublicEquivalentBilledCost`
    # - `PublicOnDemandCost`
    #
    # The supported values for the `SortOrder` key are `ASCENDING` or
    # `DESCENDING`.
    #
    # When you specify a `SortBy` paramater, the context must be
    # `COST_AND_USAGE`. Further, when using `SortBy`, `NextPageToken` and
    # `SearchString` aren't supported.
    member sort_by : ::Array(AWS::CostExplorer::SortDefinition), "SortBy"

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # The maximum number of objects that are returned for this request. If
    # MaxResults isn't specified with SortBy, the request returns 1000
    # results as the default value for this parameter. This field takes
    # effect only when you specify SortBy in the request. If you don't
    # specify SortBy, Cost Explorer ignores MaxResults.
    #
    # For `GetDimensionValues`, MaxResults has an upper limit of 1000.
    member max_results : ::Int32, "MaxResults"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetDimensionValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dimension values that match your request. Some dimensions are
    # available only for a specific context.
    #
    # If you set the context to `COST_AND_USAGE`, you can use the following
    # dimensions for searching:
    #
    # - AZ - The Availability Zone. An example is `us-east-1a`.
    # - DATABASE_ENGINE - The Amazon Relational Database Service database
    #   engine. Examples are `Aurora MySQL`, `Aurora PostgreSQL`, and
    #   `MySQL`.
    # - INSTANCE_TYPE - The type of Amazon EC2 instance. An example is
    #   `m4.xlarge`.
    # - LEGAL_ENTITY_NAME - The name of the organization that sells you
    #   Amazon Web Services services, such as Amazon Web Services.
    # - LINKED_ACCOUNT - The description in the attribute map that includes
    #   the full name of the member account. The value field contains the
    #   Amazon Web Services ID of the member account.
    # - OPERATING_SYSTEM - The operating system. Examples are `Linux/UNIX`,
    #   `Windows (Amazon VPC)`, and `Red Hat Enterprise Linux`.
    # - OPERATION - The action performed. Examples include `RunInstance` and
    #   `CreateBucket`.
    # - PLATFORM - The operating system or platform of the usage. Examples
    #   are `Linux/UNIX`, `Windows (Amazon VPC)`, and `Red Hat Enterprise
    #   Linux`.
    # - PURCHASE_TYPE - The reservation type of the purchase to which this
    #   usage is related. Examples include `On Demand Instances`, `Standard
    #   Reserved Instances`, `Spot Instances`, and `Savings Plans`.
    # - SERVICE - The Amazon Web Services service such as Amazon DynamoDB.
    # - USAGE_TYPE - The type of usage. An example is DataTransfer-In-Bytes.
    #   The response for the `GetDimensionValues` operation includes a unit
    #   attribute. Examples include GB and Hrs.
    # - USAGE_TYPE_GROUP - The grouping of common usage types. An example is
    #   Amazon EC2: CloudWatch – Alarms. The response for this operation
    #   includes a unit attribute.
    # - RECORD_TYPE - The different types of charges such as RI fees, usage
    #   costs, tax refunds, and credits. Examples include `Usage`, `Credit`,
    #   `Tax`, `Recurring`, `Upfront`, and `Support`.
    # - RESOURCE_ID - The unique identifier of the resource. ResourceId is
    #   an opt-in feature that is available for the last 14 days. You can
    #   opt in by enabling resource-level data for the services that you
    #   want in Cost Management Console preferences.
    #
    # If you set the context to `RESERVATIONS`, you can use the following
    # dimensions for searching:
    #
    # - AZ - The Availability Zone. An example is `us-east-1a`.
    # - INSTANCE_TYPE - The type of Amazon EC2 instance. An example is
    #   `m4.xlarge`.
    # - INSTANCE_TYPE_FAMILY - The family of the instance type. An example
    #   is `m5`.
    # - LINKED_ACCOUNT - The Amazon Web Services ID of the member account.
    #   The `name` attribute contains the full name of the member account.
    # - PLATFORM - The platform of the reservation. For Amazon EC2, examples
    #   are `Linux/UNIX`, `Windows`, and `Red Hat Enterprise Linux`. For
    #   Amazon Relational Database Service and Amazon ElastiCache, the value
    #   is the engine, such as `MySQL` or `Redis`. These values can differ
    #   from the `COST_AND_USAGE` values, for example `Windows` instead of
    #   `Windows (Amazon VPC)`.
    # - REGION - The Amazon Web Services Region.
    # - SCOPE (Utilization only) - The scope of a Reserved Instance (RI).
    #   Values are `Region` and `Availability Zone`.
    # - SERVICE - The Amazon Web Services service of the reservation, such
    #   as Amazon Relational Database Service.
    # - TENANCY - The tenancy of the reservation. Values are `Shared` and
    #   `Dedicated`.
    #
    # If you set the context to `SAVINGS_PLANS`, you can use the following
    # dimensions for searching:
    #
    # - SAVINGS_PLANS_TYPE - Type of Savings Plans. Examples are
    #   `ComputeSavingsPlans`, `EC2InstanceSavingsPlans`,
    #   `SageMakerSavingsPlans`, and `DatabaseSavingsPlans`.
    # - PAYMENT_OPTION - Payment option for the given Savings Plans (for
    #   example, All Upfront)
    # - REGION - The Amazon Web Services Region.
    # - INSTANCE_TYPE_FAMILY - The family of instances (For example, `m5`)
    # - LINKED_ACCOUNT - The Amazon Web Services ID of the member account.
    #   The `name` attribute contains the full name of the member account.
    # - SAVINGS_PLAN_ARN - The unique identifier for your Savings Plan
    member dimension_values : ::Array(AWS::CostExplorer::DimensionValuesWithAttributes), "DimensionValues", required: true

    # **Required.**
    # The number of results that Amazon Web Services returned at one time.
    member return_size : ::Int32, "ReturnSize", required: true

    # **Required.**
    # The total number of search results. When you specify `SortBy`,
    # `TotalSize` equals `ReturnSize`: the number of values that Cost
    # Explorer returns after it applies the `MaxResults` limit, not the
    # number of values that match the request. In the `COST_AND_USAGE`
    # context without `SortBy`, `TotalSize` can be greater than
    # `ReturnSize`.
    member total_size : ::Int32, "TotalSize", required: true

    # The token for the next set of retrievable results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  # You can use the following request parameters to query for how much of
  # your instance usage a reservation covered.
  class GetReservationCoverageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start and end dates of the period that you want to retrieve data
    # about reservation coverage for. You can retrieve data for a maximum of
    # 13 months: the last 12 months and the current month. The start date is
    # inclusive, but the end date is exclusive. For example, if `start` is
    # `2017-01-01` and `end` is `2017-05-01`, then the cost and usage data
    # is retrieved from `2017-01-01` up to and including `2017-04-30` but
    # not including `2017-05-01`.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # You can group the data by the following attributes. The attributes
    # that you can use depend on the service in the `SERVICE` filter. If you
    # don't provide a `SERVICE` filter, Cost Explorer uses Amazon Elastic
    # Compute Cloud - Compute.
    #
    # - Amazon Elastic Compute Cloud - Compute: `AZ`, `INSTANCE_TYPE`,
    #   `INSTANCE_TYPE_FAMILY`, `LINKED_ACCOUNT`, `PLATFORM`, `REGION`, and
    #   `TENANCY`
    # - Amazon Relational Database Service: `AZ`, `DATABASE_ENGINE`,
    #   `DEPLOYMENT_OPTION`, `INSTANCE_TYPE`, `LINKED_ACCOUNT`, and `REGION`
    # - Amazon ElastiCache and Amazon MemoryDB: `AZ`, `CACHE_ENGINE`,
    #   `INSTANCE_TYPE`, `LINKED_ACCOUNT`, and `REGION`
    # - Amazon Redshift, Amazon Elasticsearch Service, and Amazon OpenSearch
    #   Service: `AZ`, `INSTANCE_TYPE`, `LINKED_ACCOUNT`, and `REGION`
    #
    # If you specify two `SERVICE` values, use only attributes that both
    # services support. You can specify up to four attributes, and only the
    # `DIMENSION` type is supported.
    member group_by : ::Array(AWS::CostExplorer::GroupDefinition), "GroupBy"

    # The granularity of the Amazon Web Services cost data for the
    # reservation. Valid values are `MONTHLY` and `DAILY`.
    #
    # If `GroupBy` is set, `Granularity` can't be set. If `Granularity`
    # isn't set, the response object doesn't include `Granularity`, either
    # `MONTHLY` or `DAILY`.
    #
    # The `GetReservationCoverage` operation supports only `DAILY` and
    # `MONTHLY` granularities.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity

    # Filters coverage data by dimensions. You can filter by the following
    # dimensions:
    #
    # - AZ
    # - CACHE_ENGINE
    # - DATABASE_ENGINE
    # - DEPLOYMENT_OPTION
    # - INSTANCE_TYPE
    # - INSTANCE_TYPE_FAMILY
    # - LINKED_ACCOUNT
    # - PLATFORM
    # - REGION
    # - SERVICE Supported values for `SERVICE` are Amazon Elastic Compute
    #   Cloud - Compute, Amazon Relational Database Service, Amazon
    #   ElastiCache, Amazon MemoryDB, Amazon Redshift, Amazon Elasticsearch
    #   Service, and Amazon OpenSearch Service. You can specify up to two
    #   `SERVICE` values.
    # - TAG
    # - TENANCY
    #
    # The dimensions that you can use depend on the service in the `SERVICE`
    # filter. `CACHE_ENGINE` applies only to Amazon ElastiCache and Amazon
    # MemoryDB. `DATABASE_ENGINE` and `DEPLOYMENT_OPTION` apply only to
    # Amazon Relational Database Service. `INSTANCE_TYPE_FAMILY`,
    # `PLATFORM`, and `TENANCY` apply only to Amazon Elastic Compute Cloud -
    # Compute. If you specify two `SERVICE` values, use only dimensions that
    # both services support.
    #
    # `GetReservationCoverage` uses the same
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object as the other operations, with the following limits. `Filter`
    # accepts one `Dimensions`, `Tags`, or `CostCategories` expression, a
    # `Not` of one of these expressions, or one `And` of two or more of
    # these. The operation doesn't support `Or`, an `And` inside an `And`,
    # or a `Not` around any other expression.
    #
    # Each dimension can appear only once in a filter, including inside a
    # `Not`. `Tags` is the only exception: you can filter on more than one
    # tag key. You can use only one `CostCategories` expression. To filter
    # on several values of a dimension, put them in one expression. The
    # operation ORs multiple values for a dimension together.
    #
    # If you don't provide a `SERVICE` filter, Cost Explorer defaults to
    # EC2.
    member filter : AWS::CostExplorer::Expression, "Filter"

    # The measurement that you want your reservation coverage reported in.
    #
    # Valid values are `Hour`, `Unit`, and `Cost`. You can use multiple
    # values in a request. `Hour` returns `CoverageHours`, `Unit` returns
    # `CoverageNormalizedUnits`, and `Cost` returns `CoverageCost`. `Unit`
    # is supported only for Amazon Elastic Compute Cloud - Compute. If you
    # don't specify `Metrics`, the response includes only `CoverageHours`.
    member metrics : ::Array(::String), "Metrics"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    # The value by which you want to sort the data.
    #
    # The following values are supported for `Key`:
    #
    # - `OnDemandCost`
    # - `CoverageHoursPercentage`
    # - `OnDemandHours`
    # - `ReservedHours`
    # - `TotalRunningHours`
    # - `CoverageNormalizedUnitsPercentage`
    # - `OnDemandNormalizedUnits`
    # - `ReservedNormalizedUnits`
    # - `TotalRunningNormalizedUnits`
    # - `Time`
    #
    # If you specify `SortBy`, you must also specify `SortOrder`. There is
    # no default. Supported values for `SortOrder` are `ASCENDING` or
    # `DESCENDING`.
    member sort_by : AWS::CostExplorer::SortDefinition, "SortBy"

    # The maximum number of objects that you returned for this request. If
    # more objects are available, in the response, Amazon Web Services
    # provides a NextPageToken value that you can use in a subsequent call
    # to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetReservationCoverageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of time that your reservations covered.
    member coverages_by_time : ::Array(AWS::CostExplorer::CoverageByTime), "CoveragesByTime", required: true

    # The total amount of instance usage that a reservation covered.
    member total : AWS::CostExplorer::Coverage, "Total"

    # The token for the next set of retrievable results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetReservationPurchaseRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID that's associated with the recommendation.
    member account_id : ::String, "AccountId"

    # **Required.**
    # The specific service that you want recommendations for.
    member service : ::String, "Service", required: true

    member filter : AWS::CostExplorer::Expression, "Filter"

    # The account scope that you want your recommendations for. Amazon Web
    # Services calculates recommendations including the management account
    # and member accounts if the value is set to `PAYER`. If the value is
    # `LINKED`, recommendations are calculated for individual member
    # accounts only.
    member account_scope : (AWS::CostExplorer::AccountScope | ::String), "AccountScope", converter: AWS::CostExplorer::Converters::AccountScope

    # The number of previous days that you want Amazon Web Services to
    # consider when it calculates your recommendations.
    member lookback_period_in_days : (AWS::CostExplorer::LookbackPeriodInDays | ::String), "LookbackPeriodInDays", converter: AWS::CostExplorer::Converters::LookbackPeriodInDays

    # The reservation term that you want recommendations for.
    member term_in_years : (AWS::CostExplorer::TermInYears | ::String), "TermInYears", converter: AWS::CostExplorer::Converters::TermInYears

    # The reservation purchase option that you want recommendations for.
    member payment_option : (AWS::CostExplorer::PaymentOption | ::String), "PaymentOption", converter: AWS::CostExplorer::Converters::PaymentOption

    # The hardware specifications for the service instances that you want
    # recommendations for, such as standard or convertible Amazon EC2
    # instances.
    member service_specification : AWS::CostExplorer::ServiceSpecification, "ServiceSpecification"

    # The number of recommendations that you want returned in a single
    # response object.
    member page_size : ::Int32, "PageSize"

    # The pagination token that indicates the next set of results that you
    # want to retrieve.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetReservationPurchaseRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about this specific recommendation call, such as the time
    # stamp for when Cost Explorer generated this recommendation.
    member metadata : AWS::CostExplorer::ReservationPurchaseRecommendationMetadata, "Metadata"

    # Recommendations for reservations to purchase.
    member recommendations : ::Array(AWS::CostExplorer::ReservationPurchaseRecommendation), "Recommendations"

    # The pagination token for the next set of retrievable results.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetReservationUtilizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets the start and end dates for retrieving Reserved Instance (RI)
    # utilization. The start date is inclusive, but the end date is
    # exclusive. For example, if `start` is `2017-01-01` and `end` is
    # `2017-05-01`, then the cost and usage data is retrieved from
    # `2017-01-01` up to and including `2017-04-30` but not including
    # `2017-05-01`.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # Groups only by `SUBSCRIPTION_ID`. Metadata is included.
    member group_by : ::Array(AWS::CostExplorer::GroupDefinition), "GroupBy"

    # If `GroupBy` is set, `Granularity` can't be set. If `Granularity`
    # isn't set, the response object doesn't include `Granularity`, either
    # `MONTHLY` or `DAILY`. If both `GroupBy` and `Granularity` aren't set,
    # `GetReservationUtilization` defaults to `DAILY`.
    #
    # The `GetReservationUtilization` operation supports only `DAILY` and
    # `MONTHLY` granularities.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity

    # Filters utilization data by dimensions. You can filter by the
    # following dimensions:
    #
    # - AZ
    # - INSTANCE_TYPE
    # - INSTANCE_TYPE_FAMILY
    # - LINKED_ACCOUNT
    # - PLATFORM
    # - REGION
    # - SERVICE If not specified, the `SERVICE` filter defaults to Amazon
    #   Elastic Compute Cloud - Compute. Supported values for `SERVICE` are
    #   Amazon Elastic Compute Cloud - Compute, Amazon Relational Database
    #   Service, Amazon ElastiCache, Amazon MemoryDB, Amazon Redshift,
    #   Amazon Elasticsearch Service, and Amazon OpenSearch Service.
    # - SCOPE The valid values for `SCOPE` are the following. Use them
    #   exactly as shown, including capitalization. `Region` - Matches
    #   reservations that aren't tied to an Availability Zone.
    # - `Availability Zone` - Matches reservations for a specific
    #   Availability Zone.
    #
    # SUBSCRIPTION_ID
    #
    # **Note:**
    #
    # Values for `SUBSCRIPTION_ID` must contain only digits.
    #
    # TENANCY
    #
    # `GetReservationUtilization` uses the same
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object as the other operations, with the following limits. `Filter`
    # accepts one `Dimensions` expression, a `Not` of one `Dimensions`
    # expression, or one `And` of two or more of these. The operation
    # doesn't support `Or`, an `And` inside an `And`, a `Not` around any
    # other expression, `Tags`, or `CostCategories`.
    #
    # Each dimension can appear only once in a filter, including inside a
    # `Not`. To filter on several values of a dimension, put them in one
    # expression. The operation ORs multiple values for a dimension
    # together.
    member filter : AWS::CostExplorer::Expression, "Filter"

    # The value that you want to sort the data by.
    #
    # The following values are supported for `Key`:
    #
    # - `UtilizationPercentage`
    # - `UtilizationPercentageInUnits`
    # - `PurchasedHours`
    # - `PurchasedUnits`
    # - `TotalActualHours`
    # - `TotalActualUnits`
    # - `UnusedHours`
    # - `UnusedUnits`
    # - `OnDemandCostOfRIHoursUsed`
    # - `NetRISavings`
    # - `TotalPotentialRISavings`
    # - `AmortizedUpfrontFee`
    # - `AmortizedRecurringFee`
    # - `TotalAmortizedFee`
    # - `RICostForUnusedHours`
    # - `RealizedSavings`
    # - `UnrealizedSavings`
    #
    # `SortBy` applies only when you set `GroupBy`. If you don't set
    # `GroupBy`, the operation ignores `SortBy`, including its `Key`.
    #
    # If you specify `SortBy` with `GroupBy`, you must also specify
    # `SortOrder`. There is no default. The supported values for `SortOrder`
    # are `ASCENDING` and `DESCENDING`.
    member sort_by : AWS::CostExplorer::SortDefinition, "SortBy"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    # The maximum number of objects that you returned for this request. If
    # more objects are available, in the response, Amazon Web Services
    # provides a NextPageToken value that you can use in a subsequent call
    # to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetReservationUtilizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of time that you used your Reserved Instances (RIs).
    member utilizations_by_time : ::Array(AWS::CostExplorer::UtilizationByTime), "UtilizationsByTime", required: true

    # The total amount of time that you used your Reserved Instances (RIs).
    member total : AWS::CostExplorer::ReservationAggregates, "Total"

    # The token for the next set of retrievable results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetRightsizingRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member filter : AWS::CostExplorer::Expression, "Filter"

    # You can use Configuration to customize recommendations across two
    # attributes. You can choose to view recommendations for instances
    # within the same instance families or across different instance
    # families. You can also choose to view your estimated savings that are
    # associated with recommendations with consideration of existing Savings
    # Plans or RI benefits, or neither.
    member configuration : AWS::CostExplorer::RightsizingRecommendationConfiguration, "Configuration"

    # **Required.**
    # The specific service that you want recommendations for. The only valid
    # value for `GetRightsizingRecommendation` is "`AmazonEC2`".
    member service : ::String, "Service", required: true

    # The number of recommendations that you want returned in a single
    # response object.
    member page_size : ::Int32, "PageSize"

    # The pagination token that indicates the next set of results that you
    # want to retrieve.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetRightsizingRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information regarding this specific recommendation set.
    member metadata : AWS::CostExplorer::RightsizingRecommendationMetadata, "Metadata"

    # Summary of this recommendation set.
    member summary : AWS::CostExplorer::RightsizingRecommendationSummary, "Summary"

    # Recommendations to rightsize resources.
    member rightsizing_recommendations : ::Array(AWS::CostExplorer::RightsizingRecommendation), "RightsizingRecommendations"

    # The token to retrieve the next set of results.
    member next_page_token : ::String, "NextPageToken"

    # You can use Configuration to customize recommendations across two
    # attributes. You can choose to view recommendations for instances
    # within the same instance families or across different instance
    # families. You can also choose to view your estimated savings that are
    # associated with recommendations with consideration of existing Savings
    # Plans or RI benefits, or neither.
    member configuration : AWS::CostExplorer::RightsizingRecommendationConfiguration, "Configuration"

    define_shape_methods
  end

  class GetSavingsPlanPurchaseRecommendationDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID that is associated with the Savings Plan recommendation.
    member recommendation_detail_id : ::String, "RecommendationDetailId", required: true

    define_shape_methods
  end

  class GetSavingsPlanPurchaseRecommendationDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that is associated with the Savings Plan recommendation.
    member recommendation_detail_id : ::String, "RecommendationDetailId"

    # Contains detailed information about a specific Savings Plan
    # recommendation.
    member recommendation_detail_data : AWS::CostExplorer::RecommendationDetailData, "RecommendationDetailData"

    define_shape_methods
  end

  class GetSavingsPlansCoverageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time period that you want the usage and costs for. The `Start`
    # date must be within 13 months. The `End` date must be after the
    # `Start` date, and before the current date. Future dates can't be used
    # as an `End` date.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # You can group the data using the attributes `INSTANCE_TYPE_FAMILY`,
    # `REGION`, or `SERVICE`.
    member group_by : ::Array(AWS::CostExplorer::GroupDefinition), "GroupBy"

    # The granularity of the Amazon Web Services cost data for your Savings
    # Plans. `Granularity` can't be set if `GroupBy` is set.
    #
    # The `GetSavingsPlansCoverage` operation supports only `DAILY` and
    # `MONTHLY` granularities.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity

    # Filters Savings Plans coverage data by dimensions. You can filter data
    # for Savings Plans usage with the following dimensions:
    #
    # - `LINKED_ACCOUNT`
    # - `REGION`
    # - `SERVICE`
    # - `INSTANCE_TYPE_FAMILY`
    #
    # `GetSavingsPlansCoverage` uses the same
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object as the other operations. The filter must have one of the
    # following shapes:
    #
    # - A `Dimensions` or `CostCategories` expression.
    # - A `Not` expression that contains one `Dimensions` or
    #   `CostCategories` expression.
    # - An `And` expression with two or more operands, where each operand
    #   has one of the two shapes above.
    #
    # `Or` and `Tags` expressions aren't supported. An `And` expression
    # can't contain another `And`, and a `Not` expression can't contain an
    # `And` or another `Not`.
    #
    # Each dimension can appear only once in the filter, including inside
    # `Not`, and you can use only one `CostCategories` expression. To filter
    # on several values of a dimension, put all of the values in one
    # expression. Cost Explorer combines the values in one expression with
    # OR.
    member filter : AWS::CostExplorer::Expression, "Filter"

    # The measurement that you want your Savings Plans coverage reported in.
    # The only valid value is `SpendCoveredBySavingsPlans`.
    member metrics : ::Array(::String), "Metrics"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    # The number of items to be returned in a response. The default is `20`,
    # with a minimum value of `1`.
    member max_results : ::Int32, "MaxResults"

    # The value that you want to sort the data by.
    #
    # The following values are supported for `Key`:
    #
    # - `SpendCoveredBySavingsPlan`
    # - `OnDemandCost`
    # - `CoveragePercentage`
    # - `TotalCost`
    # - `InstanceFamily`
    # - `Region`
    # - `Service`
    #
    # The supported values for `SortOrder` are `ASCENDING` and `DESCENDING`.
    member sort_by : AWS::CostExplorer::SortDefinition, "SortBy"

    define_shape_methods
  end

  class GetSavingsPlansCoverageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of spend that your Savings Plans covered.
    member savings_plans_coverages : ::Array(AWS::CostExplorer::SavingsPlansCoverage), "SavingsPlansCoverages", required: true

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSavingsPlansPurchaseRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Savings Plans recommendation type that's requested.
    member savings_plans_type : (AWS::CostExplorer::SupportedSavingsPlansType | ::String), "SavingsPlansType", converter: AWS::CostExplorer::Converters::SupportedSavingsPlansType, required: true

    # **Required.**
    # The savings plan recommendation term that's used to generate these
    # recommendations.
    member term_in_years : (AWS::CostExplorer::TermInYears | ::String), "TermInYears", converter: AWS::CostExplorer::Converters::TermInYears, required: true

    # **Required.**
    # The payment option that's used to generate these recommendations.
    member payment_option : (AWS::CostExplorer::PaymentOption | ::String), "PaymentOption", converter: AWS::CostExplorer::Converters::PaymentOption, required: true

    # The account scope that you want your recommendations for. Amazon Web
    # Services calculates recommendations including the management account
    # and member accounts if the value is set to `PAYER`. If the value is
    # `LINKED`, recommendations are calculated for individual member
    # accounts only.
    member account_scope : (AWS::CostExplorer::AccountScope | ::String), "AccountScope", converter: AWS::CostExplorer::Converters::AccountScope

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    # The number of recommendations that you want returned in a single
    # response object.
    member page_size : ::Int32, "PageSize"

    # **Required.**
    # The lookback period that's used to generate the recommendation.
    member lookback_period_in_days : (AWS::CostExplorer::LookbackPeriodInDays | ::String), "LookbackPeriodInDays", converter: AWS::CostExplorer::Converters::LookbackPeriodInDays, required: true

    # You can filter your recommendations by Account ID with the
    # `LINKED_ACCOUNT` dimension. To filter your recommendations by Account
    # ID, specify `Key` as `LINKED_ACCOUNT` and `Value` as the
    # comma-separated Acount ID(s) that you want to see Savings Plans
    # purchase recommendations for.
    #
    # For GetSavingsPlansPurchaseRecommendation, the `Filter` doesn't
    # include `CostCategories` or `Tags`. It only includes `Dimensions`.
    # With `Dimensions`, `Key` must be `LINKED_ACCOUNT` and `Value` can be a
    # single Account ID or multiple comma-separated Account IDs that you
    # want to see Savings Plans Purchase Recommendations for. `AND` and `OR`
    # operators are not supported.
    member filter : AWS::CostExplorer::Expression, "Filter"

    define_shape_methods
  end

  class GetSavingsPlansPurchaseRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information that regards this specific recommendation set.
    member metadata : AWS::CostExplorer::SavingsPlansPurchaseRecommendationMetadata, "Metadata"

    # Contains your request parameters, Savings Plan Recommendations
    # Summary, and Details.
    member savings_plans_purchase_recommendation : AWS::CostExplorer::SavingsPlansPurchaseRecommendation, "SavingsPlansPurchaseRecommendation"

    # The token for the next set of retrievable results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetSavingsPlansUtilizationDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time period that you want the usage and costs for. The `Start`
    # date must be within 13 months. The `End` date must be after the
    # `Start` date.
    #
    # The `End` date is exclusive. If utilization data isn't complete for
    # the whole period, Cost Explorer moves `End` earlier to the first day
    # without complete data, unless `DataType` is only `ATTRIBUTES`. The
    # response `TimePeriod` shows the period used.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # Filters Savings Plans utilization coverage data for active Savings
    # Plans dimensions. You can filter data with the following dimensions:
    #
    # - `LINKED_ACCOUNT`
    # - `SAVINGS_PLAN_ARN`
    # - `SAVINGS_PLANS_TYPE`
    # - `REGION`
    # - `PAYMENT_OPTION`
    # - `INSTANCE_TYPE_FAMILY`
    #
    # `GetSavingsPlansUtilizationDetails` uses the same
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object as the other operations. The filter must have one of the
    # following shapes:
    #
    # - A `Dimensions` expression.
    # - A `Not` expression that contains one `Dimensions` expression.
    # - An `And` expression with two or more operands, where each operand
    #   has one of the two shapes above.
    #
    # `Or`, `Tags`, and `CostCategories` expressions aren't supported. An
    # `And` expression can't contain another `And`, and a `Not` expression
    # can't contain an `And` or another `Not`.
    #
    # Each dimension can appear only once in the filter, including inside
    # `Not`. To filter on several values of a dimension, put all of the
    # values in one expression. Cost Explorer combines the values in one
    # expression with OR.
    member filter : AWS::CostExplorer::Expression, "Filter"

    # The data type.
    member data_type : ::Array((AWS::CostExplorer::SavingsPlansDataType | ::String)), "DataType", converter: ::JSON::ArrayConverter(AWS::CostExplorer::Converters::SavingsPlansDataType)

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    # The number of items to be returned in a response. The default is `20`,
    # with a minimum value of `1`.
    member max_results : ::Int32, "MaxResults"

    # The value that you want to sort the data by.
    #
    # The following values are supported for `Key`:
    #
    # - `UtilizationPercentage`
    # - `TotalCommitment`
    # - `UsedCommitment`
    # - `UnusedCommitment`
    # - `NetSavings`
    # - `AmortizedRecurringCommitment`
    # - `AmortizedUpfrontCommitment`
    #
    # The supported values for `SortOrder` are `ASCENDING` and `DESCENDING`.
    member sort_by : AWS::CostExplorer::SortDefinition, "SortBy"

    define_shape_methods
  end

  class GetSavingsPlansUtilizationDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Retrieves a single daily or monthly Savings Plans utilization rate and
    # details for your account.
    member savings_plans_utilization_details : ::Array(AWS::CostExplorer::SavingsPlansUtilizationDetail), "SavingsPlansUtilizationDetails", required: true

    # **Required.**
    # The time period that the response covers. `End` can be earlier than
    # the `End` date in the request if utilization data isn't complete for
    # the whole period.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # The total Savings Plans utilization for the Savings Plans in this page
    # of results. `Total` covers only the current page, not the whole query.
    # If the response includes a `NextToken`, add `TotalCommitment` and
    # `UsedCommitment` across all pages, and then compute the utilization
    # percentage from those sums.
    member total : AWS::CostExplorer::SavingsPlansUtilizationAggregates, "Total"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSavingsPlansUtilizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time period that you want the usage and costs for. The `Start`
    # date must be within 13 months. The `End` date must be after the
    # `Start` date, and before the current date. Future dates can't be used
    # as an `End` date.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # The granularity of the Amazon Web Services utilization data for your
    # Savings Plans.
    #
    # The `GetSavingsPlansUtilization` operation supports only `DAILY` and
    # `MONTHLY` granularities.
    #
    # With `MONTHLY`, each result's `TimePeriod` shows a full calendar
    # month, but its amounts include only the days inside the requested
    # `TimePeriod`. If `TimePeriod` doesn't start on the first day of a
    # month, the first result covers only part of that month. The same
    # applies to the last result if `TimePeriod` doesn't end on the first
    # day of a month. For the current month, the result's `End` is the first
    # day without complete data.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity

    # Filters Savings Plans utilization coverage data for active Savings
    # Plans dimensions. You can filter data with the following dimensions:
    #
    # - `LINKED_ACCOUNT`
    # - `SAVINGS_PLAN_ARN`
    # - `SAVINGS_PLANS_TYPE`
    # - `REGION`
    # - `PAYMENT_OPTION`
    # - `INSTANCE_TYPE_FAMILY`
    #
    # `GetSavingsPlansUtilization` uses the same
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object as the other operations. The filter must have one of the
    # following shapes:
    #
    # - A `Dimensions` expression.
    # - A `Not` expression that contains one `Dimensions` expression.
    # - An `And` expression with two or more operands, where each operand
    #   has one of the two shapes above.
    #
    # `Or`, `Tags`, and `CostCategories` expressions aren't supported. An
    # `And` expression can't contain another `And`, and a `Not` expression
    # can't contain an `And` or another `Not`.
    #
    # Each dimension can appear only once in the filter, including inside
    # `Not`. To filter on several values of a dimension, put all of the
    # values in one expression. Cost Explorer combines the values in one
    # expression with OR.
    member filter : AWS::CostExplorer::Expression, "Filter"

    # The value that you want to sort the data by.
    #
    # The following values are supported for `Key`:
    #
    # - `UtilizationPercentage`
    # - `TotalCommitment`
    # - `UsedCommitment`
    # - `UnusedCommitment`
    # - `NetSavings`
    #
    # The supported values for `SortOrder` are `ASCENDING` and `DESCENDING`.
    member sort_by : AWS::CostExplorer::SortDefinition, "SortBy"

    define_shape_methods
  end

  class GetSavingsPlansUtilizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total amount of cost/commitment that you used your Savings Plans,
    # regardless of date ranges.
    member total : AWS::CostExplorer::SavingsPlansUtilizationAggregates, "Total", required: true

    # The amount of cost/commitment that you used your Savings Plans. You
    # can use it to specify date ranges.
    member savings_plans_utilizations_by_time : ::Array(AWS::CostExplorer::SavingsPlansUtilizationByTime), "SavingsPlansUtilizationsByTime"

    define_shape_methods
  end

  class GetTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value that you want to search for.
    member search_string : ::String, "SearchString"

    # **Required.**
    # The start and end dates for retrieving the dimension values. The start
    # date is inclusive, but the end date is exclusive. For example, if
    # `start` is `2017-01-01` and `end` is `2017-05-01`, then the cost and
    # usage data is retrieved from `2017-01-01` up to and including
    # `2017-04-30` but not including `2017-05-01`.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # The key of the tag that you want to return values for.
    member tag_key : ::String, "TagKey"

    member filter : AWS::CostExplorer::Expression, "Filter"

    # The value that you want to sort the data by.
    #
    # The key represents cost and usage metrics. The following values are
    # supported:
    #
    # - `BlendedCost`
    # - `UnblendedCost`
    # - `AmortizedCost`
    # - `NetAmortizedCost`
    # - `NetUnblendedCost`
    # - `UsageQuantity`
    # - `NormalizedUsageAmount`
    # - `BilledCost`
    # - `ContractedCost`
    # - `ListCost`
    # - `PublicEquivalentBilledCost`
    # - `PublicOnDemandCost`
    #
    # The supported values for `SortOrder` are `ASCENDING` and `DESCENDING`.
    #
    # When you use `SortBy`, `NextPageToken` and `SearchString` aren't
    # supported.
    member sort_by : ::Array(AWS::CostExplorer::SortDefinition), "SortBy"

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # The maximum number of objects that are returned for this request. If
    # MaxResults isn't specified with SortBy, the request returns 1000
    # results as the default value for this parameter. You can use this
    # field only when you specify SortBy in the request. If you specify a
    # nonzero MaxResults without SortBy, the request fails with a
    # `ValidationException`.
    #
    # For `GetTags`, MaxResults has an upper quota of 1000.
    member max_results : ::Int32, "MaxResults"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags that match your request.
    member tags : ::Array(::String), "Tags", required: true

    # **Required.**
    # The number of query results that Amazon Web Services returns at a
    # time.
    member return_size : ::Int32, "ReturnSize", required: true

    # **Required.**
    # The total number of query results. When you specify `SortBy`,
    # `TotalSize` equals `ReturnSize`: the number of values that Cost
    # Explorer returns after it applies the `MaxResults` limit, not the
    # number of values that match the request. Without `SortBy`, `TotalSize`
    # can be greater than `ReturnSize`.
    member total_size : ::Int32, "TotalSize", required: true

    # The token for the next set of retrievable results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class GetUsageForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start and end dates of the period that you want to retrieve usage
    # forecast for. The start date is included in the period, but the end
    # date isn't included in the period. For example, if `start` is
    # `2017-01-01` and `end` is `2017-05-01`, then the cost and usage data
    # is retrieved from `2017-01-01` up to and including `2017-04-30` but
    # not including `2017-05-01`. The start date must be equal to or later
    # than the current date to avoid a validation error.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # **Required.**
    # Which metric Cost Explorer uses to create your forecast.
    #
    # Valid values for a `GetUsageForecast` call are the following:
    #
    # - USAGE_QUANTITY
    # - NORMALIZED_USAGE_AMOUNT
    member metric : (AWS::CostExplorer::Metric | ::String), "Metric", converter: AWS::CostExplorer::Converters::Metric, required: true

    # **Required.**
    # How granular you want the forecast to be. You can get 3 months of
    # `DAILY` forecasts or 18 months of `MONTHLY` forecasts.
    #
    # The `GetUsageForecast` operation supports only `DAILY` and `MONTHLY`
    # granularities.
    member granularity : (AWS::CostExplorer::Granularity | ::String), "Granularity", converter: AWS::CostExplorer::Converters::Granularity, required: true

    # The filters that you want to use to filter your forecast. The
    # `GetUsageForecast` API supports filtering by the following dimensions:
    #
    # - `AZ`
    # - `INSTANCE_TYPE`
    # - `LINKED_ACCOUNT`
    # - `LINKED_ACCOUNT_NAME`
    # - `OPERATION`
    # - `PURCHASE_TYPE`
    # - `REGION`
    # - `SERVICE`
    # - `USAGE_TYPE`
    # - `USAGE_TYPE_GROUP`
    # - `RECORD_TYPE`
    # - `OPERATING_SYSTEM`
    # - `TENANCY`
    # - `SCOPE`
    # - `PLATFORM`
    # - `SUBSCRIPTION_ID`
    # - `LEGAL_ENTITY_NAME`
    # - `DEPLOYMENT_OPTION`
    # - `DATABASE_ENGINE`
    # - `INSTANCE_TYPE_FAMILY`
    # - `BILLING_ENTITY`
    # - `RESERVATION_ID`
    # - `SAVINGS_PLAN_ARN`
    member filter : AWS::CostExplorer::Expression, "Filter"

    # The Amazon Resource Name (ARN) that uniquely identifies a specific
    # billing view. The ARN is used to specify which particular billing view
    # you want to interact with or retrieve information from when making API
    # calls related to Amazon Web Services Billing and Cost Management
    # features. The BillingViewArn can be retrieved by calling the
    # ListBillingViews API.
    member billing_view_arn : ::String, "BillingViewArn"

    # Amazon Web Services Cost Explorer always returns the mean forecast as
    # a single point. You can request a prediction interval around the mean
    # by specifying a confidence level. The higher the confidence level, the
    # more confident Cost Explorer is about the actual value falling in the
    # prediction interval. Higher confidence levels result in wider
    # prediction intervals.
    member prediction_interval_level : ::Int32, "PredictionIntervalLevel"

    define_shape_methods
  end

  class GetUsageForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # How much you're forecasted to use over the forecast period.
    member total : AWS::CostExplorer::MetricValue, "Total"

    # The forecasts for your query, in order. For `DAILY` forecasts, this is
    # a list of days. For `MONTHLY` forecasts, this is a list of months.
    member forecast_results_by_time : ::Array(AWS::CostExplorer::ForecastResult), "ForecastResultsByTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::Granularity, Granularity,
    {Daily, "DAILY", ""},
    {Monthly, "MONTHLY", ""},
    {Hourly, "HOURLY", ""},
  )

  # One level of grouped data in the results.
  class Group
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The keys that are included in this group.
    member keys : ::Array(::String), "Keys"

    # The metrics that are included in this group.
    member metrics : ::Hash(::String, AWS::CostExplorer::MetricValue), "Metrics"

    define_shape_methods
  end

  # Represents a group when you specify a group by criteria or in the
  # response to a query with a specific grouping.
  class GroupDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The string that represents the type of group.
    member type_ : (AWS::CostExplorer::GroupDefinitionType | ::String), "Type", converter: AWS::CostExplorer::Converters::GroupDefinitionType

    # The string that represents a key for a specified group.
    member key : ::String, "Key"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::GroupDefinitionType, GroupDefinitionType,
    {Dimension, "DIMENSION", ""},
    {Tag, "TAG", ""},
    {CostCategory, "COST_CATEGORY", ""},
    {ProductAttribute, "PRODUCT_ATTRIBUTE", ""},
  )

  # The dollar value of the anomaly.
  class Impact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum dollar value that's observed for an anomaly.
    member max_impact : ::Float64, "MaxImpact", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # The cumulative dollar difference between the total actual spend and
    # total expected spend. It is calculated as `TotalActualSpend -
    # TotalExpectedSpend`.
    member total_impact : ::Float64, "TotalImpact", default: 0.0, converter: AWS::JSON::Float64Converter

    # The cumulative dollar amount that was actually spent during the
    # anomaly.
    member total_actual_spend : ::Float64, "TotalActualSpend", converter: AWS::JSON::Float64Converter

    # The cumulative dollar amount that was expected to be spent during the
    # anomaly. It is calculated using advanced machine learning models to
    # determine the typical spending pattern based on historical data for a
    # customer.
    member total_expected_spend : ::Float64, "TotalExpectedSpend", converter: AWS::JSON::Float64Converter

    # The cumulative percentage difference between the total actual spend
    # and total expected spend. It is calculated as `(TotalImpact /
    # TotalExpectedSpend) * 100`. When `TotalExpectedSpend` is zero, this
    # field is omitted. Expected spend can be zero in situations such as
    # when you start to use a service for the first time.
    member total_impact_percentage : ::Float64, "TotalImpactPercentage", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Details about the reservations that Amazon Web Services recommends that
  # you purchase.
  class InstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 reservations that Amazon Web Services recommends that
    # you purchase.
    member ec2_instance_details : AWS::CostExplorer::EC2InstanceDetails, "EC2InstanceDetails"

    # The Amazon RDS reservations that Amazon Web Services recommends that
    # you purchase.
    member rds_instance_details : AWS::CostExplorer::RDSInstanceDetails, "RDSInstanceDetails"

    # The Amazon Redshift reservations that Amazon Web Services recommends
    # that you purchase.
    member redshift_instance_details : AWS::CostExplorer::RedshiftInstanceDetails, "RedshiftInstanceDetails"

    # The ElastiCache reservations that Amazon Web Services recommends that
    # you purchase.
    member elasti_cache_instance_details : AWS::CostExplorer::ElastiCacheInstanceDetails, "ElastiCacheInstanceDetails"

    # The Amazon OpenSearch Service reservations that Amazon Web Services
    # recommends that you purchase.
    member es_instance_details : AWS::CostExplorer::ESInstanceDetails, "ESInstanceDetails"

    # The MemoryDB reservations that Amazon Web Services recommends that you
    # purchase.
    member memory_db_instance_details : AWS::CostExplorer::MemoryDBInstanceDetails, "MemoryDBInstanceDetails"

    define_shape_methods
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The pagination token is invalid. Try again without a pagination token.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You made too many calls in a short period of time. Try again later.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListCommitmentPurchaseAnalysesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the analysis.
    member analysis_status : (AWS::CostExplorer::AnalysisStatus | ::String), "AnalysisStatus", converter: AWS::CostExplorer::Converters::AnalysisStatus

    # The token to retrieve the next set of results.
    member next_page_token : ::String, "NextPageToken"

    # The number of analyses that you want returned in a single response
    # object.
    member page_size : ::Int32, "PageSize"

    # The analysis IDs associated with the commitment purchase analyses.
    member analysis_ids : ::Array(::String), "AnalysisIds"

    define_shape_methods
  end

  class ListCommitmentPurchaseAnalysesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of analyses.
    member analysis_summary_list : ::Array(AWS::CostExplorer::AnalysisSummary), "AnalysisSummaryList"

    # The token to retrieve the next set of results.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListCostAllocationTagBackfillHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that are returned for this request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCostAllocationTagBackfillHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of historical cost allocation tag backfill requests.
    member backfill_requests : ::Array(AWS::CostExplorer::CostAllocationTagBackfillRequest), "BackfillRequests"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCostAllocationTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of cost allocation tag keys that are returned for this
    # request.
    member status : (AWS::CostExplorer::CostAllocationTagStatus | ::String), "Status", converter: AWS::CostExplorer::Converters::CostAllocationTagStatus

    # The request returns only the cost allocation tag keys in this list.
    # Each key must match exactly, including case and any prefix. List each
    # key only once. Otherwise, the request fails with a
    # `ValidationException`.
    member tag_keys : ::Array(::String), "TagKeys"

    # The request returns only `CostAllocationTag` objects of this type. The
    # tag type depends on the key:
    #
    # AWSGenerated
    #
    # The key starts with `aws:`. Amazon Web Services defines and applies
    # these tags to supported Amazon Web Services resources for cost
    # allocation purposes.
    #
    # UserDefined
    #
    # The key doesn't start with `aws:`.
    member type_ : (AWS::CostExplorer::CostAllocationTagType | ::String), "Type", converter: AWS::CostExplorer::Converters::CostAllocationTagType

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that are returned for this request. By
    # default, the request returns 100 results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCostAllocationTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of cost allocation tags that includes the detailed metadata for
    # each one.
    member cost_allocation_tags : ::Array(AWS::CostExplorer::CostAllocationTag), "CostAllocationTags"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCostCategoryDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date when the cost category was effective.
    member effective_on : ::String, "EffectiveOn"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    # The number of entries a paginated response contains. The default is
    # 100. To get the next page of results, use `NextToken`.
    member max_results : ::Int32, "MaxResults"

    # Filter cost category definitions that are supported by given resource
    # types based on the latest version. If the filter is present, the
    # result only includes Cost Categories that supports input resource
    # type. If the filter isn't provided, no filtering is applied. The valid
    # values are `billing:rispgroupsharing`, `billing:billingview`,
    # `billing:creditsharing`, `billing:benefitlevelsharing`, and
    # `billing:benefitgroupsharing`.
    member supported_resource_types : ::Array(::String), "SupportedResourceTypes"

    define_shape_methods
  end

  class ListCostCategoryDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A reference to a cost category that contains enough information to
    # identify the Cost Category.
    member cost_category_references : ::Array(AWS::CostExplorer::CostCategoryReference), "CostCategoryReferences"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCostCategoryResourceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    # The number of entries a paginated response contains. The default is
    # 100. To get the next page of results, use `NextToken`.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCostCategoryResourceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A reference to a cost category association that contains information
    # on an associated resource.
    member cost_category_resource_associations : ::Array(AWS::CostExplorer::CostCategoryResourceAssociation), "CostCategoryResourceAssociations"

    # The token to retrieve the next set of results. Amazon Web Services
    # provides the token when the response from a previous call has more
    # results than the maximum page size.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSavingsPlansPurchaseRecommendationGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the recommendation generation.
    member generation_status : (AWS::CostExplorer::GenerationStatus | ::String), "GenerationStatus", converter: AWS::CostExplorer::Converters::GenerationStatus

    # The IDs for each specific recommendation.
    member recommendation_ids : ::Array(::String), "RecommendationIds"

    # The number of recommendations that you want returned in a single
    # response object.
    member page_size : ::Int32, "PageSize"

    # The token to retrieve the next set of results.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListSavingsPlansPurchaseRecommendationGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of historical recommendation generations.
    member generation_summary_list : ::Array(AWS::CostExplorer::GenerationSummary), "GenerationSummaryList"

    # The token to retrieve the next set of results.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. For a list of
    # supported resources, see
    # [ResourceTag](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html).
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tag key value pairs that are associated with the resource.
    member resource_tags : ::Array(AWS::CostExplorer::ResourceTag), "ResourceTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::LookbackPeriodInDays, LookbackPeriodInDays,
    {SevenDays, "SEVEN_DAYS", ""},
    {ThirtyDays, "THIRTY_DAYS", ""},
    {SixtyDays, "SIXTY_DAYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::MatchOption, MatchOption,
    {Equals, "EQUALS", ""},
    {Absent, "ABSENT", ""},
    {StartsWith, "STARTS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Contains, "CONTAINS", ""},
    {CaseSensitive, "CASE_SENSITIVE", ""},
    {CaseInsensitive, "CASE_INSENSITIVE", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
  )

  # Details about the MemoryDB reservations that Amazon Web Services
  # recommends that you purchase.
  class MemoryDBInstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance family of the recommended reservation.
    member family : ::String, "Family"

    # The node type of the recommended reservation.
    member node_type : ::String, "NodeType"

    # The Amazon Web Services Region of the recommended reservation.
    member region : ::String, "Region"

    # Determines whether the recommendation is for a current generation
    # instance.
    member current_generation : ::Bool, "CurrentGeneration", default: false

    # Determines whether the recommended reservation is size flexible.
    member size_flex_eligible : ::Bool, "SizeFlexEligible", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::Metric, Metric,
    {BlendedCost, "BLENDED_COST", ""},
    {UnblendedCost, "UNBLENDED_COST", ""},
    {AmortizedCost, "AMORTIZED_COST", ""},
    {NetUnblendedCost, "NET_UNBLENDED_COST", ""},
    {NetAmortizedCost, "NET_AMORTIZED_COST", ""},
    {UsageQuantity, "USAGE_QUANTITY", ""},
    {NormalizedUsageAmount, "NORMALIZED_USAGE_AMOUNT", ""},
    {ListCost, "LIST_COST", ""},
    {ContractedCost, "CONTRACTED_COST", ""},
    {BilledCost, "BILLED_COST", ""},
    {PublicEquivalentBilledCost, "PUBLIC_EQUIVALENT_BILLED_COST", ""},
    {PublicOnDemandCost, "PUBLIC_ON_DEMAND_COST", ""},
    {EstimatedContractedCost, "ESTIMATED_CONTRACTED_COST", ""},
  )

  # The aggregated value for a metric.
  class MetricValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The actual number that represents the metric.
    member amount : ::String, "Amount"

    # The unit that the metric is given in.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  # Details for the modification recommendation.
  class ModifyRecommendationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Determines whether this instance type is the Amazon Web Services
    # default recommendation.
    member target_instances : ::Array(AWS::CostExplorer::TargetInstance), "TargetInstances"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::MonitorDimension, MonitorDimension,
    {Service, "SERVICE", ""},
    {LinkedAccount, "LINKED_ACCOUNT", ""},
    {Tag, "TAG", ""},
    {CostCategory, "COST_CATEGORY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::MonitorType, MonitorType,
    {Dimensional, "DIMENSIONAL", ""},
    {Custom, "CUSTOM", ""},
  )

  # The network field that contains a list of network metrics that are
  # associated with the current instance.
  class NetworkResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network inbound throughput utilization measured in Bytes per
    # second (Bps).
    member network_in_bytes_per_second : ::String, "NetworkInBytesPerSecond"

    # The network outbound throughput utilization measured in Bytes per
    # second (Bps).
    member network_out_bytes_per_second : ::String, "NetworkOutBytesPerSecond"

    # The network inbound packets that are measured in packets per second.
    member network_packets_in_per_second : ::String, "NetworkPacketsInPerSecond"

    # The network outbound packets that are measured in packets per second.
    member network_packets_out_per_second : ::String, "NetworkPacketsOutPerSecond"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::NumericOperator, NumericOperator,
    {Equal, "EQUAL", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThan, "LESS_THAN", ""},
    {Between, "BETWEEN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::OfferingClass, OfferingClass,
    {Standard, "STANDARD", ""},
    {Convertible, "CONVERTIBLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::PaymentOption, PaymentOption,
    {NoUpfront, "NO_UPFRONT", ""},
    {PartialUpfront, "PARTIAL_UPFRONT", ""},
    {AllUpfront, "ALL_UPFRONT", ""},
    {LightUtilization, "LIGHT_UTILIZATION", ""},
    {MediumUtilization, "MEDIUM_UTILIZATION", ""},
    {HeavyUtilization, "HEAVY_UTILIZATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::PlatformDifference, PlatformDifference,
    {Hypervisor, "HYPERVISOR", ""},
    {NetworkInterface, "NETWORK_INTERFACE", ""},
    {StorageInterface, "STORAGE_INTERFACE", ""},
    {InstanceStoreAvailability, "INSTANCE_STORE_AVAILABILITY", ""},
    {VirtualizationType, "VIRTUALIZATION_TYPE", ""},
  )

  # The product attribute values that you can use to filter the costs of
  # supported services. Currently, Amazon Bedrock is the only supported
  # service.
  #
  # The following product attribute keys are available for each supported
  # service:
  #
  # - Amazon Bedrock `provider` - The model provider, such as `Anthropic`,
  #   `Cohere`, or `OpenAI`.
  # - `model` - The model, such as `Claude Sonnet 5` or `Claude Haiku 4.5`.
  # - `inferenceType` - The type of inference usage, such as `Input tokens`
  #   or `Output tokens`.
  # - `feature` - The feature that was used, such as `On-demand Inference`
  #   or `Reranker`.
  #
  # The following operations support product attributes: `GetCostAndUsage`,
  # `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
  # `COST_AND_USAGE` context), `GetTags`, and `GetCostCategories`. Cost
  # category rules also support product attributes. For more information,
  # see
  # [CostCategoryRule](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html).
  #
  # Product attribute data is available for time periods that start on or
  # after September 1, 2026. Requests for earlier time periods that use
  # product attributes fail with a `DataUnavailableException`.
  #
  # The `SERVICE` filter rules for product attributes depend on the
  # operation:
  #
  # - `GetCostAndUsage` and `GetCostAndUsageWithResources` - Optional.
  # - `GetDimensionValues` - Required when the filter includes
  #   `ProductAttributes`, for any `Dimension`. Otherwise, optional.
  # - `GetTags` and `GetCostCategories` - Required when the filter includes
  #   `ProductAttributes`.
  #
  # A `SERVICE` filter must contain only supported services, or the request
  # fails with a `ValidationException`. Service names are matched exactly.
  # To list them, use `GetDimensionValues` with `Dimension` set to `SERVICE`
  # and the same `TimePeriod`, for example with `SearchString` set to
  # `Bedrock`.
  #
  # The costs of a supported service can appear under multiple service
  # names. When the `SERVICE` filter is optional, omit it so that your
  # results include all of those costs.
  #
  # For example, the following `Expression` filters for the costs of one
  # model: `{ "ProductAttributes": { "Key": "model", "Values": [ "Claude
  # Sonnet 5" ], "MatchOptions": [ "EQUALS" ] } }`
  class ProductAttributeValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the product attribute, such as `model`. The keys that are
    # available depend on the service. For the keys of each supported
    # service, see
    # [`ProductAttributeValues`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html).
    #
    # Keys are case-sensitive. A key that doesn't exist doesn't return an
    # error: `EQUALS` matches no costs, and `ABSENT` matches all costs of
    # supported services.
    member key : ::String, "Key", required: true

    # The specific values of the product attribute, such as `Claude Sonnet
    # 5` for the `model` key. Values are matched exactly, including case. To
    # list the values of a key, use `GetDimensionValues` with `Dimension`
    # set to `PRODUCT_ATTRIBUTE` and `DimensionKey` set to the key.
    #
    # To match costs that have no value for the key, set `MatchOptions` to
    # `ABSENT` and omit `Values`. Otherwise, `Values` is required.
    member values : ::Array(::String), "Values"

    # The match options that you can use to filter your results. Valid
    # values:
    #
    # - `EQUALS` - Matches the values that you specify.
    # - `ABSENT` - Matches costs that have no value for the key. Omit
    #   `Values`.
    # - `CASE_SENSITIVE` - Use only with `EQUALS`. Values are always matched
    #   case-sensitively.
    #
    # Default values are `EQUALS` and `CASE_SENSITIVE`.
    member match_options : ::Array((AWS::CostExplorer::MatchOption | ::String)), "MatchOptions", converter: ::JSON::ArrayConverter(AWS::CostExplorer::Converters::MatchOption)

    define_shape_methods
  end

  class ProvideAnomalyFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A cost anomaly ID.
    member anomaly_id : ::String, "AnomalyId", required: true

    # **Required.**
    # Describes whether the cost anomaly was a planned activity or you
    # considered it an anomaly.
    member feedback : (AWS::CostExplorer::AnomalyFeedbackType | ::String), "Feedback", converter: AWS::CostExplorer::Converters::AnomalyFeedbackType, required: true

    define_shape_methods
  end

  class ProvideAnomalyFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the modified cost anomaly.
    member anomaly_id : ::String, "AnomalyId", required: true

    define_shape_methods
  end

  # Details about the Amazon RDS reservations that Amazon Web Services
  # recommends that you purchase.
  class RDSInstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance family of the recommended reservation.
    member family : ::String, "Family"

    # The type of instance that Amazon Web Services recommends.
    member instance_type : ::String, "InstanceType"

    # The Amazon Web Services Region of the recommended reservation.
    member region : ::String, "Region"

    # The database engine that the recommended reservation supports.
    member database_engine : ::String, "DatabaseEngine"

    # The database edition that the recommended reservation supports.
    member database_edition : ::String, "DatabaseEdition"

    # Determines whether the recommendation is for a reservation in a single
    # Availability Zone or a reservation with a backup in a second
    # Availability Zone.
    member deployment_option : ::String, "DeploymentOption"

    # The license model that the recommended reservation supports.
    member license_model : ::String, "LicenseModel"

    # Determines whether the recommendation is for a current-generation
    # instance.
    member current_generation : ::Bool, "CurrentGeneration", default: false

    # Determines whether the recommended reservation is size flexible.
    member size_flex_eligible : ::Bool, "SizeFlexEligible", default: false

    # Determines whether the recommendation is for a reservation for RDS
    # Custom.
    member deployment_model : ::String, "DeploymentModel"

    define_shape_methods
  end

  # The details and metrics for the given recommendation.
  class RecommendationDetailData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope that you want your recommendations for. Amazon Web
    # Services calculates recommendations including the management account
    # and member accounts if the value is set to PAYER. If the value is
    # LINKED, recommendations are calculated for individual member accounts
    # only.
    member account_scope : (AWS::CostExplorer::AccountScope | ::String), "AccountScope", converter: AWS::CostExplorer::Converters::AccountScope

    # How many days of previous usage that Amazon Web Services considers
    # when making this recommendation.
    member lookback_period_in_days : (AWS::CostExplorer::LookbackPeriodInDays | ::String), "LookbackPeriodInDays", converter: AWS::CostExplorer::Converters::LookbackPeriodInDays

    # The requested Savings Plan recommendation type.
    member savings_plans_type : (AWS::CostExplorer::SupportedSavingsPlansType | ::String), "SavingsPlansType", converter: AWS::CostExplorer::Converters::SupportedSavingsPlansType

    # The term of the commitment in years.
    member term_in_years : (AWS::CostExplorer::TermInYears | ::String), "TermInYears", converter: AWS::CostExplorer::Converters::TermInYears

    # The payment option for the commitment (for example, All Upfront or No
    # Upfront).
    member payment_option : (AWS::CostExplorer::PaymentOption | ::String), "PaymentOption", converter: AWS::CostExplorer::Converters::PaymentOption

    # The AccountID that the recommendation is generated for.
    member account_id : ::String, "AccountId"

    # The currency code that Amazon Web Services used to generate the
    # recommendation and present potential savings.
    member currency_code : ::String, "CurrencyCode"

    # The instance family of the recommended Savings Plan.
    member instance_family : ::String, "InstanceFamily"

    # The region the recommendation is generated for.
    member region : ::String, "Region"

    # The unique ID that's used to distinguish Savings Plans from one
    # another.
    member offering_id : ::String, "OfferingId"

    member generation_timestamp : ::String, "GenerationTimestamp"

    member latest_usage_timestamp : ::String, "LatestUsageTimestamp"

    # The average value of hourly On-Demand spend over the lookback period
    # of the applicable usage type.
    member current_average_hourly_on_demand_spend : ::String, "CurrentAverageHourlyOnDemandSpend"

    # The highest value of hourly On-Demand spend over the lookback period
    # of the applicable usage type.
    member current_maximum_hourly_on_demand_spend : ::String, "CurrentMaximumHourlyOnDemandSpend"

    # The lowest value of hourly On-Demand spend over the lookback period of
    # the applicable usage type.
    member current_minimum_hourly_on_demand_spend : ::String, "CurrentMinimumHourlyOnDemandSpend"

    # The estimated utilization of the recommended Savings Plan.
    member estimated_average_utilization : ::String, "EstimatedAverageUtilization"

    # The estimated monthly savings amount based on the recommended Savings
    # Plan.
    member estimated_monthly_savings_amount : ::String, "EstimatedMonthlySavingsAmount"

    # The remaining On-Demand cost estimated to not be covered by the
    # recommended Savings Plan, over the length of the lookback period.
    member estimated_on_demand_cost : ::String, "EstimatedOnDemandCost"

    # The estimated On-Demand costs you expect with no additional
    # commitment, based on your usage of the selected time period and the
    # Savings Plan you own.
    member estimated_on_demand_cost_with_current_commitment : ::String, "EstimatedOnDemandCostWithCurrentCommitment"

    # The estimated return on investment that's based on the recommended
    # Savings Plan that you purchased. This is calculated as
    # estimatedSavingsAmount/estimatedSPCost*100.
    member estimated_roi : ::String, "EstimatedROI"

    # The cost of the recommended Savings Plan over the length of the
    # lookback period.
    member estimated_sp_cost : ::String, "EstimatedSPCost"

    # The estimated savings amount that's based on the recommended Savings
    # Plan over the length of the lookback period.
    member estimated_savings_amount : ::String, "EstimatedSavingsAmount"

    # The estimated savings percentage relative to the total cost of
    # applicable On-Demand usage over the lookback period.
    member estimated_savings_percentage : ::String, "EstimatedSavingsPercentage"

    # The existing hourly commitment for the Savings Plan type.
    member existing_hourly_commitment : ::String, "ExistingHourlyCommitment"

    # The recommended hourly commitment level for the Savings Plan type and
    # the configuration that's based on the usage during the lookback
    # period.
    member hourly_commitment_to_purchase : ::String, "HourlyCommitmentToPurchase"

    # The upfront cost of the recommended Savings Plan, based on the
    # selected payment option.
    member upfront_cost : ::String, "UpfrontCost"

    # The average value of hourly coverage over the lookback period.
    member current_average_coverage : ::String, "CurrentAverageCoverage"

    # The estimated coverage of the recommended Savings Plan.
    member estimated_average_coverage : ::String, "EstimatedAverageCoverage"

    # The related hourly cost, coverage, and utilization metrics over the
    # lookback period.
    member metrics_over_lookback_period : ::Array(AWS::CostExplorer::RecommendationDetailHourlyMetrics), "MetricsOverLookbackPeriod"

    define_shape_methods
  end

  # Contains the hourly metrics for the given recommendation over the
  # lookback period.
  class RecommendationDetailHourlyMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member start_time : ::String, "StartTime"

    # The remaining On-Demand cost estimated to not be covered by the
    # recommended Savings Plan, over the length of the lookback period.
    member estimated_on_demand_cost : ::String, "EstimatedOnDemandCost"

    # The current amount of Savings Plans eligible usage that the Savings
    # Plan covered.
    member current_coverage : ::String, "CurrentCoverage"

    # The estimated coverage amount based on the recommended Savings Plan.
    member estimated_coverage : ::String, "EstimatedCoverage"

    # The estimated utilization for the recommended Savings Plan.
    member estimated_new_commitment_utilization : ::String, "EstimatedNewCommitmentUtilization"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::RecommendationTarget, RecommendationTarget,
    {SameInstanceFamily, "SAME_INSTANCE_FAMILY", ""},
    {CrossInstanceFamily, "CROSS_INSTANCE_FAMILY", ""},
  )

  # Details about the Amazon Redshift reservations that Amazon Web Services
  # recommends that you purchase.
  class RedshiftInstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance family of the recommended reservation.
    member family : ::String, "Family"

    # The type of node that Amazon Web Services recommends.
    member node_type : ::String, "NodeType"

    # The Amazon Web Services Region of the recommended reservation.
    member region : ::String, "Region"

    # Determines whether the recommendation is for a current-generation
    # instance.
    member current_generation : ::Bool, "CurrentGeneration", default: false

    # Determines whether the recommended reservation is size flexible.
    member size_flex_eligible : ::Bool, "SizeFlexEligible", default: false

    define_shape_methods
  end

  struct RequestChangedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your request parameters changed between pages. Try again with the old
  # parameters or without a pagination token.
  class RequestChangedException < ServiceError
    json_error RequestChangedExceptionPayload, message: message, message_key: "Message"
  end

  # The aggregated numbers for your reservation usage.
  class ReservationAggregates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percentage of reservation time that you used.
    member utilization_percentage : ::String, "UtilizationPercentage"

    # The percentage of Amazon EC2 reservation time that you used. It's
    # converted to normalized units. Normalized units are available only for
    # Amazon EC2 usage after November 11, 2017.
    member utilization_percentage_in_units : ::String, "UtilizationPercentageInUnits"

    # How many reservation hours that you purchased.
    member purchased_hours : ::String, "PurchasedHours"

    # The number of Amazon EC2 reservation hours that you purchased. It's
    # converted to normalized units. Normalized units are available only for
    # Amazon EC2 usage after November 11, 2017.
    member purchased_units : ::String, "PurchasedUnits"

    # The total number of reservation hours that you used.
    member total_actual_hours : ::String, "TotalActualHours"

    # The total number of Amazon EC2 reservation hours that you used. It's
    # converted to normalized units. Normalized units are available only for
    # Amazon EC2 usage after November 11, 2017.
    member total_actual_units : ::String, "TotalActualUnits"

    # The number of reservation hours that you didn't use.
    member unused_hours : ::String, "UnusedHours"

    # The number of Amazon EC2 reservation hours that you didn't use. It's
    # converted to normalized units. Normalized units are available only for
    # Amazon EC2 usage after November 11, 2017.
    member unused_units : ::String, "UnusedUnits"

    # How much your reservation costs if charged On-Demand rates.
    member on_demand_cost_of_ri_hours_used : ::String, "OnDemandCostOfRIHoursUsed"

    # How much you saved due to purchasing and utilizing reservation. Amazon
    # Web Services calculates this by subtracting `TotalAmortizedFee` from
    # `OnDemandCostOfRIHoursUsed`.
    member net_ri_savings : ::String, "NetRISavings"

    # How much you might save if you use your entire reservation.
    member total_potential_ri_savings : ::String, "TotalPotentialRISavings"

    # The upfront cost of your reservation. It's amortized over the
    # reservation period.
    member amortized_upfront_fee : ::String, "AmortizedUpfrontFee"

    # The monthly cost of your reservation. It's amortized over the
    # reservation period.
    member amortized_recurring_fee : ::String, "AmortizedRecurringFee"

    # The total cost of your reservation. It's amortized over the
    # reservation period.
    member total_amortized_fee : ::String, "TotalAmortizedFee"

    # The cost of unused hours for your reservation.
    member ri_cost_for_unused_hours : ::String, "RICostForUnusedHours"

    # The realized savings because of purchasing and using a reservation.
    member realized_savings : ::String, "RealizedSavings"

    # The unrealized savings because of purchasing and using a reservation.
    member unrealized_savings : ::String, "UnrealizedSavings"

    define_shape_methods
  end

  # A group of reservations that share a set of attributes.
  class ReservationCoverageGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes for this group of reservations.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # How much instance usage this group of reservations covered.
    member coverage : AWS::CostExplorer::Coverage, "Coverage"

    define_shape_methods
  end

  # A specific reservation that Amazon Web Services recommends for purchase.
  class ReservationPurchaseRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope that Amazon Web Services recommends that you
    # purchase this instance for. For example, you can purchase this
    # reservation for an entire organization in Amazon Web Services
    # Organizations.
    member account_scope : (AWS::CostExplorer::AccountScope | ::String), "AccountScope", converter: AWS::CostExplorer::Converters::AccountScope

    # How many days of previous usage that Amazon Web Services considers
    # when making this recommendation.
    member lookback_period_in_days : (AWS::CostExplorer::LookbackPeriodInDays | ::String), "LookbackPeriodInDays", converter: AWS::CostExplorer::Converters::LookbackPeriodInDays

    # The term of the reservation that you want recommendations for, in
    # years.
    member term_in_years : (AWS::CostExplorer::TermInYears | ::String), "TermInYears", converter: AWS::CostExplorer::Converters::TermInYears

    # The payment option for the reservation (for example, `AllUpfront` or
    # `NoUpfront`).
    member payment_option : (AWS::CostExplorer::PaymentOption | ::String), "PaymentOption", converter: AWS::CostExplorer::Converters::PaymentOption

    # Hardware specifications for the service that you want recommendations
    # for.
    member service_specification : AWS::CostExplorer::ServiceSpecification, "ServiceSpecification"

    # Details about the recommended purchases.
    member recommendation_details : ::Array(AWS::CostExplorer::ReservationPurchaseRecommendationDetail), "RecommendationDetails"

    # A summary about the recommended purchase.
    member recommendation_summary : AWS::CostExplorer::ReservationPurchaseRecommendationSummary, "RecommendationSummary"

    define_shape_methods
  end

  # Details about your recommended reservation purchase.
  class ReservationPurchaseRecommendationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account that this Reserved Instance (RI) recommendation is for.
    member account_id : ::String, "AccountId"

    # Details about the reservations that Amazon Web Services recommends
    # that you purchase.
    member instance_details : AWS::CostExplorer::InstanceDetails, "InstanceDetails"

    # The number of instances that Amazon Web Services recommends that you
    # purchase.
    member recommended_number_of_instances_to_purchase : ::String, "RecommendedNumberOfInstancesToPurchase"

    # The number of normalized units that Amazon Web Services recommends
    # that you purchase.
    member recommended_normalized_units_to_purchase : ::String, "RecommendedNormalizedUnitsToPurchase"

    # The minimum number of instances that you used in an hour during the
    # historical period. Amazon Web Services uses this to calculate your
    # recommended reservation purchases.
    member minimum_number_of_instances_used_per_hour : ::String, "MinimumNumberOfInstancesUsedPerHour"

    # The minimum number of normalized units that you used in an hour during
    # the historical period. Amazon Web Services uses this to calculate your
    # recommended reservation purchases.
    member minimum_normalized_units_used_per_hour : ::String, "MinimumNormalizedUnitsUsedPerHour"

    # The maximum number of instances that you used in an hour during the
    # historical period. Amazon Web Services uses this to calculate your
    # recommended reservation purchases.
    member maximum_number_of_instances_used_per_hour : ::String, "MaximumNumberOfInstancesUsedPerHour"

    # The maximum number of normalized units that you used in an hour during
    # the historical period. Amazon Web Services uses this to calculate your
    # recommended reservation purchases.
    member maximum_normalized_units_used_per_hour : ::String, "MaximumNormalizedUnitsUsedPerHour"

    # The average number of instances that you used in an hour during the
    # historical period. Amazon Web Services uses this to calculate your
    # recommended reservation purchases.
    member average_number_of_instances_used_per_hour : ::String, "AverageNumberOfInstancesUsedPerHour"

    # The average number of normalized units that you used in an hour during
    # the historical period. Amazon Web Services uses this to calculate your
    # recommended reservation purchases.
    member average_normalized_units_used_per_hour : ::String, "AverageNormalizedUnitsUsedPerHour"

    # The average utilization of your instances. Amazon Web Services uses
    # this to calculate your recommended reservation purchases.
    member average_utilization : ::String, "AverageUtilization"

    # How long Amazon Web Services estimates that it takes for this instance
    # to start saving you money, in months.
    member estimated_break_even_in_months : ::String, "EstimatedBreakEvenInMonths"

    # The currency code that Amazon Web Services used to calculate the costs
    # for this instance.
    member currency_code : ::String, "CurrencyCode"

    # How much Amazon Web Services estimates that this specific
    # recommendation might save you in a month.
    member estimated_monthly_savings_amount : ::String, "EstimatedMonthlySavingsAmount"

    # How much Amazon Web Services estimates that this specific
    # recommendation might save you in a month, as a percentage of your
    # overall costs.
    member estimated_monthly_savings_percentage : ::String, "EstimatedMonthlySavingsPercentage"

    # How much Amazon Web Services estimates that you spend on On-Demand
    # Instances in a month.
    member estimated_monthly_on_demand_cost : ::String, "EstimatedMonthlyOnDemandCost"

    # How much Amazon Web Services estimates that you might spend for all
    # usage during the specified historical period if you had a reservation.
    member estimated_reservation_cost_for_lookback_period : ::String, "EstimatedReservationCostForLookbackPeriod"

    # How much purchasing this instance costs you upfront.
    member upfront_cost : ::String, "UpfrontCost"

    # How much purchasing this instance costs you on a monthly basis.
    member recurring_standard_monthly_cost : ::String, "RecurringStandardMonthlyCost"

    # Details about the reservations that Amazon Web Services recommends
    # that you
    #
    # purchase.
    member reserved_capacity_details : AWS::CostExplorer::ReservedCapacityDetails, "ReservedCapacityDetails"

    # The number of reserved capacity units that Amazon Web Services
    # recommends that you
    #
    # purchase.
    member recommended_number_of_capacity_units_to_purchase : ::String, "RecommendedNumberOfCapacityUnitsToPurchase"

    # The minimum number of provisioned capacity units that you used in an
    # hour during the
    #
    # historical period. Amazon Web Services uses this to calculate your
    # recommended
    #
    # reservation purchases.
    member minimum_number_of_capacity_units_used_per_hour : ::String, "MinimumNumberOfCapacityUnitsUsedPerHour"

    # The maximum number of provisioned capacity units that you used in an
    # hour during the
    #
    # historical period. Amazon Web Services uses this to calculate your
    # recommended
    #
    # reservation purchases.
    member maximum_number_of_capacity_units_used_per_hour : ::String, "MaximumNumberOfCapacityUnitsUsedPerHour"

    # The average number of provisioned capacity units that you used in an
    # hour during the
    #
    # historical period. Amazon Web Services uses this to calculate your
    # recommended
    #
    # reservation purchases.
    member average_number_of_capacity_units_used_per_hour : ::String, "AverageNumberOfCapacityUnitsUsedPerHour"

    define_shape_methods
  end

  # Information about a recommendation, such as the timestamp for when
  # Amazon Web Services made a specific recommendation.
  class ReservationPurchaseRecommendationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the recommendation.
    member recommendation_id : ::String, "RecommendationId"

    # The timestamp for when Amazon Web Services made the recommendation.
    member generation_timestamp : ::String, "GenerationTimestamp"

    # Additional metadata that might be applicable to the recommendation.
    member additional_metadata : ::String, "AdditionalMetadata"

    define_shape_methods
  end

  # A summary about this recommendation, such as the currency code, the
  # amount that Amazon Web Services estimates that you could save, and the
  # total amount of reservation to purchase.
  class ReservationPurchaseRecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total amount that Amazon Web Services estimates that this
    # recommendation could save you in a month.
    member total_estimated_monthly_savings_amount : ::String, "TotalEstimatedMonthlySavingsAmount"

    # The total amount that Amazon Web Services estimates that this
    # recommendation could save you in a month, as a percentage of your
    # costs.
    member total_estimated_monthly_savings_percentage : ::String, "TotalEstimatedMonthlySavingsPercentage"

    # The currency code used for this recommendation.
    member currency_code : ::String, "CurrencyCode"

    define_shape_methods
  end

  # A group of reservations that share a set of attributes.
  class ReservationUtilizationGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for a specific reservation attribute.
    member key : ::String, "Key"

    # The value of a specific reservation attribute.
    member value : ::String, "Value"

    # The attributes for this group of reservations.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # How much you used this group of reservations.
    member utilization : AWS::CostExplorer::ReservationAggregates, "Utilization"

    define_shape_methods
  end

  # Details about the reservations that Amazon Web Services recommends that
  # you
  #
  # purchase.
  class ReservedCapacityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DynamoDB reservations that Amazon Web Services recommends that you
    # purchase.
    member dynamo_db_capacity_details : AWS::CostExplorer::DynamoDBCapacityDetails, "DynamoDBCapacityDetails"

    define_shape_methods
  end

  # Details for the resource.
  class ResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details for the Amazon EC2 resource.
    member ec2_resource_details : AWS::CostExplorer::EC2ResourceDetails, "EC2ResourceDetails"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The specified ARN in the request doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The tag structure that contains a tag key and value.
  #
  # **Note:**
  #
  # Tagging is supported only for the following Cost Explorer resource
  # types:
  # [`AnomalyMonitor`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html),
  # [`AnomalySubscription`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html),
  # [`CostCategory`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategory.html).
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key that's associated with the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value that's associated with the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Resource utilization of current resource.
  class ResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The utilization of current Amazon EC2 instance.
    member ec2_resource_utilization : AWS::CostExplorer::EC2ResourceUtilization, "EC2ResourceUtilization"

    define_shape_methods
  end

  # The result that's associated with a time period.
  class ResultByTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time period that the result covers.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod"

    # The total amount of cost or usage accrued during the time period.
    member total : ::Hash(::String, AWS::CostExplorer::MetricValue), "Total"

    # The groups that this time period includes.
    member groups : ::Array(AWS::CostExplorer::Group), "Groups"

    # Determines whether the result is estimated.
    member estimated : ::Bool, "Estimated", default: false

    define_shape_methods
  end

  # Recommendations to rightsize resources.
  class RightsizingRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account that this recommendation is for.
    member account_id : ::String, "AccountId"

    # Context regarding the current instance.
    member current_instance : AWS::CostExplorer::CurrentInstance, "CurrentInstance"

    # A recommendation to either terminate or modify the resource.
    member rightsizing_type : (AWS::CostExplorer::RightsizingType | ::String), "RightsizingType", converter: AWS::CostExplorer::Converters::RightsizingType

    # The details for the modification recommendations.
    member modify_recommendation_detail : AWS::CostExplorer::ModifyRecommendationDetail, "ModifyRecommendationDetail"

    # The details for termination recommendations.
    member terminate_recommendation_detail : AWS::CostExplorer::TerminateRecommendationDetail, "TerminateRecommendationDetail"

    # The list of possible reasons why the recommendation is generated, such
    # as under- or over-utilization of specific metrics (for example, CPU,
    # Memory, Network).
    member finding_reason_codes : ::Array((AWS::CostExplorer::FindingReasonCode | ::String)), "FindingReasonCodes", converter: ::JSON::ArrayConverter(AWS::CostExplorer::Converters::FindingReasonCode)

    define_shape_methods
  end

  # You can use `RightsizingRecommendationConfiguration` to customize
  # recommendations across two attributes. You can choose to view
  # recommendations for instances within the same instance families or
  # across different instance families. You can also choose to view your
  # estimated savings that are associated with recommendations with
  # consideration of existing Savings Plans or Reserved Instance (RI)
  # benefits, or neither.
  class RightsizingRecommendationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The option to see recommendations within the same instance family or
    # recommendations for instances across other families. The default value
    # is `SAME_INSTANCE_FAMILY`.
    member recommendation_target : (AWS::CostExplorer::RecommendationTarget | ::String), "RecommendationTarget", converter: AWS::CostExplorer::Converters::RecommendationTarget, required: true

    # **Required.**
    # The option to consider RI or Savings Plans discount benefits in your
    # savings calculation. The default value is `TRUE`.
    member benefits_considered : ::Bool, "BenefitsConsidered", default: false, required: true

    define_shape_methods
  end

  # Metadata for a recommendation set.
  class RightsizingRecommendationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the recommendation.
    member recommendation_id : ::String, "RecommendationId"

    # The timestamp for when Amazon Web Services made the recommendation.
    member generation_timestamp : ::String, "GenerationTimestamp"

    # The number of days of previous usage that Amazon Web Services
    # considers when making the recommendation.
    member lookback_period_in_days : (AWS::CostExplorer::LookbackPeriodInDays | ::String), "LookbackPeriodInDays", converter: AWS::CostExplorer::Converters::LookbackPeriodInDays

    # Additional metadata that might be applicable to the recommendation.
    member additional_metadata : ::String, "AdditionalMetadata"

    define_shape_methods
  end

  # The summary of rightsizing recommendations
  class RightsizingRecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of instance recommendations.
    member total_recommendation_count : ::String, "TotalRecommendationCount"

    # The estimated total savings resulting from modifications, on a monthly
    # basis.
    member estimated_total_monthly_savings_amount : ::String, "EstimatedTotalMonthlySavingsAmount"

    # The currency code that Amazon Web Services used to calculate the
    # savings.
    member savings_currency_code : ::String, "SavingsCurrencyCode"

    # The savings percentage based on the recommended modifications. It's
    # relative to the total On-Demand costs that are associated with these
    # instances.
    member savings_percentage : ::String, "SavingsPercentage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::RightsizingType, RightsizingType,
    {Terminate, "TERMINATE", ""},
    {Modify, "MODIFY", ""},
  )

  # The combination of Amazon Web Services service, linked account, linked
  # account name, Region, and usage type where a cost anomaly is observed,
  # along with the dollar and percentage amount of the anomaly impact. The
  # linked account name will only be available when the account name can be
  # identified.
  class RootCause
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services service name that's associated with the cost
    # anomaly.
    member service : ::String, "Service"

    # The Amazon Web Services Region that's associated with the cost
    # anomaly.
    member region : ::String, "Region"

    # The member account value that's associated with the cost anomaly.
    member linked_account : ::String, "LinkedAccount"

    # The member account name value that's associated with the cost anomaly.
    member linked_account_name : ::String, "LinkedAccountName"

    # The `UsageType` value that's associated with the cost anomaly.
    member usage_type : ::String, "UsageType"

    # The dollar impact for the root cause.
    member impact : AWS::CostExplorer::RootCauseImpact, "Impact"

    define_shape_methods
  end

  # The dollar value of the root cause.
  class RootCauseImpact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dollar amount that this root cause contributed to the anomaly's
    # TotalImpact.
    member contribution : ::Float64, "Contribution", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # The Savings Plans commitment details.
  class SavingsPlans
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The payment option for the Savings Plans commitment.
    member payment_option : (AWS::CostExplorer::PaymentOption | ::String), "PaymentOption", converter: AWS::CostExplorer::Converters::PaymentOption

    # The Savings Plans type.
    member savings_plans_type : (AWS::CostExplorer::SupportedSavingsPlansType | ::String), "SavingsPlansType", converter: AWS::CostExplorer::Converters::SupportedSavingsPlansType

    # The Region associated with the Savings Plans commitment.
    member region : ::String, "Region"

    # The instance family of the Savings Plans commitment.
    member instance_family : ::String, "InstanceFamily"

    # The term that you want the Savings Plans commitment for.
    member term_in_years : (AWS::CostExplorer::TermInYears | ::String), "TermInYears", converter: AWS::CostExplorer::Converters::TermInYears

    # The Savings Plans commitment.
    member savings_plans_commitment : ::Float64, "SavingsPlansCommitment", converter: AWS::JSON::Float64Converter

    # The unique ID that's used to distinguish Savings Plans commitments
    # from one another.
    member offering_id : ::String, "OfferingId"

    define_shape_methods
  end

  # The amortized amount of Savings Plans purchased in a specific account
  # during a specific time interval.
  class SavingsPlansAmortizedCommitment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amortized amount of your Savings Plans commitment that was
    # purchased with either a `Partial` or a `NoUpfront`.
    member amortized_recurring_commitment : ::String, "AmortizedRecurringCommitment"

    # The amortized amount of your Savings Plans commitment that was
    # purchased with an `Upfront` or `PartialUpfront` Savings Plans.
    member amortized_upfront_commitment : ::String, "AmortizedUpfrontCommitment"

    # The total amortized amount of your Savings Plans commitment,
    # regardless of your Savings Plans purchase method.
    member total_amortized_commitment : ::String, "TotalAmortizedCommitment"

    define_shape_methods
  end

  # The amount of Savings Plans eligible usage that's covered by Savings
  # Plans. All calculations consider the On-Demand equivalent of your
  # Savings Plans usage.
  class SavingsPlansCoverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute that applies to a specific `Dimension`.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # The amount of Savings Plans eligible usage that the Savings Plans
    # covered.
    member coverage : AWS::CostExplorer::SavingsPlansCoverageData, "Coverage"

    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod"

    define_shape_methods
  end

  # Specific coverage percentage, On-Demand costs, and spend covered by
  # Savings Plans, and total Savings Plans costs for an account.
  class SavingsPlansCoverageData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of your Amazon Web Services usage that's covered by a
    # Savings Plans.
    member spend_covered_by_savings_plans : ::String, "SpendCoveredBySavingsPlans"

    # The cost of your Amazon Web Services usage at the public On-Demand
    # rate.
    member on_demand_cost : ::String, "OnDemandCost"

    # The total cost of your Amazon Web Services usage, regardless of your
    # purchase option.
    member total_cost : ::String, "TotalCost"

    # The percentage of your existing Savings Plans covered usage, divided
    # by all of your eligible Savings Plans usage in an account (or set of
    # accounts).
    member coverage_percentage : ::String, "CoveragePercentage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::SavingsPlansDataType, SavingsPlansDataType,
    {Attributes, "ATTRIBUTES", ""},
    {Utilization, "UTILIZATION", ""},
    {AmortizedCommitment, "AMORTIZED_COMMITMENT", ""},
    {Savings, "SAVINGS", ""},
  )

  # The attribute details on a specific Savings Plan.
  class SavingsPlansDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of Amazon Web Services resources in a geographic area.
    # Each Amazon Web Services Region is isolated and independent of the
    # other Regions.
    member region : ::String, "Region"

    # A group of instance types that Savings Plans applies to.
    member instance_family : ::String, "InstanceFamily"

    # The unique ID that's used to distinguish Savings Plans from one
    # another.
    member offering_id : ::String, "OfferingId"

    define_shape_methods
  end

  # The configuration for the Savings Plans purchase analysis.
  class SavingsPlansPurchaseAnalysisConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of analysis.
    member analysis_type : (AWS::CostExplorer::AnalysisType | ::String), "AnalysisType", converter: AWS::CostExplorer::Converters::AnalysisType, required: true

    # **Required.**
    # Savings Plans to include in the analysis.
    member savings_plans_to_add : ::Array(AWS::CostExplorer::SavingsPlans), "SavingsPlansToAdd", required: true

    # **Required.**
    # The time period associated with the analysis.
    member look_back_time_period : AWS::CostExplorer::DateInterval, "LookBackTimePeriod", required: true

    # The account scope that you want your analysis for.
    member account_scope : (AWS::CostExplorer::AccountScope | ::String), "AccountScope", converter: AWS::CostExplorer::Converters::AccountScope

    # The account that the analysis is for.
    member account_id : ::String, "AccountId"

    # Savings Plans to exclude from the analysis.
    member savings_plans_to_exclude : ::Array(::String), "SavingsPlansToExclude"

    # Specifies the target Savings Plans coverage as a percentage from `10`
    # to `100`. This field is required when `AnalysisType` is
    # `TARGET_AVERAGE_COVERAGE`. It defines the target average hourly
    # coverage that the recommended Savings Plans commitment should achieve
    # over the lookback period.
    member savings_plans_target_coverage : ::Int32, "SavingsPlansTargetCoverage"

    define_shape_methods
  end

  # Details about the Savings Plans purchase analysis.
  class SavingsPlansPurchaseAnalysisDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The currency code used for the analysis.
    member currency_code : ::String, "CurrencyCode"

    # The lookback period in hours that's used to generate the analysis.
    member lookback_period_in_hours : ::String, "LookbackPeriodInHours"

    # The average value of hourly coverage over the lookback period.
    member current_average_coverage : ::String, "CurrentAverageCoverage"

    # The average value of hourly On-Demand spend over the lookback period.
    member current_average_hourly_on_demand_spend : ::String, "CurrentAverageHourlyOnDemandSpend"

    # The highest value of hourly On-Demand spend over the lookback period.
    member current_maximum_hourly_on_demand_spend : ::String, "CurrentMaximumHourlyOnDemandSpend"

    # The lowest value of hourly On-Demand spend over the lookback period.
    member current_minimum_hourly_on_demand_spend : ::String, "CurrentMinimumHourlyOnDemandSpend"

    # The current total On-Demand spend over the lookback period.
    member current_on_demand_spend : ::String, "CurrentOnDemandSpend"

    # The existing hourly commitment for the Savings Plan type.
    member existing_hourly_commitment : ::String, "ExistingHourlyCommitment"

    # The recommended or custom hourly commitment.
    member hourly_commitment_to_purchase : ::String, "HourlyCommitmentToPurchase"

    # The estimated coverage of the Savings Plan.
    member estimated_average_coverage : ::String, "EstimatedAverageCoverage"

    # The estimated utilization of the Savings Plan.
    member estimated_average_utilization : ::String, "EstimatedAverageUtilization"

    # The estimated monthly savings amount based on the Savings Plan.
    member estimated_monthly_savings_amount : ::String, "EstimatedMonthlySavingsAmount"

    # The remaining On-Demand cost estimated to not be covered by the
    # Savings Plan over the length of the lookback period.
    member estimated_on_demand_cost : ::String, "EstimatedOnDemandCost"

    # The estimated On-Demand cost you expect with no additional commitment
    # based on your usage of the selected time period and the Savings Plan
    # you own.
    member estimated_on_demand_cost_with_current_commitment : ::String, "EstimatedOnDemandCostWithCurrentCommitment"

    # The estimated return on investment that's based on the Savings Plan
    # and estimated savings. This is calculated as
    # estimatedSavingsAmount/estimatedSPCost*100.
    member estimated_roi : ::String, "EstimatedROI"

    # The estimated savings amount that's based on the Savings Plan over the
    # length of the lookback period.
    member estimated_savings_amount : ::String, "EstimatedSavingsAmount"

    # The estimated savings percentage relative to the total cost over the
    # cost calculation lookback period.
    member estimated_savings_percentage : ::String, "EstimatedSavingsPercentage"

    # The estimated cost of the Savings Plan over the length of the lookback
    # period.
    member estimated_commitment_cost : ::String, "EstimatedCommitmentCost"

    # The date and time of the last hour that went into the analysis.
    member latest_usage_timestamp : ::String, "LatestUsageTimestamp"

    # The upfront cost of the Savings Plan based on the selected payment
    # option.
    member upfront_cost : ::String, "UpfrontCost"

    # Additional metadata that might be applicable to the commitment.
    member additional_metadata : ::String, "AdditionalMetadata"

    # The related hourly cost, coverage, and utilization metrics over the
    # lookback period.
    member metrics_over_lookback_period : ::Array(AWS::CostExplorer::RecommendationDetailHourlyMetrics), "MetricsOverLookbackPeriod"

    define_shape_methods
  end

  # Contains your request parameters, Savings Plan Recommendations Summary,
  # and Details.
  class SavingsPlansPurchaseRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope that you want your recommendations for. Amazon Web
    # Services calculates recommendations that include the management
    # account and member accounts if the value is set to `PAYER`. If the
    # value is `LINKED`, recommendations are calculated for individual
    # member accounts only.
    member account_scope : (AWS::CostExplorer::AccountScope | ::String), "AccountScope", converter: AWS::CostExplorer::Converters::AccountScope

    # The requested Savings Plans recommendation type.
    member savings_plans_type : (AWS::CostExplorer::SupportedSavingsPlansType | ::String), "SavingsPlansType", converter: AWS::CostExplorer::Converters::SupportedSavingsPlansType

    # The Savings Plans recommendation term in years. It's used to generate
    # the recommendation.
    member term_in_years : (AWS::CostExplorer::TermInYears | ::String), "TermInYears", converter: AWS::CostExplorer::Converters::TermInYears

    # The payment option that's used to generate the recommendation.
    member payment_option : (AWS::CostExplorer::PaymentOption | ::String), "PaymentOption", converter: AWS::CostExplorer::Converters::PaymentOption

    # The lookback period in days that's used to generate the
    # recommendation.
    member lookback_period_in_days : (AWS::CostExplorer::LookbackPeriodInDays | ::String), "LookbackPeriodInDays", converter: AWS::CostExplorer::Converters::LookbackPeriodInDays

    # Details for the Savings Plans that we recommend that you purchase to
    # cover existing Savings Plans eligible workloads.
    member savings_plans_purchase_recommendation_details : ::Array(AWS::CostExplorer::SavingsPlansPurchaseRecommendationDetail), "SavingsPlansPurchaseRecommendationDetails"

    # Summary metrics for your Savings Plans Recommendations.
    member savings_plans_purchase_recommendation_summary : AWS::CostExplorer::SavingsPlansPurchaseRecommendationSummary, "SavingsPlansPurchaseRecommendationSummary"

    define_shape_methods
  end

  # Details for your recommended Savings Plans.
  class SavingsPlansPurchaseRecommendationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details for your recommended Savings Plans.
    member savings_plans_details : AWS::CostExplorer::SavingsPlansDetails, "SavingsPlansDetails"

    # The `AccountID` the recommendation is generated for.
    member account_id : ::String, "AccountId"

    # The upfront cost of the recommended Savings Plans, based on the
    # selected payment option.
    member upfront_cost : ::String, "UpfrontCost"

    # The estimated return on investment that's based on the recommended
    # Savings Plans that you purchased. This is calculated as
    # `estimatedSavingsAmount`/ `estimatedSPCost`*100.
    member estimated_roi : ::String, "EstimatedROI"

    # The currency code that Amazon Web Services used to generate the
    # recommendations and present potential savings.
    member currency_code : ::String, "CurrencyCode"

    # The cost of the recommended Savings Plans over the length of the
    # lookback period.
    member estimated_sp_cost : ::String, "EstimatedSPCost"

    # The remaining On-Demand cost estimated to not be covered by the
    # recommended Savings Plans, over the length of the lookback period.
    member estimated_on_demand_cost : ::String, "EstimatedOnDemandCost"

    # The estimated On-Demand costs you expect with no additional
    # commitment, based on your usage of the selected time period and the
    # Savings Plans you own.
    member estimated_on_demand_cost_with_current_commitment : ::String, "EstimatedOnDemandCostWithCurrentCommitment"

    # The estimated savings amount that's based on the recommended Savings
    # Plans over the length of the lookback period.
    member estimated_savings_amount : ::String, "EstimatedSavingsAmount"

    # The estimated savings percentage relative to the total cost of
    # applicable On-Demand usage over the lookback period.
    member estimated_savings_percentage : ::String, "EstimatedSavingsPercentage"

    # The recommended hourly commitment level for the Savings Plans type and
    # the configuration that's based on the usage during the lookback
    # period.
    member hourly_commitment_to_purchase : ::String, "HourlyCommitmentToPurchase"

    # The estimated utilization of the recommended Savings Plans.
    member estimated_average_utilization : ::String, "EstimatedAverageUtilization"

    # The estimated monthly savings amount based on the recommended Savings
    # Plans.
    member estimated_monthly_savings_amount : ::String, "EstimatedMonthlySavingsAmount"

    # The lowest value of hourly On-Demand spend over the lookback period of
    # the applicable usage type.
    member current_minimum_hourly_on_demand_spend : ::String, "CurrentMinimumHourlyOnDemandSpend"

    # The highest value of hourly On-Demand spend over the lookback period
    # of the applicable usage type.
    member current_maximum_hourly_on_demand_spend : ::String, "CurrentMaximumHourlyOnDemandSpend"

    # The average value of hourly On-Demand spend over the lookback period
    # of the applicable usage type.
    member current_average_hourly_on_demand_spend : ::String, "CurrentAverageHourlyOnDemandSpend"

    # Contains detailed information about a specific Savings Plan
    # recommendation.
    member recommendation_detail_id : ::String, "RecommendationDetailId"

    define_shape_methods
  end

  # Metadata about your Savings Plans Purchase Recommendations.
  class SavingsPlansPurchaseRecommendationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the recommendation set.
    member recommendation_id : ::String, "RecommendationId"

    # The timestamp that shows when the recommendations were generated.
    member generation_timestamp : ::String, "GenerationTimestamp"

    # Additional metadata that might be applicable to the recommendation.
    member additional_metadata : ::String, "AdditionalMetadata"

    define_shape_methods
  end

  # Summary metrics for your Savings Plans Purchase Recommendations.
  class SavingsPlansPurchaseRecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The estimated return on investment that's based on the recommended
    # Savings Plans and estimated savings.
    member estimated_roi : ::String, "EstimatedROI"

    # The currency code that Amazon Web Services used to generate the
    # recommendations and present potential savings.
    member currency_code : ::String, "CurrencyCode"

    # The estimated total cost of the usage after purchasing the recommended
    # Savings Plans. This is a sum of the cost of Savings Plans during this
    # term, and the remaining On-Demand usage.
    member estimated_total_cost : ::String, "EstimatedTotalCost"

    # The current total on demand spend of the applicable usage types over
    # the lookback period.
    member current_on_demand_spend : ::String, "CurrentOnDemandSpend"

    # The estimated total savings over the lookback period, based on the
    # purchase of the recommended Savings Plans.
    member estimated_savings_amount : ::String, "EstimatedSavingsAmount"

    # The aggregate number of Savings Plans recommendations that exist for
    # your account.
    member total_recommendation_count : ::String, "TotalRecommendationCount"

    # The recommended Savings Plans cost on a daily (24 hourly) basis.
    member daily_commitment_to_purchase : ::String, "DailyCommitmentToPurchase"

    # The recommended hourly commitment that's based on the recommendation
    # parameters.
    member hourly_commitment_to_purchase : ::String, "HourlyCommitmentToPurchase"

    # The estimated savings relative to the total cost of On-Demand usage,
    # over the lookback period. This is calculated as
    # `estimatedSavingsAmount`/ `CurrentOnDemandSpend`*100.
    member estimated_savings_percentage : ::String, "EstimatedSavingsPercentage"

    # The estimated monthly savings amount that's based on the recommended
    # Savings Plans purchase.
    member estimated_monthly_savings_amount : ::String, "EstimatedMonthlySavingsAmount"

    # The estimated On-Demand costs you expect with no additional
    # commitment. It's based on your usage of the selected time period and
    # the Savings Plans you own.
    member estimated_on_demand_cost_with_current_commitment : ::String, "EstimatedOnDemandCostWithCurrentCommitment"

    define_shape_methods
  end

  # The amount of savings that you're accumulating, against the public
  # On-Demand rate of the usage accrued in an account.
  class SavingsPlansSavings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The savings amount that you're accumulating for the usage that's
    # covered by a Savings Plans, when compared to the On-Demand equivalent
    # of the same usage.
    member net_savings : ::String, "NetSavings"

    # How much the amount that the usage would have cost if it was accrued
    # at the On-Demand rate.
    member on_demand_cost_equivalent : ::String, "OnDemandCostEquivalent"

    define_shape_methods
  end

  # The measurement of how well you're using your existing Savings Plans.
  class SavingsPlansUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total amount of Savings Plans commitment that's been purchased in
    # an account (or set of accounts).
    member total_commitment : ::String, "TotalCommitment"

    # The amount of your Savings Plans commitment that was consumed from
    # Savings Plans eligible usage in a specific period.
    member used_commitment : ::String, "UsedCommitment"

    # The amount of your Savings Plans commitment that wasn't consumed from
    # Savings Plans eligible usage in a specific period.
    member unused_commitment : ::String, "UnusedCommitment"

    # The amount of `UsedCommitment` divided by the `TotalCommitment` for
    # your Savings Plans.
    member utilization_percentage : ::String, "UtilizationPercentage"

    define_shape_methods
  end

  # The aggregated utilization metrics for your Savings Plans usage.
  class SavingsPlansUtilizationAggregates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A ratio of your effectiveness of using existing Savings Plans to apply
    # to workloads that are Savings Plans eligible.
    member utilization : AWS::CostExplorer::SavingsPlansUtilization, "Utilization", required: true

    # The amount that's saved by using existing Savings Plans. Savings
    # returns both net savings from Savings Plans and also the
    # `onDemandCostEquivalent` of the Savings Plans when considering the
    # utilization rate.
    member savings : AWS::CostExplorer::SavingsPlansSavings, "Savings"

    # The total amortized commitment for a Savings Plans. This includes the
    # sum of the upfront and recurring Savings Plans fees.
    member amortized_commitment : AWS::CostExplorer::SavingsPlansAmortizedCommitment, "AmortizedCommitment"

    define_shape_methods
  end

  # The amount of Savings Plans utilization (in hours).
  class SavingsPlansUtilizationByTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod", required: true

    # **Required.**
    # A ratio of your effectiveness of using existing Savings Plans to apply
    # to workloads that are Savings Plans eligible.
    member utilization : AWS::CostExplorer::SavingsPlansUtilization, "Utilization", required: true

    # The amount that's saved by using existing Savings Plans. Savings
    # returns both net savings from Savings Plans and also the
    # `onDemandCostEquivalent` of the Savings Plans when considering the
    # utilization rate.
    member savings : AWS::CostExplorer::SavingsPlansSavings, "Savings"

    # The total amortized commitment for a Savings Plans. This includes the
    # sum of the upfront and recurring Savings Plans fees.
    member amortized_commitment : AWS::CostExplorer::SavingsPlansAmortizedCommitment, "AmortizedCommitment"

    define_shape_methods
  end

  # A single daily or monthly Savings Plans utilization rate and details for
  # your account. A management account in an organization have access to
  # member accounts. You can use `GetDimensionValues` to determine the
  # possible dimension values.
  class SavingsPlansUtilizationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique Amazon Resource Name (ARN) for a particular Savings Plan.
    member savings_plan_arn : ::String, "SavingsPlanArn"

    # The attribute that applies to a specific `Dimension`.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # A ratio of your effectiveness of using existing Savings Plans to apply
    # to workloads that are Savings Plans eligible.
    member utilization : AWS::CostExplorer::SavingsPlansUtilization, "Utilization"

    # The amount saved by using existing Savings Plans. Savings returns both
    # net savings from savings plans and also the `onDemandCostEquivalent`
    # of the Savings Plans when considering the utilization rate.
    member savings : AWS::CostExplorer::SavingsPlansSavings, "Savings"

    # The total amortized commitment for a Savings Plans. Includes the sum
    # of the upfront and recurring Savings Plans fees.
    member amortized_commitment : AWS::CostExplorer::SavingsPlansAmortizedCommitment, "AmortizedCommitment"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You've reached the limit on the number of resources you can create, or
  # exceeded the size of an individual resource.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Hardware specifications for the service that you want recommendations
  # for.
  class ServiceSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 hardware specifications that you want Amazon Web
    # Services to provide recommendations for.
    member ec2_specification : AWS::CostExplorer::EC2Specification, "EC2Specification"

    define_shape_methods
  end

  # The details for how to sort the data.
  class SortDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key that's used to sort the data.
    member key : ::String, "Key", required: true

    # The order that's used to sort the data.
    member sort_order : (AWS::CostExplorer::SortOrder | ::String), "SortOrder", converter: AWS::CostExplorer::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  class StartCommitmentPurchaseAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration for the commitment purchase analysis.
    member commitment_purchase_analysis_configuration : AWS::CostExplorer::CommitmentPurchaseAnalysisConfiguration, "CommitmentPurchaseAnalysisConfiguration", required: true

    define_shape_methods
  end

  class StartCommitmentPurchaseAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis ID that's associated with the commitment purchase
    # analysis.
    member analysis_id : ::String, "AnalysisId", required: true

    # **Required.**
    # The start time of the analysis.
    member analysis_started_time : ::String, "AnalysisStartedTime", required: true

    # **Required.**
    # The estimated time for when the analysis will complete.
    member estimated_completion_time : ::String, "EstimatedCompletionTime", required: true

    define_shape_methods
  end

  class StartCostAllocationTagBackfillRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date you want the backfill to start from. The date must be the
    # first day of a month at 00:00:00 UTC, for example
    # `2024-02-01T00:00:00Z`. You can choose the current month or any of the
    # previous 12 months. You can't choose a future month.
    member backfill_from : ::String, "BackfillFrom", required: true

    define_shape_methods
  end

  class StartCostAllocationTagBackfillResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing detailed metadata of your new backfill request.
    member backfill_request : AWS::CostExplorer::CostAllocationTagBackfillRequest, "BackfillRequest"

    define_shape_methods
  end

  class StartSavingsPlansPurchaseRecommendationGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartSavingsPlansPurchaseRecommendationGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for this specific recommendation.
    member recommendation_id : ::String, "RecommendationId"

    # The start time of the recommendation generation.
    member generation_started_time : ::String, "GenerationStartedTime"

    # The estimated time for when the recommendation generation will
    # complete.
    member estimated_completion_time : ::String, "EstimatedCompletionTime"

    define_shape_methods
  end

  # The recipient of `AnomalySubscription` notifications.
  class Subscriber
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email address or SNS Amazon Resource Name (ARN). This depends on
    # the `Type`.
    member address : ::String, "Address"

    # The notification delivery channel.
    member type_ : (AWS::CostExplorer::SubscriberType | ::String), "Type", converter: AWS::CostExplorer::Converters::SubscriberType

    # Indicates if the subscriber accepts the notifications.
    member status : (AWS::CostExplorer::SubscriberStatus | ::String), "Status", converter: AWS::CostExplorer::Converters::SubscriberStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::SubscriberStatus, SubscriberStatus,
    {Confirmed, "CONFIRMED", ""},
    {Declined, "DECLINED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::SubscriberType, SubscriberType,
    {Email, "EMAIL", ""},
    {Sns, "SNS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::SupportedSavingsPlansType, SupportedSavingsPlansType,
    {ComputeSp, "COMPUTE_SP", ""},
    {Ec2InstanceSp, "EC2_INSTANCE_SP", ""},
    {SagemakerSp, "SAGEMAKER_SP", ""},
    {DatabaseSp, "DATABASE_SP", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. For a list of
    # supported resources, see
    # [ResourceTag](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html).
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tag key-value pairs to be added to the resource.
    #
    # Each tag consists of a key and a value, and each key must be unique
    # for the resource. The following restrictions apply to resource tags:
    #
    # - Although the maximum number of array members is 200, you can assign
    #   a maximum of 50 user-tags to one resource. The remaining are
    #   reserved for Amazon Web Services use
    # - The maximum length of a key is 128 characters
    # - The maximum length of a value is 256 characters
    # - Keys and values can only contain alphanumeric characters, spaces,
    #   and any of the following: `_.:/=+@-`
    # - Keys and values are case sensitive
    # - Keys and values are trimmed for any leading or trailing whitespaces
    # - Don’t use `aws:` as a prefix for your keys. This prefix is
    #   reserved for Amazon Web Services use
    member resource_tags : ::Array(AWS::CostExplorer::ResourceTag), "ResourceTags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The values that are available for a tag.
  #
  # In operations that support `ABSENT`, such as `GetCostAndUsage`, you can
  # filter on resources with no tags. Set `MatchOptions` to `ABSENT` and
  # omit `Key` and `Values`. Not all operations support `ABSENT`. For
  # example, `GetReservationCoverage` and `GetSavingsPlansCoverage` don't.
  #
  # To filter on resources without a given tag key, set `MatchOptions` to
  # `ABSENT`, specify the `Key`, and omit `Values`.
  #
  # A `Key` without `Values` doesn't apply `ABSENT`. In Cost Explorer
  # operations such as `GetCostAndUsage`, unless `MatchOptions` includes
  # `ABSENT`, you must specify both `Key` and `Values`, or the request fails
  # with a `ValidationException`.
  #
  # If `MatchOptions` includes `ABSENT` and you also specify `Values`, the
  # request fails with a `ValidationException`.
  class TagValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the tag.
    #
    # Specify user-defined tag keys without the `user:` prefix. For example,
    # use `team`, not `user:team`. Tag keys that Amazon Web Services
    # generates keep their `aws:` prefix.
    member key : ::String, "Key"

    # The specific value of the tag.
    member values : ::Array(::String), "Values"

    # The match options that you can use to filter your results. The
    # supported values depend on the operation. Refer to the documentation
    # for each specific API to see what is supported. For example,
    # `GetCostAndUsage` supports the following values:
    #
    # - `EQUALS` - Matches values exactly.
    # - `ABSENT` - Matches costs that don't have a value for the key.
    # - `CASE_SENSITIVE` - Matches values with case sensitivity.
    #
    # The default values for `MatchOptions` are `EQUALS` and
    # `CASE_SENSITIVE`.
    member match_options : ::Array((AWS::CostExplorer::MatchOption | ::String)), "MatchOptions", converter: ::JSON::ArrayConverter(AWS::CostExplorer::Converters::MatchOption)

    define_shape_methods
  end

  # Details on recommended instance.
  class TargetInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The expected cost to operate this instance type on a monthly basis.
    member estimated_monthly_cost : ::String, "EstimatedMonthlyCost"

    # The estimated savings that result from modification, on a monthly
    # basis.
    member estimated_monthly_savings : ::String, "EstimatedMonthlySavings"

    # The currency code that Amazon Web Services used to calculate the costs
    # for this instance.
    member currency_code : ::String, "CurrencyCode"

    # Determines whether this recommendation is the defaulted Amazon Web
    # Services recommendation.
    member default_target_instance : ::Bool, "DefaultTargetInstance", default: false

    # Details on the target instance type.
    member resource_details : AWS::CostExplorer::ResourceDetails, "ResourceDetails"

    # The expected utilization metrics for target instance type.
    member expected_resource_utilization : AWS::CostExplorer::ResourceUtilization, "ExpectedResourceUtilization"

    # Explains the actions that you might need to take to successfully
    # migrate your workloads from the current instance type to the
    # recommended instance type.
    member platform_differences : ::Array((AWS::CostExplorer::PlatformDifference | ::String)), "PlatformDifferences", converter: ::JSON::ArrayConverter(AWS::CostExplorer::Converters::PlatformDifference)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostExplorer::TermInYears, TermInYears,
    {OneYear, "ONE_YEAR", ""},
    {ThreeYears, "THREE_YEARS", ""},
  )

  # Details on termination recommendation.
  class TerminateRecommendationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The estimated savings that result from modification, on a monthly
    # basis.
    member estimated_monthly_savings : ::String, "EstimatedMonthlySavings"

    # The currency code that Amazon Web Services used to calculate the costs
    # for this instance.
    member currency_code : ::String, "CurrencyCode"

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # Can occur if you specify a number of tags for a resource greater than
  # the maximum 50 user tags per resource.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  # Filters cost anomalies based on the total impact.
  class TotalImpactFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The comparing value that's used in the filter.
    member numeric_operator : (AWS::CostExplorer::NumericOperator | ::String), "NumericOperator", converter: AWS::CostExplorer::Converters::NumericOperator, required: true

    # **Required.**
    # The lower bound dollar value that's used in the filter.
    member start_value : ::Float64, "StartValue", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # The upper bound dollar value that's used in the filter.
    member end_value : ::Float64, "EndValue", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct UnknownMonitorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The cost anomaly monitor does not exist for the account.
  class UnknownMonitorException < ServiceError
    json_error UnknownMonitorExceptionPayload, message: message, message_key: "Message"
  end

  struct UnknownSubscriptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The cost anomaly subscription does not exist for the account.
  class UnknownSubscriptionException < ServiceError
    json_error UnknownSubscriptionExceptionPayload, message: message, message_key: "Message"
  end

  struct UnresolvableUsageUnitExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Cost Explorer was unable to identify the usage unit. Provide
  # `UsageType/UsageTypeGroup` filter selections that contain matching
  # units, for example: `hours`.
  class UnresolvableUsageUnitException < ServiceError
    json_error UnresolvableUsageUnitExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. For a list of
    # supported resources, see
    # [ResourceTag](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html).
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tag keys associated with tags that need to be removed from
    # the resource. If you specify a tag key that doesn't exist, it's
    # ignored. Although the maximum number of array members is 200, user-tag
    # maximum is 50. The remaining are reserved for Amazon Web Services use.
    member resource_tag_keys : ::Array(::String), "ResourceTagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAnomalyMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Cost anomaly monitor Amazon Resource Names (ARNs).
    member monitor_arn : ::String, "MonitorArn", required: true

    # The new name for the cost anomaly monitor.
    member monitor_name : ::String, "MonitorName"

    define_shape_methods
  end

  class UpdateAnomalyMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A cost anomaly monitor ARN.
    member monitor_arn : ::String, "MonitorArn", required: true

    define_shape_methods
  end

  class UpdateAnomalySubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A cost anomaly subscription Amazon Resource Name (ARN).
    member subscription_arn : ::String, "SubscriptionArn", required: true

    # **Deprecated.** Threshold has been deprecated in favor of
    # ThresholdExpression
    #
    # (deprecated)
    #
    # The update to the threshold value for receiving notifications.
    #
    # This field has been deprecated. To update a threshold, use
    # ThresholdExpression. Continued use of Threshold will be treated as
    # shorthand syntax for a ThresholdExpression.
    #
    # You can specify either Threshold or ThresholdExpression, but not both.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter

    # The update to the frequency value that subscribers receive
    # notifications.
    member frequency : (AWS::CostExplorer::AnomalySubscriptionFrequency | ::String), "Frequency", converter: AWS::CostExplorer::Converters::AnomalySubscriptionFrequency

    # A list of cost anomaly monitor ARNs.
    member monitor_arn_list : ::Array(::String), "MonitorArnList"

    # The update to the subscriber list.
    member subscribers : ::Array(AWS::CostExplorer::Subscriber), "Subscribers"

    # The new name of the subscription.
    member subscription_name : ::String, "SubscriptionName"

    # The update to the
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html)
    # object used to specify the anomalies that you want to generate alerts
    # for. This supports dimensions and nested expressions. The supported
    # dimensions are `ANOMALY_TOTAL_IMPACT_ABSOLUTE` and
    # `ANOMALY_TOTAL_IMPACT_PERCENTAGE`, corresponding to an anomaly’s
    # TotalImpact and TotalImpactPercentage, respectively (see
    # [Impact](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html)
    # for more details). The supported nested expression types are `AND` and
    # `OR`. The match option `GREATER_THAN_OR_EQUAL` is required. Values
    # must be numbers between 0 and 10,000,000,000 in string format.
    #
    # You can specify either Threshold or ThresholdExpression, but not both.
    #
    # The following are examples of valid ThresholdExpressions:
    #
    # - Absolute threshold: `{ "Dimensions": { "Key":
    #   "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }`
    # - Percentage threshold: `{ "Dimensions": { "Key":
    #   "ANOMALY_TOTAL_IMPACT_PERCENTAGE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }`
    # - `AND` two thresholds together: `{ "And": [ { "Dimensions": { "Key":
    #   "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }, { "Dimensions":
    #   { "Key": "ANOMALY_TOTAL_IMPACT_PERCENTAGE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } } ] }`
    # - `OR` two thresholds together: `{ "Or": [ { "Dimensions": { "Key":
    #   "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }, { "Dimensions":
    #   { "Key": "ANOMALY_TOTAL_IMPACT_PERCENTAGE", "MatchOptions": [
    #   "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } } ] }`
    member threshold_expression : AWS::CostExplorer::Expression, "ThresholdExpression"

    define_shape_methods
  end

  class UpdateAnomalySubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A cost anomaly subscription ARN.
    member subscription_arn : ::String, "SubscriptionArn", required: true

    define_shape_methods
  end

  # Gives a detailed description of the result of an action. It's on each
  # cost allocation tag entry in the request.
  class UpdateCostAllocationTagsStatusError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the cost allocation tag.
    member tag_key : ::String, "TagKey"

    # An error code representing why the action failed on this entry.
    member code : ::String, "Code"

    # A message explaining why the action failed on this entry.
    member message : ::String, "Message"

    define_shape_methods
  end

  class UpdateCostAllocationTagsStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of `CostAllocationTagStatusEntry` objects that are used to
    # update cost allocation tags status for this request.
    member cost_allocation_tags_status : ::Array(AWS::CostExplorer::CostAllocationTagStatusEntry), "CostAllocationTagsStatus", required: true

    define_shape_methods
  end

  class UpdateCostAllocationTagsStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `UpdateCostAllocationTagsStatusError` objects with error
    # details about each cost allocation tag that can't be updated. If
    # there's no failure, an empty array returns.
    member errors : ::Array(AWS::CostExplorer::UpdateCostAllocationTagsStatusError), "Errors"

    define_shape_methods
  end

  class UpdateCostCategoryDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn", required: true

    # The cost category's effective start date. It can only be a billing
    # start date (first day of the month). If the date isn't provided, it's
    # the first day of the current month. Dates can't be before the previous
    # twelve months, or in the future.
    member effective_start : ::String, "EffectiveStart"

    # **Required.**
    member rule_version : (AWS::CostExplorer::CostCategoryRuleVersion | ::String), "RuleVersion", converter: AWS::CostExplorer::Converters::CostCategoryRuleVersion, required: true

    # **Required.**
    # The `Expression` object used to categorize costs. For more
    # information, see
    # [CostCategoryRule](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html).
    member rules : ::Array(AWS::CostExplorer::CostCategoryRule), "Rules", required: true

    member default_value : ::String, "DefaultValue"

    # The split charge rules used to allocate your charges between your cost
    # category values.
    member split_charge_rules : ::Array(AWS::CostExplorer::CostCategorySplitChargeRule), "SplitChargeRules"

    define_shape_methods
  end

  class UpdateCostCategoryDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for your cost category.
    member cost_category_arn : ::String, "CostCategoryArn"

    # The cost category's effective start date. It can only be a billing
    # start date (first day of the month).
    member effective_start : ::String, "EffectiveStart"

    define_shape_methods
  end

  # The amount of utilization, in hours.
  class UtilizationByTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The period of time that this utilization was used for.
    member time_period : AWS::CostExplorer::DateInterval, "TimePeriod"

    # The groups that this utilization result uses.
    member groups : ::Array(AWS::CostExplorer::ReservationUtilizationGroup), "Groups"

    # The total number of reservation hours that were used.
    member total : AWS::CostExplorer::ReservationAggregates, "Total"

    define_shape_methods
  end
end
