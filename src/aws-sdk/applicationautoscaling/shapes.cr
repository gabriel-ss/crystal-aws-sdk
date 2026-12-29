require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ApplicationAutoScaling
  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::AdjustmentType, AdjustmentType,
    {ChangeInCapacity, "ChangeInCapacity", ""},
    {PercentChangeInCapacity, "PercentChangeInCapacity", ""},
    {ExactCapacity, "ExactCapacity", ""},
  )

  # Represents a CloudWatch alarm associated with a scaling policy.
  class Alarm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alarm.
    member alarm_name : ::String, "AlarmName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the alarm.
    member alarm_arn : ::String, "AlarmARN", required: true

    define_shape_methods
  end

  # A `GetPredictiveScalingForecast` call returns the capacity forecast for
  # a predictive scaling policy. This structure includes the data points for
  # that capacity forecast, along with the timestamps of those data points.
  class CapacityForecast
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamps for the data points, in UTC format.
    member timestamps : ::Array(::Time), "Timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter), required: true

    # **Required.**
    # The values of the data points.
    member values : ::Array(::Float64), "Values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    define_shape_methods
  end

  struct ConcurrentUpdateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Concurrent updates caused an exception, for example, if you request an
  # update to an Application Auto Scaling resource that already has a
  # pending update.
  class ConcurrentUpdateException < ServiceError
    json_error ConcurrentUpdateExceptionPayload, message: message, message_key: "Message"
  end

  # Represents a CloudWatch metric of your choosing for a target tracking
  # scaling policy to use with Application Auto Scaling.
  #
  # For information about the available metrics for a service, see [Amazon
  # Web Services services that publish CloudWatch
  # metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/aws-services-cloudwatch-metrics.html)
  # in the *Amazon CloudWatch User Guide*.
  #
  # To create your customized metric specification:
  #
  # - Add values for each required parameter from CloudWatch. You can use an
  #   existing metric, or a new metric that you create. To use your own
  #   metric, you must first publish the metric to CloudWatch. For more
  #   information, see [Publish custom
  #   metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html)
  #   in the *Amazon CloudWatch User Guide*.
  # - Choose a metric that changes proportionally with capacity. The value
  #   of the metric should increase or decrease in inverse proportion to the
  #   number of capacity units. That is, the value of the metric should
  #   decrease when capacity increases, and increase when capacity
  #   decreases.
  #
  # For more information about the CloudWatch terminology below, see [Amazon
  # CloudWatch
  # concepts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html)
  # in the *Amazon CloudWatch User Guide*.
  class CustomizedMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric. To get the exact metric name, namespace, and
    # dimensions, inspect the
    # [Metric](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_Metric.html)
    # object that's returned by a call to
    # [ListMetrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_ListMetrics.html).
    member metric_name : ::String, "MetricName"

    # The namespace of the metric.
    member namespace : ::String, "Namespace"

    # The dimensions of the metric.
    #
    # Conditional: If you published your metric with dimensions, you must
    # specify the same dimensions in your scaling policy.
    member dimensions : ::Array(AWS::ApplicationAutoScaling::MetricDimension), "Dimensions"

    # The statistic of the metric.
    member statistic : (AWS::ApplicationAutoScaling::MetricStatistic | ::String), "Statistic", converter: AWS::ApplicationAutoScaling::Converters::MetricStatistic

    # The unit of the metric. For a complete list of the units that
    # CloudWatch supports, see the
    # [MetricDatum](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html)
    # data type in the *Amazon CloudWatch API Reference*.
    member unit : ::String, "Unit"

    # The metrics to include in the target tracking scaling policy, as a
    # metric data query. This can include both raw metric and metric math
    # expressions.
    member metrics : ::Array(AWS::ApplicationAutoScaling::TargetTrackingMetricDataQuery), "Metrics"

    define_shape_methods
  end

  class DeleteScalingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling policy.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The identifier of the resource associated with the scalable target.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    define_shape_methods
  end

  class DeleteScalingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteScheduledActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The name of the scheduled action.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true

    # **Required.**
    # The identifier of the resource associated with the scheduled action.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    define_shape_methods
  end

  class DeleteScheduledActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterScalableTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The identifier of the resource associated with the scalable target.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension associated with the scalable target. This
    # string consists of the service namespace, resource type, and scaling
    # property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    define_shape_methods
  end

  class DeregisterScalableTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeScalableTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # The identifier of the resource associated with the scalable target.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_ids : ::Array(::String), "ResourceIds"

    # The scalable dimension associated with the scalable target. This
    # string consists of the service namespace, resource type, and scaling
    # property. If you specify a scalable dimension, you must also specify a
    # resource ID.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension

    # The maximum number of scalable targets. This value can be between 1
    # and 50. The default value is 50.
    #
    # If this parameter is used, the operation returns up to `MaxResults`
    # results at a time, along with a `NextToken` value. To get the next set
    # of results, include the `NextToken` value in a subsequent call. If
    # this parameter is not used, the operation returns up to 50 results and
    # a `NextToken` value, if applicable.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScalableTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scalable targets that match the request parameters.
    member scalable_targets : ::Array(AWS::ApplicationAutoScaling::ScalableTarget), "ScalableTargets"

    # The token required to get the next set of results. This value is
    # `null` if there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScalingActivitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # The identifier of the resource associated with the scaling activity.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId"

    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property. If you specify a scalable
    # dimension, you must also specify a resource ID.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension

    # The maximum number of scalable targets. This value can be between 1
    # and 50. The default value is 50.
    #
    # If this parameter is used, the operation returns up to `MaxResults`
    # results at a time, along with a `NextToken` value. To get the next set
    # of results, include the `NextToken` value in a subsequent call. If
    # this parameter is not used, the operation returns up to 50 results and
    # a `NextToken` value, if applicable.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    # Specifies whether to include activities that aren't scaled (*not
    # scaled activities*) in the response. Not scaled activities are
    # activities that aren't completed or started for various reasons, such
    # as preventing infinite scaling loops. For help interpreting the not
    # scaled reason details in the response, see [Scaling activities for
    # Application Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-scaling-activities.html).
    member include_not_scaled_activities : ::Bool, "IncludeNotScaledActivities"

    define_shape_methods
  end

  class DescribeScalingActivitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of scaling activity objects.
    member scaling_activities : ::Array(AWS::ApplicationAutoScaling::ScalingActivity), "ScalingActivities"

    # The token required to get the next set of results. This value is
    # `null` if there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScalingPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the scaling policies to describe.
    member policy_names : ::Array(::String), "PolicyNames"

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # The identifier of the resource associated with the scaling policy.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId"

    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property. If you specify a scalable
    # dimension, you must also specify a resource ID.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension

    # The maximum number of scalable targets. This value can be between 1
    # and 10. The default value is 10.
    #
    # If this parameter is used, the operation returns up to `MaxResults`
    # results at a time, along with a `NextToken` value. To get the next set
    # of results, include the `NextToken` value in a subsequent call. If
    # this parameter is not used, the operation returns up to 10 results and
    # a `NextToken` value, if applicable.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScalingPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the scaling policies.
    member scaling_policies : ::Array(AWS::ApplicationAutoScaling::ScalingPolicy), "ScalingPolicies"

    # The token required to get the next set of results. This value is
    # `null` if there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScheduledActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the scheduled actions to describe.
    member scheduled_action_names : ::Array(::String), "ScheduledActionNames"

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # The identifier of the resource associated with the scheduled action.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId"

    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property. If you specify a scalable
    # dimension, you must also specify a resource ID.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension

    # The maximum number of scheduled action results. This value can be
    # between 1 and 50. The default value is 50.
    #
    # If this parameter is used, the operation returns up to `MaxResults`
    # results at a time, along with a `NextToken` value. To get the next set
    # of results, include the `NextToken` value in a subsequent call. If
    # this parameter is not used, the operation returns up to 50 results and
    # a `NextToken` value, if applicable.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScheduledActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the scheduled actions.
    member scheduled_actions : ::Array(AWS::ApplicationAutoScaling::ScheduledAction), "ScheduledActions"

    # The token required to get the next set of results. This value is
    # `null` if there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct FailedResourceAccessExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Failed access to resources caused an exception. This exception is thrown
  # when Application Auto Scaling is unable to retrieve the alarms
  # associated with a scaling policy due to a client error, for example, if
  # the role ARN specified for a scalable target does not have permission to
  # call the CloudWatch
  # [DescribeAlarms](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeAlarms.html)
  # on your behalf.
  class FailedResourceAccessException < ServiceError
    json_error FailedResourceAccessExceptionPayload, message: message, message_key: "Message"
  end

  class GetPredictiveScalingForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The identifier of the resource.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # The inclusive start time of the time range for the forecast data to
    # get. At most, the date and time can be one year before the current
    # date and time
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The exclusive end time of the time range for the forecast data to get.
    # The maximum time duration between the start and end time is 30 days.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetPredictiveScalingForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The load forecast.
    member load_forecast : ::Array(AWS::ApplicationAutoScaling::LoadForecast), "LoadForecast"

    # The capacity forecast.
    member capacity_forecast : AWS::ApplicationAutoScaling::CapacityForecast, "CapacityForecast"

    # The time the forecast was made.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::EpochSecondsConverter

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

  # The next token supplied was invalid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A per-account resource limit is exceeded. For more information, see
  # [Application Auto Scaling service
  # quotas](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-limits.html).
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify the ARN of the scalable target.
    #
    # For example:
    # `arn:aws:application-autoscaling:us-east-1:123456789012:scalable-target/1234abcd56ab78cd901ef1234567890ab123`
    #
    # To get the ARN for a scalable target, use DescribeScalableTargets.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags. Each tag consists of a tag key and a tag value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A `GetPredictiveScalingForecast` call returns the load forecast for a
  # predictive scaling policy. This structure includes the data points for
  # that load forecast, along with the timestamps of those data points and
  # the metric specification.
  class LoadForecast
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamps for the data points, in UTC format.
    member timestamps : ::Array(::Time), "Timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter), required: true

    # **Required.**
    # The values of the data points.
    member values : ::Array(::Float64), "Values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The metric specification for the load forecast.
    member metric_specification : AWS::ApplicationAutoScaling::PredictiveScalingMetricSpecification, "MetricSpecification", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::MetricAggregationType, MetricAggregationType,
    {Average, "Average", ""},
    {Minimum, "Minimum", ""},
    {Maximum, "Maximum", ""},
  )

  # Describes the dimension names and values associated with a metric.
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

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::MetricStatistic, MetricStatistic,
    {Average, "Average", ""},
    {Minimum, "Minimum", ""},
    {Maximum, "Maximum", ""},
    {SampleCount, "SampleCount", ""},
    {Sum, "Sum", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::MetricType, MetricType,
    {DynamoDbReadCapacityUtilization, "DynamoDBReadCapacityUtilization", ""},
    {DynamoDbWriteCapacityUtilization, "DynamoDBWriteCapacityUtilization", ""},
    {AlbRequestCountPerTarget, "ALBRequestCountPerTarget", ""},
    {RdsReaderAverageCpuUtilization, "RDSReaderAverageCPUUtilization", ""},
    {RdsReaderAverageDatabaseConnections, "RDSReaderAverageDatabaseConnections", ""},
    {Ec2SpotFleetRequestAverageCpuUtilization, "EC2SpotFleetRequestAverageCPUUtilization", ""},
    {Ec2SpotFleetRequestAverageNetworkIn, "EC2SpotFleetRequestAverageNetworkIn", ""},
    {Ec2SpotFleetRequestAverageNetworkOut, "EC2SpotFleetRequestAverageNetworkOut", ""},
    {SageMakerVariantInvocationsPerInstance, "SageMakerVariantInvocationsPerInstance", ""},
    {EcsServiceAverageCpuUtilization, "ECSServiceAverageCPUUtilization", ""},
    {EcsServiceAverageMemoryUtilization, "ECSServiceAverageMemoryUtilization", ""},
    {AppStreamAverageCapacityUtilization, "AppStreamAverageCapacityUtilization", ""},
    {ComprehendInferenceUtilization, "ComprehendInferenceUtilization", ""},
    {LambdaProvisionedConcurrencyUtilization, "LambdaProvisionedConcurrencyUtilization", ""},
    {CassandraReadCapacityUtilization, "CassandraReadCapacityUtilization", ""},
    {CassandraWriteCapacityUtilization, "CassandraWriteCapacityUtilization", ""},
    {KafkaBrokerStorageUtilization, "KafkaBrokerStorageUtilization", ""},
    {ElastiCacheEngineCpuUtilization, "ElastiCacheEngineCPUUtilization", ""},
    {ElastiCacheDatabaseMemoryUsagePercentage, "ElastiCacheDatabaseMemoryUsagePercentage", ""},
    {ElastiCachePrimaryEngineCpuUtilization, "ElastiCachePrimaryEngineCPUUtilization", ""},
    {ElastiCacheReplicaEngineCpuUtilization, "ElastiCacheReplicaEngineCPUUtilization", ""},
    {ElastiCacheDatabaseMemoryUsageCountedForEvictPercentage, "ElastiCacheDatabaseMemoryUsageCountedForEvictPercentage", ""},
    {NeptuneReaderAverageCpuUtilization, "NeptuneReaderAverageCPUUtilization", ""},
    {SageMakerVariantProvisionedConcurrencyUtilization, "SageMakerVariantProvisionedConcurrencyUtilization", ""},
    {ElastiCacheDatabaseCapacityUsageCountedForEvictPercentage, "ElastiCacheDatabaseCapacityUsageCountedForEvictPercentage", ""},
    {SageMakerInferenceComponentInvocationsPerCopy, "SageMakerInferenceComponentInvocationsPerCopy", ""},
    {WorkSpacesAverageUserSessionsCapacityUtilization, "WorkSpacesAverageUserSessionsCapacityUtilization", ""},
    {SageMakerInferenceComponentConcurrentRequestsPerCopyHighResolution, "SageMakerInferenceComponentConcurrentRequestsPerCopyHighResolution", ""},
    {SageMakerVariantConcurrentRequestsPerModelHighResolution, "SageMakerVariantConcurrentRequestsPerModelHighResolution", ""},
    {EcsServiceAverageCpuUtilizationHighResolution, "ECSServiceAverageCPUUtilizationHighResolution", ""},
    {EcsServiceAverageMemoryUtilizationHighResolution, "ECSServiceAverageMemoryUtilizationHighResolution", ""},
  )

  # Describes the reason for an activity that isn't scaled (*not scaled
  # activity*), in machine-readable format. For help interpreting the not
  # scaled reason details, see [Scaling activities for Application Auto
  # Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-scaling-activities.html)
  # in the *Application Auto Scaling User Guide*.
  class NotScaledReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A code that represents the reason for not scaling.
    #
    # Valid values:
    #
    # - AutoScalingAnticipatedFlapping
    # - TargetServicePutResourceAsUnscalable
    # - AlreadyAtMaxCapacity
    # - AlreadyAtMinCapacity
    # - AlreadyAtDesiredCapacity
    member code : ::String, "Code", required: true

    # The maximum capacity.
    member max_capacity : ::Int32, "MaxCapacity"

    # The minimum capacity.
    member min_capacity : ::Int32, "MinCapacity"

    # The current capacity.
    member current_capacity : ::Int32, "CurrentCapacity"

    define_shape_methods
  end

  struct ObjectNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified object could not be found. For any operation that depends
  # on the existence of a scalable target, this exception is thrown if the
  # scalable target with the specified service namespace, resource ID, and
  # scalable dimension does not exist. For any operation that deletes or
  # deregisters a resource, this exception is thrown if the resource cannot
  # be found.
  class ObjectNotFoundException < ServiceError
    json_error ObjectNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::PolicyType, PolicyType,
    {StepScaling, "StepScaling", ""},
    {TargetTrackingScaling, "TargetTrackingScaling", ""},
    {PredictiveScaling, "PredictiveScaling", ""},
  )

  # Represents a predefined metric for a target tracking scaling policy to
  # use with Application Auto Scaling.
  #
  # For more information, [Predefined metrics for target tracking scaling
  # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/monitoring-cloudwatch.html#predefined-metrics)
  # in the *Application Auto Scaling User Guide*.
  class PredefinedMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric type. The following are notes about specific metric types:
    #
    # - `ALBRequestCountPerTarget` - This metric type applies only to Spot
    #   Fleets and ECS services.
    # - `ECSServiceAverageCPUUtilizationHighResolution` - The
    #   high-resolution version of `ECSServiceAverageCPUUtilization` that
    #   uses 20-second CloudWatch metrics. Use this metric for target
    #   tracking scaling policies that evaluate metrics every 20 seconds.
    #   You must enable high-resolution metrics in Amazon ECS before
    #   creating a scaling policy with this metric type.
    # - `ECSServiceAverageMemoryUtilizationHighResolution` - The
    #   high-resolution version of `ECSServiceAverageMemoryUtilization` that
    #   uses 20-second CloudWatch metrics. Use this metric for target
    #   tracking scaling policies that evaluate metrics every 20 seconds.
    #   You must enable high-resolution metrics in Amazon ECS before
    #   creating a scaling policy with this metric type.
    member predefined_metric_type : (AWS::ApplicationAutoScaling::MetricType | ::String), "PredefinedMetricType", converter: AWS::ApplicationAutoScaling::Converters::MetricType, required: true

    # Identifies the resource associated with the metric type. You can't
    # specify a resource label unless the metric type is
    # `ALBRequestCountPerTarget` and there is a target group attached to the
    # Spot Fleet or ECS service.
    #
    # You create the resource label by appending the final portion of the
    # load balancer ARN and the final portion of the target group ARN into a
    # single value, separated by a forward slash (/). The format of the
    # resource label is:
    #
    # `app/my-alb/778d41231b141a0f/targetgroup/my-alb-target-group/943f017f100becff`.
    #
    # Where:
    #
    # - app// is the final portion of the load balancer ARN
    # - targetgroup// is the final portion of the target group ARN.
    #
    # To find the ARN for an Application Load Balancer, use the
    # [DescribeLoadBalancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeLoadBalancers.html)
    # API operation. To find the ARN for the target group, use the
    # [DescribeTargetGroups](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeTargetGroups.html)
    # API operation.
    member resource_label : ::String, "ResourceLabel"

    define_shape_methods
  end

  # Represents a CloudWatch metric of your choosing for a predictive scaling
  # policy.
  class PredictiveScalingCustomizedMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more metric data queries to provide data points for a metric
    # specification.
    member metric_data_queries : ::Array(AWS::ApplicationAutoScaling::PredictiveScalingMetricDataQuery), "MetricDataQueries", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::PredictiveScalingMaxCapacityBreachBehavior, PredictiveScalingMaxCapacityBreachBehavior,
    {HonorMaxCapacity, "HonorMaxCapacity", ""},
    {IncreaseMaxCapacity, "IncreaseMaxCapacity", ""},
  )

  # Describes the scaling metric.
  class PredictiveScalingMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the dimensions of the metric.
    member dimensions : ::Array(AWS::ApplicationAutoScaling::PredictiveScalingMetricDimension), "Dimensions"

    # The name of the metric.
    member metric_name : ::String, "MetricName"

    # The namespace of the metric.
    member namespace : ::String, "Namespace"

    define_shape_methods
  end

  # The metric data to return. Also defines whether this call is returning
  # data for one metric only, or whether it is performing a math expression
  # on the values of returned metric statistics to create a new time series.
  # A time series is a series of data points, each of which is associated
  # with a timestamp.
  class PredictiveScalingMetricDataQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short name that identifies the object's results in the response.
    # This name must be unique among all `MetricDataQuery` objects specified
    # for a single scaling policy. If you are performing math expressions on
    # this set of data, this name represents that data and can serve as a
    # variable in the mathematical expression. The valid characters are
    # letters, numbers, and underscores. The first character must be a
    # lowercase letter.
    member id : ::String, "Id", required: true

    # The math expression to perform on the returned data, if this object is
    # performing a math expression. This expression can use the `Id` of the
    # other metrics to refer to those metrics, and can also use the `Id` of
    # other expressions to use the result of those expressions.
    #
    # Conditional: Within each `MetricDataQuery` object, you must specify
    # either `Expression` or `MetricStat`, but not both.
    member expression : ::String, "Expression"

    # Information about the metric data to return.
    #
    # Conditional: Within each `MetricDataQuery` object, you must specify
    # either `Expression` or `MetricStat`, but not both.
    member metric_stat : AWS::ApplicationAutoScaling::PredictiveScalingMetricStat, "MetricStat"

    # A human-readable label for this metric or expression. This is
    # especially useful if this is a math expression, so that you know what
    # the value represents.
    member label : ::String, "Label"

    # Indicates whether to return the timestamps and raw data values of this
    # metric.
    #
    # If you use any math expressions, specify `true` for this value for
    # only the final math expression that the metric specification is based
    # on. You must specify `false` for `ReturnData` for all the other
    # metrics and expressions used in the metric specification.
    #
    # If you are only retrieving metrics and not performing any math
    # expressions, do not specify anything for `ReturnData`. This sets it to
    # its default (`true`).
    member return_data : ::Bool, "ReturnData"

    define_shape_methods
  end

  # Describes the dimension of a metric.
  class PredictiveScalingMetricDimension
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

  # This structure specifies the metrics and target utilization settings for
  # a predictive scaling policy.
  #
  # You must specify either a metric pair, or a load metric and a scaling
  # metric individually. Specifying a metric pair instead of individual
  # metrics provides a simpler way to configure metrics for a scaling
  # policy. You choose the metric pair, and the policy automatically knows
  # the correct sum and average statistics to use for the load metric and
  # the scaling metric.
  class PredictiveScalingMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the target utilization.
    member target_value : ::Float64, "TargetValue", converter: AWS::JSON::Float64Converter, required: true

    # The predefined metric pair specification that determines the
    # appropriate scaling metric and load metric to use.
    member predefined_metric_pair_specification : AWS::ApplicationAutoScaling::PredictiveScalingPredefinedMetricPairSpecification, "PredefinedMetricPairSpecification"

    # The predefined scaling metric specification.
    member predefined_scaling_metric_specification : AWS::ApplicationAutoScaling::PredictiveScalingPredefinedScalingMetricSpecification, "PredefinedScalingMetricSpecification"

    # The predefined load metric specification.
    member predefined_load_metric_specification : AWS::ApplicationAutoScaling::PredictiveScalingPredefinedLoadMetricSpecification, "PredefinedLoadMetricSpecification"

    # The customized scaling metric specification.
    member customized_scaling_metric_specification : AWS::ApplicationAutoScaling::PredictiveScalingCustomizedMetricSpecification, "CustomizedScalingMetricSpecification"

    # The customized load metric specification.
    member customized_load_metric_specification : AWS::ApplicationAutoScaling::PredictiveScalingCustomizedMetricSpecification, "CustomizedLoadMetricSpecification"

    # The customized capacity metric specification.
    member customized_capacity_metric_specification : AWS::ApplicationAutoScaling::PredictiveScalingCustomizedMetricSpecification, "CustomizedCapacityMetricSpecification"

    define_shape_methods
  end

  # This structure defines the CloudWatch metric to return, along with the
  # statistic and unit.
  class PredictiveScalingMetricStat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CloudWatch metric to return, including the metric name, namespace,
    # and dimensions. To get the exact metric name, namespace, and
    # dimensions, inspect the
    # [Metric](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_Metric.html)
    # object that is returned by a call to
    # [ListMetrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_ListMetrics.html).
    member metric : AWS::ApplicationAutoScaling::PredictiveScalingMetric, "Metric", required: true

    # **Required.**
    # The statistic to return. It can include any CloudWatch statistic or
    # extended statistic. For a list of valid values, see the table in
    # [Statistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Statistic)
    # in the *Amazon CloudWatch User Guide*.
    #
    # The most commonly used metrics for predictive scaling are `Average`
    # and `Sum`.
    member stat : ::String, "Stat", required: true

    # The unit to use for the returned data points. For a complete list of
    # the units that CloudWatch supports, see the
    # [MetricDatum](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html)
    # data type in the *Amazon CloudWatch API Reference*.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::PredictiveScalingMode, PredictiveScalingMode,
    {ForecastOnly, "ForecastOnly", ""},
    {ForecastAndScale, "ForecastAndScale", ""},
  )

  # Represents a predictive scaling policy configuration. Predictive scaling
  # is supported on Amazon ECS services.
  class PredictiveScalingPolicyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This structure includes the metrics and target utilization to use for
    # predictive scaling.
    #
    # This is an array, but we currently only support a single metric
    # specification. That is, you can specify a target value and a single
    # metric pair, or a target value and one scaling metric and one load
    # metric.
    member metric_specifications : ::Array(AWS::ApplicationAutoScaling::PredictiveScalingMetricSpecification), "MetricSpecifications", required: true

    # The predictive scaling mode. Defaults to `ForecastOnly` if not
    # specified.
    member mode : (AWS::ApplicationAutoScaling::PredictiveScalingMode | ::String), "Mode", converter: AWS::ApplicationAutoScaling::Converters::PredictiveScalingMode

    # The amount of time, in seconds, that the start time can be advanced.
    #
    # The value must be less than the forecast interval duration of 3600
    # seconds (60 minutes). Defaults to 300 seconds if not specified.
    member scheduling_buffer_time : ::Int32, "SchedulingBufferTime"

    # Defines the behavior that should be applied if the forecast capacity
    # approaches or exceeds the maximum capacity. Defaults to
    # `HonorMaxCapacity` if not specified.
    member max_capacity_breach_behavior : (AWS::ApplicationAutoScaling::PredictiveScalingMaxCapacityBreachBehavior | ::String), "MaxCapacityBreachBehavior", converter: AWS::ApplicationAutoScaling::Converters::PredictiveScalingMaxCapacityBreachBehavior

    # The size of the capacity buffer to use when the forecast capacity is
    # close to or exceeds the maximum capacity. The value is specified as a
    # percentage relative to the forecast capacity. For example, if the
    # buffer is 10, this means a 10 percent buffer, such that if the
    # forecast capacity is 50, and the maximum capacity is 40, then the
    # effective maximum capacity is 55.
    #
    # Required if the `MaxCapacityBreachBehavior` property is set to
    # `IncreaseMaxCapacity`, and cannot be used otherwise.
    member max_capacity_buffer : ::Int32, "MaxCapacityBuffer"

    define_shape_methods
  end

  # Describes a load metric for a predictive scaling policy.
  #
  # When returned in the output of `DescribePolicies`, it indicates that a
  # predictive scaling policy uses individually specified load and scaling
  # metrics instead of a metric pair.
  #
  # The following predefined metrics are available for predictive scaling:
  #
  # - `ECSServiceAverageCPUUtilization`
  # - `ECSServiceAverageMemoryUtilization`
  # - `ECSServiceCPUUtilization`
  # - `ECSServiceMemoryUtilization`
  # - `ECSServiceTotalCPUUtilization`
  # - `ECSServiceTotalMemoryUtilization`
  # - `ALBRequestCount`
  # - `ALBRequestCountPerTarget`
  # - `TotalALBRequestCount`
  class PredictiveScalingPredefinedLoadMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric type.
    member predefined_metric_type : ::String, "PredefinedMetricType", required: true

    # A label that uniquely identifies a target group.
    member resource_label : ::String, "ResourceLabel"

    define_shape_methods
  end

  # Represents a metric pair for a predictive scaling policy.
  #
  # The following predefined metrics are available for predictive scaling:
  #
  # - `ECSServiceAverageCPUUtilization`
  # - `ECSServiceAverageMemoryUtilization`
  # - `ECSServiceCPUUtilization`
  # - `ECSServiceMemoryUtilization`
  # - `ECSServiceTotalCPUUtilization`
  # - `ECSServiceTotalMemoryUtilization`
  # - `ALBRequestCount`
  # - `ALBRequestCountPerTarget`
  # - `TotalALBRequestCount`
  class PredictiveScalingPredefinedMetricPairSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates which metrics to use. There are two different types of
    # metrics for each metric type: one is a load metric and one is a
    # scaling metric.
    member predefined_metric_type : ::String, "PredefinedMetricType", required: true

    # A label that uniquely identifies a specific target group from which to
    # determine the total and average request count.
    member resource_label : ::String, "ResourceLabel"

    define_shape_methods
  end

  # Describes a scaling metric for a predictive scaling policy.
  #
  # When returned in the output of `DescribePolicies`, it indicates that a
  # predictive scaling policy uses individually specified load and scaling
  # metrics instead of a metric pair.
  #
  # The following predefined metrics are available for predictive scaling:
  #
  # - `ECSServiceAverageCPUUtilization`
  # - `ECSServiceAverageMemoryUtilization`
  # - `ECSServiceCPUUtilization`
  # - `ECSServiceMemoryUtilization`
  # - `ECSServiceTotalCPUUtilization`
  # - `ECSServiceTotalMemoryUtilization`
  # - `ALBRequestCount`
  # - `ALBRequestCountPerTarget`
  # - `TotalALBRequestCount`
  class PredictiveScalingPredefinedScalingMetricSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric type.
    member predefined_metric_type : ::String, "PredefinedMetricType", required: true

    # A label that uniquely identifies a specific target group from which to
    # determine the average request count.
    member resource_label : ::String, "ResourceLabel"

    define_shape_methods
  end

  class PutScalingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scaling policy.
    #
    # You cannot change the name of a scaling policy, but you can delete the
    # original scaling policy and create a new scaling policy with the same
    # settings and a different name.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The identifier of the resource associated with the scaling policy.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    # The scaling policy type. This parameter is required if you are
    # creating a scaling policy.
    #
    # The following policy types are supported:
    #
    # `TargetTrackingScaling`—Not supported for Amazon EMR.
    #
    # `StepScaling`—Not supported for DynamoDB, Amazon Comprehend, Lambda,
    # Amazon Keyspaces, Amazon MSK, Amazon ElastiCache, or Neptune.
    #
    # `PredictiveScaling`—Only supported for Amazon ECS.
    #
    # For more information, see [Target tracking scaling
    # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-target-tracking.html),
    # [Step scaling
    # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-step-scaling-policies.html),
    # and [Predictive scaling
    # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/aas-create-predictive-scaling-policy.html)
    # in the *Application Auto Scaling User Guide*.
    member policy_type : (AWS::ApplicationAutoScaling::PolicyType | ::String), "PolicyType", converter: AWS::ApplicationAutoScaling::Converters::PolicyType

    # A step scaling policy.
    #
    # This parameter is required if you are creating a policy and the policy
    # type is `StepScaling`.
    member step_scaling_policy_configuration : AWS::ApplicationAutoScaling::StepScalingPolicyConfiguration, "StepScalingPolicyConfiguration"

    # A target tracking scaling policy. Includes support for predefined or
    # customized metrics.
    #
    # This parameter is required if you are creating a policy and the policy
    # type is `TargetTrackingScaling`.
    member target_tracking_scaling_policy_configuration : AWS::ApplicationAutoScaling::TargetTrackingScalingPolicyConfiguration, "TargetTrackingScalingPolicyConfiguration"

    # The configuration of the predictive scaling policy.
    member predictive_scaling_policy_configuration : AWS::ApplicationAutoScaling::PredictiveScalingPolicyConfiguration, "PredictiveScalingPolicyConfiguration"

    define_shape_methods
  end

  class PutScalingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resulting scaling policy.
    member policy_arn : ::String, "PolicyARN", required: true

    # The CloudWatch alarms created for the target tracking scaling policy.
    member alarms : ::Array(AWS::ApplicationAutoScaling::Alarm), "Alarms"

    define_shape_methods
  end

  class PutScheduledActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # The schedule for this action. The following formats are supported:
    #
    # - At expressions - "`at(yyyy-mm-ddThh:mm:ss)`"
    # - Rate expressions - "`rate(value unit)`"
    # - Cron expressions - "`cron(fields)`"
    #
    # At expressions are useful for one-time schedules. Cron expressions are
    # useful for scheduled actions that run periodically at a specified date
    # and time, and rate expressions are useful for scheduled actions that
    # run at a regular interval.
    #
    # At and cron expressions use Universal Coordinated Time (UTC) by
    # default.
    #
    # The cron format consists of six fields separated by white spaces:
    # [Minutes] [Hours] [Day_of_Month] [Month] [Day_of_Week] [Year].
    #
    # For rate expressions, *value* is a positive integer and *unit* is
    # `minute` | `minutes` | `hour` | `hours` | `day` | `days`.
    #
    # For more information, see [Schedule recurring scaling actions using
    # cron
    # expressions](https://docs.aws.amazon.com/autoscaling/application/userguide/scheduled-scaling-using-cron-expressions.html)
    # in the *Application Auto Scaling User Guide*.
    member schedule : ::String, "Schedule"

    # Specifies the time zone used when setting a scheduled action by using
    # an at or cron expression. If a time zone is not provided, UTC is used
    # by default.
    #
    # Valid values are the canonical names of the IANA time zones supported
    # by Joda-Time (such as `Etc/GMT+9` or `Pacific/Tahiti`). For more
    # information, see
    # [https://www.joda.org/joda-time/timezones.html](https://www.joda.org/joda-time/timezones.html).
    member timezone : ::String, "Timezone"

    # **Required.**
    # The name of the scheduled action. This name must be unique among all
    # other scheduled actions on the specified scalable target.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true

    # **Required.**
    # The identifier of the resource associated with the scheduled action.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    # The date and time for this scheduled action to start, in UTC.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time for the recurring schedule to end, in UTC.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The new minimum and maximum capacity. You can set both values or just
    # one. At the scheduled time, if the current capacity is below the
    # minimum capacity, Application Auto Scaling scales out to the minimum
    # capacity. If the current capacity is above the maximum capacity,
    # Application Auto Scaling scales in to the maximum capacity.
    member scalable_target_action : AWS::ApplicationAutoScaling::ScalableTargetAction, "ScalableTargetAction"

    define_shape_methods
  end

  class PutScheduledActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RegisterScalableTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource. For a resource provided by your own application or service,
    # use `custom-resource` instead.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The identifier of the resource that is associated with the scalable
    # target. This string consists of the resource type and unique
    # identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension associated with the scalable target. This
    # string consists of the service namespace, resource type, and scaling
    # property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    # The minimum value that you plan to scale in to. When a scaling policy
    # is in effect, Application Auto Scaling can scale in (contract) as
    # needed to the minimum capacity limit in response to changing demand.
    # This property is required when registering a new scalable target.
    #
    # For the following resources, the minimum value allowed is 0.
    #
    # - AppStream 2.0 fleets
    # - Aurora DB clusters
    # - ECS services
    # - EMR clusters
    # - Lambda provisioned concurrency
    # - SageMaker endpoint variants
    # - SageMaker inference components
    # - SageMaker serverless endpoint provisioned concurrency
    # - Spot Fleets
    # - custom resources
    #
    # It's strongly recommended that you specify a value greater than 0. A
    # value greater than 0 means that data points are continuously reported
    # to CloudWatch that scaling policies can use to scale on a metric like
    # average CPU utilization.
    #
    # For all other resources, the minimum allowed value depends on the type
    # of resource that you are using. If you provide a value that is lower
    # than what a resource can accept, an error occurs. In which case, the
    # error message will provide the minimum value that the resource can
    # accept.
    member min_capacity : ::Int32, "MinCapacity"

    # The maximum value that you plan to scale out to. When a scaling policy
    # is in effect, Application Auto Scaling can scale out (expand) as
    # needed to the maximum capacity limit in response to changing demand.
    # This property is required when registering a new scalable target.
    #
    # Although you can specify a large maximum capacity, note that service
    # quotas might impose lower limits. Each service has its own default
    # quotas for the maximum capacity of the resource. If you want to
    # specify a higher limit, you can request an increase. For more
    # information, consult the documentation for that service. For
    # information about the default quotas for each service, see [Service
    # endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/aws-service-information.html)
    # in the *Amazon Web Services General Reference*.
    member max_capacity : ::Int32, "MaxCapacity"

    # This parameter is required for services that do not support
    # service-linked roles (such as Amazon EMR), and it must specify the ARN
    # of an IAM role that allows Application Auto Scaling to modify the
    # scalable target on your behalf.
    #
    # If the service supports service-linked roles, Application Auto Scaling
    # uses a service-linked role, which it creates if it does not yet exist.
    # For more information, see [How Application Auto Scaling works with
    # IAM](https://docs.aws.amazon.com/autoscaling/application/userguide/security_iam_service-with-iam.html).
    member role_arn : ::String, "RoleARN"

    # An embedded object that contains attributes and attribute values that
    # are used to suspend and resume automatic scaling. Setting the value of
    # an attribute to `true` suspends the specified scaling activities.
    # Setting it to `false` (default) resumes the specified scaling
    # activities.
    #
    # **Suspension Outcomes**
    #
    # - For `DynamicScalingInSuspended`, while a suspension is in effect,
    #   all scale-in activities that are triggered by a scaling policy are
    #   suspended.
    # - For `DynamicScalingOutSuspended`, while a suspension is in effect,
    #   all scale-out activities that are triggered by a scaling policy are
    #   suspended.
    # - For `ScheduledScalingSuspended`, while a suspension is in effect,
    #   all scaling activities that involve scheduled actions are suspended.
    #
    # For more information, see [Suspend and resume
    # scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-suspend-resume-scaling.html)
    # in the *Application Auto Scaling User Guide*.
    member suspended_state : AWS::ApplicationAutoScaling::SuspendedState, "SuspendedState"

    # Assigns one or more tags to the scalable target. Use this parameter to
    # tag the scalable target when it is created. To tag an existing
    # scalable target, use the TagResource operation.
    #
    # Each tag consists of a tag key and a tag value. Both the tag key and
    # the tag value are required. You cannot have more than one tag on a
    # scalable target with the same tag key.
    #
    # Use tags to control access to a scalable target. For more information,
    # see [Tagging support for Application Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/resource-tagging-support.html)
    # in the *Application Auto Scaling User Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class RegisterScalableTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the scalable target.
    member scalable_target_arn : ::String, "ScalableTargetARN"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The name of the Application Auto Scaling resource. This value is an
    # Amazon Resource Name (ARN).
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The specified resource doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::ScalableDimension, ScalableDimension,
    {EcsServiceDesiredCount, "ecs:service:DesiredCount", ""},
    {Ec2SpotFleetRequestTargetCapacity, "ec2:spot-fleet-request:TargetCapacity", ""},
    {EmrInstanceGroupInstanceCount, "elasticmapreduce:instancegroup:InstanceCount", ""},
    {AppstreamFleetDesiredCapacity, "appstream:fleet:DesiredCapacity", ""},
    {DynamoDbTableReadCapacityUnits, "dynamodb:table:ReadCapacityUnits", ""},
    {DynamoDbTableWriteCapacityUnits, "dynamodb:table:WriteCapacityUnits", ""},
    {DynamoDbIndexReadCapacityUnits, "dynamodb:index:ReadCapacityUnits", ""},
    {DynamoDbIndexWriteCapacityUnits, "dynamodb:index:WriteCapacityUnits", ""},
    {RdsClusterReadReplicaCount, "rds:cluster:ReadReplicaCount", ""},
    {SageMakerVariantDesiredInstanceCount, "sagemaker:variant:DesiredInstanceCount", ""},
    {CustomResourceScalableDimension, "custom-resource:ResourceType:Property", ""},
    {ComprehendDocClassifierEndpointInferenceUnits, "comprehend:document-classifier-endpoint:DesiredInferenceUnits", ""},
    {ComprehendEntityRecognizerEndpointInferenceUnits, "comprehend:entity-recognizer-endpoint:DesiredInferenceUnits", ""},
    {LambdaFunctionProvisionedConcurrency, "lambda:function:ProvisionedConcurrency", ""},
    {CassandraTableReadCapacityUnits, "cassandra:table:ReadCapacityUnits", ""},
    {CassandraTableWriteCapacityUnits, "cassandra:table:WriteCapacityUnits", ""},
    {KafkaBrokerStorageVolumeSize, "kafka:broker-storage:VolumeSize", ""},
    {ElastiCacheCacheClusterNodes, "elasticache:cache-cluster:Nodes", ""},
    {ElastiCacheReplicationGroupNodeGroups, "elasticache:replication-group:NodeGroups", ""},
    {ElastiCacheReplicationGroupReplicas, "elasticache:replication-group:Replicas", ""},
    {NeptuneClusterReadReplicaCount, "neptune:cluster:ReadReplicaCount", ""},
    {SageMakerVariantDesiredProvisionedConcurrency, "sagemaker:variant:DesiredProvisionedConcurrency", ""},
    {SageMakerInferenceComponentDesiredCopyCount, "sagemaker:inference-component:DesiredCopyCount", ""},
    {WorkSpacesWorkSpacesPoolDesiredUserSessions, "workspaces:workspacespool:DesiredUserSessions", ""},
  )

  # Represents a scalable target.
  class ScalableTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource, or a `custom-resource`.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The identifier of the resource associated with the scalable target.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension associated with the scalable target. This
    # string consists of the service namespace, resource type, and scaling
    # property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    # **Required.**
    # The minimum value to scale to in response to a scale-in activity.
    member min_capacity : ::Int32, "MinCapacity", required: true

    # **Required.**
    # The maximum value to scale to in response to a scale-out activity.
    member max_capacity : ::Int32, "MaxCapacity", required: true

    # **Required.**
    # The ARN of an IAM role that allows Application Auto Scaling to modify
    # the scalable target on your behalf.
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The Unix timestamp for when the scalable target was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The predicted capacity of the scalable target.
    member predicted_capacity : ::Int32, "PredictedCapacity"

    # Specifies whether the scaling activities for a scalable target are in
    # a suspended state.
    member suspended_state : AWS::ApplicationAutoScaling::SuspendedState, "SuspendedState"

    # The ARN of the scalable target.
    member scalable_target_arn : ::String, "ScalableTargetARN"

    define_shape_methods
  end

  # Represents the minimum and maximum capacity for a scheduled action.
  class ScalableTargetAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum capacity.
    #
    # When the scheduled action runs, the resource will have at least this
    # much capacity, but it might have more depending on other settings,
    # such as the target utilization level of a target tracking scaling
    # policy.
    member min_capacity : ::Int32, "MinCapacity"

    # The maximum capacity.
    #
    # Although you can specify a large maximum capacity, note that service
    # quotas may impose lower limits. Each service has its own default
    # quotas for the maximum capacity of the resource. If you want to
    # specify a higher limit, you can request an increase. For more
    # information, consult the documentation for that service. For
    # information about the default quotas for each service, see [Service
    # endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/aws-service-information.html)
    # in the *Amazon Web Services General Reference*.
    member max_capacity : ::Int32, "MaxCapacity"

    define_shape_methods
  end

  # Represents a scaling activity.
  class ScalingActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the scaling activity.
    member activity_id : ::String, "ActivityId", required: true

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource, or a `custom-resource`.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The identifier of the resource associated with the scaling activity.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    # **Required.**
    # A simple description of what action the scaling activity intends to
    # accomplish.
    member description : ::String, "Description", required: true

    # **Required.**
    # A simple description of what caused the scaling activity to happen.
    member cause : ::String, "Cause", required: true

    # **Required.**
    # The Unix timestamp for when the scaling activity began.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Indicates the status of the scaling activity.
    member status_code : (AWS::ApplicationAutoScaling::ScalingActivityStatusCode | ::String), "StatusCode", converter: AWS::ApplicationAutoScaling::Converters::ScalingActivityStatusCode, required: true

    # The Unix timestamp for when the scaling activity ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # A simple message about the current status of the scaling activity.
    member status_message : ::String, "StatusMessage"

    # The details about the scaling activity.
    member details : ::String, "Details"

    # Machine-readable data that describes the reason for a not scaled
    # activity. Only available when
    # [DescribeScalingActivities](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_DescribeScalingActivities.html)
    # includes not scaled activities.
    member not_scaled_reasons : ::Array(AWS::ApplicationAutoScaling::NotScaledReason), "NotScaledReasons"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::ScalingActivityStatusCode, ScalingActivityStatusCode,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Successful, "Successful", ""},
    {Overridden, "Overridden", ""},
    {Unfulfilled, "Unfulfilled", ""},
    {Failed, "Failed", ""},
  )

  # Represents a scaling policy to use with Application Auto Scaling.
  #
  # For more information about configuring scaling policies for a specific
  # service, see [Amazon Web Services services that you can use with
  # Application Auto
  # Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/integrated-services-list.html)
  # in the *Application Auto Scaling User Guide*.
  class ScalingPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the scaling policy.
    member policy_arn : ::String, "PolicyARN", required: true

    # **Required.**
    # The name of the scaling policy.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource, or a `custom-resource`.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The identifier of the resource associated with the scaling policy.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension, required: true

    # **Required.**
    # The scaling policy type.
    #
    # The following policy types are supported:
    #
    # `TargetTrackingScaling`—Not supported for Amazon EMR
    #
    # `StepScaling`—Not supported for DynamoDB, Amazon Comprehend, Lambda,
    # Amazon Keyspaces, Amazon MSK, Amazon ElastiCache, or Neptune.
    #
    # `PredictiveScaling`—Only supported for Amazon ECS
    member policy_type : (AWS::ApplicationAutoScaling::PolicyType | ::String), "PolicyType", converter: AWS::ApplicationAutoScaling::Converters::PolicyType, required: true

    # **Required.**
    # The Unix timestamp for when the scaling policy was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A step scaling policy.
    member step_scaling_policy_configuration : AWS::ApplicationAutoScaling::StepScalingPolicyConfiguration, "StepScalingPolicyConfiguration"

    # A target tracking scaling policy.
    member target_tracking_scaling_policy_configuration : AWS::ApplicationAutoScaling::TargetTrackingScalingPolicyConfiguration, "TargetTrackingScalingPolicyConfiguration"

    # The predictive scaling policy configuration.
    member predictive_scaling_policy_configuration : AWS::ApplicationAutoScaling::PredictiveScalingPolicyConfiguration, "PredictiveScalingPolicyConfiguration"

    # The CloudWatch alarms associated with the scaling policy.
    member alarms : ::Array(AWS::ApplicationAutoScaling::Alarm), "Alarms"

    define_shape_methods
  end

  # Represents a scheduled action.
  class ScheduledAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scheduled action.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scheduled action.
    member scheduled_action_arn : ::String, "ScheduledActionARN", required: true

    # **Required.**
    # The namespace of the Amazon Web Services service that provides the
    # resource, or a `custom-resource`.
    member service_namespace : (AWS::ApplicationAutoScaling::ServiceNamespace | ::String), "ServiceNamespace", converter: AWS::ApplicationAutoScaling::Converters::ServiceNamespace, required: true

    # **Required.**
    # The schedule for this action. The following formats are supported:
    #
    # - At expressions - "`at(yyyy-mm-ddThh:mm:ss)`"
    # - Rate expressions - "`rate(value unit)`"
    # - Cron expressions - "`cron(fields)`"
    #
    # At expressions are useful for one-time schedules. Cron expressions are
    # useful for scheduled actions that run periodically at a specified date
    # and time, and rate expressions are useful for scheduled actions that
    # run at a regular interval.
    #
    # At and cron expressions use Universal Coordinated Time (UTC) by
    # default.
    #
    # The cron format consists of six fields separated by white spaces:
    # [Minutes] [Hours] [Day_of_Month] [Month] [Day_of_Week] [Year].
    #
    # For rate expressions, *value* is a positive integer and *unit* is
    # `minute` | `minutes` | `hour` | `hours` | `day` | `days`.
    #
    # For more information, see [Schedule recurring scaling actions using
    # cron
    # expressions](https://docs.aws.amazon.com/autoscaling/application/userguide/scheduled-scaling-using-cron-expressions.html)
    # in the *Application Auto Scaling User Guide*.
    member schedule : ::String, "Schedule", required: true

    # **Required.**
    # The identifier of the resource associated with the scaling policy.
    # This string consists of the resource type and unique identifier.
    #
    # - ECS service - The resource type is `service` and the unique
    #   identifier is the cluster name and service name. Example:
    #   `service/my-cluster/my-service`.
    # - Spot Fleet - The resource type is `spot-fleet-request` and the
    #   unique identifier is the Spot Fleet request ID. Example:
    #   `spot-fleet-request/sfr-73fbd2ce-aa30-494c-8788-1cee4EXAMPLE`.
    # - EMR cluster - The resource type is `instancegroup` and the unique
    #   identifier is the cluster ID and instance group ID. Example:
    #   `instancegroup/j-2EEZNYKUA1NTV/ig-1791Y4E1L8YI0`.
    # - AppStream 2.0 fleet - The resource type is `fleet` and the unique
    #   identifier is the fleet name. Example: `fleet/sample-fleet`.
    # - DynamoDB table - The resource type is `table` and the unique
    #   identifier is the table name. Example: `table/my-table`.
    # - DynamoDB global secondary index - The resource type is `index` and
    #   the unique identifier is the index name. Example:
    #   `table/my-table/index/my-table-index`.
    # - Aurora DB cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:my-db-cluster`.
    # - SageMaker endpoint variant - The resource type is `variant` and the
    #   unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - Custom resources are not supported with a resource type. This
    #   parameter must specify the `OutputValue` from the CloudFormation
    #   template stack used to access the resources. The unique identifier
    #   is defined by the service provider. More information is available in
    #   our [GitHub
    #   repository](https://github.com/aws/aws-auto-scaling-custom-resource).
    # - Amazon Comprehend document classification endpoint - The resource
    #   type and unique identifier are specified using the endpoint ARN.
    #   Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:document-classifier-endpoint/EXAMPLE`.
    # - Amazon Comprehend entity recognizer endpoint - The resource type and
    #   unique identifier are specified using the endpoint ARN. Example:
    #   `arn:aws:comprehend:us-west-2:123456789012:entity-recognizer-endpoint/EXAMPLE`.
    # - Lambda provisioned concurrency - The resource type is `function` and
    #   the unique identifier is the function name with a function version
    #   or alias name suffix that is not `$LATEST`. Example:
    #   `function:my-function:prod` or `function:my-function:1`.
    # - Amazon Keyspaces table - The resource type is `table` and the unique
    #   identifier is the table name. Example:
    #   `keyspace/mykeyspace/table/mytable`.
    # - Amazon MSK cluster - The resource type and unique identifier are
    #   specified using the cluster ARN. Example:
    #   `arn:aws:kafka:us-east-1:123456789012:cluster/demo-cluster-1/6357e0b2-0e6a-4b86-a0b4-70df934c2e31-5`.
    # - Amazon ElastiCache replication group - The resource type is
    #   `replication-group` and the unique identifier is the replication
    #   group name. Example: `replication-group/mycluster`.
    # - Amazon ElastiCache cache cluster - The resource type is
    #   `cache-cluster` and the unique identifier is the cache cluster name.
    #   Example: `cache-cluster/mycluster`.
    # - Neptune cluster - The resource type is `cluster` and the unique
    #   identifier is the cluster name. Example: `cluster:mycluster`.
    # - SageMaker serverless endpoint - The resource type is `variant` and
    #   the unique identifier is the resource ID. Example:
    #   `endpoint/my-end-point/variant/KMeansClustering`.
    # - SageMaker inference component - The resource type is
    #   `inference-component` and the unique identifier is the resource ID.
    #   Example: `inference-component/my-inference-component`.
    # - Pool of WorkSpaces - The resource type is `workspacespool` and the
    #   unique identifier is the pool ID. Example:
    #   `workspacespool/wspool-123456`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The date and time that the scheduled action was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time zone used when referring to the date and time of a scheduled
    # action, when the scheduled action uses an at or cron expression.
    member timezone : ::String, "Timezone"

    # The scalable dimension. This string consists of the service namespace,
    # resource type, and scaling property.
    #
    # - `ecs:service:DesiredCount` - The task count of an ECS service.
    # - `elasticmapreduce:instancegroup:InstanceCount` - The instance count
    #   of an EMR Instance Group.
    # - `ec2:spot-fleet-request:TargetCapacity` - The target capacity of a
    #   Spot Fleet.
    # - `appstream:fleet:DesiredCapacity` - The capacity of an AppStream 2.0
    #   fleet.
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
    # - `sagemaker:variant:DesiredInstanceCount` - The number of EC2
    #   instances for a SageMaker model endpoint variant.
    # - `custom-resource:ResourceType:Property` - The scalable dimension for
    #   a custom resource provided by your own application or service.
    # - `comprehend:document-classifier-endpoint:DesiredInferenceUnits` -
    #   The number of inference units for an Amazon Comprehend document
    #   classification endpoint.
    # - `comprehend:entity-recognizer-endpoint:DesiredInferenceUnits` - The
    #   number of inference units for an Amazon Comprehend entity recognizer
    #   endpoint.
    # - `lambda:function:ProvisionedConcurrency` - The provisioned
    #   concurrency for a Lambda function.
    # - `cassandra:table:ReadCapacityUnits` - The provisioned read capacity
    #   for an Amazon Keyspaces table.
    # - `cassandra:table:WriteCapacityUnits` - The provisioned write
    #   capacity for an Amazon Keyspaces table.
    # - `kafka:broker-storage:VolumeSize` - The provisioned volume size (in
    #   GiB) for brokers in an Amazon MSK cluster.
    # - `elasticache:cache-cluster:Nodes` - The number of nodes for an
    #   Amazon ElastiCache cache cluster.
    # - `elasticache:replication-group:NodeGroups` - The number of node
    #   groups for an Amazon ElastiCache replication group.
    # - `elasticache:replication-group:Replicas` - The number of replicas
    #   per node group for an Amazon ElastiCache replication group.
    # - `neptune:cluster:ReadReplicaCount` - The count of read replicas in
    #   an Amazon Neptune DB cluster.
    # - `sagemaker:variant:DesiredProvisionedConcurrency` - The provisioned
    #   concurrency for a SageMaker serverless endpoint.
    # - `sagemaker:inference-component:DesiredCopyCount` - The number of
    #   copies across an endpoint for a SageMaker inference component.
    # - `workspaces:workspacespool:DesiredUserSessions` - The number of user
    #   sessions for the WorkSpaces in the pool.
    member scalable_dimension : (AWS::ApplicationAutoScaling::ScalableDimension | ::String), "ScalableDimension", converter: AWS::ApplicationAutoScaling::Converters::ScalableDimension

    # The date and time that the action is scheduled to begin, in UTC.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the action is scheduled to end, in UTC.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The new minimum and maximum capacity. You can set both values or just
    # one. At the scheduled time, if the current capacity is below the
    # minimum capacity, Application Auto Scaling scales out to the minimum
    # capacity. If the current capacity is above the maximum capacity,
    # Application Auto Scaling scales in to the maximum capacity.
    member scalable_target_action : AWS::ApplicationAutoScaling::ScalableTargetAction, "ScalableTargetAction"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationAutoScaling::ServiceNamespace, ServiceNamespace,
    {Ecs, "ecs", ""},
    {Emr, "elasticmapreduce", ""},
    {Ec2, "ec2", ""},
    {Appstream, "appstream", ""},
    {Dynamodb, "dynamodb", ""},
    {Rds, "rds", ""},
    {Sagemaker, "sagemaker", ""},
    {CustomResource, "custom-resource", ""},
    {Comprehend, "comprehend", ""},
    {Lambda, "lambda", ""},
    {Cassandra, "cassandra", ""},
    {Kafka, "kafka", ""},
    {Elasticache, "elasticache", ""},
    {Neptune, "neptune", ""},
    {Workspaces, "workspaces", ""},
  )

  # Represents a step adjustment for a
  # [StepScalingPolicyConfiguration](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_StepScalingPolicyConfiguration.html).
  # Describes an adjustment based on the difference between the value of the
  # aggregated CloudWatch metric and the breach threshold that you've
  # defined for the alarm.
  #
  # For the following examples, suppose that you have an alarm with a breach
  # threshold of 50:
  #
  # - To initiate the adjustment when the metric is greater than or equal to
  #   50 and less than 60, specify a lower bound of `0` and an upper bound
  #   of `10`.
  # - To initiate the adjustment when the metric is greater than 40 and less
  #   than or equal to 50, specify a lower bound of `-10` and an upper bound
  #   of `0`.
  #
  # There are a few rules for the step adjustments for your step policy:
  #
  # - The ranges of your step adjustments can't overlap or have a gap.
  # - At most one step adjustment can have a null lower bound. If one step
  #   adjustment has a negative lower bound, then there must be a step
  #   adjustment with a null lower bound.
  # - At most one step adjustment can have a null upper bound. If one step
  #   adjustment has a positive upper bound, then there must be a step
  #   adjustment with a null upper bound.
  # - The upper and lower bound can't be null in the same step adjustment.
  class StepAdjustment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount by which to scale, based on the specified adjustment type.
    # A positive value adds to the current capacity while a negative number
    # removes from the current capacity. For exact capacity, you must
    # specify a non-negative value.
    member scaling_adjustment : ::Int32, "ScalingAdjustment", required: true

    # The lower bound for the difference between the alarm threshold and the
    # CloudWatch metric. If the metric value is above the breach threshold,
    # the lower bound is inclusive (the metric must be greater than or equal
    # to the threshold plus the lower bound). Otherwise, it's exclusive (the
    # metric must be greater than the threshold plus the lower bound). A
    # null value indicates negative infinity.
    member metric_interval_lower_bound : ::Float64, "MetricIntervalLowerBound", converter: AWS::JSON::Float64Converter

    # The upper bound for the difference between the alarm threshold and the
    # CloudWatch metric. If the metric value is above the breach threshold,
    # the upper bound is exclusive (the metric must be less than the
    # threshold plus the upper bound). Otherwise, it's inclusive (the metric
    # must be less than or equal to the threshold plus the upper bound). A
    # null value indicates positive infinity.
    #
    # The upper bound must be greater than the lower bound.
    member metric_interval_upper_bound : ::Float64, "MetricIntervalUpperBound", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Represents a step scaling policy configuration to use with Application
  # Auto Scaling.
  #
  # For more information, see [Step scaling
  # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-step-scaling-policies.html)
  # in the *Application Auto Scaling User Guide*.
  class StepScalingPolicyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies how the `ScalingAdjustment` value in a
    # [StepAdjustment](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_StepAdjustment.html)
    # is interpreted (for example, an absolute number or a percentage). The
    # valid values are `ChangeInCapacity`, `ExactCapacity`, and
    # `PercentChangeInCapacity`.
    #
    # `AdjustmentType` is required if you are adding a new step scaling
    # policy configuration.
    member adjustment_type : (AWS::ApplicationAutoScaling::AdjustmentType | ::String), "AdjustmentType", converter: AWS::ApplicationAutoScaling::Converters::AdjustmentType

    # A set of adjustments that enable you to scale based on the size of the
    # alarm breach.
    #
    # At least one step adjustment is required if you are adding a new step
    # scaling policy configuration.
    member step_adjustments : ::Array(AWS::ApplicationAutoScaling::StepAdjustment), "StepAdjustments"

    # The minimum value to scale by when the adjustment type is
    # `PercentChangeInCapacity`. For example, suppose that you create a step
    # scaling policy to scale out an Amazon ECS service by 25 percent and
    # you specify a `MinAdjustmentMagnitude` of 2. If the service has 4
    # tasks and the scaling policy is performed, 25 percent of 4 is 1.
    # However, because you specified a `MinAdjustmentMagnitude` of 2,
    # Application Auto Scaling scales out the service by 2 tasks.
    member min_adjustment_magnitude : ::Int32, "MinAdjustmentMagnitude"

    # The amount of time, in seconds, to wait for a previous scaling
    # activity to take effect. If not specified, the default value is 300.
    # For more information, see [Cooldown
    # period](https://docs.aws.amazon.com/autoscaling/application/userguide/step-scaling-policy-overview.html#step-scaling-cooldown)
    # in the *Application Auto Scaling User Guide*.
    member cooldown : ::Int32, "Cooldown"

    # The aggregation type for the CloudWatch metrics. Valid values are
    # `Minimum`, `Maximum`, and `Average`. If the aggregation type is null,
    # the value is treated as `Average`.
    member metric_aggregation_type : (AWS::ApplicationAutoScaling::MetricAggregationType | ::String), "MetricAggregationType", converter: AWS::ApplicationAutoScaling::Converters::MetricAggregationType

    define_shape_methods
  end

  # Specifies whether the scaling activities for a scalable target are in a
  # suspended state.
  class SuspendedState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether scale in by a target tracking scaling policy or a step scaling
    # policy is suspended. Set the value to `true` if you don't want
    # Application Auto Scaling to remove capacity when a scaling policy is
    # triggered. The default is `false`.
    member dynamic_scaling_in_suspended : ::Bool, "DynamicScalingInSuspended"

    # Whether scale out by a target tracking scaling policy or a step
    # scaling policy is suspended. Set the value to `true` if you don't want
    # Application Auto Scaling to add capacity when a scaling policy is
    # triggered. The default is `false`.
    member dynamic_scaling_out_suspended : ::Bool, "DynamicScalingOutSuspended"

    # Whether scheduled scaling is suspended. Set the value to `true` if you
    # don't want Application Auto Scaling to add or remove capacity by
    # initiating scheduled actions. The default is `false`.
    member scheduled_scaling_suspended : ::Bool, "ScheduledScalingSuspended"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifies the Application Auto Scaling scalable target that you want
    # to apply tags to.
    #
    # For example:
    # `arn:aws:application-autoscaling:us-east-1:123456789012:scalable-target/1234abcd56ab78cd901ef1234567890ab123`
    #
    # To get the ARN for a scalable target, use DescribeScalableTargets.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tags assigned to the resource. A tag is a label that you assign to
    # an Amazon Web Services resource.
    #
    # Each tag consists of a tag key and a tag value.
    #
    # You cannot have more than one tag on an Application Auto Scaling
    # scalable target with the same tag key. If you specify an existing tag
    # key with a different tag value, Application Auto Scaling replaces the
    # current tag value with the specified one.
    #
    # For information about the rules that apply to tag keys and tag values,
    # see [User-defined tag
    # restrictions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/allocation-tag-restrictions.html)
    # in the *Amazon Web Services Billing User Guide*.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a specific metric.
  #
  # Metric is a property of the TargetTrackingMetricStat object.
  class TargetTrackingMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The dimensions for the metric. For the list of available dimensions,
    # see the Amazon Web Services documentation available from the table in
    # [Amazon Web Services services that publish CloudWatch
    # metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/aws-services-cloudwatch-metrics.html)
    # in the *Amazon CloudWatch User Guide*.
    #
    # Conditional: If you published your metric with dimensions, you must
    # specify the same dimensions in your scaling policy.
    member dimensions : ::Array(AWS::ApplicationAutoScaling::TargetTrackingMetricDimension), "Dimensions"

    # The name of the metric.
    member metric_name : ::String, "MetricName"

    # The namespace of the metric. For more information, see the table in
    # [Amazon Web Services services that publish CloudWatch
    # metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/aws-services-cloudwatch-metrics.html)
    # in the *Amazon CloudWatch User Guide*.
    member namespace : ::String, "Namespace"

    define_shape_methods
  end

  # The metric data to return. Also defines whether this call is returning
  # data for one metric only, or whether it is performing a math expression
  # on the values of returned metric statistics to create a new time series.
  # A time series is a series of data points, each of which is associated
  # with a timestamp.
  #
  # For more information and examples, see [Create a target tracking scaling
  # policy for Application Auto Scaling using metric
  # math](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-target-tracking-metric-math.html)
  # in the *Application Auto Scaling User Guide*.
  class TargetTrackingMetricDataQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short name that identifies the object's results in the response.
    # This name must be unique among all `MetricDataQuery` objects specified
    # for a single scaling policy. If you are performing math expressions on
    # this set of data, this name represents that data and can serve as a
    # variable in the mathematical expression. The valid characters are
    # letters, numbers, and underscores. The first character must be a
    # lowercase letter.
    member id : ::String, "Id", required: true

    # The math expression to perform on the returned data, if this object is
    # performing a math expression. This expression can use the `Id` of the
    # other metrics to refer to those metrics, and can also use the `Id` of
    # other expressions to use the result of those expressions.
    #
    # Conditional: Within each `TargetTrackingMetricDataQuery` object, you
    # must specify either `Expression` or `MetricStat`, but not both.
    member expression : ::String, "Expression"

    # A human-readable label for this metric or expression. This is
    # especially useful if this is a math expression, so that you know what
    # the value represents.
    member label : ::String, "Label"

    # Information about the metric data to return.
    #
    # Conditional: Within each `MetricDataQuery` object, you must specify
    # either `Expression` or `MetricStat`, but not both.
    member metric_stat : AWS::ApplicationAutoScaling::TargetTrackingMetricStat, "MetricStat"

    # Indicates whether to return the timestamps and raw data values of this
    # metric.
    #
    # If you use any math expressions, specify `true` for this value for
    # only the final math expression that the metric specification is based
    # on. You must specify `false` for `ReturnData` for all the other
    # metrics and expressions used in the metric specification.
    #
    # If you are only retrieving metrics and not performing any math
    # expressions, do not specify anything for `ReturnData`. This sets it to
    # its default (`true`).
    member return_data : ::Bool, "ReturnData"

    define_shape_methods
  end

  # Describes the dimension of a metric.
  class TargetTrackingMetricDimension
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

  # This structure defines the CloudWatch metric to return, along with the
  # statistic and unit.
  #
  # For more information about the CloudWatch terminology below, see [Amazon
  # CloudWatch
  # concepts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html)
  # in the *Amazon CloudWatch User Guide*.
  class TargetTrackingMetricStat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CloudWatch metric to return, including the metric name, namespace,
    # and dimensions. To get the exact metric name, namespace, and
    # dimensions, inspect the
    # [Metric](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_Metric.html)
    # object that is returned by a call to
    # [ListMetrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_ListMetrics.html).
    member metric : AWS::ApplicationAutoScaling::TargetTrackingMetric, "Metric", required: true

    # **Required.**
    # The statistic to return. It can include any CloudWatch statistic or
    # extended statistic. For a list of valid values, see the table in
    # [Statistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Statistic)
    # in the *Amazon CloudWatch User Guide*.
    #
    # The most commonly used metric for scaling is `Average`.
    member stat : ::String, "Stat", required: true

    # The unit to use for the returned data points. For a complete list of
    # the units that CloudWatch supports, see the
    # [MetricDatum](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html)
    # data type in the *Amazon CloudWatch API Reference*.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  # Represents a target tracking scaling policy configuration to use with
  # Application Auto Scaling.
  #
  # For more information, see [Target tracking scaling
  # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-target-tracking.html)
  # in the *Application Auto Scaling User Guide*.
  class TargetTrackingScalingPolicyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The target value for the metric. Although this property accepts
    # numbers of type Double, it won't accept values that are either too
    # small or too large. Values must be in the range of -2^360 to 2^360.
    # The value must be a valid number based on the choice of metric. For
    # example, if the metric is CPU utilization, then the target value is a
    # percent value that represents how much of the CPU can be used before
    # scaling out.
    #
    # **Note:**
    #
    # If the scaling policy specifies the `ALBRequestCountPerTarget`
    # predefined metric, specify the target utilization as the optimal
    # average request count per target during any one-minute interval.
    member target_value : ::Float64, "TargetValue", converter: AWS::JSON::Float64Converter, required: true

    # A predefined metric. You can specify either a predefined metric or a
    # customized metric.
    member predefined_metric_specification : AWS::ApplicationAutoScaling::PredefinedMetricSpecification, "PredefinedMetricSpecification"

    # A customized metric. You can specify either a predefined metric or a
    # customized metric.
    member customized_metric_specification : AWS::ApplicationAutoScaling::CustomizedMetricSpecification, "CustomizedMetricSpecification"

    # The amount of time, in seconds, to wait for a previous scale-out
    # activity to take effect. For more information and for default values,
    # see [Define cooldown
    # periods](https://docs.aws.amazon.com/autoscaling/application/userguide/target-tracking-scaling-policy-overview.html#target-tracking-cooldown)
    # in the *Application Auto Scaling User Guide*.
    member scale_out_cooldown : ::Int32, "ScaleOutCooldown"

    # The amount of time, in seconds, after a scale-in activity completes
    # before another scale-in activity can start. For more information and
    # for default values, see [Define cooldown
    # periods](https://docs.aws.amazon.com/autoscaling/application/userguide/target-tracking-scaling-policy-overview.html#target-tracking-cooldown)
    # in the *Application Auto Scaling User Guide*.
    member scale_in_cooldown : ::Int32, "ScaleInCooldown"

    # Indicates whether scale in by the target tracking scaling policy is
    # disabled. If the value is `true`, scale in is disabled and the target
    # tracking scaling policy won't remove capacity from the scalable
    # target. Otherwise, scale in is enabled and the target tracking scaling
    # policy can remove capacity from the scalable target. The default value
    # is `false`.
    member disable_scale_in : ::Bool, "DisableScaleIn"

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The name of the Application Auto Scaling resource. This value is an
    # Amazon Resource Name (ARN).
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The request contains too many tags. Try the request again with fewer
  # tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifies the Application Auto Scaling scalable target from which to
    # remove tags.
    #
    # For example:
    # `arn:aws:application-autoscaling:us-east-1:123456789012:scalable-target/1234abcd56ab78cd901ef1234567890ab123`
    #
    # To get the ARN for a scalable target, use DescribeScalableTargets.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # One or more tag keys. Specify only the tag keys, not the tag values.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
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

  # An exception was thrown for a validation issue. Review the available
  # parameters for the API request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
