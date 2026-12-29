require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AutoScalingPlans
  # Represents an application source.
  class ApplicationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a AWS CloudFormation stack.
    member cloud_formation_stack_arn : ::String, "CloudFormationStackARN"

    # A set of tags (up to 50).
    member tag_filters : ::Array(AWS::AutoScalingPlans::TagFilter), "TagFilters"

    define_shape_methods
  end

  struct ConcurrentUpdateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Concurrent updates caused an exception, for example, if you request an
  # update to a scaling plan that already has a pending update.
  class ConcurrentUpdateException < ServiceError
    json_error ConcurrentUpdateExceptionPayload, message: message, message_key: "Message"
  end

  class CreateScalingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling plan. Names cannot contain vertical bars,
    # colons, or forward slashes.
    member scaling_plan_name : ::String, "ScalingPlanName", required: true

    # **Required.**
    # A CloudFormation stack or set of tags. You can create one scaling plan
    # per application source.
    #
    # For more information, see
    # [ApplicationSource](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_ApplicationSource.html)
    # in the *AWS Auto Scaling API Reference*.
    member application_source : AWS::AutoScalingPlans::ApplicationSource, "ApplicationSource", required: true

    # **Required.**
    # The scaling instructions.
    #
    # For more information, see
    # [ScalingInstruction](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_ScalingInstruction.html)
    # in the *AWS Auto Scaling API Reference*.
    member scaling_instructions : ::Array(AWS::AutoScalingPlans::ScalingInstruction), "ScalingInstructions", required: true

    define_shape_methods
  end

  class CreateScalingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version number of the scaling plan. This value is always `1`.
    # Currently, you cannot have multiple scaling plan versions.
    member scaling_plan_version : ::Int64, "ScalingPlanVersion", required: true

    define_shape_methods
  end

  # Represents a CloudWatch metric of your choosing that can be used for
  # predictive scaling.
  #
  # For predictive scaling to work with a customized load metric
  # specification, AWS Auto Scaling needs access to the `Sum` and `Average`
  # statistics that CloudWatch computes from metric data.
  #
  # When you choose a load metric, make sure that the required `Sum` and
  # `Average` statistics for your metric are available in CloudWatch and
  # that they provide relevant data for predictive scaling. The `Sum`
  # statistic must represent the total load on the resource, and the
  # `Average` statistic must represent the average load per capacity unit of
  # the resource. For example, there is a metric that counts the number of
  # requests processed by your Auto Scaling group. If the `Sum` statistic
  # represents the total request count processed by the group, then the
  # `Average` statistic for the specified metric must represent the average
  # request count processed by each instance of the group.
  #
  # If you publish your own metrics, you can aggregate the data points at a
  # given interval and then publish the aggregated data points to
  # CloudWatch. Before AWS Auto Scaling generates the forecast, it sums up
  # all the metric data points that occurred within each hour to match the
  # granularity period that is used in the forecast (60 minutes).
  #
  # For information about terminology, available metrics, or how to publish
  # new metrics, see [Amazon CloudWatch
  # Concepts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html)
  # in the *Amazon CloudWatch User Guide*.
  #
  # After creating your scaling plan, you can use the AWS Auto Scaling
  # console to visualize forecasts for the specified metric. For more
  # information, see [View Scaling Information for a
  # Resource](https://docs.aws.amazon.com/autoscaling/plans/userguide/gs-create-scaling-plan.html#gs-view-resource)
  # in the *AWS Auto Scaling User Guide*.
  class CustomizedLoadMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the metric.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The namespace of the metric.
    member namespace : ::String, "Namespace", required: true

    # **Required.**
    # The statistic of the metric. The only valid value is `Sum`.
    member statistic : (AWS::AutoScalingPlans::MetricStatistic | ::String), "Statistic", converter: AWS::AutoScalingPlans::Converters::MetricStatistic, required: true

    # The dimensions of the metric.
    #
    # Conditional: If you published your metric with dimensions, you must
    # specify the same dimensions in your customized load metric
    # specification.
    member dimensions : ::Array(AWS::AutoScalingPlans::MetricDimension), "Dimensions"

    # The unit of the metric.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  # Represents a CloudWatch metric of your choosing that can be used for
  # dynamic scaling as part of a target tracking scaling policy.
  #
  # To create your customized scaling metric specification:
  #
  # - Add values for each required parameter from CloudWatch. You can use an
  #   existing metric, or a new metric that you create. To use your own
  #   metric, you must first publish the metric to CloudWatch. For more
  #   information, see [Publish Custom
  #   Metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html)
  #   in the *Amazon CloudWatch User Guide*.
  # - Choose a metric that changes proportionally with capacity. The value
  #   of the metric should increase or decrease in inverse proportion to the
  #   number of capacity units. That is, the value of the metric should
  #   decrease when capacity increases.
  #
  # For information about terminology, available metrics, or how to publish
  # new metrics, see [Amazon CloudWatch
  # Concepts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html)
  # in the *Amazon CloudWatch User Guide*.
  class CustomizedScalingMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the metric.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The namespace of the metric.
    member namespace : ::String, "Namespace", required: true

    # **Required.**
    # The statistic of the metric.
    member statistic : (AWS::AutoScalingPlans::MetricStatistic | ::String), "Statistic", converter: AWS::AutoScalingPlans::Converters::MetricStatistic, required: true

    # The dimensions of the metric.
    #
    # Conditional: If you published your metric with dimensions, you must
    # specify the same dimensions in your customized scaling metric
    # specification.
    member dimensions : ::Array(AWS::AutoScalingPlans::MetricDimension), "Dimensions"

    # The unit of the metric.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  # Represents a single value in the forecast data used for predictive
  # scaling.
  class Datapoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time stamp for the data point in UTC format.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The value of the data point.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class DeleteScalingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling plan.
    member scaling_plan_name : ::String, "ScalingPlanName", required: true

    # **Required.**
    # The version number of the scaling plan. Currently, the only valid
    # value is `1`.
    member scaling_plan_version : ::Int64, "ScalingPlanVersion", required: true

    define_shape_methods
  end

  class DeleteScalingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeScalingPlanResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling plan.
    member scaling_plan_name : ::String, "ScalingPlanName", required: true

    # **Required.**
    # The version number of the scaling plan. Currently, the only valid
    # value is `1`.
    member scaling_plan_version : ::Int64, "ScalingPlanVersion", required: true

    # The maximum number of scalable resources to return. The value must be
    # between 1 and 50. The default value is 50.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScalingPlanResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the scalable resources.
    member scaling_plan_resources : ::Array(AWS::AutoScalingPlans::ScalingPlanResource), "ScalingPlanResources"

    # The token required to get the next set of results. This value is
    # `null` if there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScalingPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the scaling plans (up to 10). If you specify application
    # sources, you cannot specify scaling plan names.
    member scaling_plan_names : ::Array(::String), "ScalingPlanNames"

    # The version number of the scaling plan. Currently, the only valid
    # value is `1`.
    #
    # **Note:**
    #
    # If you specify a scaling plan version, you must also specify a scaling
    # plan name.
    member scaling_plan_version : ::Int64, "ScalingPlanVersion"

    # The sources for the applications (up to 10). If you specify scaling
    # plan names, you cannot specify application sources.
    member application_sources : ::Array(AWS::AutoScalingPlans::ApplicationSource), "ApplicationSources"

    # The maximum number of scalable resources to return. This value can be
    # between 1 and 50. The default value is 50.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScalingPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the scaling plans.
    member scaling_plans : ::Array(AWS::AutoScalingPlans::ScalingPlan), "ScalingPlans"

    # The token required to get the next set of results. This value is
    # `null` if there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::ForecastDataType, ForecastDataType,
    {CapacityForecast, "CapacityForecast", ""},
    {LoadForecast, "LoadForecast", ""},
    {ScheduledActionMinCapacity, "ScheduledActionMinCapacity", ""},
    {ScheduledActionMaxCapacity, "ScheduledActionMaxCapacity", ""},
  )

  class GetScalingPlanResourceForecastDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling plan.
    member scaling_plan_name : ::String, "ScalingPlanName", required: true

    # **Required.**
    # The version number of the scaling plan. Currently, the only valid
    # value is `1`.
    member scaling_plan_version : ::Int64, "ScalingPlanVersion", required: true

    # **Required.**
    # The namespace of the AWS service. The only valid value is
    # `autoscaling`.
    member service_namespace : (AWS::AutoScalingPlans::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::AutoScalingPlans::Converters::ServiceNamespace, required: true

    # **Required.**
    # The ID of the resource. This string consists of a prefix
    # (`autoScalingGroup`) followed by the name of a specified Auto Scaling
    # group (`my-asg`). Example: `autoScalingGroup/my-asg`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension for the resource. The only valid value is
    # `autoscaling:autoScalingGroup:DesiredCapacity`.
    member scalable_dimension : (AWS::AutoScalingPlans::ScalableDimension | ::String), "ScalableDimension", converter: AWS::AutoScalingPlans::Converters::ScalableDimension, required: true

    # **Required.**
    # The type of forecast data to get.
    #
    # - `LoadForecast`: The load metric forecast.
    # - `CapacityForecast`: The capacity forecast.
    # - `ScheduledActionMinCapacity`: The minimum capacity for each
    #   scheduled scaling action. This data is calculated as the larger of
    #   two values: the capacity forecast or the minimum capacity in the
    #   scaling instruction.
    # - `ScheduledActionMaxCapacity`: The maximum capacity for each
    #   scheduled scaling action. The calculation used is determined by the
    #   predictive scaling maximum capacity behavior setting in the scaling
    #   instruction.
    member forecast_data_type : (AWS::AutoScalingPlans::ForecastDataType | ::String), "ForecastDataType", converter: AWS::AutoScalingPlans::Converters::ForecastDataType, required: true

    # **Required.**
    # The inclusive start time of the time range for the forecast data to
    # get. The date and time can be at most 56 days before the current date
    # and time.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The exclusive end time of the time range for the forecast data to get.
    # The maximum time duration between the start and end time is seven
    # days.
    #
    # Although this parameter can accept a date and time that is more than
    # two days in the future, the availability of forecast data has limits.
    # AWS Auto Scaling only issues forecasts for periods of two days in
    # advance.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetScalingPlanResourceForecastDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data points to return.
    member datapoints : ::Array(AWS::AutoScalingPlans::Datapoint), "Datapoints", required: true

    define_shape_methods
  end

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service encountered an internal error.
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The token provided is not valid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your account exceeded a limit. This exception is thrown when a
  # per-account resource limit is exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::LoadMetricType, LoadMetricType,
    {AsgTotalCpuUtilization, "ASGTotalCPUUtilization", ""},
    {AsgTotalNetworkIn, "ASGTotalNetworkIn", ""},
    {AsgTotalNetworkOut, "ASGTotalNetworkOut", ""},
    {AlbTargetGroupRequestCount, "ALBTargetGroupRequestCount", ""},
  )

  # Represents a dimension for a customized metric.
  class MetricDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dimension.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the dimension.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::MetricStatistic, MetricStatistic,
    {Average, "Average", ""},
    {Minimum, "Minimum", ""},
    {Maximum, "Maximum", ""},
    {SampleCount, "SampleCount", ""},
    {Sum, "Sum", ""},
  )

  struct ObjectNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified object could not be found.
  class ObjectNotFoundException < ServiceError
    json_error ObjectNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::PolicyType, PolicyType,
    {TargetTrackingScaling, "TargetTrackingScaling", ""},
  )

  # Represents a predefined metric that can be used for predictive scaling.
  #
  # After creating your scaling plan, you can use the AWS Auto Scaling
  # console to visualize forecasts for the specified metric. For more
  # information, see [View Scaling Information for a
  # Resource](https://docs.aws.amazon.com/autoscaling/plans/userguide/gs-create-scaling-plan.html#gs-view-resource)
  # in the *AWS Auto Scaling User Guide*.
  class PredefinedLoadMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric type.
    member predefined_load_metric_type : (AWS::AutoScalingPlans::LoadMetricType | ::String), "PredefinedLoadMetricType", converter: AWS::AutoScalingPlans::Converters::LoadMetricType, required: true

    # Identifies the resource associated with the metric type. You can't
    # specify a resource label unless the metric type is
    # `ALBTargetGroupRequestCount` and there is a target group for an
    # Application Load Balancer attached to the Auto Scaling group.
    #
    # You create the resource label by appending the final portion of the
    # load balancer ARN and the final portion of the target group ARN into a
    # single value, separated by a forward slash (/). The format is
    # app///targetgroup//, where:
    #
    # - app// is the final portion of the load balancer ARN
    # - targetgroup// is the final portion of the target group ARN.
    #
    # This is an example:
    # app/EC2Co-EcsEl-1TKLTMITMM0EO/f37c06a68c1748aa/targetgroup/EC2Co-Defau-LDNM7Q3ZH1ZN/6d4ea56ca2d6a18d.
    #
    # To find the ARN for an Application Load Balancer, use the
    # [DescribeLoadBalancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeLoadBalancers.html)
    # API operation. To find the ARN for the target group, use the
    # [DescribeTargetGroups](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeTargetGroups.html)
    # API operation.
    member resource_label : ::String, "ResourceLabel"

    define_shape_methods
  end

  # Represents a predefined metric that can be used for dynamic scaling as
  # part of a target tracking scaling policy.
  class PredefinedScalingMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric type. The `ALBRequestCountPerTarget` metric type applies
    # only to Auto Scaling groups, Spot Fleet requests, and ECS services.
    member predefined_scaling_metric_type : (AWS::AutoScalingPlans::ScalingMetricType | ::String), "PredefinedScalingMetricType", converter: AWS::AutoScalingPlans::Converters::ScalingMetricType, required: true

    # Identifies the resource associated with the metric type. You can't
    # specify a resource label unless the metric type is
    # `ALBRequestCountPerTarget` and there is a target group for an
    # Application Load Balancer attached to the Auto Scaling group, Spot
    # Fleet request, or ECS service.
    #
    # You create the resource label by appending the final portion of the
    # load balancer ARN and the final portion of the target group ARN into a
    # single value, separated by a forward slash (/). The format is
    # app///targetgroup//, where:
    #
    # - app// is the final portion of the load balancer ARN
    # - targetgroup// is the final portion of the target group ARN.
    #
    # This is an example:
    # app/EC2Co-EcsEl-1TKLTMITMM0EO/f37c06a68c1748aa/targetgroup/EC2Co-Defau-LDNM7Q3ZH1ZN/6d4ea56ca2d6a18d.
    #
    # To find the ARN for an Application Load Balancer, use the
    # [DescribeLoadBalancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeLoadBalancers.html)
    # API operation. To find the ARN for the target group, use the
    # [DescribeTargetGroups](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeTargetGroups.html)
    # API operation.
    member resource_label : ::String, "ResourceLabel"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::PredictiveScalingMaxCapacityBehavior, PredictiveScalingMaxCapacityBehavior,
    {SetForecastCapacityToMaxCapacity, "SetForecastCapacityToMaxCapacity", ""},
    {SetMaxCapacityToForecastCapacity, "SetMaxCapacityToForecastCapacity", ""},
    {SetMaxCapacityAboveForecastCapacity, "SetMaxCapacityAboveForecastCapacity", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::PredictiveScalingMode, PredictiveScalingMode,
    {ForecastAndScale, "ForecastAndScale", ""},
    {ForecastOnly, "ForecastOnly", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::ScalableDimension, ScalableDimension,
    {AutoScalingGroupDesiredCapacity, "autoscaling:autoScalingGroup:DesiredCapacity", ""},
    {EcsServiceDesiredCount, "ecs:service:DesiredCount", ""},
    {Ec2SpotFleetRequestTargetCapacity, "ec2:spot-fleet-request:TargetCapacity", ""},
    {RdsClusterReadReplicaCount, "rds:cluster:ReadReplicaCount", ""},
    {DynamoDbTableReadCapacityUnits, "dynamodb:table:ReadCapacityUnits", ""},
    {DynamoDbTableWriteCapacityUnits, "dynamodb:table:WriteCapacityUnits", ""},
    {DynamoDbIndexReadCapacityUnits, "dynamodb:index:ReadCapacityUnits", ""},
    {DynamoDbIndexWriteCapacityUnits, "dynamodb:index:WriteCapacityUnits", ""},
  )

  # Describes a scaling instruction for a scalable resource in a scaling
  # plan. Each scaling instruction applies to one resource.
  #
  # AWS Auto Scaling creates target tracking scaling policies based on the
  # scaling instructions. Target tracking scaling policies adjust the
  # capacity of your scalable resource as required to maintain resource
  # utilization at the target value that you specified.
  #
  # AWS Auto Scaling also configures predictive scaling for your Amazon EC2
  # Auto Scaling groups using a subset of parameters, including the load
  # metric, the scaling metric, the target value for the scaling metric, the
  # predictive scaling mode (forecast and scale or forecast only), and the
  # desired behavior when the forecast capacity exceeds the maximum capacity
  # of the resource. With predictive scaling, AWS Auto Scaling generates
  # forecasts with traffic predictions for the two days ahead and schedules
  # scaling actions that proactively add and remove resource capacity to
  # match the forecast.
  #
  # **Important:**
  #
  # We recommend waiting a minimum of 24 hours after creating an Auto
  # Scaling group to configure predictive scaling. At minimum, there must be
  # 24 hours of historical data to generate a forecast. For more
  # information, see [Best Practices for AWS Auto
  # Scaling](https://docs.aws.amazon.com/autoscaling/plans/userguide/gs-best-practices.html)
  # in the *AWS Auto Scaling User Guide*.
  class ScalingInstruction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the AWS service.
    member service_namespace : (AWS::AutoScalingPlans::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::AutoScalingPlans::Converters::ServiceNamespace, required: true

    # **Required.**
    # The ID of the resource. This string consists of the resource type and
    # unique identifier.
    #
    # - Auto Scaling group - The resource type is `autoScalingGroup` and the
    #   unique identifier is the name of the Auto Scaling group. Example:
    #   `autoScalingGroup/my-asg`.
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/default/sample-webapp`.
    # - Spot Fleet request - The resource type is `spot-fleet-request` and
    #   the unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the resource ID. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the resource ID. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension associated with the resource.
    #
    # - `autoscaling:autoScalingGroup:DesiredCapacity` - The desired
    #   capacity of an Auto Scaling group.
    # - `ecs:service:DesiredCount` - The desired task count of an ECS
    #   service.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet request.
    # - `dynamodb:table:ReadCapacityUnits` - The provisioned read capacity
    #   for a DynamoDB table.
    # - `dynamodb:table:WriteCapacityUnits` - The provisioned write capacity
    #   for a DynamoDB table.
    # - `dynamodb:index:ReadCapacityUnits` - The provisioned read capacity
    #   for a DynamoDB global secondary index.
    # - `dynamodb:index:WriteCapacityUnits` - The provisioned write capacity
    #   for a DynamoDB global secondary index.
    # - `rds:cluster:ReadReplicaCount` - The count of Aurora Replicas in an
    #   Aurora DB cluster. Available for Aurora MySQL-compatible edition and
    #   Aurora PostgreSQL-compatible edition.
    member scalable_dimension : (AWS::AutoScalingPlans::ScalableDimension | ::String), "ScalableDimension", converter: AWS::AutoScalingPlans::Converters::ScalableDimension, required: true

    # **Required.**
    # The minimum capacity of the resource.
    member min_capacity : ::Int32, "MinCapacity", required: true

    # **Required.**
    # The maximum capacity of the resource. The exception to this upper
    # limit is if you specify a non-default setting for
    # **PredictiveScalingMaxCapacityBehavior**.
    member max_capacity : ::Int32, "MaxCapacity", required: true

    # **Required.**
    # The target tracking configurations (up to 10). Each of these
    # structures must specify a unique scaling metric and a target value for
    # the metric.
    member target_tracking_configurations : ::Array(AWS::AutoScalingPlans::TargetTrackingConfiguration), "TargetTrackingConfigurations", required: true

    # The predefined load metric to use for predictive scaling. This
    # parameter or a **CustomizedLoadMetricSpecification** is required when
    # configuring predictive scaling, and cannot be used otherwise.
    member predefined_load_metric_specification : AWS::AutoScalingPlans::PredefinedLoadMetricSpecification, "PredefinedLoadMetricSpecification"

    # The customized load metric to use for predictive scaling. This
    # parameter or a **PredefinedLoadMetricSpecification** is required when
    # configuring predictive scaling, and cannot be used otherwise.
    member customized_load_metric_specification : AWS::AutoScalingPlans::CustomizedLoadMetricSpecification, "CustomizedLoadMetricSpecification"

    # The amount of time, in seconds, to buffer the run time of scheduled
    # scaling actions when scaling out. For example, if the forecast says to
    # add capacity at 10:00 AM, and the buffer time is 5 minutes, then the
    # run time of the corresponding scheduled scaling action will be 9:55
    # AM. The intention is to give resources time to be provisioned. For
    # example, it can take a few minutes to launch an EC2 instance. The
    # actual amount of time required depends on several factors, such as the
    # size of the instance and whether there are startup scripts to
    # complete.
    #
    # The value must be less than the forecast interval duration of 3600
    # seconds (60 minutes). The default is 300 seconds.
    #
    # Only valid when configuring predictive scaling.
    member scheduled_action_buffer_time : ::Int32, "ScheduledActionBufferTime"

    # Defines the behavior that should be applied if the forecast capacity
    # approaches or exceeds the maximum capacity specified for the resource.
    # The default value is `SetForecastCapacityToMaxCapacity`.
    #
    # The following are possible values:
    #
    # - `SetForecastCapacityToMaxCapacity` - AWS Auto Scaling cannot scale
    #   resource capacity higher than the maximum capacity. The maximum
    #   capacity is enforced as a hard limit.
    # - `SetMaxCapacityToForecastCapacity` - AWS Auto Scaling may scale
    #   resource capacity higher than the maximum capacity to equal but not
    #   exceed forecast capacity.
    # - `SetMaxCapacityAboveForecastCapacity` - AWS Auto Scaling may scale
    #   resource capacity higher than the maximum capacity by a specified
    #   buffer value. The intention is to give the target tracking scaling
    #   policy extra capacity if unexpected traffic occurs.
    #
    # Only valid when configuring predictive scaling.
    member predictive_scaling_max_capacity_behavior : (AWS::AutoScalingPlans::PredictiveScalingMaxCapacityBehavior | ::String), "PredictiveScalingMaxCapacityBehavior", converter: AWS::AutoScalingPlans::Converters::PredictiveScalingMaxCapacityBehavior

    # The size of the capacity buffer to use when the forecast capacity is
    # close to or exceeds the maximum capacity. The value is specified as a
    # percentage relative to the forecast capacity. For example, if the
    # buffer is 10, this means a 10 percent buffer, such that if the
    # forecast capacity is 50, and the maximum capacity is 40, then the
    # effective maximum capacity is 55.
    #
    # Only valid when configuring predictive scaling. Required if the
    # **PredictiveScalingMaxCapacityBehavior** is set to
    # `SetMaxCapacityAboveForecastCapacity`, and cannot be used otherwise.
    #
    # The range is 1-100.
    member predictive_scaling_max_capacity_buffer : ::Int32, "PredictiveScalingMaxCapacityBuffer"

    # The predictive scaling mode. The default value is `ForecastAndScale`.
    # Otherwise, AWS Auto Scaling forecasts capacity but does not create any
    # scheduled scaling actions based on the capacity forecast.
    member predictive_scaling_mode : (AWS::AutoScalingPlans::PredictiveScalingMode | ::String), "PredictiveScalingMode", converter: AWS::AutoScalingPlans::Converters::PredictiveScalingMode

    # Controls whether a resource's externally created scaling policies are
    # kept or replaced.
    #
    # The default value is `KeepExternalPolicies`. If the parameter is set
    # to `ReplaceExternalPolicies`, any scaling policies that are external
    # to AWS Auto Scaling are deleted and new target tracking scaling
    # policies created.
    #
    # Only valid when configuring dynamic scaling.
    #
    # Condition: The number of existing policies to be replaced must be less
    # than or equal to 50. If there are more than 50 policies to be
    # replaced, AWS Auto Scaling keeps all existing policies and does not
    # create new ones.
    member scaling_policy_update_behavior : (AWS::AutoScalingPlans::ScalingPolicyUpdateBehavior | ::String), "ScalingPolicyUpdateBehavior", converter: AWS::AutoScalingPlans::Converters::ScalingPolicyUpdateBehavior

    # Controls whether dynamic scaling by AWS Auto Scaling is disabled. When
    # dynamic scaling is enabled, AWS Auto Scaling creates target tracking
    # scaling policies based on the specified target tracking
    # configurations.
    #
    # The default is enabled (`false`).
    member disable_dynamic_scaling : ::Bool, "DisableDynamicScaling"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::ScalingMetricType, ScalingMetricType,
    {AsgAverageCpuUtilization, "ASGAverageCPUUtilization", ""},
    {AsgAverageNetworkIn, "ASGAverageNetworkIn", ""},
    {AsgAverageNetworkOut, "ASGAverageNetworkOut", ""},
    {DynamoDbReadCapacityUtilization, "DynamoDBReadCapacityUtilization", ""},
    {DynamoDbWriteCapacityUtilization, "DynamoDBWriteCapacityUtilization", ""},
    {EcsServiceAverageCpuUtilization, "ECSServiceAverageCPUUtilization", ""},
    {EcsServiceAverageMemoryUtilization, "ECSServiceAverageMemoryUtilization", ""},
    {AlbRequestCountPerTarget, "ALBRequestCountPerTarget", ""},
    {RdsReaderAverageCpuUtilization, "RDSReaderAverageCPUUtilization", ""},
    {RdsReaderAverageDatabaseConnections, "RDSReaderAverageDatabaseConnections", ""},
    {Ec2SpotFleetRequestAverageCpuUtilization, "EC2SpotFleetRequestAverageCPUUtilization", ""},
    {Ec2SpotFleetRequestAverageNetworkIn, "EC2SpotFleetRequestAverageNetworkIn", ""},
    {Ec2SpotFleetRequestAverageNetworkOut, "EC2SpotFleetRequestAverageNetworkOut", ""},
  )

  # Represents a scaling plan.
  class ScalingPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling plan.
    member scaling_plan_name : ::String, "ScalingPlanName", required: true

    # **Required.**
    # The version number of the scaling plan.
    member scaling_plan_version : ::Int64, "ScalingPlanVersion", required: true

    # **Required.**
    # A CloudFormation stack or a set of tags. You can create one scaling
    # plan per application source.
    member application_source : AWS::AutoScalingPlans::ApplicationSource, "ApplicationSource", required: true

    # **Required.**
    # The scaling instructions.
    member scaling_instructions : ::Array(AWS::AutoScalingPlans::ScalingInstruction), "ScalingInstructions", required: true

    # **Required.**
    # The status of the scaling plan.
    #
    # - `Active` - The scaling plan is active.
    # - `ActiveWithProblems` - The scaling plan is active, but the scaling
    #   configuration for one or more resources could not be applied.
    # - `CreationInProgress` - The scaling plan is being created.
    # - `CreationFailed` - The scaling plan could not be created.
    # - `DeletionInProgress` - The scaling plan is being deleted.
    # - `DeletionFailed` - The scaling plan could not be deleted.
    # - `UpdateInProgress` - The scaling plan is being updated.
    # - `UpdateFailed` - The scaling plan could not be updated.
    member status_code : (AWS::AutoScalingPlans::ScalingPlanStatusCode | ::String), "StatusCode", converter: AWS::AutoScalingPlans::Converters::ScalingPlanStatusCode, required: true

    # A simple message about the current status of the scaling plan.
    member status_message : ::String, "StatusMessage"

    # The Unix time stamp when the scaling plan entered the current status.
    member status_start_time : ::Time, "StatusStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The Unix time stamp when the scaling plan was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a scalable resource.
  class ScalingPlanResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling plan.
    member scaling_plan_name : ::String, "ScalingPlanName", required: true

    # **Required.**
    # The version number of the scaling plan.
    member scaling_plan_version : ::Int64, "ScalingPlanVersion", required: true

    # **Required.**
    # The namespace of the AWS service.
    member service_namespace : (AWS::AutoScalingPlans::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::AutoScalingPlans::Converters::ServiceNamespace, required: true

    # **Required.**
    # The ID of the resource. This string consists of the resource type and
    # unique identifier.
    #
    # - Auto Scaling group - The resource type is `autoScalingGroup` and the
    #   unique identifier is the name of the Auto Scaling group. Example:
    #   `autoScalingGroup/my-asg`.
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/default/sample-webapp`.
    # - Spot Fleet request - The resource type is `spot-fleet-request` and
    #   the unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the resource ID. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the resource ID. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension for the resource.
    #
    # - `autoscaling:autoScalingGroup:DesiredCapacity` - The desired
    #   capacity of an Auto Scaling group.
    # - `ecs:service:DesiredCount` - The desired task count of an ECS
    #   service.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet request.
    # - `dynamodb:table:ReadCapacityUnits` - The provisioned read capacity
    #   for a DynamoDB table.
    # - `dynamodb:table:WriteCapacityUnits` - The provisioned write capacity
    #   for a DynamoDB table.
    # - `dynamodb:index:ReadCapacityUnits` - The provisioned read capacity
    #   for a DynamoDB global secondary index.
    # - `dynamodb:index:WriteCapacityUnits` - The provisioned write capacity
    #   for a DynamoDB global secondary index.
    # - `rds:cluster:ReadReplicaCount` - The count of Aurora Replicas in an
    #   Aurora DB cluster. Available for Aurora MySQL-compatible edition and
    #   Aurora PostgreSQL-compatible edition.
    member scalable_dimension : (AWS::AutoScalingPlans::ScalableDimension | ::String), "ScalableDimension", converter: AWS::AutoScalingPlans::Converters::ScalableDimension, required: true

    # **Required.**
    # The scaling status of the resource.
    #
    # - `Active` - The scaling configuration is active.
    # - `Inactive` - The scaling configuration is not active because the
    #   scaling plan is being created or the scaling configuration could not
    #   be applied. Check the status message for more information.
    # - `PartiallyActive` - The scaling configuration is partially active
    #   because the scaling plan is being created or deleted or the scaling
    #   configuration could not be fully applied. Check the status message
    #   for more information.
    member scaling_status_code : (AWS::AutoScalingPlans::ScalingStatusCode | ::String), "ScalingStatusCode", converter: AWS::AutoScalingPlans::Converters::ScalingStatusCode, required: true

    # The scaling policies.
    member scaling_policies : ::Array(AWS::AutoScalingPlans::ScalingPolicy), "ScalingPolicies"

    # A simple message about the current scaling status of the resource.
    member scaling_status_message : ::String, "ScalingStatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::ScalingPlanStatusCode, ScalingPlanStatusCode,
    {Active, "Active", ""},
    {ActiveWithProblems, "ActiveWithProblems", ""},
    {CreationInProgress, "CreationInProgress", ""},
    {CreationFailed, "CreationFailed", ""},
    {DeletionInProgress, "DeletionInProgress", ""},
    {DeletionFailed, "DeletionFailed", ""},
    {UpdateInProgress, "UpdateInProgress", ""},
    {UpdateFailed, "UpdateFailed", ""},
  )

  # Represents a scaling policy.
  class ScalingPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling policy.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # The type of scaling policy.
    member policy_type : (AWS::AutoScalingPlans::PolicyType | ::String), "PolicyType", converter: AWS::AutoScalingPlans::Converters::PolicyType, required: true

    # The target tracking scaling policy. Includes support for predefined or
    # customized metrics.
    member target_tracking_configuration : AWS::AutoScalingPlans::TargetTrackingConfiguration, "TargetTrackingConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::ScalingPolicyUpdateBehavior, ScalingPolicyUpdateBehavior,
    {KeepExternalPolicies, "KeepExternalPolicies", ""},
    {ReplaceExternalPolicies, "ReplaceExternalPolicies", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::ScalingStatusCode, ScalingStatusCode,
    {Inactive, "Inactive", ""},
    {PartiallyActive, "PartiallyActive", ""},
    {Active, "Active", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScalingPlans::ServiceNamespace, ServiceNamespace,
    {Autoscaling, "autoscaling", ""},
    {Ecs, "ecs", ""},
    {Ec2, "ec2", ""},
    {Rds, "rds", ""},
    {Dynamodb, "dynamodb", ""},
  )

  # Represents a tag.
  class TagFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag key.
    member key : ::String, "Key"

    # The tag values (0 to 20).
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # Describes a target tracking configuration to use with AWS Auto Scaling.
  # Used with ScalingInstruction and ScalingPolicy.
  class TargetTrackingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The target value for the metric. Although this property accepts
    # numbers of type Double, it won't accept values that are either too
    # small or too large. Values must be in the range of -2^360 to 2^360.
    member target_value : ::Float64, "TargetValue", converter: AWS::JSON::Float64Converter, required: true

    # A predefined metric. You can specify either a predefined metric or a
    # customized metric.
    member predefined_scaling_metric_specification : AWS::AutoScalingPlans::PredefinedScalingMetricSpecification, "PredefinedScalingMetricSpecification"

    # A customized metric. You can specify either a predefined metric or a
    # customized metric.
    member customized_scaling_metric_specification : AWS::AutoScalingPlans::CustomizedScalingMetricSpecification, "CustomizedScalingMetricSpecification"

    # Indicates whether scale in by the target tracking scaling policy is
    # disabled. If the value is `true`, scale in is disabled and the target
    # tracking scaling policy doesn't remove capacity from the scalable
    # resource. Otherwise, scale in is enabled and the target tracking
    # scaling policy can remove capacity from the scalable resource.
    #
    # The default value is `false`.
    member disable_scale_in : ::Bool, "DisableScaleIn"

    # The amount of time, in seconds, to wait for a previous scale-out
    # activity to take effect. This property is not used if the scalable
    # resource is an Auto Scaling group.
    #
    # With the *scale-out cooldown period*, the intention is to continuously
    # (but not excessively) scale out. After Auto Scaling successfully
    # scales out using a target tracking scaling policy, it starts to
    # calculate the cooldown time. The scaling policy won't increase the
    # desired capacity again unless either a larger scale out is triggered
    # or the cooldown period ends.
    member scale_out_cooldown : ::Int32, "ScaleOutCooldown"

    # The amount of time, in seconds, after a scale-in activity completes
    # before another scale-in activity can start. This property is not used
    # if the scalable resource is an Auto Scaling group.
    #
    # With the *scale-in cooldown period*, the intention is to scale in
    # conservatively to protect your application’s availability, so
    # scale-in activities are blocked until the cooldown period has expired.
    # However, if another alarm triggers a scale-out activity during the
    # scale-in cooldown period, Auto Scaling scales out the target
    # immediately. In this case, the scale-in cooldown period stops and
    # doesn't complete.
    member scale_in_cooldown : ::Int32, "ScaleInCooldown"

    # The estimated time, in seconds, until a newly launched instance can
    # contribute to the CloudWatch metrics. This value is used only if the
    # resource is an Auto Scaling group.
    member estimated_instance_warmup : ::Int32, "EstimatedInstanceWarmup"

    define_shape_methods
  end

  class UpdateScalingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling plan.
    member scaling_plan_name : ::String, "ScalingPlanName", required: true

    # **Required.**
    # The version number of the scaling plan. The only valid value is `1`.
    # Currently, you cannot have multiple scaling plan versions.
    member scaling_plan_version : ::Int64, "ScalingPlanVersion", required: true

    # A CloudFormation stack or set of tags.
    #
    # For more information, see
    # [ApplicationSource](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_ApplicationSource.html)
    # in the *AWS Auto Scaling API Reference*.
    member application_source : AWS::AutoScalingPlans::ApplicationSource, "ApplicationSource"

    # The scaling instructions.
    #
    # For more information, see
    # [ScalingInstruction](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_ScalingInstruction.html)
    # in the *AWS Auto Scaling API Reference*.
    member scaling_instructions : ::Array(AWS::AutoScalingPlans::ScalingInstruction), "ScalingInstructions"

    define_shape_methods
  end

  class UpdateScalingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An exception was thrown for a validation issue. Review the parameters
  # provided.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
