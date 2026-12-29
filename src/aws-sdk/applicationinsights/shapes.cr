require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ApplicationInsights
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # User does not have permissions to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  class AddWorkloadRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # **Required.**
    # The configuration settings of the workload. The value is the escaped
    # JSON of the configuration.
    member workload_configuration : AWS::ApplicationInsights::WorkloadConfiguration, "WorkloadConfiguration", required: true

    define_shape_methods
  end

  class AddWorkloadResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the workload.
    member workload_id : ::String, "WorkloadId"

    # The configuration settings of the workload. The value is the escaped
    # JSON of the configuration.
    member workload_configuration : AWS::ApplicationInsights::WorkloadConfiguration, "WorkloadConfiguration"

    define_shape_methods
  end

  # Describes a standalone resource or similarly grouped resources that the
  # application is made up of.
  class ApplicationComponent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the component.
    member component_name : ::String, "ComponentName"

    # If logging is supported for the resource type, indicates whether the
    # component has configured logs to be monitored.
    member component_remarks : ::String, "ComponentRemarks"

    # The resource type. Supported resource types include EC2 instances,
    # Auto Scaling group, Classic ELB, Application ELB, and SQS Queue.
    member resource_type : ::String, "ResourceType"

    # The operating system of the component.
    member os_type : (AWS::ApplicationInsights::OsType | ::String), "OsType", converter: AWS::ApplicationInsights::Converters::OsType

    # The stack tier of the application component.
    member tier : (AWS::ApplicationInsights::Tier | ::String), "Tier", converter: AWS::ApplicationInsights::Converters::Tier

    # Indicates whether the application component is monitored.
    member monitor : ::Bool, "Monitor"

    # Workloads detected in the application component.
    member detected_workload : ::Hash((AWS::ApplicationInsights::Tier | ::String), ::Hash(::String, ::String)), "DetectedWorkload", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ApplicationInsights::Tier, AWS::JSON::IdentityConverter(::Hash(::String, ::String)))

    define_shape_methods
  end

  # Describes the status of the application.
  class ApplicationInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account ID for the owner of the application.
    member account_id : ::String, "AccountId"

    # The name of the resource group used for the application.
    member resource_group_name : ::String, "ResourceGroupName"

    # The lifecycle of the application.
    member life_cycle : ::String, "LifeCycle"

    # The SNS topic provided to Application Insights that is associated to
    # the created opsItems to receive SNS notifications for opsItem updates.
    member ops_item_sns_topic_arn : ::String, "OpsItemSNSTopicArn"

    # The SNS topic ARN that is associated with SNS notifications for
    # updates or issues.
    member sns_notification_arn : ::String, "SNSNotificationArn"

    # Indicates whether Application Insights will create opsItems for any
    # problem detected by Application Insights for an application.
    member ops_center_enabled : ::Bool, "OpsCenterEnabled"

    # Indicates whether Application Insights can listen to CloudWatch events
    # for the application resources, such as `instance terminated`, `failed
    # deployment`, and others.
    member cwe_monitor_enabled : ::Bool, "CWEMonitorEnabled"

    # The issues on the user side that block Application Insights from
    # successfully monitoring an application. Example remarks include:
    #
    # - “Configuring application, detected 1 Errors, 3 Warnings”
    # - “Configuring application, detected 1 Unconfigured Components”
    member remarks : ::String, "Remarks"

    # Indicates whether auto-configuration is turned on for this
    # application.
    member auto_config_enabled : ::Bool, "AutoConfigEnabled"

    # The method used by Application Insights to onboard your resources.
    member discovery_type : (AWS::ApplicationInsights::DiscoveryType | ::String), "DiscoveryType", converter: AWS::ApplicationInsights::Converters::DiscoveryType

    # If set to true, the managed policies for SSM and CW will be attached
    # to the instance roles if they are missing.
    member attach_missing_permission : ::Bool, "AttachMissingPermission"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is not understood by the server.
  class BadRequestException < ServiceError
    cbor_error BadRequestExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::CloudWatchEventSource, CloudWatchEventSource,
    {Ec2, "EC2", ""},
    {CodeDeploy, "CODE_DEPLOY", ""},
    {Health, "HEALTH", ""},
    {Rds, "RDS", ""},
  )

  # The event information.
  class ConfigurationEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the resource group of the application to which the
    # configuration event belongs.
    member resource_group_name : ::String, "ResourceGroupName"

    # The Amazon Web Services account ID for the owner of the application to
    # which the configuration event belongs.
    member account_id : ::String, "AccountId"

    # The resource monitored by Application Insights.
    member monitored_resource_arn : ::String, "MonitoredResourceARN"

    # The status of the configuration update event. Possible values include
    # INFO, WARN, and ERROR.
    member event_status : (AWS::ApplicationInsights::ConfigurationEventStatus | ::String), "EventStatus", converter: AWS::ApplicationInsights::Converters::ConfigurationEventStatus

    # The resource type that Application Insights attempted to configure,
    # for example, CLOUDWATCH_ALARM.
    member event_resource_type : (AWS::ApplicationInsights::ConfigurationEventResourceType | ::String), "EventResourceType", converter: AWS::ApplicationInsights::Converters::ConfigurationEventResourceType

    # The timestamp of the event.
    member event_time : ::Time, "EventTime", converter: AWS::JSON::EpochSecondsConverter

    # The details of the event in plain text.
    member event_detail : ::String, "EventDetail"

    # The name of the resource Application Insights attempted to configure.
    member event_resource_name : ::String, "EventResourceName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::ConfigurationEventResourceType, ConfigurationEventResourceType,
    {CloudwatchAlarm, "CLOUDWATCH_ALARM", ""},
    {CloudwatchLog, "CLOUDWATCH_LOG", ""},
    {Cloudformation, "CLOUDFORMATION", ""},
    {SsmAssociation, "SSM_ASSOCIATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::ConfigurationEventStatus, ConfigurationEventStatus,
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
    {Error, "ERROR", ""},
  )

  class CreateApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName"

    # When set to `true`, creates opsItems for any problems detected on an
    # application.
    member ops_center_enabled : ::Bool, "OpsCenterEnabled"

    # Indicates whether Application Insights can listen to CloudWatch events
    # for the application resources, such as `instance terminated`, `failed
    # deployment`, and others.
    member cwe_monitor_enabled : ::Bool, "CWEMonitorEnabled"

    # The SNS topic provided to Application Insights that is associated to
    # the created opsItem. Allows you to receive notifications for updates
    # to the opsItem.
    member ops_item_sns_topic_arn : ::String, "OpsItemSNSTopicArn"

    # The SNS notification topic ARN.
    member sns_notification_arn : ::String, "SNSNotificationArn"

    # List of tags to add to the application. tag key (`Key`) and an
    # associated tag value (`Value`). The maximum length of a tag key is 128
    # characters. The maximum length of a tag value is 256 characters.
    member tags : ::Array(AWS::ApplicationInsights::Tag), "Tags"

    # Indicates whether Application Insights automatically configures
    # unmonitored resources in the resource group.
    member auto_config_enabled : ::Bool, "AutoConfigEnabled"

    # Configures all of the resources in the resource group by applying the
    # recommended configurations.
    member auto_create : ::Bool, "AutoCreate"

    # Application Insights can create applications based on a resource group
    # or on an account. To create an account-based application using all of
    # the resources in the account, set this parameter to `ACCOUNT_BASED`.
    member grouping_type : (AWS::ApplicationInsights::GroupingType | ::String), "GroupingType", converter: AWS::ApplicationInsights::Converters::GroupingType

    # If set to true, the managed policies for SSM and CW will be attached
    # to the instance roles if they are missing.
    member attach_missing_permission : ::Bool, "AttachMissingPermission"

    define_shape_methods
  end

  class CreateApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the application.
    member application_info : AWS::ApplicationInsights::ApplicationInfo, "ApplicationInfo"

    define_shape_methods
  end

  class CreateComponentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # **Required.**
    # The list of resource ARNs that belong to the component.
    member resource_list : ::Array(::String), "ResourceList", required: true

    define_shape_methods
  end

  class CreateComponentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateLogPatternRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the log pattern set.
    member pattern_set_name : ::String, "PatternSetName", required: true

    # **Required.**
    # The name of the log pattern.
    member pattern_name : ::String, "PatternName", required: true

    # **Required.**
    # The log pattern. The pattern must be DFA compatible. Patterns that
    # utilize forward lookahead or backreference constructions are not
    # supported.
    member pattern : ::String, "Pattern", required: true

    # **Required.**
    # Rank of the log pattern. Must be a value between `1` and `1,000,000`.
    # The patterns are sorted by rank, so we recommend that you set your
    # highest priority patterns with the lowest rank. A pattern of rank `1`
    # will be the first to get matched to a log line. A pattern of rank
    # `1,000,000` will be last to get matched. When you configure custom log
    # patterns from the console, a `Low` severity pattern translates to a
    # `750,000` rank. A `Medium` severity pattern translates to a `500,000`
    # rank. And a `High` severity pattern translates to a `250,000` rank.
    # Rank values less than `1` or greater than `1,000,000` are reserved for
    # Amazon Web Services provided patterns.
    member rank : ::Int32, "Rank", required: true

    define_shape_methods
  end

  class CreateLogPatternResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The successfully created log pattern.
    member log_pattern : AWS::ApplicationInsights::LogPattern, "LogPattern"

    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteComponentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    define_shape_methods
  end

  class DeleteComponentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteLogPatternRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the log pattern set.
    member pattern_set_name : ::String, "PatternSetName", required: true

    # **Required.**
    # The name of the log pattern.
    member pattern_name : ::String, "PatternName", required: true

    define_shape_methods
  end

  class DeleteLogPatternResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DescribeApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the application.
    member application_info : AWS::ApplicationInsights::ApplicationInfo, "ApplicationInfo"

    define_shape_methods
  end

  class DescribeComponentConfigurationRecommendationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # **Required.**
    # The tier of the application component.
    member tier : (AWS::ApplicationInsights::Tier | ::String), "Tier", converter: AWS::ApplicationInsights::Converters::Tier, required: true

    # The name of the workload. The name of the workload is required when
    # the tier of the application component is `SAP_ASE_SINGLE_NODE` or
    # `SAP_ASE_HIGH_AVAILABILITY`.
    member workload_name : ::String, "WorkloadName"

    # The recommended configuration type.
    member recommendation_type : (AWS::ApplicationInsights::RecommendationType | ::String), "RecommendationType", converter: AWS::ApplicationInsights::Converters::RecommendationType

    define_shape_methods
  end

  class DescribeComponentConfigurationRecommendationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The recommended configuration settings of the component. The value is
    # the escaped JSON of the configuration.
    member component_configuration : ::String, "ComponentConfiguration"

    define_shape_methods
  end

  class DescribeComponentConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DescribeComponentConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether the application component is monitored.
    member monitor : ::Bool, "Monitor"

    # The tier of the application component. Supported tiers include
    # `DOT_NET_CORE`, `DOT_NET_WORKER`, `DOT_NET_WEB`, `SQL_SERVER`, and
    # `DEFAULT`
    member tier : (AWS::ApplicationInsights::Tier | ::String), "Tier", converter: AWS::ApplicationInsights::Converters::Tier

    # The configuration settings of the component. The value is the escaped
    # JSON of the configuration.
    member component_configuration : ::String, "ComponentConfiguration"

    define_shape_methods
  end

  class DescribeComponentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DescribeComponentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member application_component : AWS::ApplicationInsights::ApplicationComponent, "ApplicationComponent"

    # The list of resource ARNs that belong to the component.
    member resource_list : ::Array(::String), "ResourceList"

    define_shape_methods
  end

  class DescribeLogPatternRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the log pattern set.
    member pattern_set_name : ::String, "PatternSetName", required: true

    # **Required.**
    # The name of the log pattern.
    member pattern_name : ::String, "PatternName", required: true

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DescribeLogPatternResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    # The successfully created log pattern.
    member log_pattern : AWS::ApplicationInsights::LogPattern, "LogPattern"

    define_shape_methods
  end

  class DescribeObservationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the observation.
    member observation_id : ::String, "ObservationId", required: true

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DescribeObservationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the observation.
    member observation : AWS::ApplicationInsights::Observation, "Observation"

    define_shape_methods
  end

  class DescribeProblemObservationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the problem.
    member problem_id : ::String, "ProblemId", required: true

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DescribeProblemObservationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Observations related to the problem.
    member related_observations : AWS::ApplicationInsights::RelatedObservations, "RelatedObservations"

    define_shape_methods
  end

  class DescribeProblemRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the problem.
    member problem_id : ::String, "ProblemId", required: true

    # The Amazon Web Services account ID for the owner of the resource group
    # affected by the problem.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DescribeProblemResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the problem.
    member problem : AWS::ApplicationInsights::Problem, "Problem"

    # The SNS notification topic ARN of the problem.
    member sns_notification_arn : ::String, "SNSNotificationArn"

    define_shape_methods
  end

  class DescribeWorkloadRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # **Required.**
    # The ID of the workload.
    member workload_id : ::String, "WorkloadId", required: true

    # The Amazon Web Services account ID for the workload owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DescribeWorkloadResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the workload.
    member workload_id : ::String, "WorkloadId"

    # If logging is supported for the resource type, shows whether the
    # component has configured logs to be monitored.
    member workload_remarks : ::String, "WorkloadRemarks"

    # The configuration settings of the workload. The value is the escaped
    # JSON of the configuration.
    member workload_configuration : AWS::ApplicationInsights::WorkloadConfiguration, "WorkloadConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::DiscoveryType, DiscoveryType,
    {ResourceGroupBased, "RESOURCE_GROUP_BASED", ""},
    {AccountBased, "ACCOUNT_BASED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::FeedbackKey, FeedbackKey,
    {InsightsFeedback, "INSIGHTS_FEEDBACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::FeedbackValue, FeedbackValue,
    {NotSpecified, "NOT_SPECIFIED", ""},
    {Useful, "USEFUL", ""},
    {NotUseful, "NOT_USEFUL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::GroupingType, GroupingType,
    {AccountBased, "ACCOUNT_BASED", ""},
  )

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The server encountered an internal error and is unable to complete the
  # request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  class ListApplicationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `NextToken`
    # value.
    member max_results : ::Int32, "MaxResults"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of applications.
    member application_info_list : ::Array(AWS::ApplicationInsights::ApplicationInfo), "ApplicationInfoList"

    # The token used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListComponentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `NextToken`
    # value.
    member max_results : ::Int32, "MaxResults"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListComponentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of application components.
    member application_component_list : ::Array(AWS::ApplicationInsights::ApplicationComponent), "ApplicationComponentList"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConfigurationHistoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Resource group to which the application belongs.
    member resource_group_name : ::String, "ResourceGroupName"

    # The start time of the event.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the event.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the configuration update event. Possible values include
    # INFO, WARN, and ERROR.
    member event_status : (AWS::ApplicationInsights::ConfigurationEventStatus | ::String), "EventStatus", converter: AWS::ApplicationInsights::Converters::ConfigurationEventStatus

    # The maximum number of results returned by `ListConfigurationHistory`
    # in paginated output. When this parameter is used,
    # `ListConfigurationHistory` returns only `MaxResults` in a single page
    # along with a `NextToken` response element. The remaining results of
    # the initial request can be seen by sending another
    # `ListConfigurationHistory` request with the returned `NextToken`
    # value. If this parameter is not used, then `ListConfigurationHistory`
    # returns all results.
    member max_results : ::Int32, "MaxResults"

    # The `NextToken` value returned from a previous paginated
    # `ListConfigurationHistory` request where `MaxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `NextToken`
    # value. This value is `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListConfigurationHistoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of configuration events and their corresponding details.
    member event_list : ::Array(AWS::ApplicationInsights::ConfigurationEvent), "EventList"

    # The `NextToken` value to include in a future
    # `ListConfigurationHistory` request. When the results of a
    # `ListConfigurationHistory` request exceed `MaxResults`, this value can
    # be used to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLogPatternSetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `NextToken`
    # value.
    member max_results : ::Int32, "MaxResults"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListLogPatternSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    # The list of log pattern sets.
    member log_pattern_sets : ::Array(::String), "LogPatternSets"

    # The token used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLogPatternsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # The name of the log pattern set.
    member pattern_set_name : ::String, "PatternSetName"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `NextToken`
    # value.
    member max_results : ::Int32, "MaxResults"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListLogPatternsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    # The list of log patterns.
    member log_patterns : ::Array(AWS::ApplicationInsights::LogPattern), "LogPatterns"

    # The token used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProblemsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName"

    # The time when the problem was detected, in epoch seconds. If you don't
    # specify a time frame for the request, problems within the past seven
    # days are returned.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the problem ended, in epoch seconds. If not specified,
    # problems within the past seven days are returned.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `NextToken`
    # value.
    member max_results : ::Int32, "MaxResults"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    # The name of the component.
    member component_name : ::String, "ComponentName"

    # Specifies whether or not you can view the problem. If not specified,
    # visible and ignored problems are returned.
    member visibility : (AWS::ApplicationInsights::Visibility | ::String), "Visibility", converter: AWS::ApplicationInsights::Converters::Visibility

    define_shape_methods
  end

  class ListProblemsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of problems.
    member problem_list : ::Array(AWS::ApplicationInsights::Problem), "ProblemList"

    # The token used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName"

    # The Amazon Web Services account ID for the resource group owner.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the application that you want to
    # retrieve tag information for.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array that lists all the tags that are associated with the
    # application. Each tag consists of a required tag key (`Key`) and an
    # associated tag value (`Value`).
    member tags : ::Array(AWS::ApplicationInsights::Tag), "Tags"

    define_shape_methods
  end

  class ListWorkloadsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `NextToken`
    # value.
    member max_results : ::Int32, "MaxResults"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    # The Amazon Web Services account ID of the owner of the workload.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListWorkloadsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of workloads.
    member workload_list : ::Array(AWS::ApplicationInsights::Workload), "WorkloadList"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::LogFilter, LogFilter,
    {Error, "ERROR", ""},
    {Warn, "WARN", ""},
    {Info, "INFO", ""},
  )

  # An object that defines the log patterns that belongs to a
  # `LogPatternSet`.
  class LogPattern
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the log pattern. A log pattern name can contain as many as
    # 30 characters, and it cannot be empty. The characters can be Unicode
    # letters, digits, or one of the following symbols: period, dash,
    # underscore.
    member pattern_set_name : ::String, "PatternSetName"

    # The name of the log pattern. A log pattern name can contain as many as
    # 50 characters, and it cannot be empty. The characters can be Unicode
    # letters, digits, or one of the following symbols: period, dash,
    # underscore.
    member pattern_name : ::String, "PatternName"

    # A regular expression that defines the log pattern. A log pattern can
    # contain as many as 50 characters, and it cannot be empty. The pattern
    # must be DFA compatible. Patterns that utilize forward lookahead or
    # backreference constructions are not supported.
    member pattern : ::String, "Pattern"

    # Rank of the log pattern. Must be a value between `1` and `1,000,000`.
    # The patterns are sorted by rank, so we recommend that you set your
    # highest priority patterns with the lowest rank. A pattern of rank `1`
    # will be the first to get matched to a log line. A pattern of rank
    # `1,000,000` will be last to get matched. When you configure custom log
    # patterns from the console, a `Low` severity pattern translates to a
    # `750,000` rank. A `Medium` severity pattern translates to a `500,000`
    # rank. And a `High` severity pattern translates to a `250,000` rank.
    # Rank values less than `1` or greater than `1,000,000` are reserved for
    # Amazon Web Services provided patterns.
    member rank : ::Int32, "Rank", default: 0

    define_shape_methods
  end

  # Describes an anomaly or error with the application.
  class Observation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the observation type.
    member id : ::String, "Id"

    # The time when the observation was first detected, in epoch seconds.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the observation ended, in epoch seconds.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The source type of the observation.
    member source_type : ::String, "SourceType"

    # The source resource ARN of the observation.
    member source_arn : ::String, "SourceARN"

    # The log group name.
    member log_group : ::String, "LogGroup"

    # The timestamp in the CloudWatch Logs that specifies when the matched
    # line occurred.
    member line_time : ::Time, "LineTime", converter: AWS::JSON::EpochSecondsConverter

    # The log text of the observation.
    member log_text : ::String, "LogText"

    # The log filter of the observation.
    member log_filter : (AWS::ApplicationInsights::LogFilter | ::String), "LogFilter", converter: AWS::ApplicationInsights::Converters::LogFilter

    # The namespace of the observation metric.
    member metric_namespace : ::String, "MetricNamespace"

    # The name of the observation metric.
    member metric_name : ::String, "MetricName"

    # The unit of the source observation metric.
    member unit : ::String, "Unit"

    # The value of the source observation metric.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    # The ID of the CloudWatch Event-based observation related to the
    # detected problem.
    member cloud_watch_event_id : ::String, "CloudWatchEventId"

    # The source of the CloudWatch Event.
    member cloud_watch_event_source : (AWS::ApplicationInsights::CloudWatchEventSource | ::String), "CloudWatchEventSource", converter: AWS::ApplicationInsights::Converters::CloudWatchEventSource

    # The detail type of the CloudWatch Event-based observation, for
    # example, `EC2 Instance State-change Notification`.
    member cloud_watch_event_detail_type : ::String, "CloudWatchEventDetailType"

    # The Amazon Resource Name (ARN) of the Health Event-based observation.
    member health_event_arn : ::String, "HealthEventArn"

    # The service to which the Health Event belongs, such as EC2.
    member health_service : ::String, "HealthService"

    # The type of the Health event, for example,
    # `AWS_EC2_POWER_CONNECTIVITY_ISSUE`.
    member health_event_type_code : ::String, "HealthEventTypeCode"

    # The category of the Health event, such as `issue`.
    member health_event_type_category : ::String, "HealthEventTypeCategory"

    # The description of the Health event provided by the service, such as
    # Amazon EC2.
    member health_event_description : ::String, "HealthEventDescription"

    # The deployment ID of the CodeDeploy-based observation related to the
    # detected problem.
    member code_deploy_deployment_id : ::String, "CodeDeployDeploymentId"

    # The deployment group to which the CodeDeploy deployment belongs.
    member code_deploy_deployment_group : ::String, "CodeDeployDeploymentGroup"

    # The status of the CodeDeploy deployment, for example `SUCCESS` or
    # `FAILURE`.
    member code_deploy_state : ::String, "CodeDeployState"

    # The CodeDeploy application to which the deployment belongs.
    member code_deploy_application : ::String, "CodeDeployApplication"

    # The instance group to which the CodeDeploy instance belongs.
    member code_deploy_instance_group_id : ::String, "CodeDeployInstanceGroupId"

    # The state of the instance, such as `STOPPING` or `TERMINATING`.
    member ec2_state : ::String, "Ec2State"

    # The category of an RDS event.
    member rds_event_categories : ::String, "RdsEventCategories"

    # The message of an RDS event.
    member rds_event_message : ::String, "RdsEventMessage"

    # The name of the S3 CloudWatch Event-based observation.
    member s3_event_name : ::String, "S3EventName"

    # The Amazon Resource Name (ARN) of the step function execution-based
    # observation.
    member states_execution_arn : ::String, "StatesExecutionArn"

    # The Amazon Resource Name (ARN) of the step function-based observation.
    member states_arn : ::String, "StatesArn"

    # The status of the step function-related observation.
    member states_status : ::String, "StatesStatus"

    # The input to the step function-based observation.
    member states_input : ::String, "StatesInput"

    # The type of EBS CloudWatch event, such as `createVolume`,
    # `deleteVolume` or `attachVolume`.
    member ebs_event : ::String, "EbsEvent"

    # The result of an EBS CloudWatch event, such as `failed` or
    # `succeeded`.
    member ebs_result : ::String, "EbsResult"

    # The cause of an EBS CloudWatch event.
    member ebs_cause : ::String, "EbsCause"

    # The request ID of an EBS CloudWatch event.
    member ebs_request_id : ::String, "EbsRequestId"

    # The X-Ray request fault percentage for this node.
    member x_ray_fault_percent : ::Int32, "XRayFaultPercent"

    # The X-Ray request throttle percentage for this node.
    member x_ray_throttle_percent : ::Int32, "XRayThrottlePercent"

    # The X-Ray request error percentage for this node.
    member x_ray_error_percent : ::Int32, "XRayErrorPercent"

    # The X-Ray request count for this node.
    member x_ray_request_count : ::Int32, "XRayRequestCount"

    # The X-Ray node request average latency for this node.
    member x_ray_request_average_latency : ::Int64, "XRayRequestAverageLatency"

    # The name of the X-Ray node.
    member x_ray_node_name : ::String, "XRayNodeName"

    # The type of the X-Ray node.
    member x_ray_node_type : ::String, "XRayNodeType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::OsType, OsType,
    {Windows, "WINDOWS", ""},
    {Linux, "LINUX", ""},
  )

  # Describes a problem that is detected by correlating observations.
  class Problem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the problem.
    member id : ::String, "Id"

    # The name of the problem.
    member title : ::String, "Title"

    # The short name of the problem associated with the SNS notification.
    member short_name : ::String, "ShortName"

    # A detailed analysis of the problem using machine learning.
    member insights : ::String, "Insights"

    # The status of the problem.
    member status : (AWS::ApplicationInsights::Status | ::String), "Status", converter: AWS::ApplicationInsights::Converters::Status

    # The resource affected by the problem.
    member affected_resource : ::String, "AffectedResource"

    # The time when the problem started, in epoch seconds.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the problem ended, in epoch seconds.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # A measure of the level of impact of the problem.
    member severity_level : (AWS::ApplicationInsights::SeverityLevel | ::String), "SeverityLevel", converter: AWS::ApplicationInsights::Converters::SeverityLevel

    # The Amazon Web Services account ID for the owner of the resource group
    # affected by the problem.
    member account_id : ::String, "AccountId"

    # The name of the resource group affected by the problem.
    member resource_group_name : ::String, "ResourceGroupName"

    # Feedback provided by the user about the problem.
    member feedback : ::Hash((AWS::ApplicationInsights::FeedbackKey | ::String), (AWS::ApplicationInsights::FeedbackValue | ::String)), "Feedback", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ApplicationInsights::FeedbackKey, AWS::ApplicationInsights::Converters::FeedbackValue)

    # The number of times that the same problem reoccurred after the first
    # time it was resolved.
    member recurring_count : ::Int64, "RecurringCount"

    # The last time that the problem reoccurred after its last resolution.
    member last_recurrence_time : ::Time, "LastRecurrenceTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether or not you can view the problem. Updates to ignored
    # problems do not generate notifications.
    member visibility : (AWS::ApplicationInsights::Visibility | ::String), "Visibility", converter: AWS::ApplicationInsights::Converters::Visibility

    # Specifies how the problem was resolved. If the value is `AUTOMATIC`,
    # the system resolved the problem. If the value is `MANUAL`, the user
    # resolved the problem. If the value is `UNRESOLVED`, then the problem
    # is not resolved.
    member resolution_method : (AWS::ApplicationInsights::ResolutionMethod | ::String), "ResolutionMethod", converter: AWS::ApplicationInsights::Converters::ResolutionMethod

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::RecommendationType, RecommendationType,
    {InfraOnly, "INFRA_ONLY", ""},
    {WorkloadOnly, "WORKLOAD_ONLY", ""},
    {All, "ALL", ""},
  )

  # Describes observations related to the problem.
  class RelatedObservations
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of observations related to the problem.
    member observation_list : ::Array(AWS::ApplicationInsights::Observation), "ObservationList"

    define_shape_methods
  end

  class RemoveWorkloadRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # **Required.**
    # The ID of the workload.
    member workload_id : ::String, "WorkloadId", required: true

    define_shape_methods
  end

  class RemoveWorkloadResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::ResolutionMethod, ResolutionMethod,
    {Manual, "MANUAL", ""},
    {Automatic, "AUTOMATIC", ""},
    {Unresolved, "UNRESOLVED", ""},
  )

  struct ResourceInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is already created or in use.
  class ResourceInUseException < ServiceError
    cbor_error ResourceInUseExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource does not exist in the customer account.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::SeverityLevel, SeverityLevel,
    {Informative, "Informative", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::Status, Status,
    {Ignore, "IGNORE", ""},
    {Resolved, "RESOLVED", ""},
    {Pending, "PENDING", ""},
    {Recurring, "RECURRING", ""},
    {Recovering, "RECOVERING", ""},
  )

  # An object that defines the tags associated with an application. A *tag*
  # is a label that you optionally define and associate with an application.
  # Tags can help you categorize and manage resources in different ways,
  # such as by purpose, owner, environment, or other criteria.
  #
  # Each tag consists of a required *tag key* and an associated *tag value*,
  # both of which you define. A tag key is a general label that acts as a
  # category for a more specific tag value. A tag value acts as a descriptor
  # within a tag key. A tag key can contain as many as 128 characters. A tag
  # value can contain as many as 256 characters. The characters can be
  # Unicode letters, digits, white space, or one of the following symbols: _
  # . : / = + -. The following additional restrictions apply to tags:
  #
  # - Tag keys and values are case sensitive.
  # - For each associated resource, each tag key must be unique and it can
  #   have only one value.
  # - The `aws:` prefix is reserved for use by Amazon Web Services; you
  #   can’t use it in any tag keys or values that you define. In addition,
  #   you can't edit or remove tag keys or values that use this prefix.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One part of a key-value pair that defines a tag. The maximum length of
    # a tag key is 128 characters. The minimum length is 1 character.
    member key : ::String, "Key", required: true

    # **Required.**
    # The optional part of a key-value pair that defines a tag. The maximum
    # length of a tag value is 256 characters. The minimum length is 0
    # characters. If you don't want an application to have a specific tag
    # value, don't specify a value for this parameter.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the application that you want to add
    # one or more tags to.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tags that to add to the application. A tag consists of a
    # required tag key (`Key`) and an associated tag value (`Value`). The
    # maximum length of a tag key is 128 characters. The maximum length of a
    # tag value is 256 characters.
    member tags : ::Array(AWS::ApplicationInsights::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct TagsAlreadyExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Tags are already registered for the specified application ARN.
  class TagsAlreadyExistException < ServiceError
    cbor_error TagsAlreadyExistExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::Tier, Tier,
    {Custom, "CUSTOM", ""},
    {Default, "DEFAULT", ""},
    {DotNetCore, "DOT_NET_CORE", ""},
    {DotNetWorker, "DOT_NET_WORKER", ""},
    {DotNetWebTier, "DOT_NET_WEB_TIER", ""},
    {DotNetWeb, "DOT_NET_WEB", ""},
    {SqlServer, "SQL_SERVER", ""},
    {SqlServerAlwaysonAvailabilityGroup, "SQL_SERVER_ALWAYSON_AVAILABILITY_GROUP", ""},
    {Mysql, "MYSQL", ""},
    {Postgresql, "POSTGRESQL", ""},
    {JavaJmx, "JAVA_JMX", ""},
    {Oracle, "ORACLE", ""},
    {SapHanaMultiNode, "SAP_HANA_MULTI_NODE", ""},
    {SapHanaSingleNode, "SAP_HANA_SINGLE_NODE", ""},
    {SapHanaHighAvailability, "SAP_HANA_HIGH_AVAILABILITY", ""},
    {SapAseSingleNode, "SAP_ASE_SINGLE_NODE", ""},
    {SapAseHighAvailability, "SAP_ASE_HIGH_AVAILABILITY", ""},
    {SqlServerFailoverClusterInstance, "SQL_SERVER_FAILOVER_CLUSTER_INSTANCE", ""},
    {Sharepoint, "SHAREPOINT", ""},
    {ActiveDirectory, "ACTIVE_DIRECTORY", ""},
    {SapNetweaverStandard, "SAP_NETWEAVER_STANDARD", ""},
    {SapNetweaverDistributed, "SAP_NETWEAVER_DISTRIBUTED", ""},
    {SapNetweaverHighAvailability, "SAP_NETWEAVER_HIGH_AVAILABILITY", ""},
  )

  struct TooManyTagsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The name of the resource with too many tags.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The number of the provided tags is beyond the limit, or the number of
  # total tags you are trying to attach to the specified resource exceeds
  # the limit.
  class TooManyTagsException < ServiceError
    cbor_error TooManyTagsExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the application that you want to
    # remove one or more tags from.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tags (tag keys) that you want to remove from the resource. When
    # you specify a tag key, the action removes both that key and its
    # associated tag value.
    #
    # To remove more than one tag from the application, append the `TagKeys`
    # parameter and argument for each additional tag to remove, separated by
    # an ampersand.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # When set to `true`, creates opsItems for any problems detected on an
    # application.
    member ops_center_enabled : ::Bool, "OpsCenterEnabled"

    # Indicates whether Application Insights can listen to CloudWatch events
    # for the application resources, such as `instance terminated`, `failed
    # deployment`, and others.
    member cwe_monitor_enabled : ::Bool, "CWEMonitorEnabled"

    # The SNS topic provided to Application Insights that is associated to
    # the created opsItem. Allows you to receive notifications for updates
    # to the opsItem.
    member ops_item_sns_topic_arn : ::String, "OpsItemSNSTopicArn"

    # The SNS topic ARN. Allows you to receive SNS notifications for updates
    # and issues with an application.
    member sns_notification_arn : ::String, "SNSNotificationArn"

    # Disassociates the SNS topic from the opsItem created for detected
    # problems.
    member remove_sns_topic : ::Bool, "RemoveSNSTopic"

    # Turns auto-configuration on or off.
    member auto_config_enabled : ::Bool, "AutoConfigEnabled"

    # If set to true, the managed policies for SSM and CW will be attached
    # to the instance roles if they are missing.
    member attach_missing_permission : ::Bool, "AttachMissingPermission"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the application.
    member application_info : AWS::ApplicationInsights::ApplicationInfo, "ApplicationInfo"

    define_shape_methods
  end

  class UpdateComponentConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # Indicates whether the application component is monitored.
    member monitor : ::Bool, "Monitor"

    # The tier of the application component.
    member tier : (AWS::ApplicationInsights::Tier | ::String), "Tier", converter: AWS::ApplicationInsights::Converters::Tier

    # The configuration settings of the component. The value is the escaped
    # JSON of the configuration. For more information about the JSON format,
    # see [Working with
    # JSON](https://docs.aws.amazon.com/sdk-for-javascript/v2/developer-guide/working-with-json.html).
    # You can send a request to
    # `DescribeComponentConfigurationRecommendation` to see the recommended
    # configuration for a component. For the complete format of the
    # component configuration file, see [Component
    # Configuration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/component-config.html).
    member component_configuration : ::String, "ComponentConfiguration"

    # Automatically configures the component by applying the recommended
    # configurations.
    member auto_config_enabled : ::Bool, "AutoConfigEnabled"

    define_shape_methods
  end

  class UpdateComponentConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateComponentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # The new name of the component.
    member new_component_name : ::String, "NewComponentName"

    # The list of resource ARNs that belong to the component.
    member resource_list : ::Array(::String), "ResourceList"

    define_shape_methods
  end

  class UpdateComponentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLogPatternRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the log pattern set.
    member pattern_set_name : ::String, "PatternSetName", required: true

    # **Required.**
    # The name of the log pattern.
    member pattern_name : ::String, "PatternName", required: true

    # The log pattern. The pattern must be DFA compatible. Patterns that
    # utilize forward lookahead or backreference constructions are not
    # supported.
    member pattern : ::String, "Pattern"

    # Rank of the log pattern. Must be a value between `1` and `1,000,000`.
    # The patterns are sorted by rank, so we recommend that you set your
    # highest priority patterns with the lowest rank. A pattern of rank `1`
    # will be the first to get matched to a log line. A pattern of rank
    # `1,000,000` will be last to get matched. When you configure custom log
    # patterns from the console, a `Low` severity pattern translates to a
    # `750,000` rank. A `Medium` severity pattern translates to a `500,000`
    # rank. And a `High` severity pattern translates to a `250,000` rank.
    # Rank values less than `1` or greater than `1,000,000` are reserved for
    # Amazon Web Services provided patterns.
    member rank : ::Int32, "Rank"

    define_shape_methods
  end

  class UpdateLogPatternResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName"

    # The successfully created log pattern.
    member log_pattern : AWS::ApplicationInsights::LogPattern, "LogPattern"

    define_shape_methods
  end

  class UpdateProblemRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the problem.
    member problem_id : ::String, "ProblemId", required: true

    # The status of the problem. Arguments can be passed for only problems
    # that show a status of `RECOVERING`.
    member update_status : (AWS::ApplicationInsights::UpdateStatus | ::String), "UpdateStatus", converter: AWS::ApplicationInsights::Converters::UpdateStatus

    # The visibility of a problem. When you pass a value of `IGNORED`, the
    # problem is removed from the default view, and all notifications for
    # the problem are suspended. When `VISIBLE` is passed, the `IGNORED`
    # action is reversed.
    member visibility : (AWS::ApplicationInsights::Visibility | ::String), "Visibility", converter: AWS::ApplicationInsights::Converters::Visibility

    define_shape_methods
  end

  class UpdateProblemResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::UpdateStatus, UpdateStatus,
    {Resolved, "RESOLVED", ""},
  )

  class UpdateWorkloadRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resource group.
    member resource_group_name : ::String, "ResourceGroupName", required: true

    # **Required.**
    # The name of the component.
    member component_name : ::String, "ComponentName", required: true

    # The ID of the workload.
    member workload_id : ::String, "WorkloadId"

    # **Required.**
    # The configuration settings of the workload. The value is the escaped
    # JSON of the configuration.
    member workload_configuration : AWS::ApplicationInsights::WorkloadConfiguration, "WorkloadConfiguration", required: true

    define_shape_methods
  end

  class UpdateWorkloadResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the workload.
    member workload_id : ::String, "WorkloadId"

    # The configuration settings of the workload. The value is the escaped
    # JSON of the configuration.
    member workload_configuration : AWS::ApplicationInsights::WorkloadConfiguration, "WorkloadConfiguration"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The parameter is not valid.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationInsights::Visibility, Visibility,
    {Ignored, "IGNORED", ""},
    {Visible, "VISIBLE", ""},
  )

  # Describes the workloads on a component.
  class Workload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the workload.
    member workload_id : ::String, "WorkloadId"

    # The name of the component.
    member component_name : ::String, "ComponentName"

    # The name of the workload.
    member workload_name : ::String, "WorkloadName"

    # The tier of the workload.
    member tier : (AWS::ApplicationInsights::Tier | ::String), "Tier", converter: AWS::ApplicationInsights::Converters::Tier

    # If logging is supported for the resource type, shows whether the
    # component has configured logs to be monitored.
    member workload_remarks : ::String, "WorkloadRemarks"

    # Indicates whether all of the component configurations required to
    # monitor a workload were provided.
    member missing_workload_config : ::Bool, "MissingWorkloadConfig"

    define_shape_methods
  end

  # The configuration of the workload.
  class WorkloadConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the workload.
    member workload_name : ::String, "WorkloadName"

    # The configuration of the workload tier.
    member tier : (AWS::ApplicationInsights::Tier | ::String), "Tier", converter: AWS::ApplicationInsights::Converters::Tier

    # The configuration settings of the workload.
    member configuration : ::String, "Configuration"

    define_shape_methods
  end
end
