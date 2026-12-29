require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeGuruProfiler
  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::ActionGroup, ActionGroup,
    {AgentPermissions, "agentPermissions", "Permission group type for Agent APIs - ConfigureAgent, PostAgentProfile"},
  )

  # The structure representing the AddNotificationChannelsRequest.
  class AddNotificationChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group that we are setting up notifications
    # for.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # One or 2 channels to report to when anomalies are detected.
    member channels : ::Array(AWS::CodeGuruProfiler::Channel), "channels", required: true

    define_shape_methods
  end

  # The structure representing the AddNotificationChannelsResponse.
  class AddNotificationChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new notification configuration for this profiling group.
    member notification_configuration : AWS::CodeGuruProfiler::NotificationConfiguration, "notificationConfiguration"

    define_shape_methods
  end

  # The response of
  # [`ConfigureAgent`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ConfigureAgent.html)
  # that specifies if an agent profiles or not and for how long to return
  # profiling data.
  class AgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A `Boolean` that specifies whether the profiling agent collects
    # profiling data or not. Set to `true` to enable profiling.
    member should_profile : ::Bool, "shouldProfile", required: true

    # **Required.**
    # How long a profiling agent should send profiling data using
    # [`ConfigureAgent`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ConfigureAgent.html).
    # For example, if this is set to 300, the profiling agent calls
    # [`ConfigureAgent`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ConfigureAgent.html)
    # every 5 minutes to submit the profiled data collected during that
    # period.
    member period_in_seconds : ::Int32, "periodInSeconds", required: true

    # Parameters used by the profiler. The valid parameters are:
    #
    # - `MaxStackDepth` - The maximum depth of the stacks in the code that
    #   is represented in the profile. For example, if CodeGuru Profiler
    #   finds a method `A`, which calls method `B`, which calls method `C`,
    #   which calls method `D`, then the depth is 4. If the `maxDepth` is
    #   set to 2, then the profiler evaluates `A` and `B`.
    # - `MemoryUsageLimitPercent` - The percentage of memory that is used by
    #   the profiler.
    # - `MinimumTimeForReportingInMilliseconds` - The minimum time in
    #   milliseconds between sending reports.
    # - `ReportingIntervalInMilliseconds` - The reporting interval in
    #   milliseconds used to report profiles.
    # - `SamplingIntervalInMilliseconds` - The sampling interval in
    #   milliseconds that is used to profile samples.
    member agent_parameters : ::Hash((AWS::CodeGuruProfiler::AgentParameterField | ::String), ::String), "agentParameters", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CodeGuruProfiler::AgentParameterField, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  # Specifies whether profiling is enabled or disabled for a profiling
  # group. It is used by
  # [`ConfigureAgent`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ConfigureAgent.html)
  # to enable or disable profiling for a profiling group.
  class AgentOrchestrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A `Boolean` that specifies whether the profiling agent collects
    # profiling data or not. Set to `true` to enable profiling.
    member profiling_enabled : ::Bool, "profilingEnabled", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::AgentParameterField, AgentParameterField,
    {SamplingIntervalInMilliseconds, "SamplingIntervalInMilliseconds", "Sampling interval in milliseconds used to sample profiles."},
    {ReportingIntervalInMilliseconds, "ReportingIntervalInMilliseconds", "Reporting interval in milliseconds used to report profiles."},
    {MinimumTimeForReportingInMilliseconds, "MinimumTimeForReportingInMilliseconds", "Minimum time in milliseconds between sending reports."},
    {MemoryUsageLimitPercent, "MemoryUsageLimitPercent", "Percentage of memory to be used by CodeGuru profiler. Minimum of 30MB is\nrequired for the agent."},
    {MaxStackDepth, "MaxStackDepth", "Maximum stack depth to be captured by the CodeGuru Profiler."},
  )

  # Specifies the aggregation period and aggregation start time for an
  # aggregated profile. An aggregated profile is used to collect posted
  # agent profiles during an aggregation period. There are three possible
  # aggregation periods (1 day, 1 hour, or 5 minutes).
  class AggregatedProfileTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that aggregation of posted agent profiles for a profiling
    # group starts. The aggregation profile contains profiles posted by the
    # agent starting at this time for an aggregation period specified by the
    # `period` property of the `AggregatedProfileTime` object.
    #
    # Specify `start` using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member start : ::Time, "start", converter: AWS::JSON::DateTimeStringConverter

    # The aggregation period. This indicates the period during which an
    # aggregation profile collects posted agent profiles for a profiling
    # group. Use one of three valid durations that are specified using the
    # ISO 8601 format.
    #
    # - `P1D` — 1 day
    # - `PT1H` — 1 hour
    # - `PT5M` — 5 minutes
    member period : (AWS::CodeGuruProfiler::AggregationPeriod | ::String), "period", converter: AWS::CodeGuruProfiler::Converters::AggregationPeriod

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::AggregationPeriod, AggregationPeriod,
    {Pt5M, "PT5M", "Period of five minutes."},
    {Pt1H, "PT1H", "Period of one hour."},
    {P1D, "P1D", "Period of one day."},
  )

  # Details about an anomaly in a specific metric of application profile.
  # The anomaly is detected using analysis of the metric data over a period
  # of time.
  class Anomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the metric that the analysis used when it detected the
    # anomaly. The metric includes the name of the frame that was analyzed
    # with the type and thread states used to derive the metric value for
    # that frame.
    member metric : AWS::CodeGuruProfiler::Metric, "metric", required: true

    # **Required.**
    # The reason for which metric was flagged as anomalous.
    member reason : ::String, "reason", required: true

    # **Required.**
    # A list of the instances of the detected anomalies during the requested
    # period.
    member instances : ::Array(AWS::CodeGuruProfiler::AnomalyInstance), "instances", required: true

    define_shape_methods
  end

  # The specific duration in which the metric is flagged as anomalous.
  class AnomalyInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The universally unique identifier (UUID) of an instance of an anomaly
    # in a metric.
    member id : ::String, "id", required: true

    # **Required.**
    # The start time of the period during which the metric is flagged as
    # anomalous. This is specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The end time of the period during which the metric is flagged as
    # anomalous. This is specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # Feedback type on a specific instance of anomaly submitted by the user.
    member user_feedback : AWS::CodeGuruProfiler::UserFeedback, "userFeedback"

    define_shape_methods
  end

  # The structure representing the BatchGetFrameMetricDataRequest.
  class BatchGetFrameMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group associated with the the frame metrics
    # used to return the time series values.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # The start time of the time period for the frame metrics used to return
    # the time series values. This is specified using the ISO 8601 format.
    # For example, 2020-06-01T13:15:02.001Z represents 1 millisecond past
    # June 1, 2020 1:15:02 PM UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "startTime", format: "date-time"}

    # The end time of the time period for the returned time series values.
    # This is specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "endTime", format: "date-time"}

    # The duration of the frame metrics used to return the time series
    # values. Specify using the ISO 8601 format. The maximum period duration
    # is one day (`PT24H` or `P1D`).
    member period : ::String, "period", ignore_serialize: true, http: {location: :query, wire: "period"}

    # The requested resolution of time steps for the returned time series of
    # values. If the requested target resolution is not available due to
    # data not being retained we provide a best effort result by falling
    # back to the most granular available resolution after the target
    # resolution. There are 3 valid values.
    #
    # - `P1D` — 1 day
    # - `PT1H` — 1 hour
    # - `PT5M` — 5 minutes
    member target_resolution : (AWS::CodeGuruProfiler::AggregationPeriod | ::String), "targetResolution", converter: AWS::CodeGuruProfiler::Converters::AggregationPeriod, ignore_serialize: true, http: {location: :query, wire: "targetResolution"}

    # The details of the metrics that are used to request a time series of
    # values. The metric includes the name of the frame, the aggregation
    # type to calculate the metric value for the frame, and the thread
    # states to use to get the count for the metric value of the frame.
    member frame_metrics : ::Array(AWS::CodeGuruProfiler::FrameMetric), "frameMetrics"

    define_shape_methods
  end

  # The structure representing the BatchGetFrameMetricDataResponse.
  class BatchGetFrameMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time of the time period for the returned time series values.
    # This is specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The end time of the time period for the returned time series values.
    # This is specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Resolution or granularity of the profile data used to generate the
    # time series. This is the value used to jump through time steps in a
    # time series. There are 3 valid values.
    #
    # - `P1D` — 1 day
    # - `PT1H` — 1 hour
    # - `PT5M` — 5 minutes
    member resolution : (AWS::CodeGuruProfiler::AggregationPeriod | ::String), "resolution", converter: AWS::CodeGuruProfiler::Converters::AggregationPeriod, required: true

    # **Required.**
    # List of instances, or time steps, in the time series. For example, if
    # the `period` is one day (`PT24H)`), and the `resolution` is five
    # minutes (`PT5M`), then there are 288 `endTimes` in the list that are
    # each five minutes appart.
    member end_times : ::Array(AWS::CodeGuruProfiler::TimestampStructure), "endTimes", required: true

    # **Required.**
    # List of instances which remained unprocessed. This will create a
    # missing time step in the list of end times.
    member unprocessed_end_times : ::Hash(::String, ::Array(AWS::CodeGuruProfiler::TimestampStructure)), "unprocessedEndTimes", required: true

    # **Required.**
    # Details of the metrics to request a time series of values. The metric
    # includes the name of the frame, the aggregation type to calculate the
    # metric value for the frame, and the thread states to use to get the
    # count for the metric value of the frame.
    member frame_metric_data : ::Array(AWS::CodeGuruProfiler::FrameMetricDatum), "frameMetricData", required: true

    define_shape_methods
  end

  # Notification medium for users to get alerted for events that occur in
  # application profile. We support SNS topic as a notification channel.
  class Channel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique arn of the resource to be used for notifications. We support a
    # valid SNS topic arn as a channel uri.
    member uri : ::String, "uri", required: true

    # **Required.**
    # List of publishers for different type of events that may be detected
    # in an application from the profile. Anomaly detection is the only
    # event publisher in Profiler.
    member event_publishers : ::Array((AWS::CodeGuruProfiler::EventPublisher | ::String)), "eventPublishers", converter: ::JSON::ArrayConverter(AWS::CodeGuruProfiler::Converters::EventPublisher), required: true

    # Unique identifier for each `Channel` in the notification configuration
    # of a Profiling Group. A random UUID for channelId is used when adding
    # a channel to the notification configuration if not specified in the
    # request.
    member id : ::String, "id"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::ComputePlatform, ComputePlatform,
    {Default, "Default", "Compute platform meant to used for all usecases (like EC2, Fargate,\nphysical servers etc.) but AWS Lambda."},
    {Awslambda, "AWSLambda", "Compute platform meant to used for AWS Lambda."},
  )

  # The structure representing the configureAgentRequest.
  class ConfigureAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group for which the configured agent is
    # collecting profiling data.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # A universally unique identifier (UUID) for a profiling instance. For
    # example, if the profiling instance is an Amazon EC2 instance, it is
    # the instance ID. If it is an AWS Fargate container, it is the
    # container's task ID.
    member fleet_instance_id : ::String, "fleetInstanceId"

    # Metadata captured about the compute platform the agent is running on.
    # It includes information about sampling and reporting. The valid fields
    # are:
    #
    # - `COMPUTE_PLATFORM` - The compute platform on which the agent is
    #   running
    # - `AGENT_ID` - The ID for an agent instance.
    # - `AWS_REQUEST_ID` - The AWS request ID of a Lambda invocation.
    # - `EXECUTION_ENVIRONMENT` - The execution environment a Lambda
    #   function is running on.
    # - `LAMBDA_FUNCTION_ARN` - The Amazon Resource Name (ARN) that is used
    #   to invoke a Lambda function.
    # - `LAMBDA_MEMORY_LIMIT_IN_MB` - The memory allocated to a Lambda
    #   function.
    # - `LAMBDA_REMAINING_TIME_IN_MILLISECONDS` - The time in milliseconds
    #   before execution of a Lambda function times out.
    # - `LAMBDA_TIME_GAP_BETWEEN_INVOKES_IN_MILLISECONDS` - The time in
    #   milliseconds between two invocations of a Lambda function.
    # - `LAMBDA_PREVIOUS_EXECUTION_TIME_IN_MILLISECONDS` - The time in
    #   milliseconds for the previous Lambda invocation.
    member metadata : ::Hash((AWS::CodeGuruProfiler::MetadataField | ::String), ::String), "metadata", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CodeGuruProfiler::MetadataField, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  # The structure representing the configureAgentResponse.
  class ConfigureAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An
    # [`AgentConfiguration`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_AgentConfiguration.html)
    # object that specifies if an agent profiles or not and for how long to
    # return profiling data.
    member configuration : AWS::CodeGuruProfiler::AgentConfiguration, "configuration", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "configuration"}

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The structure representing the createProfiliingGroupRequest.
  class CreateProfilingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group to create.
    member profiling_group_name : ::String, "profilingGroupName", required: true

    # **Required.**
    # Amazon CodeGuru Profiler uses this universally unique identifier
    # (UUID) to prevent the accidental creation of duplicate profiling
    # groups if there are failures and retries.
    member client_token : ::String, "clientToken", ignore_serialize: true, required: true, http: {location: :query, wire: "clientToken"}

    # The compute platform of the profiling group. Use `AWSLambda` if your
    # application runs on AWS Lambda. Use `Default` if your application runs
    # on a compute platform that is not AWS Lambda, such an Amazon EC2
    # instance, an on-premises server, or a different platform. If not
    # specified, `Default` is used.
    member compute_platform : (AWS::CodeGuruProfiler::ComputePlatform | ::String), "computePlatform", converter: AWS::CodeGuruProfiler::Converters::ComputePlatform

    # Specifies whether profiling is enabled or disabled for the created
    # profiling group.
    member agent_orchestration_config : AWS::CodeGuruProfiler::AgentOrchestrationConfig, "agentOrchestrationConfig"

    # A list of tags to add to the created profiling group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The structure representing the createProfilingGroupResponse.
  class CreateProfilingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The returned
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # object that contains information about the created profiling group.
    member profiling_group : AWS::CodeGuruProfiler::ProfilingGroupDescription, "profilingGroup", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "profilingGroup"}

    define_shape_methods
  end

  # The structure representing the deleteProfilingGroupRequest.
  class DeleteProfilingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group to delete.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    define_shape_methods
  end

  # The structure representing the deleteProfilingGroupResponse.
  class DeleteProfilingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The structure representing the describeProfilingGroupRequest.
  class DescribeProfilingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group to get information about.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    define_shape_methods
  end

  # The structure representing the describeProfilingGroupResponse.
  class DescribeProfilingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The returned
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # object that contains information about the requested profiling group.
    member profiling_group : AWS::CodeGuruProfiler::ProfilingGroupDescription, "profilingGroup", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "profilingGroup"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::EventPublisher, EventPublisher,
    {AnomalyDetection, "AnomalyDetection", "Notifications for Anomaly Detection"},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::FeedbackType, FeedbackType,
    {Positive, "Positive", "Profiler recommendation flagged as useful."},
    {Negative, "Negative", "Profiler recommendation flagged as not useful."},
  )

  # Information about potential recommendations that might be created from
  # the analysis of profiling data.
  class FindingsReportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The universally unique identifier (UUID) of the recommendation report.
    member id : ::String, "id"

    # The name of the profiling group that is associated with the analysis
    # data.
    member profiling_group_name : ::String, "profilingGroupName"

    # The start time of the profile the analysis data is about. This is
    # specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member profile_start_time : ::Time, "profileStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The end time of the period during which the metric is flagged as
    # anomalous. This is specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member profile_end_time : ::Time, "profileEndTime", converter: AWS::JSON::DateTimeStringConverter

    # The total number of different recommendations that were found by the
    # analysis.
    member total_number_of_findings : ::Int32, "totalNumberOfFindings"

    define_shape_methods
  end

  # The frame name, metric type, and thread states. These are used to derive
  # the value of the metric for the frame.
  class FrameMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the method common across the multiple occurrences of a frame
    # in an application profile.
    member frame_name : ::String, "frameName", required: true

    # **Required.**
    # A type of aggregation that specifies how a metric for a frame is
    # analyzed. The supported value `AggregatedRelativeTotalTime` is an
    # aggregation of the metric value for one frame that is calculated
    # across the occurrences of all frames in a profile.
    member type_ : (AWS::CodeGuruProfiler::MetricType | ::String), "type", converter: AWS::CodeGuruProfiler::Converters::MetricType, required: true

    # **Required.**
    # List of application runtime thread states used to get the counts for a
    # frame a derive a metric value.
    member thread_states : ::Array(::String), "threadStates", required: true

    define_shape_methods
  end

  # Information about a frame metric and its values.
  class FrameMetricDatum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member frame_metric : AWS::CodeGuruProfiler::FrameMetric, "frameMetric", required: true

    # **Required.**
    # A list of values that are associated with a frame metric.
    member values : ::Array(::Float64), "values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    define_shape_methods
  end

  # The structure representing the GetFindingsReportAccountSummaryRequest.
  class GetFindingsReportAccountSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `nextToken` value returned from a previous paginated
    # `GetFindingsReportAccountSummary` request where `maxResults` was used
    # and the results exceeded the value of that parameter. Pagination
    # continues from the end of the previous results that returned the
    # `nextToken` value.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned by
    # `GetFindingsReportAccountSummary` in paginated output. When this
    # parameter is used, `GetFindingsReportAccountSummary` only returns
    # `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `GetFindingsReportAccountSummary` request with
    # the returned `nextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A `Boolean` value indicating whether to only return reports from daily
    # profiles. If set to `True`, only analysis data from daily profiles is
    # returned. If set to `False`, analysis data is returned from smaller
    # time windows (for example, one hour).
    member daily_reports_only : ::Bool, "dailyReportsOnly", ignore_serialize: true, http: {location: :query, wire: "dailyReportsOnly"}

    define_shape_methods
  end

  # The structure representing the GetFindingsReportAccountSummaryResponse.
  class GetFindingsReportAccountSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The return list of
    # [`FindingsReportSummary`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_FindingsReportSummary.html)
    # objects taht contain summaries of analysis results for all profiling
    # groups in your AWS account.
    member report_summaries : ::Array(AWS::CodeGuruProfiler::FindingsReportSummary), "reportSummaries", required: true

    # The `nextToken` value to include in a future
    # `GetFindingsReportAccountSummary` request. When the results of a
    # `GetFindingsReportAccountSummary` request exceed `maxResults`, this
    # value can be used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The structure representing the GetNotificationConfigurationRequest.
  class GetNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group we want to get the notification
    # configuration for.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    define_shape_methods
  end

  # The structure representing the GetNotificationConfigurationResponse.
  class GetNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current notification configuration for this profiling group.
    member notification_configuration : AWS::CodeGuruProfiler::NotificationConfiguration, "notificationConfiguration", required: true

    define_shape_methods
  end

  # The structure representing the `getPolicyRequest`.
  class GetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    define_shape_methods
  end

  # The structure representing the `getPolicyResponse`.
  class GetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON-formatted resource-based policy attached to the
    # `ProfilingGroup`.
    member policy : ::String, "policy", required: true

    # **Required.**
    # A unique identifier for the current revision of the returned policy.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  # The structure representing the getProfileRequest.
  class GetProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group to get.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # The start time of the profile to get. Specify using the ISO 8601
    # format. For example, 2020-06-01T13:15:02.001Z represents 1 millisecond
    # past June 1, 2020 1:15:02 PM UTC.
    #
    # If you specify `startTime`, then you must also specify `period` or
    # `endTime`, but not both.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "startTime", format: "date-time"}

    # Used with `startTime` or `endTime` to specify the time range for the
    # returned aggregated profile. Specify using the ISO 8601 format. For
    # example, `P1DT1H1M1S`.
    #
    # To get the latest aggregated profile, specify only `period`.
    member period : ::String, "period", ignore_serialize: true, http: {location: :query, wire: "period"}

    # The end time of the requested profile. Specify using the ISO 8601
    # format. For example, 2020-06-01T13:15:02.001Z represents 1 millisecond
    # past June 1, 2020 1:15:02 PM UTC.
    #
    # If you specify `endTime`, then you must also specify `period` or
    # `startTime`, but not both.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "endTime", format: "date-time"}

    # The maximum depth of the stacks in the code that is represented in the
    # aggregated profile. For example, if CodeGuru Profiler finds a method
    # `A`, which calls method `B`, which calls method `C`, which calls
    # method `D`, then the depth is 4. If the `maxDepth` is set to 2, then
    # the aggregated profile contains representations of methods `A` and
    # `B`.
    member max_depth : ::Int32, "maxDepth", ignore_serialize: true, http: {location: :query, wire: "maxDepth"}

    # The format of the returned profiling data. The format maps to the
    # `Accept` and `Content-Type` headers of the HTTP request. You can
    # specify one of the following: or the default .
    #
    # - `application/json` — standard JSON format
    # - `application/x-amzn-ion` — the Amazon Ion data format. For more
    #   information, see [Amazon Ion](http://amzn.github.io/ion-docs/).
    member accept : ::String, "accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    define_shape_methods
  end

  # The structure representing the getProfileResponse.
  class GetProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the profile.
    member profile : ::Bytes, "profile", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob, payload_required: true}

    # **Required.**
    # The content type of the profile in the payload. It is either
    # `application/json` or the default `application/x-amzn-ion`.
    member content_type : ::String, "contentType", ignore_serialize: true, required: true, http: {location: :header, wire: "Content-Type"}

    # The content encoding of the profile.
    member content_encoding : ::String, "contentEncoding", ignore_serialize: true, http: {location: :header, wire: "Content-Encoding"}

    define_shape_methods
  end

  # The structure representing the GetRecommendationsRequest.
  class GetRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group to get analysis data about.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # The end time of the profile to get analysis data about. You must
    # specify `startTime` and `endTime`. This is specified using the ISO
    # 8601 format. For example, 2020-06-01T13:15:02.001Z represents 1
    # millisecond past June 1, 2020 1:15:02 PM UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime", format: "date-time"}

    # **Required.**
    # The start time of the profile to get analysis data about. You must
    # specify `startTime` and `endTime`. This is specified using the ISO
    # 8601 format. For example, 2020-06-01T13:15:02.001Z represents 1
    # millisecond past June 1, 2020 1:15:02 PM UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime", format: "date-time"}

    # The language used to provide analysis. Specify using a string that is
    # one of the following `BCP 47` language codes.
    #
    # - `de-DE` - German, Germany
    # - `en-GB` - English, United Kingdom
    # - `en-US` - English, United States
    # - `es-ES` - Spanish, Spain
    # - `fr-FR` - French, France
    # - `it-IT` - Italian, Italy
    # - `ja-JP` - Japanese, Japan
    # - `ko-KR` - Korean, Republic of Korea
    # - `pt-BR` - Portugese, Brazil
    # - `zh-CN` - Chinese, China
    # - `zh-TW` - Chinese, Taiwan
    member locale : ::String, "locale", ignore_serialize: true, http: {location: :query, wire: "locale"}

    define_shape_methods
  end

  # The structure representing the GetRecommendationsResponse.
  class GetRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the profiling group the analysis data is about.
    member profiling_group_name : ::String, "profilingGroupName", required: true

    # **Required.**
    # The start time of the profile the analysis data is about. This is
    # specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member profile_start_time : ::Time, "profileStartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The end time of the profile the analysis data is about. This is
    # specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member profile_end_time : ::Time, "profileEndTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The list of recommendations that the analysis found for this profile.
    member recommendations : ::Array(AWS::CodeGuruProfiler::Recommendation), "recommendations", required: true

    # **Required.**
    # The list of anomalies that the analysis has found for this profile.
    member anomalies : ::Array(AWS::CodeGuruProfiler::Anomaly), "anomalies", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The server encountered an internal error and is unable to complete the
  # request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The structure representing the ListFindingsReportsRequest.
  class ListFindingsReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group from which to search for analysis
    # data.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # The start time of the profile to get analysis data about. You must
    # specify `startTime` and `endTime`. This is specified using the ISO
    # 8601 format. For example, 2020-06-01T13:15:02.001Z represents 1
    # millisecond past June 1, 2020 1:15:02 PM UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime", format: "date-time"}

    # **Required.**
    # The end time of the profile to get analysis data about. You must
    # specify `startTime` and `endTime`. This is specified using the ISO
    # 8601 format. For example, 2020-06-01T13:15:02.001Z represents 1
    # millisecond past June 1, 2020 1:15:02 PM UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime", format: "date-time"}

    # The `nextToken` value returned from a previous paginated
    # `ListFindingsReportsRequest` request where `maxResults` was used and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of report results returned by `ListFindingsReports`
    # in paginated output. When this parameter is used,
    # `ListFindingsReports` only returns `maxResults` results in a single
    # page along with a `nextToken` response element. The remaining results
    # of the initial request can be seen by sending another
    # `ListFindingsReports` request with the returned `nextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A `Boolean` value indicating whether to only return reports from daily
    # profiles. If set to `True`, only analysis data from daily profiles is
    # returned. If set to `False`, analysis data is returned from smaller
    # time windows (for example, one hour).
    member daily_reports_only : ::Bool, "dailyReportsOnly", ignore_serialize: true, http: {location: :query, wire: "dailyReportsOnly"}

    define_shape_methods
  end

  # The structure representing the ListFindingsReportsResponse.
  class ListFindingsReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of analysis results summaries.
    member findings_report_summaries : ::Array(AWS::CodeGuruProfiler::FindingsReportSummary), "findingsReportSummaries", required: true

    # The `nextToken` value to include in a future `ListFindingsReports`
    # request. When the results of a `ListFindingsReports` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The structure representing the listProfileTimesRequest.
  class ListProfileTimesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # The start time of the time range from which to list the profiles.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime", format: "date-time"}

    # **Required.**
    # The end time of the time range from which to list the profiles.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime", format: "date-time"}

    # **Required.**
    # The aggregation period. This specifies the period during which an
    # aggregation profile collects posted agent profiles for a profiling
    # group. There are 3 valid values.
    #
    # - `P1D` — 1 day
    # - `PT1H` — 1 hour
    # - `PT5M` — 5 minutes
    member period : (AWS::CodeGuruProfiler::AggregationPeriod | ::String), "period", converter: AWS::CodeGuruProfiler::Converters::AggregationPeriod, ignore_serialize: true, required: true, http: {location: :query, wire: "period"}

    # The order (ascending or descending by start time of the profile) to
    # use when listing profiles. Defaults to `TIMESTAMP_DESCENDING`.
    member order_by : (AWS::CodeGuruProfiler::OrderBy | ::String), "orderBy", converter: AWS::CodeGuruProfiler::Converters::OrderBy, ignore_serialize: true, http: {location: :query, wire: "orderBy"}

    # The maximum number of profile time results returned by
    # `ListProfileTimes` in paginated output. When this parameter is used,
    # `ListProfileTimes` only returns `maxResults` results in a single page
    # with a `nextToken` response element. The remaining results of the
    # initial request can be seen by sending another `ListProfileTimes`
    # request with the returned `nextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated
    # `ListProfileTimes` request where `maxResults` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # The structure representing the listProfileTimesResponse.
  class ListProfileTimesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of start times of the available profiles for the aggregation
    # period in the specified time range.
    member profile_times : ::Array(AWS::CodeGuruProfiler::ProfileTime), "profileTimes", required: true

    # The `nextToken` value to include in a future `ListProfileTimes`
    # request. When the results of a `ListProfileTimes` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The structure representing the listProfilingGroupsRequest.
  class ListProfilingGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `nextToken` value returned from a previous paginated
    # `ListProfilingGroups` request where `maxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of profiling groups results returned by
    # `ListProfilingGroups` in paginated output. When this parameter is
    # used, `ListProfilingGroups` only returns `maxResults` results in a
    # single page along with a `nextToken` response element. The remaining
    # results of the initial request can be seen by sending another
    # `ListProfilingGroups` request with the returned `nextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A `Boolean` value indicating whether to include a description. If
    # `true`, then a list of
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # objects that contain detailed information about profiling groups is
    # returned. If `false`, then a list of profiling group names is
    # returned.
    member include_description : ::Bool, "includeDescription", ignore_serialize: true, http: {location: :query, wire: "includeDescription"}

    define_shape_methods
  end

  # The structure representing the listProfilingGroupsResponse.
  class ListProfilingGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A returned list of profiling group names. A list of the names is
    # returned only if `includeDescription` is `false`, otherwise a list of
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # objects is returned.
    member profiling_group_names : ::Array(::String), "profilingGroupNames", required: true

    # A returned list
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # objects. A list of
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # objects is returned only if `includeDescription` is `true`, otherwise
    # a list of profiling group names is returned.
    member profiling_groups : ::Array(AWS::CodeGuruProfiler::ProfilingGroupDescription), "profilingGroups"

    # The `nextToken` value to include in a future `ListProfilingGroups`
    # request. When the results of a `ListProfilingGroups` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that contains the tags
    # to return.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags assigned to the specified resource. This is the list
    # of tags returned in the response.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The part of a profile that contains a recommendation found during
  # analysis.
  class Match
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target frame that triggered a match.
    member target_frames_index : ::Int32, "targetFramesIndex"

    # The location in the profiling graph that contains a recommendation
    # found during analysis.
    member frame_address : ::String, "frameAddress"

    # The value in the profile data that exceeded the recommendation
    # threshold.
    member threshold_breach_value : ::Float64, "thresholdBreachValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::MetadataField, MetadataField,
    {ComputePlatform, "ComputePlatform", "Compute platform on which agent is running."},
    {AgentId, "AgentId", "Unique identifier for the agent instance."},
    {AwsRequestId, "AwsRequestId", "AWS requestId of the Lambda invocation."},
    {ExecutionEnvironment, "ExecutionEnvironment", "Execution environment on which Lambda function is running."},
    {LambdaFunctionArn, "LambdaFunctionArn", "Function ARN that's used to invoke the Lambda function."},
    {LambdaMemoryLimitInMb, "LambdaMemoryLimitInMB", "Memory allocated for the Lambda function."},
    {LambdaRemainingTimeInMilliseconds, "LambdaRemainingTimeInMilliseconds", "Time in milliseconds left before the execution times out."},
    {LambdaTimeGapBetweenInvokesInMilliseconds, "LambdaTimeGapBetweenInvokesInMilliseconds", "Time in milliseconds between two invocations of the Lambda function."},
    {LambdaPreviousExecutionTimeInMilliseconds, "LambdaPreviousExecutionTimeInMilliseconds", "Time in milliseconds for the previous Lambda invocation."},
  )

  # Details about the metric that the analysis used when it detected the
  # anomaly. The metric what is analyzed to create recommendations. It
  # includes the name of the frame that was analyzed and the type and thread
  # states used to derive the metric value for that frame.
  class Metric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the method that appears as a frame in any stack in a
    # profile.
    member frame_name : ::String, "frameName", required: true

    # **Required.**
    # A type that specifies how a metric for a frame is analyzed. The
    # supported value `AggregatedRelativeTotalTime` is an aggregation of the
    # metric value for one frame that is calculated across the occurences of
    # all frames in a profile.
    member type_ : (AWS::CodeGuruProfiler::MetricType | ::String), "type", converter: AWS::CodeGuruProfiler::Converters::MetricType, required: true

    # **Required.**
    # The list of application runtime thread states that is used to
    # calculate the metric value for the frame.
    member thread_states : ::Array(::String), "threadStates", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::MetricType, MetricType,
    {AggregatedRelativeTotalTime, "AggregatedRelativeTotalTime", "Metric value aggregated for all instances of a frame name in a profile\nrelative to the root frame."},
  )

  # The configuration for notifications stored for each profiling group.
  # This includes up to to two channels and a list of event publishers
  # associated with each channel.
  class NotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of up to two channels to be used for sending notifications for
    # events detected from the application profile.
    member channels : ::Array(AWS::CodeGuruProfiler::Channel), "channels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruProfiler::OrderBy, OrderBy,
    {TimestampDescending, "TimestampDescending", "Order by timestamp in descending order."},
    {TimestampAscending, "TimestampAscending", "Order by timestamp in ascending order."},
  )

  # A set of rules used to make a recommendation during an analysis.
  class Pattern
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The universally unique identifier (UUID) of this pattern.
    member id : ::String, "id"

    # The name for this pattern.
    member name : ::String, "name"

    # The description of the recommendation. This explains a potential
    # inefficiency in a profiled application.
    member description : ::String, "description"

    # A string that contains the steps recommended to address the potential
    # inefficiency.
    member resolution_steps : ::String, "resolutionSteps"

    # A list of frame names that were searched during the analysis that
    # generated a recommendation.
    member target_frames : ::Array(::Array(::String)), "targetFrames"

    # The percentage of time an application spends in one method that
    # triggers a recommendation. The percentage of time is the same as the
    # percentage of the total gathered sample counts during analysis.
    member threshold_percent : ::Float64, "thresholdPercent", default: 0.0, converter: AWS::JSON::Float64Converter

    # A list of the different counters used to determine if there is a
    # match.
    member counters_to_aggregate : ::Array(::String), "countersToAggregate"

    define_shape_methods
  end

  # The structure representing the postAgentProfileRequest.
  class PostAgentProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group with the aggregated profile that
    # receives the submitted profiling data.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # The submitted profiling data.
    member agent_profile : ::Bytes, "agentProfile", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob, payload_required: true}

    # **Required.**
    # The format of the submitted profiling data. The format maps to the
    # `Accept` and `Content-Type` headers of the HTTP request. You can
    # specify one of the following: or the default .
    #
    # - `application/json` — standard JSON format
    # - `application/x-amzn-ion` — the Amazon Ion data format. For more
    #   information, see [Amazon Ion](http://amzn.github.io/ion-docs/).
    member content_type : ::String, "contentType", ignore_serialize: true, required: true, http: {location: :header, wire: "Content-Type"}

    # Amazon CodeGuru Profiler uses this universally unique identifier
    # (UUID) to prevent the accidental submission of duplicate profiling
    # data if there are failures and retries.
    member profile_token : ::String, "profileToken", ignore_serialize: true, http: {location: :query, wire: "profileToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @profile_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The structure representing the postAgentProfileResponse.
  class PostAgentProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the start time of a profile.
  class ProfileTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time of a profile. It is specified using the ISO 8601
    # format. For example, 2020-06-01T13:15:02.001Z represents 1 millisecond
    # past June 1, 2020 1:15:02 PM UTC.
    member start : ::Time, "start", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains information about a profiling group.
  class ProfilingGroupDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the profiling group.
    member name : ::String, "name"

    # An
    # [`AgentOrchestrationConfig`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_AgentOrchestrationConfig.html)
    # object that indicates if the profiling group is enabled for profiled
    # or not.
    member agent_orchestration_config : AWS::CodeGuruProfiler::AgentOrchestrationConfig, "agentOrchestrationConfig"

    # The Amazon Resource Name (ARN) identifying the profiling group
    # resource.
    member arn : ::String, "arn"

    # The time when the profiling group was created. Specify using the ISO
    # 8601 format. For example, 2020-06-01T13:15:02.001Z represents 1
    # millisecond past June 1, 2020 1:15:02 PM UTC.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time when the profiling group was last updated. Specify
    # using the ISO 8601 format. For example, 2020-06-01T13:15:02.001Z
    # represents 1 millisecond past June 1, 2020 1:15:02 PM UTC.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # A
    # [`ProfilingStatus`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingStatus.html)
    # object that includes information about the last time a profile agent
    # pinged back, the last time a profile was received, and the aggregation
    # period and start time for the most recent aggregated profile.
    member profiling_status : AWS::CodeGuruProfiler::ProfilingStatus, "profilingStatus"

    # The compute platform of the profiling group. If it is set to
    # `AWSLambda`, then the profiled application runs on AWS Lambda. If it
    # is set to `Default`, then the profiled application runs on a compute
    # platform that is not AWS Lambda, such an Amazon EC2 instance, an
    # on-premises server, or a different platform. The default is `Default`.
    member compute_platform : (AWS::CodeGuruProfiler::ComputePlatform | ::String), "computePlatform", converter: AWS::CodeGuruProfiler::Converters::ComputePlatform

    # A list of the tags that belong to this profiling group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Profiling status includes information about the last time a profile
  # agent pinged back, the last time a profile was received, and the
  # aggregation period and start time for the most recent aggregated
  # profile.
  class ProfilingStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time when the most recent profile was received. Specify
    # using the ISO 8601 format. For example, 2020-06-01T13:15:02.001Z
    # represents 1 millisecond past June 1, 2020 1:15:02 PM UTC.
    member latest_agent_profile_reported_at : ::Time, "latestAgentProfileReportedAt", converter: AWS::JSON::DateTimeStringConverter

    # An
    # [`AggregatedProfileTime`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_AggregatedProfileTime.html)
    # object that contains the aggregation period and start time for an
    # aggregated profile.
    member latest_aggregated_profile : AWS::CodeGuruProfiler::AggregatedProfileTime, "latestAggregatedProfile"

    # The date and time when the profiling agent most recently pinged back.
    # Specify using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member latest_agent_orchestrated_at : ::Time, "latestAgentOrchestratedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The structure representing the `putPermissionRequest`.
  class PutPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group to grant access to.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # Specifies an action group that contains permissions to add to a
    # profiling group resource. One action group is supported,
    # `agentPermissions`, which grants permission to perform actions
    # required by the profiling agent, `ConfigureAgent` and
    # `PostAgentProfile` permissions.
    member action_group : (AWS::CodeGuruProfiler::ActionGroup | ::String), "actionGroup", converter: AWS::CodeGuruProfiler::Converters::ActionGroup, ignore_serialize: true, required: true, http: {location: :label, wire: "actionGroup"}

    # **Required.**
    # A list ARNs for the roles and users you want to grant access to the
    # profiling group. Wildcards are not are supported in the ARNs.
    member principals : ::Array(::String), "principals", required: true

    # A universally unique identifier (UUID) for the revision of the policy
    # you are adding to the profiling group. Do not specify this when you
    # add permissions to a profiling group for the first time. If a policy
    # already exists on the profiling group, you must specify the
    # `revisionId`.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  # The structure representing the `putPermissionResponse`.
  class PutPermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON-formatted resource-based policy on the profiling group that
    # includes the added permissions.
    member policy : ::String, "policy", required: true

    # **Required.**
    # A universally unique identifier (UUID) for the revision of the
    # resource-based policy that includes the added permissions. The
    # JSON-formatted policy is in the `policy` element of the response.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  # A potential improvement that was found from analyzing the profiling
  # data.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # How many different places in the profile graph triggered a match.
    member all_matches_count : ::Int32, "allMatchesCount", required: true

    # **Required.**
    # How much of the total sample count is potentially affected.
    member all_matches_sum : ::Float64, "allMatchesSum", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The pattern that analysis recognized in the profile to make this
    # recommendation.
    member pattern : AWS::CodeGuruProfiler::Pattern, "pattern", required: true

    # **Required.**
    # List of the matches with most impact.
    member top_matches : ::Array(AWS::CodeGuruProfiler::Match), "topMatches", required: true

    # **Required.**
    # The start time of the profile that was used by this analysis. This is
    # specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # End time of the profile that was used by this analysis. This is
    # specified using the ISO 8601 format. For example,
    # 2020-06-01T13:15:02.001Z represents 1 millisecond past June 1, 2020
    # 1:15:02 PM UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The structure representing the RemoveNotificationChannelRequest.
  class RemoveNotificationChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group we want to change notification
    # configuration for.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # The id of the channel that we want to stop receiving notifications.
    member channel_id : ::String, "channelId", ignore_serialize: true, required: true, http: {location: :label, wire: "channelId"}

    define_shape_methods
  end

  # The structure representing the RemoveNotificationChannelResponse.
  class RemoveNotificationChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new notification configuration for this profiling group.
    member notification_configuration : AWS::CodeGuruProfiler::NotificationConfiguration, "notificationConfiguration"

    define_shape_methods
  end

  # The structure representing the `removePermissionRequest`.
  class RemovePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # Specifies an action group that contains the permissions to remove from
    # a profiling group's resource-based policy. One action group is
    # supported, `agentPermissions`, which grants `ConfigureAgent` and
    # `PostAgentProfile` permissions.
    member action_group : (AWS::CodeGuruProfiler::ActionGroup | ::String), "actionGroup", converter: AWS::CodeGuruProfiler::Converters::ActionGroup, ignore_serialize: true, required: true, http: {location: :label, wire: "actionGroup"}

    # **Required.**
    # A universally unique identifier (UUID) for the revision of the
    # resource-based policy from which you want to remove permissions.
    member revision_id : ::String, "revisionId", ignore_serialize: true, required: true, http: {location: :query, wire: "revisionId"}

    define_shape_methods
  end

  # The structure representing the `removePermissionResponse`.
  class RemovePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON-formatted resource-based policy on the profiling group after
    # the specified permissions were removed.
    member policy : ::String, "policy", required: true

    # **Required.**
    # A universally unique identifier (UUID) for the revision of the
    # resource-based policy after the specified permissions were removed.
    # The updated JSON-formatted policy is in the `policy` element of the
    # response.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource specified in the request does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded your service quota. To perform the requested action,
  # remove some of the relevant resources, or use [Service
  # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html)
  # to request a service quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The structure representing the SubmitFeedbackRequest.
  class SubmitFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group that is associated with the analysis
    # data.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # The universally unique identifier (UUID) of the
    # [`AnomalyInstance`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_AnomalyInstance.html)
    # object that is included in the analysis data.
    member anomaly_instance_id : ::String, "anomalyInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "anomalyInstanceId"}

    # **Required.**
    # The feedback tpye. Thee are two valid values, `Positive` and
    # `Negative`.
    member type_ : (AWS::CodeGuruProfiler::FeedbackType | ::String), "type", converter: AWS::CodeGuruProfiler::Converters::FeedbackType, required: true

    # Optional feedback about this anomaly.
    member comment : ::String, "comment"

    define_shape_methods
  end

  # The structure representing the SubmitFeedbackResponse.
  class SubmitFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that the tags are added
    # to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tags that are added to the specified resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A data type that contains a `Timestamp` object. This is specified using
  # the ISO 8601 format. For example, 2020-06-01T13:15:02.001Z represents 1
  # millisecond past June 1, 2020 1:15:02 PM UTC.
  class TimestampStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A `Timestamp`. This is specified using the ISO 8601 format. For
    # example, 2020-06-01T13:15:02.001Z represents 1 millisecond past June
    # 1, 2020 1:15:02 PM UTC.
    member value : ::Time, "value", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that contains the tags
    # to remove.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of tag keys. Existing tags of resources with keys in this list
    # are removed from the specified resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The structure representing the updateProfilingGroupRequest.
  class UpdateProfilingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profiling group to update.
    member profiling_group_name : ::String, "profilingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "profilingGroupName"}

    # **Required.**
    # Specifies whether profiling is enabled or disabled for a profiling
    # group.
    member agent_orchestration_config : AWS::CodeGuruProfiler::AgentOrchestrationConfig, "agentOrchestrationConfig", required: true

    define_shape_methods
  end

  # The structure representing the updateProfilingGroupResponse.
  class UpdateProfilingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # that contains information about the returned updated profiling group.
    member profiling_group : AWS::CodeGuruProfiler::ProfilingGroupDescription, "profilingGroup", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "profilingGroup"}

    define_shape_methods
  end

  # Feedback that can be submitted for each instance of an anomaly by the
  # user. Feedback is be used for improvements in generating recommendations
  # for the application.
  class UserFeedback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Optional `Positive` or `Negative` feedback submitted by the user about
    # whether the recommendation is useful or not.
    member type_ : (AWS::CodeGuruProfiler::FeedbackType | ::String), "type", converter: AWS::CodeGuruProfiler::Converters::FeedbackType, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The parameter is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
