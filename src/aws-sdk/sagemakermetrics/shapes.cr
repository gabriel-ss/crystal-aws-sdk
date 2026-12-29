require "../core/macros/aws_enum"
require "../core/macros/shape_dsl"

module AWS::SageMakerMetrics
  class BatchGetMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Queries made to retrieve training metrics from SageMaker.
    member metric_queries : ::Array(AWS::SageMakerMetrics::MetricQuery), "MetricQueries", required: true

    define_shape_methods
  end

  class BatchGetMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The results of a query to retrieve training metrics from SageMaker.
    member metric_query_results : ::Array(AWS::SageMakerMetrics::MetricQueryResult), "MetricQueryResults"

    define_shape_methods
  end

  # An error that occured when putting the metric data.
  class BatchPutMetricsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of an error that occured when attempting to put
    # metrics.
    #
    # - `METRIC_LIMIT_EXCEEDED`: The maximum amount of metrics per resource
    #   is exceeded.
    # - `INTERNAL_ERROR`: An internal error occured.
    # - `VALIDATION_ERROR`: The metric data failed validation.
    # - `CONFLICT_ERROR`: Multiple requests attempted to modify the same
    #   data simultaneously.
    member code : (AWS::SageMakerMetrics::PutMetricsErrorCode | ::String), "Code", converter: AWS::SageMakerMetrics::Converters::PutMetricsErrorCode

    # An index that corresponds to the metric in the request.
    member metric_index : ::Int32, "MetricIndex"

    define_shape_methods
  end

  class BatchPutMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Trial Component to associate with the metrics. The
    # Trial Component name must be entirely lowercase.
    member trial_component_name : ::String, "TrialComponentName", required: true

    # **Required.**
    # A list of raw metric values to put.
    member metric_data : ::Array(AWS::SageMakerMetrics::RawMetricData), "MetricData", required: true

    define_shape_methods
  end

  class BatchPutMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists any errors that occur when inserting metric data.
    member errors : ::Array(AWS::SageMakerMetrics::BatchPutMetricsError), "Errors"

    define_shape_methods
  end

  # Specifies a query to retrieve training metrics from SageMaker.
  class MetricQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the metric to retrieve.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The ARN of the SageMaker resource to retrieve metrics for.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The metrics stat type of metrics to retrieve.
    member metric_stat : (AWS::SageMakerMetrics::MetricStatistic | ::String), "MetricStat", converter: AWS::SageMakerMetrics::Converters::MetricStatistic, required: true

    # **Required.**
    # The time period of metrics to retrieve.
    member period : (AWS::SageMakerMetrics::Period | ::String), "Period", converter: AWS::SageMakerMetrics::Converters::Period, required: true

    # **Required.**
    # The x-axis type of metrics to retrieve.
    member x_axis_type : (AWS::SageMakerMetrics::XAxisType | ::String), "XAxisType", converter: AWS::SageMakerMetrics::Converters::XAxisType, required: true

    # The start time of metrics to retrieve.
    member start : ::Int64, "Start"

    # The end time of metrics to retrieve.
    member end_ : ::Int64, "End"

    define_shape_methods
  end

  # The result of a query to retrieve training metrics from SageMaker.
  class MetricQueryResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the metric query.
    member status : (AWS::SageMakerMetrics::MetricQueryResultStatus | ::String), "Status", converter: AWS::SageMakerMetrics::Converters::MetricQueryResultStatus, required: true

    # A message describing the status of the metric query.
    member message : ::String, "Message"

    # **Required.**
    # The values for the x-axis of the metrics.
    member x_axis_values : ::Array(::Int64), "XAxisValues", required: true

    # **Required.**
    # The metric values retrieved by the query.
    member metric_values : ::Array(::Float64), "MetricValues", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerMetrics::MetricQueryResultStatus, MetricQueryResultStatus,
    {Complete, "Complete", ""},
    {Truncated, "Truncated", ""},
    {InternalError, "InternalError", ""},
    {ValidationError, "ValidationError", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerMetrics::MetricStatistic, MetricStatistic,
    {Min, "Min", ""},
    {Max, "Max", ""},
    {Avg, "Avg", ""},
    {Count, "Count", ""},
    {StdDev, "StdDev", ""},
    {Last, "Last", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerMetrics::Period, Period,
    {OneMinute, "OneMinute", ""},
    {FiveMinute, "FiveMinute", ""},
    {OneHour, "OneHour", ""},
    {IterationNumber, "IterationNumber", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerMetrics::PutMetricsErrorCode, PutMetricsErrorCode,
    {MetricLimitExceeded, "METRIC_LIMIT_EXCEEDED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {ConflictError, "CONFLICT_ERROR", ""},
  )

  # The raw metric data to associate with the resource.
  class RawMetricData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the metric.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The time that the metric was recorded.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The metric step (epoch).
    member step : ::Int32, "Step"

    # **Required.**
    # The metric value.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerMetrics::XAxisType, XAxisType,
    {IterationNumber, "IterationNumber", ""},
    {Timestamp, "Timestamp", ""},
  )
end
