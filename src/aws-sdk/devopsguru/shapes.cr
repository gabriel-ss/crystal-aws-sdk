require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DevOpsGuru
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have permissions to perform the requested operation. The user
  # or role that 			is making the request must have at least one IAM
  # permissions policy attached that grants 			the required permissions. For
  # more information, see [Access
  # Management](https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html)
  # in the 				*IAM User Guide*.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Returns the number of open reactive insights, the number of open
  # proactive insights, 			and the number of metrics analyzed in your Amazon
  # Web Services account. Use these numbers to gauge the 			health of
  # operations in your Amazon Web Services account.
  class AccountHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    # Information about the health of the Amazon Web Services resources in
    # your account, including the 			number of open proactive, open reactive
    # insights, and the Mean Time to Recover (MTTR) of closed insights.
    member insight : AWS::DevOpsGuru::AccountInsightHealth, "Insight"

    define_shape_methods
  end

  # Information about the number of open reactive and proactive insights
  # that can be used 			to gauge the health of your system.
  class AccountInsightHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An integer that specifies the number of open proactive insights in
    # your Amazon Web Services 			account.
    member open_proactive_insights : ::Int32, "OpenProactiveInsights", default: 0

    # An integer that specifies the number of open reactive insights in your
    # Amazon Web Services 			account.
    member open_reactive_insights : ::Int32, "OpenReactiveInsights", default: 0

    define_shape_methods
  end

  class AddNotificationChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A `NotificationChannelConfig` object that specifies what type of
    # 			notification channel to add. The one 	supported notification
    # channel is Amazon Simple Notification Service (Amazon SNS).
    member config : AWS::DevOpsGuru::NotificationChannelConfig, "Config", required: true

    define_shape_methods
  end

  class AddNotificationChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the added notification channel.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  # Information about your account's integration with Amazon CodeGuru
  # Profiler. This 			returns whether DevOps Guru is configured to consume
  # recommendations generated from Amazon 			CodeGuru Profiler.
  class AmazonCodeGuruProfilerIntegration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the CodeGuru Profiler integration. Specifies if DevOps
    # Guru is enabled to 			consume recommendations that are generated from
    # Amazon CodeGuru Profiler.
    member status : (AWS::DevOpsGuru::EventSourceOptInStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::EventSourceOptInStatus

    define_shape_methods
  end

  # An Amazon CloudWatch log group that contains log anomalies and is used
  # to generate an insight.
  class AnomalousLogGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudWatch log group.
    member log_group_name : ::String, "LogGroupName"

    # The time the anomalous log events began. The impact start time
    # indicates the time of the first log anomaly event that occurs.
    member impact_start_time : ::Time, "ImpactStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the anomalous log events stopped.
    member impact_end_time : ::Time, "ImpactEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of log lines that were scanned for anomalous log events.
    member number_of_log_lines_scanned : ::Int32, "NumberOfLogLinesScanned", default: 0

    # The log anomalies in the log group. Each log anomaly displayed
    # represents a cluster of similar anomalous log events.
    member log_anomaly_showcases : ::Array(AWS::DevOpsGuru::LogAnomalyShowcase), "LogAnomalyShowcases"

    define_shape_methods
  end

  # A time range that specifies when DevOps Guru opens and then closes an
  # anomaly. This 			is different from `AnomalyTimeRange`, which specifies
  # the time range when 			DevOps Guru actually observes the anomalous
  # behavior.
  class AnomalyReportedTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when an anomaly is opened.
    member open_time : ::Time, "OpenTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time when an anomaly is closed.
    member close_time : ::Time, "CloseTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The Amazon Web Services resources in which DevOps Guru detected unusual
  # behavior that resulted in the 			generation of an anomaly. When DevOps
  # Guru detects multiple related anomalies, it creates and 			insight with
  # details about the anomalous behavior and suggestions about how to
  # correct 			the problem.
  class AnomalyResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services resource.
    member name : ::String, "Name"

    # The type of the Amazon Web Services resource.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::AnomalySeverity, AnomalySeverity,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # Details about the source of the anomalous operational data that
  # triggered the 			anomaly.
  class AnomalySourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `CloudWatchMetricsDetail` objects that contain information
    # 			about analyzed CloudWatch metrics that show anomalous behavior.
    member cloud_watch_metrics : ::Array(AWS::DevOpsGuru::CloudWatchMetricsDetail), "CloudWatchMetrics"

    # An array of `PerformanceInsightsMetricsDetail` objects that contain
    # 			information about analyzed Performance Insights metrics that show
    # anomalous behavior.
    member performance_insights_metrics : ::Array(AWS::DevOpsGuru::PerformanceInsightsMetricsDetail), "PerformanceInsightsMetrics"

    define_shape_methods
  end

  # Metadata about the detection source that generates proactive anomalies.
  # The anomaly is 			detected using analysis of the metric data  over a
  # period of time
  class AnomalySourceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source of the anomaly.
    member source : ::String, "Source"

    # The name of the anomaly's resource.
    member source_resource_name : ::String, "SourceResourceName"

    # The anomaly's resource type.
    member source_resource_type : ::String, "SourceResourceType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::AnomalyStatus, AnomalyStatus,
    {Ongoing, "ONGOING", ""},
    {Closed, "CLOSED", ""},
  )

  # A time range that specifies when the observed unusual behavior in an
  # anomaly started 			and ended. This is different from
  # `AnomalyReportedTimeRange`, which specifies 			the time range when
  # DevOps Guru opens and then closes an anomaly.
  class AnomalyTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the anomalous behavior started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time when the anomalous behavior ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::AnomalyType, AnomalyType,
    {Causal, "CAUSAL", ""},
    {Contextual, "CONTEXTUAL", ""},
  )

  # Information about Amazon Web Services CloudFormation stacks. You can use
  # up to 500 			stacks to specify which Amazon Web Services resources in
  # your account to analyze. For more 			information, see
  # [Stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
  # in the 				*Amazon Web Services CloudFormation User Guide*.
  class CloudFormationCollection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of CloudFormation stack names.
    member stack_names : ::Array(::String), "StackNames"

    define_shape_methods
  end

  # Information about Amazon Web Services CloudFormation stacks. You can use
  # up to 500 			stacks to specify which Amazon Web Services resources in
  # your account to analyze. For more 			information, see
  # [Stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
  # in the 				*Amazon Web Services CloudFormation User Guide*.
  class CloudFormationCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of CloudFormation stack names.
    member stack_names : ::Array(::String), "StackNames"

    define_shape_methods
  end

  # Information about an Amazon Web Services CloudFormation stack used to
  # create a monthly cost estimate 			for DevOps Guru to analyze Amazon Web
  # Services resources. The maximum number of stacks you can specify for a
  # 			cost estimate is one. The estimate created is for the cost to analyze
  # the Amazon Web Services 			resources defined by the stack. For more
  # information, see
  # [Stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
  # in the 				*Amazon Web Services CloudFormation User Guide*.
  class CloudFormationCostEstimationResourceCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of CloudFormation stack names. Its size is fixed at 1 item.
    member stack_names : ::Array(::String), "StackNames"

    define_shape_methods
  end

  # Information about the health of Amazon Web Services resources in your
  # account that are specified by 			an Amazon Web Services CloudFormation
  # stack.
  class CloudFormationHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudFormation stack.
    member stack_name : ::String, "StackName"

    # Information about the health of the Amazon Web Services resources in
    # your account that are 			specified by an Amazon Web Services
    # CloudFormation stack, including the number of open proactive, open
    # reactive 			insights, and the Mean Time to Recover (MTTR) of closed
    # insights.
    member insight : AWS::DevOpsGuru::InsightHealth, "Insight"

    # Number of resources that DevOps Guru is monitoring in your account
    # that are specified by an Amazon Web Services CloudFormation stack.
    member analyzed_resource_count : ::Int64, "AnalyzedResourceCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::CloudWatchMetricDataStatusCode, CloudWatchMetricDataStatusCode,
    {Complete, "Complete", ""},
    {InternalError, "InternalError", ""},
    {PartialData, "PartialData", ""},
  )

  # Contains information about the analyzed metrics that displayed anomalous
  # behavior.
  class CloudWatchMetricsDataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is a list of Amazon CloudWatch metric values at given timestamp.
    member timestamp_metric_value_pair_list : ::Array(AWS::DevOpsGuru::TimestampMetricValuePair), "TimestampMetricValuePairList"

    # This is an enum of the status showing whether the metric value pair
    # list has partial 			or complete data, or if there was an error.
    member status_code : (AWS::DevOpsGuru::CloudWatchMetricDataStatusCode | ::String), "StatusCode", converter: AWS::DevOpsGuru::Converters::CloudWatchMetricDataStatusCode

    define_shape_methods
  end

  # Information about an Amazon CloudWatch metric.
  class CloudWatchMetricsDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudWatch metric.
    member metric_name : ::String, "MetricName"

    # The namespace of the CloudWatch metric. A namespace is a container for
    # CloudWatch metrics.
    member namespace : ::String, "Namespace"

    # An array of CloudWatch dimensions associated with
    member dimensions : ::Array(AWS::DevOpsGuru::CloudWatchMetricsDimension), "Dimensions"

    # The type of statistic associated with the CloudWatch metric. For more
    # information, see
    # 				[Statistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Statistic)
    # in the *Amazon CloudWatch User Guide*.
    member stat : (AWS::DevOpsGuru::CloudWatchMetricsStat | ::String), "Stat", converter: AWS::DevOpsGuru::Converters::CloudWatchMetricsStat

    # The unit of measure used for the CloudWatch metric. For example,
    # `Bytes`, 				`Seconds`, `Count`, and `Percent`.
    member unit : ::String, "Unit"

    # The length of time associated with the CloudWatch metric in number of
    # seconds.
    member period : ::Int32, "Period", default: 0

    # This object returns anomaly metric data.
    member metric_data_summary : AWS::DevOpsGuru::CloudWatchMetricsDataSummary, "MetricDataSummary"

    define_shape_methods
  end

  # The dimension of an Amazon CloudWatch metric that is used when DevOps
  # Guru analyzes the resources in 			your account for operational problems
  # and anomalous behavior. A dimension is a 			name/value pair that is part
  # of the identity of a metric. A metric can have up to 10 			dimensions.
  # For more information, see
  # [Dimensions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Dimension)
  # in the *Amazon CloudWatch User Guide*.
  class CloudWatchMetricsDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudWatch dimension.
    member name : ::String, "Name"

    # The value of the CloudWatch dimension.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::CloudWatchMetricsStat, CloudWatchMetricsStat,
    {Sum, "Sum", ""},
    {Average, "Average", ""},
    {SampleCount, "SampleCount", ""},
    {Minimum, "Minimum", ""},
    {Maximum, "Maximum", ""},
    {P99, "p99", ""},
    {P90, "p90", ""},
    {P50, "p50", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The ID of the Amazon Web Services resource in which a conflict
    # occurred.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of the Amazon Web Services resource in which a conflict
    # occurred.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # An exception that is thrown when a conflict occurs.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a filter used to specify which Amazon Web Services
  # resources are analyzed to 			create a monthly DevOps Guru cost estimate.
  # For more information, 			see [Estimate your 			Amazon DevOps Guru
  # costs](https://docs.aws.amazon.com/devops-guru/latest/userguide/cost-estimate.html)
  # and 			[Amazon DevOps Guru
  # pricing](http://aws.amazon.com/devops-guru/pricing/).
  class CostEstimationResourceCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that specifies the CloudFormation stack that defines the
    # Amazon Web Services resources 			used to create a monthly estimate for
    # DevOps Guru.
    member cloud_formation : AWS::DevOpsGuru::CloudFormationCostEstimationResourceCollectionFilter, "CloudFormation"

    # The Amazon Web Services tags used to filter the resource collection
    # that is used for a cost 			estimate.
    #
    # Tags help you identify and organize your Amazon Web Services
    # resources. Many Amazon Web Services services support 		tagging, so you
    # can assign the same tag to resources from different services to
    # indicate 		that the resources are related. For example, you can assign
    # the same tag to an Amazon DynamoDB 		table resource that you assign to
    # an Lambda function. For more information about 		using tags, see the
    # [Tagging 			best
    # practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html)
    # whitepaper.
    #
    # Each Amazon Web Services tag has two parts.
    #
    # - A tag *key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag *keys* are case-sensitive.
    # - An optional field known as a tag *value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   *value* is the same as using an empty string. Like tag *keys*, tag
    #   *values* are case-sensitive.
    #
    # Together these are known as *key*-*value* pairs.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member tags : ::Array(AWS::DevOpsGuru::TagCostEstimationResourceCollectionFilter), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::CostEstimationServiceResourceState, CostEstimationServiceResourceState,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::CostEstimationStatus, CostEstimationStatus,
    {Ongoing, "ONGOING", ""},
    {Completed, "COMPLETED", ""},
  )

  # The time range of a cost estimation.
  class CostEstimationTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time of the cost estimation.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the cost estimation.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteInsightRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the insight.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteInsightResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAccountHealthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeAccountHealthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An integer that specifies the number of open reactive insights in your
    # Amazon Web Services account.
    member open_reactive_insights : ::Int32, "OpenReactiveInsights", default: 0, required: true

    # **Required.**
    # An integer that specifies the number of open proactive insights in
    # your Amazon Web Services 			account.
    member open_proactive_insights : ::Int32, "OpenProactiveInsights", default: 0, required: true

    # **Required.**
    # An integer that specifies the number of metrics that have been
    # analyzed in your Amazon Web Services 			account.
    member metrics_analyzed : ::Int32, "MetricsAnalyzed", default: 0, required: true

    # **Required.**
    # The number of Amazon DevOps Guru resource analysis hours billed to the
    # current Amazon Web Services account in 			the last hour.
    member resource_hours : ::Int64, "ResourceHours", required: true

    # Number of resources that DevOps Guru is monitoring in your Amazon Web
    # Services account.
    member analyzed_resource_count : ::Int64, "AnalyzedResourceCount"

    define_shape_methods
  end

  class DescribeAccountOverviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time range passed in. The start time granularity is
    # at the day 			level. The floor of the start time is used. Returned
    # information occurred after this 			day.
    member from_time : ::Time, "FromTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The end of the time range passed in. The start time granularity is at
    # the day level. 			The floor of the start time is used. Returned
    # information occurred before this day. If 			this is not specified,
    # then the current day is used.
    member to_time : ::Time, "ToTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeAccountOverviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An integer that specifies the number of open reactive insights in your
    # Amazon Web Services account 			that were created during the time range
    # passed in.
    member reactive_insights : ::Int32, "ReactiveInsights", default: 0, required: true

    # **Required.**
    # An integer that specifies the number of open proactive insights in
    # your Amazon Web Services account 			that were created during the time
    # range passed in.
    member proactive_insights : ::Int32, "ProactiveInsights", default: 0, required: true

    # **Required.**
    # The Mean Time to Recover (MTTR) for all closed insights that were
    # created during the time range passed in.
    member mean_time_to_recover_in_milliseconds : ::Int64, "MeanTimeToRecoverInMilliseconds", required: true

    define_shape_methods
  end

  class DescribeAnomalyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the anomaly.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # The ID of the member account.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "AccountId"}

    define_shape_methods
  end

  class DescribeAnomalyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `ProactiveAnomaly` object that represents the requested anomaly.
    member proactive_anomaly : AWS::DevOpsGuru::ProactiveAnomaly, "ProactiveAnomaly"

    # A `ReactiveAnomaly` object that represents the requested anomaly.
    member reactive_anomaly : AWS::DevOpsGuru::ReactiveAnomaly, "ReactiveAnomaly"

    define_shape_methods
  end

  class DescribeEventSourcesConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeEventSourcesConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the event sources in the configuration.
    member event_sources : AWS::DevOpsGuru::EventSourcesConfig, "EventSources"

    define_shape_methods
  end

  class DescribeFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the insight for which the feedback was provided.
    member insight_id : ::String, "InsightId"

    define_shape_methods
  end

  class DescribeFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member insight_feedback : AWS::DevOpsGuru::InsightFeedback, "InsightFeedback"

    define_shape_methods
  end

  class DescribeInsightRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the insight.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # The ID of the member account in the organization.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "AccountId"}

    define_shape_methods
  end

  class DescribeInsightResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `ProactiveInsight` object that represents the requested insight.
    member proactive_insight : AWS::DevOpsGuru::ProactiveInsight, "ProactiveInsight"

    # A `ReactiveInsight` object that represents the requested insight.
    member reactive_insight : AWS::DevOpsGuru::ReactiveInsight, "ReactiveInsight"

    define_shape_methods
  end

  class DescribeOrganizationHealthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the Amazon Web Services account.
    member account_ids : ::Array(::String), "AccountIds"

    # The ID of the organizational unit.
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds"

    define_shape_methods
  end

  class DescribeOrganizationHealthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An integer that specifies the number of open reactive insights in your
    # Amazon Web Services 			account.
    member open_reactive_insights : ::Int32, "OpenReactiveInsights", default: 0, required: true

    # **Required.**
    # An integer that specifies the number of open proactive insights in
    # your Amazon Web Services 			account.
    member open_proactive_insights : ::Int32, "OpenProactiveInsights", default: 0, required: true

    # **Required.**
    # An integer that specifies the number of metrics that have been
    # analyzed in your 			organization.
    member metrics_analyzed : ::Int32, "MetricsAnalyzed", default: 0, required: true

    # **Required.**
    # The number of Amazon DevOps Guru resource analysis hours billed to the
    # current Amazon Web Services account in 			the last hour.
    member resource_hours : ::Int64, "ResourceHours", required: true

    define_shape_methods
  end

  class DescribeOrganizationOverviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time range passed in. The start time granularity is
    # at the day 			level. The floor of the start time is used. Returned
    # information occurred after this 			day.
    member from_time : ::Time, "FromTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The end of the time range passed in. The start time granularity is at
    # the day level. 			The floor of the start time is used. Returned
    # information occurred before this day. If 			this is not specified,
    # then the current day is used.
    member to_time : ::Time, "ToTime", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the Amazon Web Services account.
    member account_ids : ::Array(::String), "AccountIds"

    # The ID of the organizational unit.
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds"

    define_shape_methods
  end

  class DescribeOrganizationOverviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An integer that specifies the number of open reactive insights in your
    # Amazon Web Services 			account.
    member reactive_insights : ::Int32, "ReactiveInsights", default: 0, required: true

    # **Required.**
    # An integer that specifies the number of open proactive insights in
    # your Amazon Web Services 			account.
    member proactive_insights : ::Int32, "ProactiveInsights", default: 0, required: true

    define_shape_methods
  end

  class DescribeOrganizationResourceCollectionHealthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Web Services resource collection type. This type specifies
    # how analyzed Amazon Web Services resources 			are defined. The two
    # types of Amazon Web Services resource collections supported are Amazon
    # Web Services CloudFormation stacks and Amazon Web Services resources
    # that contain the same Amazon Web Services tag. DevOps Guru can be
    # configured to analyze 	the Amazon Web Services resources that are
    # defined in the stacks or that are tagged using the same tag *key*. You
    # can specify up to 500 Amazon Web Services CloudFormation stacks.
    member organization_resource_collection_type : (AWS::DevOpsGuru::OrganizationResourceCollectionType | ::String), "OrganizationResourceCollectionType", converter: AWS::DevOpsGuru::Converters::OrganizationResourceCollectionType, required: true

    # The ID of the Amazon Web Services account.
    member account_ids : ::Array(::String), "AccountIds"

    # The ID of the organizational unit.
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeOrganizationResourceCollectionHealthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned `CloudFormationHealthOverview` object that contains an
    # 				`InsightHealthOverview` object with the requested system health
    # 			information.
    member cloud_formation : ::Array(AWS::DevOpsGuru::CloudFormationHealth), "CloudFormation"

    # An array of `ServiceHealth` objects that describes the health of the
    # Amazon Web Services 			services associated with the resources in the
    # collection.
    member service : ::Array(AWS::DevOpsGuru::ServiceHealth), "Service"

    # The name of the organization's account.
    member account : ::Array(AWS::DevOpsGuru::AccountHealth), "Account"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    # Tags help you identify and organize your Amazon Web Services
    # resources. Many Amazon Web Services services support 		tagging, so you
    # can assign the same tag to resources from different services to
    # indicate 		that the resources are related. For example, you can assign
    # the same tag to an Amazon DynamoDB 		table resource that you assign to
    # an Lambda function. For more information about 		using tags, see the
    # [Tagging 			best
    # practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html)
    # whitepaper.
    #
    # Each Amazon Web Services tag has two parts.
    #
    # - A tag *key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag *keys* are case-sensitive.
    # - An optional field known as a tag *value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   *value* is the same as using an empty string. Like tag *keys*, tag
    #   *values* are case-sensitive.
    #
    # Together these are known as *key*-*value* pairs.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member tags : ::Array(AWS::DevOpsGuru::TagHealth), "Tags"

    define_shape_methods
  end

  class DescribeResourceCollectionHealthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Web Services resource collection type. This type specifies
    # how analyzed Amazon Web Services resources 			are defined. The two
    # types of Amazon Web Services resource collections supported are Amazon
    # Web Services CloudFormation stacks and Amazon Web Services resources
    # that contain the same Amazon Web Services tag. DevOps Guru can be
    # configured to analyze 	the Amazon Web Services resources that are
    # defined in the stacks or that are tagged using the same tag *key*. You
    # can specify up to 500 Amazon Web Services CloudFormation stacks.
    member resource_collection_type : (AWS::DevOpsGuru::ResourceCollectionType | ::String), "ResourceCollectionType", converter: AWS::DevOpsGuru::Converters::ResourceCollectionType, ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceCollectionType"}

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class DescribeResourceCollectionHealthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned `CloudFormationHealthOverview` object that contains an
    # 				`InsightHealthOverview` object with the requested system health
    # 			information.
    member cloud_formation : ::Array(AWS::DevOpsGuru::CloudFormationHealth), "CloudFormation"

    # An array of `ServiceHealth` objects that describes the health of the
    # Amazon Web Services 			services associated with the resources in the
    # collection.
    member service : ::Array(AWS::DevOpsGuru::ServiceHealth), "Service"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    # The Amazon Web Services tags that are used by resources in the
    # resource collection.
    #
    # Tags help you identify and organize your Amazon Web Services
    # resources. Many Amazon Web Services services support 		tagging, so you
    # can assign the same tag to resources from different services to
    # indicate 		that the resources are related. For example, you can assign
    # the same tag to an Amazon DynamoDB 		table resource that you assign to
    # an Lambda function. For more information about 		using tags, see the
    # [Tagging 			best
    # practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html)
    # whitepaper.
    #
    # Each Amazon Web Services tag has two parts.
    #
    # - A tag *key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag *keys* are case-sensitive.
    # - An optional field known as a tag *value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   *value* is the same as using an empty string. Like tag *keys*, tag
    #   *values* are case-sensitive.
    #
    # Together these are known as *key*-*value* pairs.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member tags : ::Array(AWS::DevOpsGuru::TagHealth), "Tags"

    define_shape_methods
  end

  class DescribeServiceIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeServiceIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member service_integration : AWS::DevOpsGuru::ServiceIntegrationConfig, "ServiceIntegration"

    define_shape_methods
  end

  # A range of time that specifies when anomalous behavior in an anomaly or
  # insight 			ended.
  class EndTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The earliest end time in the time range.
    member from_time : ::Time, "FromTime", converter: AWS::JSON::EpochSecondsConverter

    # The latest end time in the time range.
    member to_time : ::Time, "ToTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An Amazon Web Services resource event. Amazon Web Services resource
  # events and metrics are analyzed by DevOps Guru to 			find anomalous
  # behavior and provide recommendations to improve your operational
  # 			solutions.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # The ID of the event.
    member id : ::String, "Id"

    # A `Timestamp` that specifies the time the event occurred.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services source that emitted the event.
    member event_source : ::String, "EventSource"

    # The name of the event.
    member name : ::String, "Name"

    # The source, `AWS_CLOUD_TRAIL` or `AWS_CODE_DEPLOY`, where DevOps Guru
    # 			analysis found the event.
    member data_source : (AWS::DevOpsGuru::EventDataSource | ::String), "DataSource", converter: AWS::DevOpsGuru::Converters::EventDataSource

    # The class of the event. The class specifies what the event is related
    # to, such as an 			infrastructure change, a deployment, or a schema
    # change.
    member event_class : (AWS::DevOpsGuru::EventClass | ::String), "EventClass", converter: AWS::DevOpsGuru::Converters::EventClass

    # An `EventResource` object that contains information about the resource
    # 			that emitted the event.
    member resources : ::Array(AWS::DevOpsGuru::EventResource), "Resources"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::EventClass, EventClass,
    {Infrastructure, "INFRASTRUCTURE", ""},
    {Deployment, "DEPLOYMENT", ""},
    {SecurityChange, "SECURITY_CHANGE", ""},
    {ConfigChange, "CONFIG_CHANGE", ""},
    {SchemaChange, "SCHEMA_CHANGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::EventDataSource, EventDataSource,
    {AwsCloudTrail, "AWS_CLOUD_TRAIL", ""},
    {AwsCodeDeploy, "AWS_CODE_DEPLOY", ""},
  )

  # The Amazon Web Services resource that emitted an event. Amazon Web
  # Services resource events and metrics are 			analyzed by DevOps Guru to
  # find anomalous behavior and provide recommendations to improve your
  # 			operational solutions.
  class EventResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource that emitted an event.
    member type_ : ::String, "Type"

    # The name of the resource that emitted an event.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the resource that emitted an event.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::EventSourceOptInStatus, EventSourceOptInStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about the integration of DevOps Guru as consumer with
  # another AWS service, such 			as AWS CodeGuru Profiler via EventBridge.
  class EventSourcesConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Information about whether DevOps Guru is configured to consume
    # recommendations which 			are generated from AWS CodeGuru Profiler.
    member amazon_code_guru_profiler : AWS::DevOpsGuru::AmazonCodeGuruProfilerIntegration, "AmazonCodeGuruProfiler"

    define_shape_methods
  end

  # The time range during which an Amazon Web Services event occurred.
  # Amazon Web Services resource events and 			metrics are analyzed by
  # DevOps Guru to find anomalous behavior and provide recommendations to
  # 			improve your operational solutions.
  class EventTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The time when the event started.
    member from_time : ::Time, "FromTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the event ended.
    member to_time : ::Time, "ToTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetCostEstimationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class GetCostEstimationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collection of the Amazon Web Services resources used to create
    # your monthly DevOps Guru cost 			estimate.
    member resource_collection : AWS::DevOpsGuru::CostEstimationResourceCollectionFilter, "ResourceCollection"

    # The status of creating this cost estimate. If it's still in progress,
    # the status 				`ONGOING` is returned. If it is finished, the status
    # 				`COMPLETED` is returned.
    member status : (AWS::DevOpsGuru::CostEstimationStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::CostEstimationStatus

    # An array of `ResourceCost` objects that each contains details about
    # the 			monthly cost estimate to analyze one of your Amazon Web
    # Services resources.
    member costs : ::Array(AWS::DevOpsGuru::ServiceResourceCost), "Costs"

    # The start and end time of the cost estimation.
    member time_range : AWS::DevOpsGuru::CostEstimationTimeRange, "TimeRange"

    # The estimated monthly cost to analyze the Amazon Web Services
    # resources. This value is the sum of 			the estimated costs to analyze
    # each resource in the `Costs` object in this 			response.
    member total_cost : ::Float64, "TotalCost", default: 0.0, converter: AWS::JSON::Float64Converter

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetResourceCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of Amazon Web Services resource collections to return. The
    # one valid value is 				`CLOUD_FORMATION` for Amazon Web Services
    # CloudFormation stacks.
    member resource_collection_type : (AWS::DevOpsGuru::ResourceCollectionType | ::String), "ResourceCollectionType", converter: AWS::DevOpsGuru::Converters::ResourceCollectionType, ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceCollectionType"}

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class GetResourceCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested list of Amazon Web Services resource collections. 			The
    # two types of Amazon Web Services resource collections supported are
    # Amazon Web Services CloudFormation stacks and Amazon Web Services
    # resources that contain the same Amazon Web Services tag. DevOps Guru
    # can be configured to analyze 	the Amazon Web Services resources that
    # are defined in the stacks or that are tagged using the same tag *key*.
    # You can specify up to 500 Amazon Web Services CloudFormation stacks.
    member resource_collection : AWS::DevOpsGuru::ResourceCollectionFilter, "ResourceCollection"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about insight feedback received from a customer.
  class InsightFeedback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The insight feedback ID.
    member id : ::String, "Id"

    # The feedback provided by the customer.
    member feedback : (AWS::DevOpsGuru::InsightFeedbackOption | ::String), "Feedback", converter: AWS::DevOpsGuru::Converters::InsightFeedbackOption

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::InsightFeedbackOption, InsightFeedbackOption,
    {ValidCollection, "VALID_COLLECTION", ""},
    {RecommendationUseful, "RECOMMENDATION_USEFUL", ""},
    {AlertTooSensitive, "ALERT_TOO_SENSITIVE", ""},
    {DataNoisyAnomaly, "DATA_NOISY_ANOMALY", ""},
    {DataIncorrect, "DATA_INCORRECT", ""},
  )

  # Information about the number of open reactive and proactive insights
  # that can be used 			to gauge the health of your system.
  class InsightHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of open proactive insights.
    member open_proactive_insights : ::Int32, "OpenProactiveInsights", default: 0

    # The number of open reactive insights.
    member open_reactive_insights : ::Int32, "OpenReactiveInsights", default: 0

    # The Meant Time to Recover (MTTR) for the insight.
    member mean_time_to_recover_in_milliseconds : ::Int64, "MeanTimeToRecoverInMilliseconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::InsightSeverity, InsightSeverity,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::InsightStatus, InsightStatus,
    {Ongoing, "ONGOING", ""},
    {Closed, "CLOSED", ""},
  )

  # A time ranged that specifies when the observed behavior in an insight
  # started and 			ended.
  class InsightTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the behavior described in an insight started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time when the behavior described in an insight ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::InsightType, InsightType,
    {Reactive, "REACTIVE", ""},
    {Proactive, "PROACTIVE", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # The number of seconds after which the action that caused the internal
    # server 			exception can be retried.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An internal failure in an Amazon service occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message", http: true
  end

  # Information about the KMS encryption used with DevOps Guru.
  class KMSServerSideEncryptionIntegration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the specified KMS key.
    #
    # To specify a KMS key, use its key ID, key ARN, 			alias name, or alias
    # ARN. When using an alias name, 			prefix it with "alias/". If you
    # specify a predefined Amazon Web Services alias 			(an Amazon Web
    # Services alias with no key ID), Amazon Web Services KMS associates the
    # alias with an 			Amazon Web Services managed key and returns its KeyId
    # and Arn in the response. 			To specify a KMS key in a different Amazon
    # Web Services account, you must use the key ARN or alias ARN.
    #
    # For example:
    #
    # Key ID: 1234abcd-12ab-34cd-56ef-1234567890ab
    #
    # Key ARN:
    # arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab
    #
    # Alias name: alias/ExampleAlias
    #
    # Alias ARN: arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias
    member kms_key_id : ::String, "KMSKeyId"

    # Specifies if DevOps Guru is enabled for customer managed keys.
    member opt_in_status : (AWS::DevOpsGuru::OptInStatus | ::String), "OptInStatus", converter: AWS::DevOpsGuru::Converters::OptInStatus

    # The type of KMS key used. Customer managed keys are the KMS keys that
    # you create. Amazon Web Services owned keys are keys that are owned and
    # managed by DevOps Guru.
    member type_ : (AWS::DevOpsGuru::ServerSideEncryptionType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::ServerSideEncryptionType

    define_shape_methods
  end

  # Information about whether DevOps Guru is configured to encrypt
  # server-side data using KMS.
  class KMSServerSideEncryptionIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the specified KMS key.
    #
    # To specify a KMS key, use its key ID, key ARN, 				alias name, or
    # alias ARN. When using an alias name, 				prefix it with "alias/". If
    # you specify a predefined Amazon Web Services alias 				(an Amazon Web
    # Services alias with no key ID), Amazon Web Services KMS associates the
    # alias with an 				Amazon Web Services managed key and returns its
    # KeyId and Arn in the response. 				To specify a KMS key in a different
    # Amazon Web Services account, you must use the key ARN or alias ARN.
    #
    # For example:
    #
    # Key ID: 1234abcd-12ab-34cd-56ef-1234567890ab
    #
    # Key ARN:
    # arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab
    #
    # Alias name: alias/ExampleAlias
    #
    # Alias ARN: arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias
    member kms_key_id : ::String, "KMSKeyId"

    # Specifies if DevOps Guru is enabled for KMS integration.
    member opt_in_status : (AWS::DevOpsGuru::OptInStatus | ::String), "OptInStatus", converter: AWS::DevOpsGuru::Converters::OptInStatus

    # The type of KMS key used. Customer managed keys are the KMS keys that
    # you create. Amazon Web Services owned keys are keys that are owned and
    # managed by DevOps Guru.
    member type_ : (AWS::DevOpsGuru::ServerSideEncryptionType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::ServerSideEncryptionType

    define_shape_methods
  end

  # Specifies one or more service names that are used to list anomalies.
  class ListAnomaliesForInsightFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member service_collection : AWS::DevOpsGuru::ServiceCollection, "ServiceCollection"

    define_shape_methods
  end

  class ListAnomaliesForInsightRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the insight. The returned anomalies belong to this insight.
    member insight_id : ::String, "InsightId", ignore_serialize: true, required: true, http: {location: :label, wire: "InsightId"}

    # A time range used to specify when the requested anomalies started. All
    # returned 			anomalies started during this time range.
    member start_time_range : AWS::DevOpsGuru::StartTimeRange, "StartTimeRange"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    # Specifies one or more service names that are used to list anomalies.
    member filters : AWS::DevOpsGuru::ListAnomaliesForInsightFilters, "Filters"

    define_shape_methods
  end

  class ListAnomaliesForInsightResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `ProactiveAnomalySummary` objects that represent the
    # requested 			anomalies
    member proactive_anomalies : ::Array(AWS::DevOpsGuru::ProactiveAnomalySummary), "ProactiveAnomalies"

    # An array of `ReactiveAnomalySummary` objects that represent the
    # requested 			anomalies
    member reactive_anomalies : ::Array(AWS::DevOpsGuru::ReactiveAnomalySummary), "ReactiveAnomalies"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAnomalousLogGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the insight containing the log groups.
    member insight_id : ::String, "InsightId", required: true

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAnomalousLogGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the insight containing the log groups.
    member insight_id : ::String, "InsightId", required: true

    # **Required.**
    # The list of Amazon CloudWatch log groups that are related to an
    # insight.
    member anomalous_log_groups : ::Array(AWS::DevOpsGuru::AnomalousLogGroup), "AnomalousLogGroups", required: true

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Filters you can use to specify which events are returned when
  # `ListEvents` 			is called.
  class ListEventsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An ID of an insight that is related to the events you want to filter
    # for.
    member insight_id : ::String, "InsightId"

    # A time range during which you want the filtered events to have
    # occurred.
    member event_time_range : AWS::DevOpsGuru::EventTimeRange, "EventTimeRange"

    # The class of the events you want to filter for, such as an
    # infrastructure change, a 			deployment, or a schema change.
    member event_class : (AWS::DevOpsGuru::EventClass | ::String), "EventClass", converter: AWS::DevOpsGuru::Converters::EventClass

    # The Amazon Web Services source that emitted the events you want to
    # filter for.
    member event_source : ::String, "EventSource"

    # The source, `AWS_CLOUD_TRAIL` or `AWS_CODE_DEPLOY`, of the 			events
    # you want returned.
    member data_source : (AWS::DevOpsGuru::EventDataSource | ::String), "DataSource", converter: AWS::DevOpsGuru::Converters::EventDataSource

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    define_shape_methods
  end

  class ListEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A `ListEventsFilters` object used to specify which events to return.
    member filters : AWS::DevOpsGuru::ListEventsFilters, "Filters", required: true

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the requested events.
    member events : ::Array(AWS::DevOpsGuru::Event), "Events", required: true

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Used to filter for insights that have any status.
  class ListInsightsAnyStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use to filter for either `REACTIVE` or `PROACTIVE` insights.
    member type_ : (AWS::DevOpsGuru::InsightType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::InsightType, required: true

    # **Required.**
    # A time range used to specify when the behavior of the filtered
    # insights started.
    member start_time_range : AWS::DevOpsGuru::StartTimeRange, "StartTimeRange", required: true

    define_shape_methods
  end

  # Used to filter for insights that have the status `CLOSED`.
  class ListInsightsClosedStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use to filter for either `REACTIVE` or `PROACTIVE` insights.
    member type_ : (AWS::DevOpsGuru::InsightType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::InsightType, required: true

    # **Required.**
    # A time range used to specify when the behavior of the filtered
    # insights ended.
    member end_time_range : AWS::DevOpsGuru::EndTimeRange, "EndTimeRange", required: true

    define_shape_methods
  end

  # Used to filter for insights that have the status `ONGOING`.
  class ListInsightsOngoingStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use to filter for either `REACTIVE` or `PROACTIVE` insights.
    member type_ : (AWS::DevOpsGuru::InsightType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::InsightType, required: true

    define_shape_methods
  end

  class ListInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A filter used to filter the returned insights by their status. You can
    # specify one 			status filter.
    member status_filter : AWS::DevOpsGuru::ListInsightsStatusFilter, "StatusFilter", required: true

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned list of proactive insights.
    member proactive_insights : ::Array(AWS::DevOpsGuru::ProactiveInsightSummary), "ProactiveInsights"

    # The returned list of reactive insights.
    member reactive_insights : ::Array(AWS::DevOpsGuru::ReactiveInsightSummary), "ReactiveInsights"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A filter used by `ListInsights` to specify which insights to return.
  class ListInsightsStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A `ListInsightsAnyStatusFilter` that specifies ongoing insights that
    # are 			either `REACTIVE` or `PROACTIVE`.
    member ongoing : AWS::DevOpsGuru::ListInsightsOngoingStatusFilter, "Ongoing"

    # A `ListInsightsClosedStatusFilter` that specifies closed insights that
    # are 			either `REACTIVE` or `PROACTIVE`.
    member closed : AWS::DevOpsGuru::ListInsightsClosedStatusFilter, "Closed"

    # A `ListInsightsAnyStatusFilter` that specifies insights of any status
    # that 			are either `REACTIVE` or `PROACTIVE`.
    member any : AWS::DevOpsGuru::ListInsightsAnyStatusFilter, "Any"

    define_shape_methods
  end

  # Filters to determine which monitored resources you want to retrieve. You
  # can filter by resource type or resource permission status.
  class ListMonitoredResourcesFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The permission status of a resource.
    member resource_permission : (AWS::DevOpsGuru::ResourcePermission | ::String), "ResourcePermission", converter: AWS::DevOpsGuru::Converters::ResourcePermission, required: true

    # **Required.**
    # The type of resource that you wish to retrieve, such as log groups.
    member resource_type_filters : ::Array((AWS::DevOpsGuru::ResourceTypeFilter | ::String)), "ResourceTypeFilters", converter: ::JSON::ArrayConverter(AWS::DevOpsGuru::Converters::ResourceTypeFilter), required: true

    define_shape_methods
  end

  class ListMonitoredResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters to determine which monitored resources you want to retrieve.
    # You can filter by resource type or resource permission status.
    member filters : AWS::DevOpsGuru::ListMonitoredResourcesFilters, "Filters"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMonitoredResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the resource that is being monitored, including the
    # name of the resource, the type of resource, and whether or not
    # permission is given to DevOps Guru to access that resource.
    member monitored_resource_identifiers : ::Array(AWS::DevOpsGuru::MonitoredResourceIdentifier), "MonitoredResourceIdentifiers", required: true

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNotificationChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNotificationChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains the requested notification channels.
    member channels : ::Array(AWS::DevOpsGuru::NotificationChannel), "Channels"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOrganizationInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member status_filter : AWS::DevOpsGuru::ListInsightsStatusFilter, "StatusFilter", required: true

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The ID of the Amazon Web Services account.
    member account_ids : ::Array(::String), "AccountIds"

    # The ID of the organizational unit.
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOrganizationInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An integer that specifies the number of open proactive insights in
    # your Amazon Web Services 			account.
    member proactive_insights : ::Array(AWS::DevOpsGuru::ProactiveOrganizationInsightSummary), "ProactiveInsights"

    # An integer that specifies the number of open reactive insights in your
    # Amazon Web Services 			account.
    member reactive_insights : ::Array(AWS::DevOpsGuru::ReactiveOrganizationInsightSummary), "ReactiveInsights"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the requested insight.
    member insight_id : ::String, "InsightId", required: true

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    # A locale that specifies the language to use for recommendations.
    member locale : (AWS::DevOpsGuru::Locale | ::String), "Locale", converter: AWS::DevOpsGuru::Converters::Locale

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the requested recommendations.
    member recommendations : ::Array(AWS::DevOpsGuru::Recommendation), "Recommendations"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::Locale, Locale,
    {DeDe, "DE_DE", ""},
    {EnUs, "EN_US", ""},
    {EnGb, "EN_GB", ""},
    {EsEs, "ES_ES", ""},
    {FrFr, "FR_FR", ""},
    {ItIt, "IT_IT", ""},
    {JaJp, "JA_JP", ""},
    {KoKr, "KO_KR", ""},
    {PtBr, "PT_BR", ""},
    {ZhCn, "ZH_CN", ""},
    {ZhTw, "ZH_TW", ""},
  )

  # Information about an anomalous log event found within a log group.
  class LogAnomalyClass
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon CloudWatch log stream that the anomalous log
    # event belongs to. A log stream is a sequence of log events that share
    # the same source.
    member log_stream_name : ::String, "LogStreamName"

    # The type of log anomaly that has been detected.
    member log_anomaly_type : (AWS::DevOpsGuru::LogAnomalyType | ::String), "LogAnomalyType", converter: AWS::DevOpsGuru::Converters::LogAnomalyType

    # The token where the anomaly was detected. This may refer to an
    # exception or another location, or it may be blank for log anomalies
    # such as format anomalies.
    member log_anomaly_token : ::String, "LogAnomalyToken"

    # The ID of the log event.
    member log_event_id : ::String, "LogEventId"

    # The explanation for why the log event is considered an anomaly.
    member explanation : ::String, "Explanation"

    # The number of log lines where this anomalous log event occurs.
    member number_of_log_lines_occurrences : ::Int32, "NumberOfLogLinesOccurrences", default: 0

    # The time of the first occurrence of the anomalous log event.
    member log_event_timestamp : ::Time, "LogEventTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A cluster of similar anomalous log events found within a log group.
  class LogAnomalyShowcase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of anomalous log events that may be related.
    member log_anomaly_classes : ::Array(AWS::DevOpsGuru::LogAnomalyClass), "LogAnomalyClasses"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::LogAnomalyType, LogAnomalyType,
    {Keyword, "KEYWORD", ""},
    {KeywordToken, "KEYWORD_TOKEN", ""},
    {Format, "FORMAT", ""},
    {HttpCode, "HTTP_CODE", ""},
    {BlockFormat, "BLOCK_FORMAT", ""},
    {NumericalPoint, "NUMERICAL_POINT", ""},
    {NumericalNan, "NUMERICAL_NAN", ""},
    {NewFieldName, "NEW_FIELD_NAME", ""},
  )

  # Information about the integration of DevOps Guru with CloudWatch log
  # groups for log anomaly detection.
  class LogsAnomalyDetectionIntegration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies if DevOps Guru is configured to perform log anomaly
    # detection on CloudWatch log groups.
    member opt_in_status : (AWS::DevOpsGuru::OptInStatus | ::String), "OptInStatus", converter: AWS::DevOpsGuru::Converters::OptInStatus

    define_shape_methods
  end

  # Information about the integration of DevOps Guru with CloudWatch log
  # groups for log anomaly detection. You can use this to update the
  # configuration.
  class LogsAnomalyDetectionIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies if DevOps Guru is configured to perform log anomaly
    # detection on CloudWatch log groups.
    member opt_in_status : (AWS::DevOpsGuru::OptInStatus | ::String), "OptInStatus", converter: AWS::DevOpsGuru::Converters::OptInStatus

    define_shape_methods
  end

  # Information about the resource that is being monitored, including the
  # name of the resource, the type of resource, and whether or not
  # permission is given to DevOps Guru to access that resource.
  class MonitoredResourceIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource being monitored.
    member monitored_resource_name : ::String, "MonitoredResourceName"

    # The type of resource being monitored.
    member type_ : ::String, "Type"

    # The permission status of a resource.
    member resource_permission : (AWS::DevOpsGuru::ResourcePermission | ::String), "ResourcePermission", converter: AWS::DevOpsGuru::Converters::ResourcePermission

    # The time at which DevOps Guru last updated this resource.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    define_shape_methods
  end

  # Information about a notification channel. A notification channel is used
  # to notify 			you when DevOps Guru creates an insight. The one 	supported
  # notification channel is Amazon Simple Notification Service (Amazon SNS).
  #
  # If you use an Amazon SNS topic in another account, you must attach a
  # policy to it that grants DevOps Guru permission 				to send it
  # notifications. DevOps Guru adds the required policy on your behalf to
  # send notifications using Amazon SNS in your account. DevOps Guru only
  # supports standard SNS topics. 				For more information, see [Permissions
  # 				for Amazon SNS
  # topics](https://docs.aws.amazon.com/devops-guru/latest/userguide/sns-required-permissions.html).
  #
  # If you use an Amazon SNS topic that is encrypted by an Amazon Web
  # Services Key Management Service customer-managed key (CMK), then you
  # must add permissions 				to the CMK. For more information, see
  # [Permissions for 				Amazon Web Services KMS–encrypted Amazon SNS
  # topics](https://docs.aws.amazon.com/devops-guru/latest/userguide/sns-kms-permissions.html).
  class NotificationChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a notification channel.
    member id : ::String, "Id"

    # A `NotificationChannelConfig` object that contains information about
    # 			configured notification channels.
    member config : AWS::DevOpsGuru::NotificationChannelConfig, "Config"

    define_shape_methods
  end

  # Information about notification channels you have configured with DevOps
  # Guru. 			The one 	supported notification channel is Amazon Simple
  # Notification Service (Amazon SNS).
  class NotificationChannelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about a notification channel configured in DevOps Guru to
    # send notifications 			when insights are created.
    #
    # If you use an Amazon SNS topic in another account, you must attach a
    # policy to it that grants DevOps Guru permission 				to send it
    # notifications. DevOps Guru adds the required policy on your behalf to
    # send notifications using Amazon SNS in your account. DevOps Guru only
    # supports standard SNS topics. 				For more information, see
    # [Permissions 				for Amazon SNS
    # topics](https://docs.aws.amazon.com/devops-guru/latest/userguide/sns-required-permissions.html).
    #
    # If you use an Amazon SNS topic that is encrypted by an Amazon Web
    # Services Key Management Service customer-managed key (CMK), then you
    # must add permissions 				to the CMK. For more information, see
    # [Permissions for 				Amazon Web Services KMS–encrypted Amazon SNS
    # topics](https://docs.aws.amazon.com/devops-guru/latest/userguide/sns-kms-permissions.html).
    member sns : AWS::DevOpsGuru::SnsChannelConfig, "Sns", required: true

    # The filter configurations for the Amazon SNS notification topic you
    # use with DevOps Guru. 			If you do not provide filter configurations,
    # the default configurations are to receive notifications for all
    # message types of `High` or `Medium` severity.
    member filters : AWS::DevOpsGuru::NotificationFilterConfig, "Filters"

    define_shape_methods
  end

  # The filter configurations for the Amazon SNS notification topic you use
  # with DevOps Guru. You can choose to specify which events or message
  # types to receive notifications for. 			You can also choose to specify
  # which severity levels to receive notifications for.
  class NotificationFilterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The severity levels that you want to receive notifications for. For
    # example, you can choose to receive notifications only for insights
    # with `HIGH` and `MEDIUM` severity levels. 			For more information, see
    # [Understanding insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities).
    member severities : ::Array((AWS::DevOpsGuru::InsightSeverity | ::String)), "Severities", converter: ::JSON::ArrayConverter(AWS::DevOpsGuru::Converters::InsightSeverity)

    # The events that you want to receive notifications for. For example,
    # you can choose to receive notifications only when the severity level
    # is upgraded or a new insight is created.
    member message_types : ::Array((AWS::DevOpsGuru::NotificationMessageType | ::String)), "MessageTypes", converter: ::JSON::ArrayConverter(AWS::DevOpsGuru::Converters::NotificationMessageType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::NotificationMessageType, NotificationMessageType,
    {NewInsight, "NEW_INSIGHT", ""},
    {ClosedInsight, "CLOSED_INSIGHT", ""},
    {NewAssociation, "NEW_ASSOCIATION", ""},
    {SeverityUpgraded, "SEVERITY_UPGRADED", ""},
    {NewRecommendation, "NEW_RECOMMENDATION", ""},
  )

  # Information about whether DevOps Guru is configured to create an OpsItem
  # in Amazon Web Services Systems Manager 			OpsCenter for each created
  # insight.
  class OpsCenterIntegration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies if DevOps Guru is enabled to create an Amazon Web Services
    # Systems Manager OpsItem for each created 			insight.
    member opt_in_status : (AWS::DevOpsGuru::OptInStatus | ::String), "OptInStatus", converter: AWS::DevOpsGuru::Converters::OptInStatus

    define_shape_methods
  end

  # Information about whether DevOps Guru is configured to create an OpsItem
  # in Amazon Web Services Systems Manager 			OpsCenter for each created
  # insight. You can use this to update the configuration.
  class OpsCenterIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies if DevOps Guru is enabled to create an Amazon Web Services
    # Systems Manager OpsItem for each created 			insight.
    member opt_in_status : (AWS::DevOpsGuru::OptInStatus | ::String), "OptInStatus", converter: AWS::DevOpsGuru::Converters::OptInStatus

    define_shape_methods
  end

  # Specifies if DevOps Guru is enabled to create an Amazon Web Services
  # Systems Manager OpsItem for each created 			insight.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::OptInStatus, OptInStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::OrganizationResourceCollectionType, OrganizationResourceCollectionType,
    {AwsCloudFormation, "AWS_CLOUD_FORMATION", ""},
    {AwsService, "AWS_SERVICE", ""},
    {AwsAccount, "AWS_ACCOUNT", ""},
    {AwsTags, "AWS_TAGS", ""},
  )

  # A logical grouping of Performance Insights metrics for a related subject
  # area. For example, the 				`db.sql` dimension group consists of the
  # following dimensions: 				`db.sql.id`, `db.sql.db_id`,
  # `db.sql.statement`, 			and `db.sql.tokenized_id`.
  #
  # **Note:**
  #
  # Each response element returns a maximum of 500 bytes. For larger
  # elements, such as 				SQL statements, only the first 500 bytes are
  # returned.
  #
  # Amazon RDS Performance Insights enables you to monitor and explore
  # different 		dimensions of database load based on data captured from a
  # running DB instance. 		DB load is measured as average active sessions.
  # Performance Insights provides the 		data to API consumers as a
  # two-dimensional time-series dataset. The time dimension 		provides DB
  # load data for each time point in the queried time range. Each time point
  # 		decomposes overall load in relation to the requested dimensions,
  # measured at that 		time point. Examples include SQL, Wait event, User,
  # and Host.
  #
  # - To learn more about Performance Insights and Amazon Aurora DB
  #   instances, go to the [Amazon Aurora User
  #   Guide](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_PerfInsights.html).
  # - To learn more about Performance Insights and Amazon RDS DB instances,
  #   go to the [Amazon RDS User
  #   Guide](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html).
  class PerformanceInsightsMetricDimensionGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dimension group. Its valid values are:
    #
    # - `db` - The name of the database to which the client is connected
    #   (only Aurora PostgreSQL, Amazon RDS PostgreSQL, Aurora MySQL, Amazon
    #   RDS MySQL, and MariaDB)
    # - `db.application` - The name of the application that is connected to
    #   the database (only Aurora PostgreSQL and RDS PostgreSQL)
    # - `db.host` - The host name of the connected client (all engines)
    # - `db.session_type` - The type of the current session (only Aurora
    #   PostgreSQL and RDS PostgreSQL)
    # - `db.sql` - The SQL that is currently executing (all engines)
    # - `db.sql_tokenized` - The SQL digest (all engines)
    # - `db.wait_event` - The event for which the database backend is
    #   waiting (all engines)
    # - `db.wait_event_type` - The type of event for which the database
    #   backend is waiting (all engines)
    # - `db.user` - The user logged in to the database (all engines)
    member group : ::String, "Group"

    # A list of specific dimensions from a dimension group. If this
    # parameter is not 			present, then it signifies that all of the
    # dimensions in the group were requested or are 			present in the
    # response.
    #
    # Valid values for elements in the `Dimensions` array are:
    #
    # - `db.application.name` - The name of the application that is
    #   connected to the database (only Aurora PostgreSQL and RDS
    #   PostgreSQL)
    # - `db.host.id` - The host ID of the connected client (all engines)
    # - `db.host.name` - The host name of the connected client (all engines)
    # - `db.name` - The name of the database to which the client is
    #   connected (only Aurora PostgreSQL, Amazon RDS PostgreSQL, Aurora
    #   MySQL, Amazon RDS MySQL, and MariaDB)
    # - `db.session_type.name` - The type of the current session (only
    #   Aurora PostgreSQL and RDS PostgreSQL)
    # - `db.sql.id` - The SQL ID generated by Performance Insights (all
    #   engines)
    # - `db.sql.db_id` - The SQL ID generated by the database (all engines)
    # - `db.sql.statement` - The SQL text that is being executed (all
    #   engines)
    # - `db.sql.tokenized_id`
    # - `db.sql_tokenized.id` - The SQL digest ID generated by Performance
    #   Insights (all engines)
    # - `db.sql_tokenized.db_id` - SQL digest ID generated by the database
    #   (all engines)
    # - `db.sql_tokenized.statement` - The SQL digest text (all engines)
    # - `db.user.id` - The ID of the user logged in to the database (all
    #   engines)
    # - `db.user.name` - The name of the user logged in to the database (all
    #   engines)
    # - `db.wait_event.name` - The event for which the backend is waiting
    #   (all engines)
    # - `db.wait_event.type` - The type of event for which the backend is
    #   waiting (all engines)
    # - `db.wait_event_type.name` - The name of the event type for which the
    #   backend is waiting (all engines)
    member dimensions : ::Array(::String), "Dimensions"

    # The maximum number of items to fetch for this dimension group.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # A single query to be processed. Use these parameters to query the
  # Performance Insights 				`GetResourceMetrics` API to retrieve the
  # metrics for an anomaly. For more 			information, see
  # `GetResourceMetrics` in the *Amazon RDS Performance Insights API
  # 				Reference*.
  #
  # Amazon RDS Performance Insights enables you to monitor and explore
  # different 		dimensions of database load based on data captured from a
  # running DB instance. 		DB load is measured as average active sessions.
  # Performance Insights provides the 		data to API consumers as a
  # two-dimensional time-series dataset. The time dimension 		provides DB
  # load data for each time point in the queried time range. Each time point
  # 		decomposes overall load in relation to the requested dimensions,
  # measured at that 		time point. Examples include SQL, Wait event, User,
  # and Host.
  #
  # - To learn more about Performance Insights and Amazon Aurora DB
  #   instances, go to the [Amazon Aurora User
  #   Guide](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_PerfInsights.html).
  # - To learn more about Performance Insights and Amazon RDS DB instances,
  #   go to the [Amazon RDS User
  #   Guide](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html).
  class PerformanceInsightsMetricQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the meteric used used when querying an Performance
    # Insights 				`GetResourceMetrics` API for anomaly metrics.
    #
    # Valid values for `Metric` are:
    #
    # - `db.load.avg` - a scaled representation of the number of active
    #   sessions for the database engine.
    # - `db.sampledload.avg` - the raw number of active sessions for the
    #   database engine.
    #
    # If the number of active sessions is less than an internal Performance
    # Insights threshold, 				`db.load.avg` and `db.sampledload.avg` are the
    # same value. If 			the number of active sessions is greater than the
    # internal threshold, Performance Insights samples the active sessions,
    # with 				`db.load.avg` showing the scaled values, `db.sampledload.avg`
    # 			showing the raw values, and `db.sampledload.avg` less than
    # 				`db.load.avg`. For most use cases, you can query `db.load.avg`
    # 			only.
    member metric : ::String, "Metric"

    # The specification for how to aggregate the data points from a
    # Performance Insights 				`GetResourceMetrics` API query. The
    # Performance Insights query returns all of the 			dimensions within
    # that group, unless you provide the names of specific dimensions within
    # 			that group. You can also request that Performance Insights return a
    # limited number of values for a 			dimension.
    member group_by : AWS::DevOpsGuru::PerformanceInsightsMetricDimensionGroup, "GroupBy"

    # One or more filters to apply to a Performance Insights
    # `GetResourceMetrics` API query. 			Restrictions:
    #
    # - Any number of filters by the same dimension, as specified in the
    #   `GroupBy` parameter.
    # - A single filter for any other dimension in this dimension group.
    member filter : ::Hash(::String, ::String), "Filter"

    define_shape_methods
  end

  # Details about Performance Insights metrics.
  #
  # Amazon RDS Performance Insights enables you to monitor and explore
  # different 		dimensions of database load based on data captured from a
  # running DB instance. 		DB load is measured as average active sessions.
  # Performance Insights provides the 		data to API consumers as a
  # two-dimensional time-series dataset. The time dimension 		provides DB
  # load data for each time point in the queried time range. Each time point
  # 		decomposes overall load in relation to the requested dimensions,
  # measured at that 		time point. Examples include SQL, Wait event, User,
  # and Host.
  #
  # - To learn more about Performance Insights and Amazon Aurora DB
  #   instances, go to the [Amazon Aurora User
  #   Guide](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_PerfInsights.html).
  # - To learn more about Performance Insights and Amazon RDS DB instances,
  #   go to the [Amazon RDS User
  #   Guide](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html).
  class PerformanceInsightsMetricsDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name used for a specific Performance Insights metric.
    member metric_display_name : ::String, "MetricDisplayName"

    # The unit of measure for a metric. For example, a session or a process.
    member unit : ::String, "Unit"

    # A single query to be processed for the metric. For more information,
    # see `PerformanceInsightsMetricQuery`.
    member metric_query : AWS::DevOpsGuru::PerformanceInsightsMetricQuery, "MetricQuery"

    # For more information, see `PerformanceInsightsReferenceData`.
    member reference_data : ::Array(AWS::DevOpsGuru::PerformanceInsightsReferenceData), "ReferenceData"

    # The metric statistics during the anomalous period detected by DevOps
    # Guru;
    member stats_at_anomaly : ::Array(AWS::DevOpsGuru::PerformanceInsightsStat), "StatsAtAnomaly"

    # Typical metric statistics that are not considered anomalous. When
    # DevOps Guru analyzes 			metrics, it compares them to `StatsAtBaseline`
    # to help determine if they are 			anomalous.
    member stats_at_baseline : ::Array(AWS::DevOpsGuru::PerformanceInsightsStat), "StatsAtBaseline"

    define_shape_methods
  end

  # Reference scalar values and other metrics that DevOps Guru displays on a
  # graph in its 			console along with the actual metrics it analyzed.
  # Compare these reference values to 			your actual metrics to help you
  # understand anomalous behavior that DevOps Guru 			detected.
  class PerformanceInsightsReferenceComparisonValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A scalar value DevOps Guru for a metric that DevOps Guru compares to
    # actual metric values. This 			reference value is used to determine if
    # an actual metric value should be considered 			anomalous.
    member reference_scalar : AWS::DevOpsGuru::PerformanceInsightsReferenceScalar, "ReferenceScalar"

    # A metric that DevOps Guru compares to actual metric values. This
    # reference metric is used to 			determine if an actual metric should be
    # considered anomalous.
    member reference_metric : AWS::DevOpsGuru::PerformanceInsightsReferenceMetric, "ReferenceMetric"

    define_shape_methods
  end

  # Reference data used to evaluate Performance Insights to determine if its
  # performance is anomalous or 			not.
  class PerformanceInsightsReferenceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the reference data.
    member name : ::String, "Name"

    # The specific reference values used to evaluate the Performance
    # Insights. For more information, see
    # 					`PerformanceInsightsReferenceComparisonValues`.
    member comparison_values : AWS::DevOpsGuru::PerformanceInsightsReferenceComparisonValues, "ComparisonValues"

    define_shape_methods
  end

  # Information about a reference metric used to evaluate Performance
  # Insights.
  class PerformanceInsightsReferenceMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A query to be processed on the metric.
    member metric_query : AWS::DevOpsGuru::PerformanceInsightsMetricQuery, "MetricQuery"

    define_shape_methods
  end

  # A reference value to compare Performance Insights metrics against to
  # determine if the metrics 			demonstrate anomalous behavior.
  class PerformanceInsightsReferenceScalar
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reference value.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A statistic in a Performance Insights collection.
  class PerformanceInsightsStat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The statistic type.
    member type_ : ::String, "Type"

    # The value of the statistic.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The time range during which anomalous behavior in a proactive anomaly or
  # an insight 			is expected to occur.
  class PredictionTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time range during which a metric limit is expected to be exceeded.
    # This applies 			to proactive insights only.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time when the behavior in a proactive insight is expected to end.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about an anomaly. This object is returned by
  # 			`ListAnomalies`.
  class ProactiveAnomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a proactive anomaly.
    member id : ::String, "Id"

    # The severity of the anomaly. The severity of anomalies that generate
    # 	an insight determine that insight's severity. For more information,
    # see 	[Understanding 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::AnomalySeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::AnomalySeverity

    # The status of a proactive anomaly.
    member status : (AWS::DevOpsGuru::AnomalyStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::AnomalyStatus

    # The time of the anomaly's most recent update.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::EpochSecondsConverter

    member anomaly_time_range : AWS::DevOpsGuru::AnomalyTimeRange, "AnomalyTimeRange"

    # An `AnomalyReportedTimeRange` object that specifies the time range
    # between when the anomaly is opened and the time when it is closed.
    member anomaly_reported_time_range : AWS::DevOpsGuru::AnomalyReportedTimeRange, "AnomalyReportedTimeRange"

    member prediction_time_range : AWS::DevOpsGuru::PredictionTimeRange, "PredictionTimeRange"

    # Details about the source of the analyzed operational data that
    # triggered the anomaly. 			The one supported source is Amazon
    # CloudWatch metrics.
    member source_details : AWS::DevOpsGuru::AnomalySourceDetails, "SourceDetails"

    # The ID of the insight that contains this anomaly. An insight is
    # composed of related 			anomalies.
    member associated_insight_id : ::String, "AssociatedInsightId"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # A threshold that was exceeded by behavior in analyzed resources.
    # Exceeding this 			threshold is related to the anomalous behavior that
    # generated this anomaly.
    member limit : ::Float64, "Limit", converter: AWS::JSON::Float64Converter

    # The metadata for the anomaly.
    member source_metadata : AWS::DevOpsGuru::AnomalySourceMetadata, "SourceMetadata"

    # Information about a resource in which DevOps Guru detected anomalous
    # behavior.
    member anomaly_resources : ::Array(AWS::DevOpsGuru::AnomalyResource), "AnomalyResources"

    # A description of the proactive anomaly.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Details about a proactive anomaly. This object is returned by
  # 				`DescribeAnomaly.`
  class ProactiveAnomalySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the anomaly.
    member id : ::String, "Id"

    # The severity of the anomaly. The severity of anomalies that generate
    # 	an insight determine that insight's severity. For more information,
    # see 	[Understanding 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::AnomalySeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::AnomalySeverity

    # The status of the anomaly.
    member status : (AWS::DevOpsGuru::AnomalyStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::AnomalyStatus

    # The time of the anomaly's most recent update.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::EpochSecondsConverter

    member anomaly_time_range : AWS::DevOpsGuru::AnomalyTimeRange, "AnomalyTimeRange"

    # An `AnomalyReportedTimeRange` object that specifies the time range
    # between when the anomaly is opened and the time when it is closed.
    member anomaly_reported_time_range : AWS::DevOpsGuru::AnomalyReportedTimeRange, "AnomalyReportedTimeRange"

    member prediction_time_range : AWS::DevOpsGuru::PredictionTimeRange, "PredictionTimeRange"

    # Details about the source of the analyzed operational data that
    # triggered the anomaly. 			The one supported source is Amazon
    # CloudWatch metrics.
    member source_details : AWS::DevOpsGuru::AnomalySourceDetails, "SourceDetails"

    # The ID of the insight that contains this anomaly. An insight is
    # composed of related 			anomalies.
    member associated_insight_id : ::String, "AssociatedInsightId"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # A threshold that was exceeded by behavior in analyzed resources.
    # Exceeding this 			threshold is related to the anomalous behavior that
    # generated this anomaly.
    member limit : ::Float64, "Limit", converter: AWS::JSON::Float64Converter

    # The metadata of the source which detects proactive anomalies.
    member source_metadata : AWS::DevOpsGuru::AnomalySourceMetadata, "SourceMetadata"

    # Information about a resource in which DevOps Guru detected anomalous
    # behavior.
    member anomaly_resources : ::Array(AWS::DevOpsGuru::AnomalyResource), "AnomalyResources"

    # A description of the proactive anomaly.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Details about a proactive insight. This object is returned by
  # 				`ListInsights`.
  class ProactiveInsight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the proactive insight.
    member id : ::String, "Id"

    # The name of the proactive insight.
    member name : ::String, "Name"

    # The severity of the insight. For more information, see 	[Understanding
    # 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::InsightSeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::InsightSeverity

    # The status of the proactive insight.
    member status : (AWS::DevOpsGuru::InsightStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::InsightStatus

    member insight_time_range : AWS::DevOpsGuru::InsightTimeRange, "InsightTimeRange"

    member prediction_time_range : AWS::DevOpsGuru::PredictionTimeRange, "PredictionTimeRange"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # The ID of the Amazon Web Services System Manager OpsItem created for
    # this insight. You must enable 			the creation of OpstItems insights
    # before they are created for each insight.
    member ssm_ops_item_id : ::String, "SsmOpsItemId"

    # Describes the proactive insight.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Details about a proactive insight. This object is returned by
  # 				`DescribeInsight.`
  class ProactiveInsightSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the proactive insight.
    member id : ::String, "Id"

    # The name of the proactive insight.
    member name : ::String, "Name"

    # The severity of the insight. For more information, see 	[Understanding
    # 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::InsightSeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::InsightSeverity

    # The status of the proactive insight.
    member status : (AWS::DevOpsGuru::InsightStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::InsightStatus

    member insight_time_range : AWS::DevOpsGuru::InsightTimeRange, "InsightTimeRange"

    member prediction_time_range : AWS::DevOpsGuru::PredictionTimeRange, "PredictionTimeRange"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # A collection of the names of Amazon Web Services services.
    member service_collection : AWS::DevOpsGuru::ServiceCollection, "ServiceCollection"

    # The Amazon Resource Names (ARNs) 	of the Amazon Web Services resources
    # that generated this insight.
    member associated_resource_arns : ::Array(::String), "AssociatedResourceArns"

    define_shape_methods
  end

  # Details about a proactive insight. This object is returned by
  # 				`DescribeInsight`.
  class ProactiveOrganizationInsightSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the insight summary.
    member id : ::String, "Id"

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    # The ID of the organizational unit.
    member organizational_unit_id : ::String, "OrganizationalUnitId"

    # The name of the insight summary.
    member name : ::String, "Name"

    # An array of severity values used to search for insights. 			For more
    # information, see 	[Understanding 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::InsightSeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::InsightSeverity

    # An array of status values used to search for insights.
    member status : (AWS::DevOpsGuru::InsightStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::InsightStatus

    member insight_time_range : AWS::DevOpsGuru::InsightTimeRange, "InsightTimeRange"

    member prediction_time_range : AWS::DevOpsGuru::PredictionTimeRange, "PredictionTimeRange"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    member service_collection : AWS::DevOpsGuru::ServiceCollection, "ServiceCollection"

    define_shape_methods
  end

  class PutFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The feedback from customers is about the recommendations in this
    # insight.
    member insight_feedback : AWS::DevOpsGuru::InsightFeedback, "InsightFeedback"

    define_shape_methods
  end

  class PutFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about a reactive anomaly. This object is returned by
  # 				`ListAnomalies`.
  class ReactiveAnomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the reactive anomaly.
    member id : ::String, "Id"

    # The severity of the anomaly. The severity of anomalies that generate
    # 	an insight determine that insight's severity. For more information,
    # see 	[Understanding 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::AnomalySeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::AnomalySeverity

    # The status of the anomaly.
    member status : (AWS::DevOpsGuru::AnomalyStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::AnomalyStatus

    member anomaly_time_range : AWS::DevOpsGuru::AnomalyTimeRange, "AnomalyTimeRange"

    # An `AnomalyReportedTimeRange` object that specifies the time range
    # between when the anomaly is opened and the time when it is closed.
    member anomaly_reported_time_range : AWS::DevOpsGuru::AnomalyReportedTimeRange, "AnomalyReportedTimeRange"

    # Details about the source of the analyzed operational data that
    # triggered the anomaly. 			The one supported source is Amazon
    # CloudWatch metrics.
    member source_details : AWS::DevOpsGuru::AnomalySourceDetails, "SourceDetails"

    # The ID of the insight that contains this anomaly. An insight is
    # composed of related 			anomalies.
    member associated_insight_id : ::String, "AssociatedInsightId"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # The type of the reactive anomaly. It can be one of the following
    # types.
    #
    # - `CAUSAL` - the anomaly can cause a new insight.
    # - `CONTEXTUAL` - the anomaly contains additional information about an
    #   insight or its causal anomaly.
    member type_ : (AWS::DevOpsGuru::AnomalyType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::AnomalyType

    # The name of the reactive anomaly.
    member name : ::String, "Name"

    # A description of the reactive anomaly.
    member description : ::String, "Description"

    # The ID of the causal anomaly that is associated with this reactive
    # anomaly. The ID of a `CAUSAL` anomaly is always `NULL`.
    member causal_anomaly_id : ::String, "CausalAnomalyId"

    # The Amazon Web Services resources in which anomalous behavior was
    # detected by DevOps Guru.
    member anomaly_resources : ::Array(AWS::DevOpsGuru::AnomalyResource), "AnomalyResources"

    define_shape_methods
  end

  # Details about a reactive anomaly. This object is returned by
  # 				`DescribeAnomaly.`
  class ReactiveAnomalySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the reactive anomaly.
    member id : ::String, "Id"

    # The severity of the anomaly. The severity of anomalies that generate
    # 	an insight determine that insight's severity. For more information,
    # see 	[Understanding 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::AnomalySeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::AnomalySeverity

    # The status of the reactive anomaly.
    member status : (AWS::DevOpsGuru::AnomalyStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::AnomalyStatus

    member anomaly_time_range : AWS::DevOpsGuru::AnomalyTimeRange, "AnomalyTimeRange"

    # An `AnomalyReportedTimeRange` object that specifies the time range
    # between when the anomaly is opened and the time when it is closed.
    member anomaly_reported_time_range : AWS::DevOpsGuru::AnomalyReportedTimeRange, "AnomalyReportedTimeRange"

    # Details about the source of the analyzed operational data that
    # triggered the anomaly. 			The one supported source is Amazon
    # CloudWatch metrics.
    member source_details : AWS::DevOpsGuru::AnomalySourceDetails, "SourceDetails"

    # The ID of the insight that contains this anomaly. An insight is
    # composed of related 			anomalies.
    member associated_insight_id : ::String, "AssociatedInsightId"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # The type of the reactive anomaly. It can be one of the following
    # types.
    #
    # - `CAUSAL` - the anomaly can cause a new insight.
    # - `CONTEXTUAL` - the anomaly contains additional information about an
    #   insight or its causal anomaly.
    member type_ : (AWS::DevOpsGuru::AnomalyType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::AnomalyType

    # The name of the reactive anomaly.
    member name : ::String, "Name"

    # A description of the reactive anomaly.
    member description : ::String, "Description"

    # The ID of the causal anomaly that is associated with this reactive
    # anomaly. The ID of a `CAUSAL` anomaly is always `NULL`.
    member causal_anomaly_id : ::String, "CausalAnomalyId"

    # The Amazon Web Services resources in which anomalous behavior was
    # detected by DevOps Guru.
    member anomaly_resources : ::Array(AWS::DevOpsGuru::AnomalyResource), "AnomalyResources"

    define_shape_methods
  end

  # Information about a reactive insight. This object is returned by
  # 				`ListInsights`.
  class ReactiveInsight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a reactive insight.
    member id : ::String, "Id"

    # The name of a reactive insight.
    member name : ::String, "Name"

    # The severity of the insight. For more information, see 	[Understanding
    # 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::InsightSeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::InsightSeverity

    # The status of a reactive insight.
    member status : (AWS::DevOpsGuru::InsightStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::InsightStatus

    member insight_time_range : AWS::DevOpsGuru::InsightTimeRange, "InsightTimeRange"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # The ID of the Amazon Web Services System Manager OpsItem created for
    # this insight. You must enable 			the creation of OpstItems insights
    # before they are created for each insight.
    member ssm_ops_item_id : ::String, "SsmOpsItemId"

    # Describes the reactive insight.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Information about a reactive insight. This object is returned by
  # 				`DescribeInsight.`
  class ReactiveInsightSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a reactive summary.
    member id : ::String, "Id"

    # The name of a reactive insight.
    member name : ::String, "Name"

    # The severity of the insight. For more information, see 	[Understanding
    # 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::InsightSeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::InsightSeverity

    # The status of a reactive insight.
    member status : (AWS::DevOpsGuru::InsightStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::InsightStatus

    member insight_time_range : AWS::DevOpsGuru::InsightTimeRange, "InsightTimeRange"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # A collection of the names of Amazon Web Services services.
    member service_collection : AWS::DevOpsGuru::ServiceCollection, "ServiceCollection"

    # The Amazon Resource Names (ARNs) 	of the Amazon Web Services resources
    # that generated this insight.
    member associated_resource_arns : ::Array(::String), "AssociatedResourceArns"

    define_shape_methods
  end

  # Information about a reactive insight. This object is returned by
  # 				`DescribeInsight`.
  class ReactiveOrganizationInsightSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the insight summary.
    member id : ::String, "Id"

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    # The ID of the organizational unit.
    member organizational_unit_id : ::String, "OrganizationalUnitId"

    # The name of the insight summary.
    member name : ::String, "Name"

    # An array of severity values used to search for insights. 			For more
    # information, see 	[Understanding 	insight
    # severities](https://docs.aws.amazon.com/devops-guru/latest/userguide/working-with-insights.html#understanding-insights-severities)
    # in the *Amazon DevOps Guru User Guide*.
    member severity : (AWS::DevOpsGuru::InsightSeverity | ::String), "Severity", converter: AWS::DevOpsGuru::Converters::InsightSeverity

    # An array of status values used to search for insights.
    member status : (AWS::DevOpsGuru::InsightStatus | ::String), "Status", converter: AWS::DevOpsGuru::Converters::InsightStatus

    member insight_time_range : AWS::DevOpsGuru::InsightTimeRange, "InsightTimeRange"

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    member service_collection : AWS::DevOpsGuru::ServiceCollection, "ServiceCollection"

    define_shape_methods
  end

  # Recommendation information to help you remediate detected anomalous
  # behavior that 			generated an insight.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the problem.
    member description : ::String, "Description"

    # A hyperlink to information to help you address the problem.
    member link : ::String, "Link"

    # The name of the recommendation.
    member name : ::String, "Name"

    # The reason DevOps Guru flagged the anomalous behavior as a problem.
    member reason : ::String, "Reason"

    # Events that are related to the problem. Use these events to learn more
    # about what's 			happening and to help address the issue.
    member related_events : ::Array(AWS::DevOpsGuru::RecommendationRelatedEvent), "RelatedEvents"

    # Anomalies that are related to the problem. Use these Anomalies to
    # learn more about 			what's happening and to help address the issue.
    member related_anomalies : ::Array(AWS::DevOpsGuru::RecommendationRelatedAnomaly), "RelatedAnomalies"

    # The category type of the recommendation.
    member category : ::String, "Category"

    define_shape_methods
  end

  # Information about an anomaly that is related to a recommendation.
  class RecommendationRelatedAnomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that represent resources in which DevOps Guru
    # detected anomalous 			behavior. Each object contains the name and type
    # of the resource.
    member resources : ::Array(AWS::DevOpsGuru::RecommendationRelatedAnomalyResource), "Resources"

    # Information about where the anomalous behavior related the
    # recommendation was found. 			For example, details in Amazon CloudWatch
    # metrics.
    member source_details : ::Array(AWS::DevOpsGuru::RecommendationRelatedAnomalySourceDetail), "SourceDetails"

    # The ID of an anomaly that generated the insight with this
    # recommendation.
    member anomaly_id : ::String, "AnomalyId"

    define_shape_methods
  end

  # Information about a resource in which DevOps Guru detected anomalous
  # behavior.
  class RecommendationRelatedAnomalyResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource.
    member name : ::String, "Name"

    # The type of the resource. Resource types take the same form that is
    # used by Amazon Web Services CloudFormation 			resource type
    # identifiers, `service-provider::service-name::data-type-name`. 			For
    # example, `AWS::RDS::DBCluster`. For more information, see [Amazon Web
    # Services 				resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *Amazon Web Services CloudFormation User 				Guide*.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  # Contains an array of
  # `RecommendationRelatedCloudWatchMetricsSourceDetail` 			objects that
  # contain the name and namespace of an Amazon CloudWatch metric.
  class RecommendationRelatedAnomalySourceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `CloudWatchMetricsDetail` objects that contains
    # information 			about the analyzed metrics that displayed anomalous
    # behavior.
    member cloud_watch_metrics : ::Array(AWS::DevOpsGuru::RecommendationRelatedCloudWatchMetricsSourceDetail), "CloudWatchMetrics"

    define_shape_methods
  end

  # Information about an Amazon CloudWatch metric that is analyzed by DevOps
  # Guru. It is one of many 			analyzed metrics that are used to generate
  # insights.
  class RecommendationRelatedCloudWatchMetricsSourceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudWatch metric.
    member metric_name : ::String, "MetricName"

    # The namespace of the CloudWatch metric. A namespace is a container for
    # CloudWatch metrics.
    member namespace : ::String, "Namespace"

    define_shape_methods
  end

  # Information about an event that is related to a recommendation.
  class RecommendationRelatedEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the event. This corresponds to the `Name` field in an
    # 				`Event` object.
    member name : ::String, "Name"

    # A `ResourceCollection` object that contains arrays of the names of
    # Amazon Web Services 			CloudFormation stacks. You can specify up to
    # 500 Amazon Web Services CloudFormation stacks.
    member resources : ::Array(AWS::DevOpsGuru::RecommendationRelatedEventResource), "Resources"

    define_shape_methods
  end

  # Information about an Amazon Web Services resource that emitted and event
  # that is related to a 			recommendation in an insight.
  class RecommendationRelatedEventResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource that emitted the event. This corresponds to
    # the 				`Name` field in an `EventResource` object.
    member name : ::String, "Name"

    # The type of the resource that emitted the event. This corresponds to
    # the 				`Type` field in an `EventResource` object.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  class RemoveNotificationChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the notification channel to be removed.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class RemoveNotificationChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A collection of Amazon Web Services resources supported by DevOps Guru.
  # 			The two types of Amazon Web Services resource collections supported
  # are Amazon Web Services CloudFormation stacks and Amazon Web Services
  # resources that contain the same Amazon Web Services tag. DevOps Guru can
  # be configured to analyze 	the Amazon Web Services resources that are
  # defined in the stacks or that are tagged using the same tag *key*. You
  # can specify up to 500 Amazon Web Services CloudFormation stacks.
  class ResourceCollection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of the names of Amazon Web Services CloudFormation stacks.
    # The stacks define Amazon Web Services resources that 			DevOps Guru
    # analyzes. You can specify up to 500 Amazon Web Services CloudFormation
    # stacks.
    member cloud_formation : AWS::DevOpsGuru::CloudFormationCollection, "CloudFormation"

    # The Amazon Web Services tags that are used by resources in the
    # resource collection.
    #
    # Tags help you identify and organize your Amazon Web Services
    # resources. Many Amazon Web Services services support 		tagging, so you
    # can assign the same tag to resources from different services to
    # indicate 		that the resources are related. For example, you can assign
    # the same tag to an Amazon DynamoDB 		table resource that you assign to
    # an Lambda function. For more information about 		using tags, see the
    # [Tagging 			best
    # practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html)
    # whitepaper.
    #
    # Each Amazon Web Services tag has two parts.
    #
    # - A tag *key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag *keys* are case-sensitive.
    # - An optional field known as a tag *value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   *value* is the same as using an empty string. Like tag *keys*, tag
    #   *values* are case-sensitive.
    #
    # Together these are known as *key*-*value* pairs.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member tags : ::Array(AWS::DevOpsGuru::TagCollection), "Tags"

    define_shape_methods
  end

  # Information about a filter used to specify which Amazon Web Services
  # resources are analyzed for 			anomalous behavior by DevOps Guru.
  class ResourceCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about Amazon Web Services CloudFormation stacks. You can
    # use up to 500 			stacks to specify which Amazon Web Services resources
    # in your account to analyze. For more 			information, see
    # [Stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
    # in the 				*Amazon Web Services CloudFormation User Guide*.
    member cloud_formation : AWS::DevOpsGuru::CloudFormationCollectionFilter, "CloudFormation"

    # The Amazon Web Services tags used to filter the resources in the
    # resource collection.
    #
    # Tags help you identify and organize your Amazon Web Services
    # resources. Many Amazon Web Services services support 		tagging, so you
    # can assign the same tag to resources from different services to
    # indicate 		that the resources are related. For example, you can assign
    # the same tag to an Amazon DynamoDB 		table resource that you assign to
    # an Lambda function. For more information about 		using tags, see the
    # [Tagging 			best
    # practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html)
    # whitepaper.
    #
    # Each Amazon Web Services tag has two parts.
    #
    # - A tag *key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag *keys* are case-sensitive.
    # - An optional field known as a tag *value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   *value* is the same as using an empty string. Like tag *keys*, tag
    #   *values* are case-sensitive.
    #
    # Together these are known as *key*-*value* pairs.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member tags : ::Array(AWS::DevOpsGuru::TagCollectionFilter), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::ResourceCollectionType, ResourceCollectionType,
    {AwsCloudFormation, "AWS_CLOUD_FORMATION", ""},
    {AwsService, "AWS_SERVICE", ""},
    {AwsTags, "AWS_TAGS", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The ID of the Amazon Web Services resource that could not be found.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of the Amazon Web Services resource that could not be found.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # A requested resource could not be found
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::ResourcePermission, ResourcePermission,
    {FullPermission, "FULL_PERMISSION", ""},
    {MissingPermission, "MISSING_PERMISSION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::ResourceTypeFilter, ResourceTypeFilter,
    {LogGroups, "LOG_GROUPS", ""},
    {CloudfrontDistribution, "CLOUDFRONT_DISTRIBUTION", ""},
    {DynamodbTable, "DYNAMODB_TABLE", ""},
    {Ec2NatGateway, "EC2_NAT_GATEWAY", ""},
    {EcsCluster, "ECS_CLUSTER", ""},
    {EcsService, "ECS_SERVICE", ""},
    {EksCluster, "EKS_CLUSTER", ""},
    {ElasticBeanstalkEnvironment, "ELASTIC_BEANSTALK_ENVIRONMENT", ""},
    {ElasticLoadBalancerLoadBalancer, "ELASTIC_LOAD_BALANCER_LOAD_BALANCER", ""},
    {ElasticLoadBalancingV2LoadBalancer, "ELASTIC_LOAD_BALANCING_V2_LOAD_BALANCER", ""},
    {ElasticLoadBalancingV2TargetGroup, "ELASTIC_LOAD_BALANCING_V2_TARGET_GROUP", ""},
    {ElasticacheCacheCluster, "ELASTICACHE_CACHE_CLUSTER", ""},
    {ElasticsearchDomain, "ELASTICSEARCH_DOMAIN", ""},
    {KinesisStream, "KINESIS_STREAM", ""},
    {LambdaFunction, "LAMBDA_FUNCTION", ""},
    {OpenSearchServiceDomain, "OPEN_SEARCH_SERVICE_DOMAIN", ""},
    {RdsDbInstance, "RDS_DB_INSTANCE", ""},
    {RdsDbCluster, "RDS_DB_CLUSTER", ""},
    {RedshiftCluster, "REDSHIFT_CLUSTER", ""},
    {Route53HostedZone, "ROUTE53_HOSTED_ZONE", ""},
    {Route53HealthCheck, "ROUTE53_HEALTH_CHECK", ""},
    {S3Bucket, "S3_BUCKET", ""},
    {SagemakerEndpoint, "SAGEMAKER_ENDPOINT", ""},
    {SnsTopic, "SNS_TOPIC", ""},
    {SqsQueue, "SQS_QUEUE", ""},
    {StepFunctionsActivity, "STEP_FUNCTIONS_ACTIVITY", ""},
    {StepFunctionsStateMachine, "STEP_FUNCTIONS_STATE_MACHINE", ""},
  )

  # Specifies values used to filter responses when searching for insights.
  # 			You can use a `ResourceCollection`, `ServiceCollection`, array of
  # severities, and an array of status values. 			Each filter type contains
  # one or more values to search for. If you specify multiple filter types,
  # 			the filter types are joined with an `AND`, and the request returns
  # only results that match all of the specified filters.
  class SearchInsightsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of severity values used to search for insights.
    member severities : ::Array((AWS::DevOpsGuru::InsightSeverity | ::String)), "Severities", converter: ::JSON::ArrayConverter(AWS::DevOpsGuru::Converters::InsightSeverity)

    # An array of status values used to search for insights.
    member statuses : ::Array((AWS::DevOpsGuru::InsightStatus | ::String)), "Statuses", converter: ::JSON::ArrayConverter(AWS::DevOpsGuru::Converters::InsightStatus)

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    # A collection of the names of Amazon Web Services services.
    member service_collection : AWS::DevOpsGuru::ServiceCollection, "ServiceCollection"

    define_shape_methods
  end

  class SearchInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time range passed in. Returned insights occurred
    # after this time.
    member start_time_range : AWS::DevOpsGuru::StartTimeRange, "StartTimeRange", required: true

    # A `SearchInsightsFilters` object that is used to set the severity and
    # 			status filters on your insight search.
    member filters : AWS::DevOpsGuru::SearchInsightsFilters, "Filters"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The type of insights you are searching for (`REACTIVE` or
    # 				`PROACTIVE`).
    member type_ : (AWS::DevOpsGuru::InsightType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::InsightType, required: true

    define_shape_methods
  end

  class SearchInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned proactive insights.
    member proactive_insights : ::Array(AWS::DevOpsGuru::ProactiveInsightSummary), "ProactiveInsights"

    # The returned reactive insights.
    member reactive_insights : ::Array(AWS::DevOpsGuru::ReactiveInsightSummary), "ReactiveInsights"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Filters you can use to specify which events are returned when
  # `ListEvents` 			is called.
  class SearchOrganizationInsightsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of severity values used to search for insights.
    member severities : ::Array((AWS::DevOpsGuru::InsightSeverity | ::String)), "Severities", converter: ::JSON::ArrayConverter(AWS::DevOpsGuru::Converters::InsightSeverity)

    # An array of status values used to search for insights.
    member statuses : ::Array((AWS::DevOpsGuru::InsightStatus | ::String)), "Statuses", converter: ::JSON::ArrayConverter(AWS::DevOpsGuru::Converters::InsightStatus)

    member resource_collection : AWS::DevOpsGuru::ResourceCollection, "ResourceCollection"

    member service_collection : AWS::DevOpsGuru::ServiceCollection, "ServiceCollection"

    define_shape_methods
  end

  class SearchOrganizationInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Amazon Web Services account.
    member account_ids : ::Array(::String), "AccountIds", required: true

    # **Required.**
    member start_time_range : AWS::DevOpsGuru::StartTimeRange, "StartTimeRange", required: true

    # A `SearchOrganizationInsightsFilters` object that is used to set the
    # 			severity and status filters on your insight search.
    member filters : AWS::DevOpsGuru::SearchOrganizationInsightsFilters, "Filters"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The type of insights you are searching for (`REACTIVE` or
    # 				`PROACTIVE`).
    member type_ : (AWS::DevOpsGuru::InsightType | ::String), "Type", converter: AWS::DevOpsGuru::Converters::InsightType, required: true

    define_shape_methods
  end

  class SearchOrganizationInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An integer that specifies the number of open proactive insights in
    # your Amazon Web Services 			account.
    member proactive_insights : ::Array(AWS::DevOpsGuru::ProactiveInsightSummary), "ProactiveInsights"

    # An integer that specifies the number of open reactive insights in your
    # Amazon Web Services 			account.
    member reactive_insights : ::Array(AWS::DevOpsGuru::ReactiveInsightSummary), "ReactiveInsights"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::ServerSideEncryptionType, ServerSideEncryptionType,
    {CustomerManagedKey, "CUSTOMER_MANAGED_KEY", ""},
    {AwsOwnedKmsKey, "AWS_OWNED_KMS_KEY", ""},
  )

  # A collection of the names of Amazon Web Services services.
  class ServiceCollection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of strings that each specifies the name of an Amazon Web
    # Services service.
    member service_names : ::Array((AWS::DevOpsGuru::ServiceName | ::String)), "ServiceNames", converter: ::JSON::ArrayConverter(AWS::DevOpsGuru::Converters::ServiceName)

    define_shape_methods
  end

  # Represents the health of an Amazon Web Services service.
  class ServiceHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services service.
    member service_name : (AWS::DevOpsGuru::ServiceName | ::String), "ServiceName", converter: AWS::DevOpsGuru::Converters::ServiceName

    # Represents the health of an Amazon Web Services service. This is a
    # `ServiceInsightHealth` 			that contains the number of open proactive
    # and reactive insights for this 			service.
    member insight : AWS::DevOpsGuru::ServiceInsightHealth, "Insight"

    # Number of resources that DevOps Guru is monitoring in an analyzed
    # Amazon Web Services service.
    member analyzed_resource_count : ::Int64, "AnalyzedResourceCount"

    define_shape_methods
  end

  # Contains the number of open proactive and reactive insights in an
  # analyzed Amazon Web Services 			service.
  class ServiceInsightHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of open proactive insights in the Amazon Web Services
    # service
    member open_proactive_insights : ::Int32, "OpenProactiveInsights", default: 0

    # The number of open reactive insights in the Amazon Web Services
    # service
    member open_reactive_insights : ::Int32, "OpenReactiveInsights", default: 0

    define_shape_methods
  end

  # Information about the integration of DevOps Guru with another Amazon Web
  # Services service, such as 			Amazon Web Services Systems Manager.
  class ServiceIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about whether DevOps Guru is configured to create an
    # OpsItem in Amazon Web Services Systems Manager 			OpsCenter for each
    # created insight.
    member ops_center : AWS::DevOpsGuru::OpsCenterIntegration, "OpsCenter"

    # Information about whether DevOps Guru is configured to perform log
    # anomaly detection on Amazon CloudWatch log groups.
    member logs_anomaly_detection : AWS::DevOpsGuru::LogsAnomalyDetectionIntegration, "LogsAnomalyDetection"

    # Information about whether DevOps Guru is configured to encrypt
    # server-side data using KMS.
    member kms_server_side_encryption : AWS::DevOpsGuru::KMSServerSideEncryptionIntegration, "KMSServerSideEncryption"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::ServiceName, ServiceName,
    {ApiGateway, "API_GATEWAY", ""},
    {ApplicationElb, "APPLICATION_ELB", ""},
    {AutoScalingGroup, "AUTO_SCALING_GROUP", ""},
    {CloudFront, "CLOUD_FRONT", ""},
    {DynamoDb, "DYNAMO_DB", ""},
    {Ec2, "EC2", ""},
    {Ecs, "ECS", ""},
    {Eks, "EKS", ""},
    {ElasticBeanstalk, "ELASTIC_BEANSTALK", ""},
    {ElastiCache, "ELASTI_CACHE", ""},
    {Elb, "ELB", ""},
    {Es, "ES", ""},
    {Kinesis, "KINESIS", ""},
    {Lambda, "LAMBDA", ""},
    {NatGateway, "NAT_GATEWAY", ""},
    {NetworkElb, "NETWORK_ELB", ""},
    {Rds, "RDS", ""},
    {Redshift, "REDSHIFT", ""},
    {Route53, "ROUTE_53", ""},
    {S3, "S3", ""},
    {SageMaker, "SAGE_MAKER", ""},
    {Sns, "SNS", ""},
    {Sqs, "SQS", ""},
    {StepFunctions, "STEP_FUNCTIONS", ""},
    {Swf, "SWF", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request contains a value that exceeds a maximum quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # An object that contains information about the estimated monthly cost to
  # analyze an 			Amazon Web Services resource. For more information, 			see
  # [Estimate your 			Amazon DevOps Guru
  # costs](https://docs.aws.amazon.com/devops-guru/latest/userguide/cost-estimate.html)
  # and 			[Amazon DevOps Guru
  # pricing](http://aws.amazon.com/devops-guru/pricing/).
  class ServiceResourceCost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the Amazon Web Services resource.
    member type_ : ::String, "Type"

    # The state of the resource. The resource is `ACTIVE` if it produces
    # metrics, 			events, or logs within an hour, otherwise it is
    # `INACTIVE`. You pay for the 			number of active Amazon Web Services
    # resource hours analyzed for each resource. Inactive resources are
    # 			not charged.
    member state : (AWS::DevOpsGuru::CostEstimationServiceResourceState | ::String), "State", converter: AWS::DevOpsGuru::Converters::CostEstimationServiceResourceState

    # The number of active resources analyzed for this service to create a
    # monthly cost 			estimate.
    member count : ::Int32, "Count", default: 0

    # The price per hour to analyze the resources in the service. 			For
    # more information, 			see [Estimate your 			Amazon DevOps Guru
    # costs](https://docs.aws.amazon.com/devops-guru/latest/userguide/cost-estimate.html)
    # and 			[Amazon DevOps Guru
    # pricing](http://aws.amazon.com/devops-guru/pricing/).
    member unit_cost : ::Float64, "UnitCost", default: 0.0, converter: AWS::JSON::Float64Converter

    # The total estimated monthly cost to analyze the active resources for
    # this 			resource.
    member cost : ::Float64, "Cost", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Contains the Amazon Resource Name (ARN) of an Amazon Simple Notification
  # Service topic.
  #
  # If you use an Amazon SNS topic in another account, you must attach a
  # policy to it that grants DevOps Guru permission 				to send it
  # notifications. DevOps Guru adds the required policy on your behalf to
  # send notifications using Amazon SNS in your account. DevOps Guru only
  # supports standard SNS topics. 				For more information, see [Permissions
  # 				for Amazon SNS
  # topics](https://docs.aws.amazon.com/devops-guru/latest/userguide/sns-required-permissions.html).
  #
  # If you use an Amazon SNS topic that is encrypted by an Amazon Web
  # Services Key Management Service customer-managed key (CMK), then you
  # must add permissions 				to the CMK. For more information, see
  # [Permissions for 				Amazon Web Services KMS–encrypted Amazon SNS
  # topics](https://docs.aws.amazon.com/devops-guru/latest/userguide/sns-kms-permissions.html).
  class SnsChannelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of an Amazon Simple Notification
    # Service topic.
    member topic_arn : ::String, "TopicArn"

    define_shape_methods
  end

  class StartCostEstimationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The collection of Amazon Web Services resources used to create a
    # monthly DevOps Guru cost estimate.
    member resource_collection : AWS::DevOpsGuru::CostEstimationResourceCollectionFilter, "ResourceCollection", required: true

    # The idempotency token used to identify each cost estimate request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartCostEstimationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A time range used to specify when the behavior of an insight or anomaly
  # started.
  class StartTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start time of the time range.
    member from_time : ::Time, "FromTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the time range.
    member to_time : ::Time, "ToTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A collection of Amazon Web Services tags.
  #
  # Tags help you identify and organize your Amazon Web Services resources.
  # Many Amazon Web Services services support 		tagging, so you can assign
  # the same tag to resources from different services to indicate 		that the
  # resources are related. For example, you can assign the same tag to an
  # Amazon DynamoDB 		table resource that you assign to an Lambda function.
  # For more information about 		using tags, see the [Tagging 			best
  # practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html)
  # whitepaper.
  #
  # Each Amazon Web Services tag has two parts.
  #
  # - A tag *key* (for example, `CostCenter`, `Environment`, `Project`, or
  #   `Secret`). Tag *keys* are case-sensitive.
  # - An optional field known as a tag *value* (for example, `111122223333`,
  #   `Production`, or a team name). Omitting the tag *value* is the same as
  #   using an empty string. Like tag *keys*, tag *values* are
  #   case-sensitive.
  #
  # Together these are known as *key*-*value* pairs.
  #
  # **Important:**
  #
  # The string used for a *key* in a tag that you use to define your
  # resource coverage must begin with the 			prefix `Devops-guru-`. The tag
  # *key* might be 			`DevOps-Guru-deployment-application` or
  # 			`devops-guru-rds-application`. When you create a *key*, the case of
  # characters in the *key* can be whatever you choose. After you create a
  # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
  # 			*key* named `devops-guru-rds` and a *key* named 			`DevOps-Guru-RDS`,
  # and these act as two different *keys*. Possible *key*/*value* pairs in
  # your 			application might be `Devops-Guru-production-application/RDS` or
  # 			`Devops-Guru-production-application/containers`.
  class TagCollection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Web Services tag *key* that is used to identify the Amazon
    # Web Services resources that 	DevOps Guru analyzes. All Amazon Web
    # Services resources in your account and Region tagged with this *key*
    # make up your DevOps Guru application and analysis boundary.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member app_boundary_key : ::String, "AppBoundaryKey", required: true

    # **Required.**
    # The values in an Amazon Web Services tag collection.
    #
    # The tag's *value* is an optional field used to associate a string with
    # 					the tag *key* (for example, `111122223333`, `Production`, or a
    # team 				name). The *key* and *value* are the tag's *key* pair.
    # 				Omitting the tag *value* is the same as using an empty 				string.
    # Like tag *keys*, tag *values* are 				case-sensitive. You can specify
    # a maximum of 256 characters for a tag value.
    member tag_values : ::Array(::String), "TagValues", required: true

    define_shape_methods
  end

  # A collection of Amazon Web Services tags used to filter insights. This
  # is used to return insights 			generated from only resources that contain
  # the tags in the tag collection.
  class TagCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An Amazon Web Services tag *key* that is used to identify the Amazon
    # Web Services resources that 	DevOps Guru analyzes. All Amazon Web
    # Services resources in your account and Region tagged with this *key*
    # make up your DevOps Guru application and analysis boundary.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member app_boundary_key : ::String, "AppBoundaryKey", required: true

    # **Required.**
    # The values in an Amazon Web Services tag collection.
    #
    # The tag's *value* is an optional field used to associate a string with
    # 					the tag *key* (for example, `111122223333`, `Production`, or a
    # team 				name). The *key* and *value* are the tag's *key* pair.
    # 				Omitting the tag *value* is the same as using an empty 				string.
    # Like tag *keys*, tag *values* are 				case-sensitive. You can specify
    # a maximum of 256 characters for a tag value.
    member tag_values : ::Array(::String), "TagValues", required: true

    define_shape_methods
  end

  # Information about a collection of Amazon Web Services resources that are
  # identified by an Amazon Web Services tag. 			This collection of
  # resources is used to create a monthly cost estimate for DevOps Guru to
  # 			analyze Amazon Web Services resources. The maximum number of tags you
  # can specify for a cost estimate 			is one. The estimate created is for
  # the cost to analyze the Amazon Web Services resources defined by 			the
  # tag. For more information, see
  # [Stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
  # in the 				*Amazon Web Services CloudFormation User Guide*.
  class TagCostEstimationResourceCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Web Services tag *key* that is used to identify the Amazon
    # Web Services resources that 	DevOps Guru analyzes. All Amazon Web
    # Services resources in your account and Region tagged with this *key*
    # make up your DevOps Guru application and analysis boundary.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member app_boundary_key : ::String, "AppBoundaryKey", required: true

    # **Required.**
    # The values in an Amazon Web Services tag collection.
    #
    # The tag's *value* is an optional field used to associate a string with
    # 					the tag *key* (for example, `111122223333`, `Production`, or a
    # team 				name). The *key* and *value* are the tag's *key* pair.
    # 				Omitting the tag *value* is the same as using an empty 				string.
    # Like tag *keys*, tag *values* are 				case-sensitive. You can specify
    # a maximum of 256 characters for a tag value.
    member tag_values : ::Array(::String), "TagValues", required: true

    define_shape_methods
  end

  # Information about the health of Amazon Web Services resources in your
  # account that are specified by 			an Amazon Web Services tag *key*.
  class TagHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Web Services tag *key* that is used to identify the Amazon
    # Web Services resources that 	DevOps Guru analyzes. All Amazon Web
    # Services resources in your account and Region tagged with this *key*
    # make up your DevOps Guru application and analysis boundary.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member app_boundary_key : ::String, "AppBoundaryKey"

    # The value in an Amazon Web Services tag.
    #
    # The tag's *value* is an optional field used to associate a string with
    # 					the tag *key* (for example, `111122223333`, `Production`, or a
    # team 				name). The *key* and *value* are the tag's *key* pair.
    # 				Omitting the tag *value* is the same as using an empty 				string.
    # Like tag *keys*, tag *values* are 				case-sensitive. You can specify
    # a maximum of 256 characters for a tag value.
    member tag_value : ::String, "TagValue"

    # Information about the health of the Amazon Web Services resources in
    # your account that are specified 			by an Amazon Web Services tag,
    # including the number of open proactive, open reactive insights, and
    # the 			Mean Time to Recover (MTTR) of closed insights.
    member insight : AWS::DevOpsGuru::InsightHealth, "Insight"

    # Number of resources that DevOps Guru is monitoring in your account
    # that are specified by an Amazon Web Services tag.
    member analyzed_resource_count : ::Int64, "AnalyzedResourceCount"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # The code of the quota that was exceeded, causing the throttling
    # exception.
    member quota_code : ::String, "QuotaCode"

    # The code of the service that caused the throttling exception.
    member service_code : ::String, "ServiceCode"

    # The number of seconds after which the action that caused the
    # throttling exception can 			be retried.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to a request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message", http: true
  end

  # A pair that contains metric values at the respective timestamp.
  class TimestampMetricValuePair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `Timestamp` that specifies the time the event occurred.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # Value of the anomalous metric data point at respective Timestamp.
    member metric_value : ::Float64, "MetricValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Contains the names of Amazon Web Services CloudFormation stacks used to
  # update a collection of stacks. 			You can specify up to 500 Amazon Web
  # Services CloudFormation stacks.
  class UpdateCloudFormationCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of the names of the Amazon Web Services CloudFormation stacks
    # to update. You can specify up to 500 Amazon Web Services
    # CloudFormation stacks.
    member stack_names : ::Array(::String), "StackNames"

    define_shape_methods
  end

  class UpdateEventSourcesConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration information about the integration of DevOps Guru as the
    # Consumer via 			EventBridge with another AWS Service.
    member event_sources : AWS::DevOpsGuru::EventSourcesConfig, "EventSources"

    define_shape_methods
  end

  class UpdateEventSourcesConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::UpdateResourceCollectionAction, UpdateResourceCollectionAction,
    {Add, "ADD", ""},
    {Remove, "REMOVE", ""},
  )

  # Contains information used to update a collection of Amazon Web Services
  # resources.
  class UpdateResourceCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A collection of Amazon Web Services CloudFormation stacks. You can
    # specify up to 500 Amazon Web Services CloudFormation stacks.
    member cloud_formation : AWS::DevOpsGuru::UpdateCloudFormationCollectionFilter, "CloudFormation"

    # The updated Amazon Web Services tags used to filter the resources in
    # the resource collection.
    #
    # Tags help you identify and organize your Amazon Web Services
    # resources. Many Amazon Web Services services support 		tagging, so you
    # can assign the same tag to resources from different services to
    # indicate 		that the resources are related. For example, you can assign
    # the same tag to an Amazon DynamoDB 		table resource that you assign to
    # an Lambda function. For more information about 		using tags, see the
    # [Tagging 			best
    # practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html)
    # whitepaper.
    #
    # Each Amazon Web Services tag has two parts.
    #
    # - A tag *key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag *keys* are case-sensitive.
    # - An optional field known as a tag *value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   *value* is the same as using an empty string. Like tag *keys*, tag
    #   *values* are case-sensitive.
    #
    # Together these are known as *key*-*value* pairs.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member tags : ::Array(AWS::DevOpsGuru::UpdateTagCollectionFilter), "Tags"

    define_shape_methods
  end

  class UpdateResourceCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies if the resource collection in the request is added or
    # deleted to the 			resource collection.
    member action : (AWS::DevOpsGuru::UpdateResourceCollectionAction | ::String), "Action", converter: AWS::DevOpsGuru::Converters::UpdateResourceCollectionAction, required: true

    # **Required.**
    member resource_collection : AWS::DevOpsGuru::UpdateResourceCollectionFilter, "ResourceCollection", required: true

    define_shape_methods
  end

  class UpdateResourceCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about updating the integration status of an Amazon Web
  # Services service, such as 			Amazon Web Services Systems Manager, with
  # DevOps Guru.
  class UpdateServiceIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member ops_center : AWS::DevOpsGuru::OpsCenterIntegrationConfig, "OpsCenter"

    # Information about whether DevOps Guru is configured to perform log
    # anomaly detection on Amazon CloudWatch log groups.
    member logs_anomaly_detection : AWS::DevOpsGuru::LogsAnomalyDetectionIntegrationConfig, "LogsAnomalyDetection"

    # Information about whether DevOps Guru is configured to encrypt
    # server-side data using KMS.
    member kms_server_side_encryption : AWS::DevOpsGuru::KMSServerSideEncryptionIntegrationConfig, "KMSServerSideEncryption"

    define_shape_methods
  end

  class UpdateServiceIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An `IntegratedServiceConfig` object used to specify the integrated
    # service 			you want to update, and whether you want to update it to
    # enabled or disabled.
    member service_integration : AWS::DevOpsGuru::UpdateServiceIntegrationConfig, "ServiceIntegration", required: true

    define_shape_methods
  end

  class UpdateServiceIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A new collection of Amazon Web Services resources that are defined by an
  # Amazon Web Services tag or tag 			*key*/*value* pair.
  class UpdateTagCollectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Web Services tag *key* that is used to identify the Amazon
    # Web Services resources that 	DevOps Guru analyzes. All Amazon Web
    # Services resources in your account and Region tagged with this *key*
    # make up your DevOps Guru application and analysis boundary.
    #
    # **Important:**
    #
    # The string used for a *key* in a tag that you use to define your
    # resource coverage must begin with the 			prefix `Devops-guru-`. The
    # tag *key* might be 			`DevOps-Guru-deployment-application` or
    # 			`devops-guru-rds-application`. When you create a *key*, the case of
    # characters in the *key* can be whatever you choose. After you create a
    # *key*, it is case-sensitive. 			 For example, DevOps Guru works with a
    # 			*key* named `devops-guru-rds` and a *key* named
    # 			`DevOps-Guru-RDS`, and these act as two different *keys*. Possible
    # *key*/*value* pairs in your 			application might be
    # `Devops-Guru-production-application/RDS` or
    # 			`Devops-Guru-production-application/containers`.
    member app_boundary_key : ::String, "AppBoundaryKey", required: true

    # **Required.**
    # The values in an Amazon Web Services tag collection.
    #
    # The tag's *value* is an optional field used to associate a string with
    # 					the tag *key* (for example, `111122223333`, `Production`, or a
    # team 				name). The *key* and *value* are the tag's *key* pair.
    # 				Omitting the tag *value* is the same as using an empty 				string.
    # Like tag *keys*, tag *values* are 				case-sensitive. You can specify
    # a maximum of 256 characters for a tag value.
    member tag_values : ::Array(::String), "TagValues", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the validation exception.
    member message : ::String, "Message"

    # The reason the validation exception was thrown.
    member reason : (AWS::DevOpsGuru::ValidationExceptionReason | ::String), "Reason", converter: AWS::DevOpsGuru::Converters::ValidationExceptionReason

    member fields : ::Array(AWS::DevOpsGuru::ValidationExceptionField), "Fields"

    define_shape_methods
  end

  # Contains information about data passed in to a field during a request
  # that is not 			valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # The field associated with the validation exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field.
    member name : ::String, "Name", required: true

    # **Required.**
    # The message associated with the validation exception with information
    # to help 			determine its cause.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsGuru::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
    {InvalidParameterCombination, "INVALID_PARAMETER_COMBINATION", ""},
    {ParameterInconsistentWithServiceState, "PARAMETER_INCONSISTENT_WITH_SERVICE_STATE", ""},
  )
end
