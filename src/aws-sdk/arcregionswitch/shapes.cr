require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ARCRegionswitch
  # A summarized representation of a plan execution. This structure contains
  # key information about an execution without all the detailed step data.
  class AbbreviatedExecution
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The execution identifier of a plan execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The timestamp when the plan execution was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The plan execution mode. Valid values are `graceful`, for graceful
    # executions, or `ungraceful`, for ungraceful executions.
    member mode : (AWS::ARCRegionswitch::ExecutionMode | ::String), "mode", converter: AWS::ARCRegionswitch::Converters::ExecutionMode, required: true

    # **Required.**
    # The plan execution state. Provides the state of a plan execution, for
    # example, In Progress or Paused by Operator.
    member execution_state : (AWS::ARCRegionswitch::ExecutionState | ::String), "executionState", converter: AWS::ARCRegionswitch::Converters::ExecutionState, required: true

    # **Required.**
    # The plan execution action. Valid values are `activate`, to activate an
    # Amazon Web Services Region, or `deactivate`, to deactivate a Region.
    member execution_action : (AWS::ARCRegionswitch::ExecutionAction | ::String), "executionAction", converter: AWS::ARCRegionswitch::Converters::ExecutionAction, required: true

    # **Required.**
    # The Amazon Web Services Region for a plan execution.
    member execution_region : ::String, "executionRegion", required: true

    # The version for the plan.
    member version : ::String, "version"

    # The timestamp when the plan execution was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An optional comment about the plan execution.
    member comment : ::String, "comment"

    # The timestamp when the plan execution was ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The unique identifier of the most recent recovery execution. Required
    # when starting a post-recovery execution.
    member recovery_execution_id : ::String, "recoveryExecutionId"

    # The actual recovery time that Region switch calculates for a plan
    # execution. Actual recovery time includes the time for the plan to run
    # added to the time elapsed until the application health alarms that
    # you've specified are healthy again.
    member actual_recovery_time : ::String, "actualRecoveryTime"

    define_shape_methods
  end

  # A summarized representation of a Region switch plan. This structure
  # contains key information about a plan without all the detailed workflow
  # and step data.
  class AbbreviatedPlan
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Region switch plan.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The owner of a Region switch plan.
    member owner : ::String, "owner", required: true

    # **Required.**
    # The name of a Region switch plan.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Region specified for a Region switch plan.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The recovery approach for a Region switch plan, which can be
    # active/active (activeActive) or active/passive (activePassive).
    member recovery_approach : (AWS::ARCRegionswitch::RecoveryApproach | ::String), "recoveryApproach", converter: AWS::ARCRegionswitch::Converters::RecoveryApproach, required: true

    # The primary Region for a plan.
    member primary_region : ::String, "primaryRegion"

    # The version for the plan.
    member version : ::String, "version"

    # The timestamp when the plan execution was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The description of a Region switch plan.
    member description : ::String, "description"

    # The execution role is a way to categorize a Region switch plan.
    member execution_role : ::String, "executionRole"

    # Specifies if this is the active plan execution at this time.
    member active_plan_execution : ::String, "activePlanExecution"

    # The recovery time objective that you've specified.
    member recovery_time_objective_minutes : ::Int32, "recoveryTimeObjectiveMinutes"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  #
  # HTTP Status Code: 403
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::AlarmCondition, AlarmCondition,
    {Red, "red", ""},
    {Green, "green", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::AlarmType, AlarmType,
    {ApplicationHealth, "applicationHealth", ""},
    {Trigger, "trigger", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::Approval, Approval,
    {Approve, "approve", ""},
    {Decline, "decline", ""},
  )

  class ApprovePlanExecutionStepRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The execution identifier of a plan execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The name of a step in a plan execution.
    member step_name : ::String, "stepName", required: true

    # **Required.**
    # The status of approval for a plan execution step.
    member approval : (AWS::ARCRegionswitch::Approval | ::String), "approval", converter: AWS::ARCRegionswitch::Converters::Approval, required: true

    # A comment that you can enter about a plan execution.
    member comment : ::String, "comment"

    define_shape_methods
  end

  class ApprovePlanExecutionStepResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Configuration for ARC routing controls used in a Region switch plan.
  # Routing controls are simple on/off switches that you can use to shift
  # traffic away from an impaired Region.
  class ArcRoutingControlConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Region and ARC routing controls for the configuration.
    member region_and_routing_controls : ::Hash(::String, ::Array(AWS::ARCRegionswitch::ArcRoutingControlState)), "regionAndRoutingControls", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Represents the state of an ARC routing control.
  class ArcRoutingControlState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of a routing control.
    member routing_control_arn : ::String, "routingControlArn", required: true

    # **Required.**
    # The state of an ARC routing control, On or Off.
    member state : (AWS::ARCRegionswitch::RoutingControlStateChange | ::String), "state", converter: AWS::ARCRegionswitch::Converters::RoutingControlStateChange, required: true

    define_shape_methods
  end

  # Configuration for an Amazon EC2 Auto Scaling group used in a Region
  # switch plan.
  class Asg
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The Amazon Resource Name (ARN) of the EC2 Auto Scaling group.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # An Amazon CloudWatch alarm associated with a Region switch plan. These
  # alarms can be used to trigger automatic execution of the plan.
  class AssociatedAlarm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource identifier for alarms that you associate with a plan.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The alarm type for an associated alarm. An associated CloudWatch alarm
    # can be an application health alarm or a trigger alarm.
    member alarm_type : (AWS::ARCRegionswitch::AlarmType | ::String), "alarmType", converter: AWS::ARCRegionswitch::Converters::AlarmType, required: true

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Configuration for Amazon Aurora provisioned cluster scaling used in a
  # Region switch plan.
  class AuroraProvisionedScalingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The global cluster identifier for a global database.
    member global_cluster_identifier : ::String, "globalClusterIdentifier", required: true

    # **Required.**
    # Per-Region configuration that maps each Region to the Aurora database
    # cluster ARN for scaling.
    member region_database_cluster_arns : ::Hash(::String, ::String), "regionDatabaseClusterArns", required: true

    # **Required.**
    # Per-Region configuration that maps each Region to the Aurora database
    # instance ARN for scaling.
    member instance_arns : ::Hash(::String, ::String), "instanceArns", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Configuration for Amazon Aurora Serverless scaling used in a Region
  # switch plan.
  class AuroraServerlessScalingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The global cluster identifier for a global database.
    member global_cluster_identifier : ::String, "globalClusterIdentifier", required: true

    # **Required.**
    # Per-Region configuration that maps each Region to the Aurora database
    # cluster ARN for scaling.
    member region_database_cluster_arns : ::Hash(::String, ::String), "regionDatabaseClusterArns", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The target capacity percentage for Aurora Serverless scaling.
    member target_percent : ::Int32, "targetPercent", default: 100

    define_shape_methods
  end

  class CancelPlanExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The execution identifier of a plan execution.
    member execution_id : ::String, "executionId", required: true

    # A comment that you can enter about canceling a plan execution step.
    member comment : ::String, "comment"

    define_shape_methods
  end

  class CancelPlanExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    # The identifier of the resource involved in the client token conflict.
    member resource_id : ::String, "resourceId"

    # The type of the resource involved in the client token conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The client token was already used with different request parameters. A
  # client token must map to the same parameters for every request. To retry
  # this operation, provide a new client token.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreatePlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The description of a Region switch plan.
    member description : ::String, "description"

    # **Required.**
    # An array of workflows included in a Region switch plan.
    member workflows : ::Array(AWS::ARCRegionswitch::Workflow), "workflows", required: true

    # **Required.**
    # An execution role is a way to categorize a Region switch plan.
    member execution_role : ::String, "executionRole", required: true

    # Optionally, you can specify an recovery time objective for a Region
    # switch plan, in minutes.
    member recovery_time_objective_minutes : ::Int32, "recoveryTimeObjectiveMinutes"

    # The alarms associated with a Region switch plan.
    member associated_alarms : ::Hash(::String, AWS::ARCRegionswitch::AssociatedAlarm), "associatedAlarms"

    # The triggers associated with a Region switch plan.
    member triggers : ::Array(AWS::ARCRegionswitch::Trigger), "triggers"

    member report_configuration : AWS::ARCRegionswitch::ReportConfiguration, "reportConfiguration"

    # Specifies whether to enable service quota checks for the Region switch
    # plan.
    member service_quota_checks_enabled : ::Bool, "serviceQuotaChecksEnabled"

    # **Required.**
    # The name of a Region switch plan.
    member name : ::String, "name", required: true

    # **Required.**
    # An array that specifies the Amazon Web Services Regions for a Region
    # switch plan. Specify two Regions.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The recovery approach for a Region switch plan, which can be
    # active/active (activeActive) or active/passive (activePassive).
    member recovery_approach : (AWS::ARCRegionswitch::RecoveryApproach | ::String), "recoveryApproach", converter: AWS::ARCRegionswitch::Converters::RecoveryApproach, required: true

    # The primary Amazon Web Services Region for the application. This is
    # the Region where the application normally runs before any Region
    # switch occurs.
    member primary_region : ::String, "primaryRegion"

    # The tags to apply to the Region switch plan.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      @description.inspect(io)
      io << ", workflows="
      io << "[REDACTED]"
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", recovery_time_objective_minutes="
      @recovery_time_objective_minutes.inspect(io)
      io << ", associated_alarms="
      @associated_alarms.inspect(io)
      io << ", triggers="
      @triggers.inspect(io)
      io << ", report_configuration="
      @report_configuration.inspect(io)
      io << ", service_quota_checks_enabled="
      @service_quota_checks_enabled.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", regions="
      @regions.inspect(io)
      io << ", recovery_approach="
      @recovery_approach.inspect(io)
      io << ", primary_region="
      @primary_region.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the created Region switch plan.
    member plan : AWS::ARCRegionswitch::Plan, "plan"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for Amazon Web Services Lambda functions that perform
  # custom actions during a Region switch.
  class CustomActionLambdaConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services Lambda functions for the execution block.
    member lambdas : ::Array(AWS::ARCRegionswitch::Lambdas), "lambdas", required: true

    # **Required.**
    # The retry interval specified.
    member retry_interval_minutes : ::Float32, "retryIntervalMinutes", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The Amazon Web Services Region for the function to run in. For
    # recovery workflows use `activatingRegion` or `deactivatingRegion`. For
    # post-recovery workflows, use `activeRegion` (the Region with customer
    # traffic) or `inactiveRegion` (the Region with no customer traffic).
    member region_to_run : (AWS::ARCRegionswitch::RegionToRunIn | ::String), "regionToRun", converter: AWS::ARCRegionswitch::Converters::RegionToRunIn, required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The settings for ungraceful execution.
    member ungraceful : AWS::ARCRegionswitch::LambdaUngraceful, "ungraceful"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " lambdas="
      io << "[REDACTED]"
      io << ", retry_interval_minutes="
      @retry_interval_minutes.inspect(io)
      io << ", region_to_run="
      @region_to_run.inspect(io)
      io << ", timeout_minutes="
      @timeout_minutes.inspect(io)
      io << ", ungraceful="
      @ungraceful.inspect(io)
      io << ">"
    end
  end

  class DeletePlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeletePlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Configuration for Amazon DocumentDB global clusters used in a Region
  # switch plan.
  class DocumentDbConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The behavior for a global cluster, that is, only allow switchover or
    # also allow failover.
    member behavior : (AWS::ARCRegionswitch::DocumentDbDefaultBehavior | ::String), "behavior", default: AWS::ARCRegionswitch::DocumentDbDefaultBehavior::SwitchoverOnly, converter: AWS::ARCRegionswitch::Converters::DocumentDbDefaultBehavior, required: true

    # **Required.**
    # The global cluster identifier for a DocumentDB global cluster.
    member global_cluster_identifier : ::String, "globalClusterIdentifier", required: true

    # **Required.**
    # The database cluster Amazon Resource Names (ARNs) for a DocumentDB
    # global cluster.
    member database_cluster_arns : ::Array(::String), "databaseClusterArns", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The settings for ungraceful execution.
    member ungraceful : AWS::ARCRegionswitch::DocumentDbUngraceful, "ungraceful"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::DocumentDbDefaultBehavior, DocumentDbDefaultBehavior,
    {SwitchoverOnly, "switchoverOnly", ""},
    {Failover, "failover", ""},
  )

  # Configuration for handling failures when performing operations on
  # DocumentDB global clusters.
  class DocumentDbUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The settings for ungraceful execution.
    member ungraceful : (AWS::ARCRegionswitch::DocumentDbUngracefulBehavior | ::String), "ungraceful", converter: AWS::ARCRegionswitch::Converters::DocumentDbUngracefulBehavior

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::DocumentDbUngracefulBehavior, DocumentDbUngracefulBehavior,
    {Failover, "failover", ""},
  )

  # Configuration for increasing the capacity of Amazon EC2 Auto Scaling
  # groups during a Region switch.
  class Ec2AsgCapacityIncreaseConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The EC2 Auto Scaling groups for the configuration.
    member asgs : ::Array(AWS::ARCRegionswitch::Asg), "asgs", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The settings for ungraceful execution.
    member ungraceful : AWS::ARCRegionswitch::Ec2Ungraceful, "ungraceful"

    # The target percentage that you specify for EC2 Auto Scaling groups.
    # The default is 100.
    member target_percent : ::Int32, "targetPercent", default: 100

    # The monitoring approach that you specify EC2 Auto Scaling groups for
    # the configuration.
    member capacity_monitoring_approach : (AWS::ARCRegionswitch::Ec2AsgCapacityMonitoringApproach | ::String), "capacityMonitoringApproach", default: AWS::ARCRegionswitch::Ec2AsgCapacityMonitoringApproach::SampledMaxInLast24Hours, converter: AWS::ARCRegionswitch::Converters::Ec2AsgCapacityMonitoringApproach

    # If enabled, the step completes only after each attached ELB target
    # group reports a healthy target count that matches the group's new
    # desired capacity calculated in the step.
    member wait_elb_target_group_healthy : (AWS::ARCRegionswitch::WaitELBTargetGroupHealthy | ::String), "waitELBTargetGroupHealthy", converter: AWS::ARCRegionswitch::Converters::WaitELBTargetGroupHealthy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::Ec2AsgCapacityMonitoringApproach, Ec2AsgCapacityMonitoringApproach,
    {SampledMaxInLast24Hours, "sampledMaxInLast24Hours", ""},
    {AutoscalingMaxInLast24Hours, "autoscalingMaxInLast24Hours", ""},
  )

  # Configuration for handling failures when performing operations on EC2
  # resources.
  class Ec2Ungraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The minimum success percentage that you specify for EC2 Auto Scaling
    # groups.
    member minimum_success_percentage : ::Int32, "minimumSuccessPercentage", required: true

    define_shape_methods
  end

  # The configuration for an Amazon Web Services ECS capacity increase.
  class EcsCapacityIncreaseConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The services specified for the configuration.
    member services : ::Array(AWS::ARCRegionswitch::Service), "services", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The settings for ungraceful execution.
    member ungraceful : AWS::ARCRegionswitch::EcsUngraceful, "ungraceful"

    # The target percentage specified for the configuration. The default is
    # 100.
    member target_percent : ::Int32, "targetPercent", default: 100

    # The monitoring approach specified for the configuration, for example,
    # `Most_Recent`.
    member capacity_monitoring_approach : (AWS::ARCRegionswitch::EcsCapacityMonitoringApproach | ::String), "capacityMonitoringApproach", default: AWS::ARCRegionswitch::EcsCapacityMonitoringApproach::SampledMaxInLast24Hours, converter: AWS::ARCRegionswitch::Converters::EcsCapacityMonitoringApproach

    # If enabled, the step completes only after each attached ELB target
    # group reports a healthy target count that matches the service's new
    # desired task count calculated in the step.
    member wait_elb_target_group_healthy : (AWS::ARCRegionswitch::WaitELBTargetGroupHealthy | ::String), "waitELBTargetGroupHealthy", converter: AWS::ARCRegionswitch::Converters::WaitELBTargetGroupHealthy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::EcsCapacityMonitoringApproach, EcsCapacityMonitoringApproach,
    {SampledMaxInLast24Hours, "sampledMaxInLast24Hours", ""},
    {ContainerInsightsMaxInLast24Hours, "containerInsightsMaxInLast24Hours", ""},
  )

  # The settings for ungraceful execution.
  class EcsUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The minimum success percentage specified for the configuration.
    member minimum_success_percentage : ::Int32, "minimumSuccessPercentage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::EksCapacityMonitoringApproach, EksCapacityMonitoringApproach,
    {SampledMaxInLast24Hours, "sampledMaxInLast24Hours", ""},
  )

  # The Amazon Web Services EKS cluster execution block configuration.
  class EksCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of an Amazon Web Services EKS cluster.
    member cluster_arn : ::String, "clusterArn", required: true

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # The Amazon Web Services EKS resource scaling configuration.
  class EksResourceScalingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Kubernetes resource type for the configuration.
    member kubernetes_resource_type : AWS::ARCRegionswitch::KubernetesResourceType, "kubernetesResourceType", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The scaling resources for the configuration.
    member scaling_resources : ::Array(::Hash(::String, ::Hash(::String, AWS::ARCRegionswitch::KubernetesScalingResource))), "scalingResources"

    # The clusters for the configuration.
    member eks_clusters : ::Array(AWS::ARCRegionswitch::EksCluster), "eksClusters"

    # The settings for ungraceful execution.
    member ungraceful : AWS::ARCRegionswitch::EksResourceScalingUngraceful, "ungraceful"

    # The target percentage for the configuration. The default is 100.
    member target_percent : ::Int32, "targetPercent", default: 100

    # The monitoring approach for the configuration, that is, whether it was
    # sampled in the last 24 hours or autoscaled in the last 24 hours.
    member capacity_monitoring_approach : (AWS::ARCRegionswitch::EksCapacityMonitoringApproach | ::String), "capacityMonitoringApproach", default: AWS::ARCRegionswitch::EksCapacityMonitoringApproach::SampledMaxInLast24Hours, converter: AWS::ARCRegionswitch::Converters::EksCapacityMonitoringApproach

    define_shape_methods
  end

  # The ungraceful settings for Amazon Web Services EKS resource scaling.
  class EksResourceScalingUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The minimum success percentage for the configuration.
    member minimum_success_percentage : ::Int32, "minimumSuccessPercentage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::EvaluationStatus, EvaluationStatus,
    {Passed, "passed", ""},
    {ActionRequired, "actionRequired", ""},
    {PendingEvaluation, "pendingEvaluation", ""},
    {Unknown, "unknown", ""},
  )

  # The Amazon Web Services Lambda event source mapping configuration,
  # containing the resource ARN and optional cross-account configuration.
  class EventSourceMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda event source mapping.
    member arn : ::String, "arn", required: true

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::EventSourceMappingAction, EventSourceMappingAction,
    {Enable, "enable", ""},
    {Disable, "disable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::ExecutionAction, ExecutionAction,
    {Activate, "activate", ""},
    {Deactivate, "deactivate", ""},
    {PostRecovery, "postRecovery", ""},
  )

  # Configuration for approval steps in a Region switch plan execution.
  # Approval steps require manual intervention before the execution can
  # proceed.
  class ExecutionApprovalConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IAM approval role for the configuration.
    member approval_role : ::String, "approvalRole", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    define_shape_methods
  end

  # Execution block configurations for a workflow in a Region switch plan. An
  # execution block represents a specific type of action to perform during a
  # Region switch.
  module ExecutionBlockConfiguration
    module Readers
      define_variant_readers(
        {as_custom_action_lambda_config, Variants::CustomActionLambdaConfig, AWS::ARCRegionswitch::CustomActionLambdaConfiguration},
        {as_ec2_asg_capacity_increase_config, Variants::Ec2AsgCapacityIncreaseConfig, AWS::ARCRegionswitch::Ec2AsgCapacityIncreaseConfiguration},
        {as_execution_approval_config, Variants::ExecutionApprovalConfig, AWS::ARCRegionswitch::ExecutionApprovalConfiguration},
        {as_arc_routing_control_config, Variants::ArcRoutingControlConfig, AWS::ARCRegionswitch::ArcRoutingControlConfiguration},
        {as_global_aurora_config, Variants::GlobalAuroraConfig, AWS::ARCRegionswitch::GlobalAuroraConfiguration},
        {as_parallel_config, Variants::ParallelConfig, AWS::ARCRegionswitch::ParallelExecutionBlockConfiguration},
        {as_region_switch_plan_config, Variants::RegionSwitchPlanConfig, AWS::ARCRegionswitch::RegionSwitchPlanConfiguration},
        {as_ecs_capacity_increase_config, Variants::EcsCapacityIncreaseConfig, AWS::ARCRegionswitch::EcsCapacityIncreaseConfiguration},
        {as_eks_resource_scaling_config, Variants::EksResourceScalingConfig, AWS::ARCRegionswitch::EksResourceScalingConfiguration},
        {as_route53_health_check_config, Variants::Route53HealthCheckConfig, AWS::ARCRegionswitch::Route53HealthCheckConfiguration},
        {as_document_db_config, Variants::DocumentDbConfig, AWS::ARCRegionswitch::DocumentDbConfiguration},
        {as_rds_promote_read_replica_config, Variants::RdsPromoteReadReplicaConfig, AWS::ARCRegionswitch::RdsPromoteReadReplicaConfiguration},
        {as_rds_create_cross_region_read_replica_config, Variants::RdsCreateCrossRegionReadReplicaConfig, AWS::ARCRegionswitch::RdsCreateCrossRegionReplicaConfiguration},
        {as_lambda_event_source_mapping_config, Variants::LambdaEventSourceMappingConfig, AWS::ARCRegionswitch::LambdaEventSourceMappingConfiguration},
        {as_aurora_serverless_scaling_config, Variants::AuroraServerlessScalingConfig, AWS::ARCRegionswitch::AuroraServerlessScalingConfiguration},
        {as_aurora_provisioned_scaling_config, Variants::AuroraProvisionedScalingConfig, AWS::ARCRegionswitch::AuroraProvisionedScalingConfiguration},
        {as_neptune_global_database_config, Variants::NeptuneGlobalDatabaseConfig, AWS::ARCRegionswitch::NeptuneGlobalDatabaseConfiguration},
        {as_rds_switchover_read_replica_config, Variants::RdsSwitchoverReadReplicaConfig, AWS::ARCRegionswitch::RdsSwitchoverReadReplicaConfiguration},
        {as_ssm_send_command_config, Variants::SsmSendCommandConfig, AWS::ARCRegionswitch::SsmSendCommandConfiguration},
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
      # An Amazon Web Services Lambda execution block.
      class CustomActionLambdaConfig
        getter value : AWS::ARCRegionswitch::CustomActionLambdaConfiguration

        def initialize(@value : AWS::ARCRegionswitch::CustomActionLambdaConfiguration)
        end

        include Readers
        override_variant_reader(as_custom_action_lambda_config, AWS::ARCRegionswitch::CustomActionLambdaConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("customActionLambdaConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An EC2 Auto Scaling group execution block.
      class Ec2AsgCapacityIncreaseConfig
        getter value : AWS::ARCRegionswitch::Ec2AsgCapacityIncreaseConfiguration

        def initialize(@value : AWS::ARCRegionswitch::Ec2AsgCapacityIncreaseConfiguration)
        end

        include Readers
        override_variant_reader(as_ec2_asg_capacity_increase_config, AWS::ARCRegionswitch::Ec2AsgCapacityIncreaseConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ec2AsgCapacityIncreaseConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A manual approval execution block.
      class ExecutionApprovalConfig
        getter value : AWS::ARCRegionswitch::ExecutionApprovalConfiguration

        def initialize(@value : AWS::ARCRegionswitch::ExecutionApprovalConfiguration)
        end

        include Readers
        override_variant_reader(as_execution_approval_config, AWS::ARCRegionswitch::ExecutionApprovalConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("executionApprovalConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An ARC routing control execution block.
      class ArcRoutingControlConfig
        getter value : AWS::ARCRegionswitch::ArcRoutingControlConfiguration

        def initialize(@value : AWS::ARCRegionswitch::ArcRoutingControlConfiguration)
        end

        include Readers
        override_variant_reader(as_arc_routing_control_config, AWS::ARCRegionswitch::ArcRoutingControlConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("arcRoutingControlConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Aurora Global Database execution block.
      class GlobalAuroraConfig
        getter value : AWS::ARCRegionswitch::GlobalAuroraConfiguration

        def initialize(@value : AWS::ARCRegionswitch::GlobalAuroraConfiguration)
        end

        include Readers
        override_variant_reader(as_global_aurora_config, AWS::ARCRegionswitch::GlobalAuroraConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("globalAuroraConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A parallel configuration execution block.
      class ParallelConfig
        getter value : AWS::ARCRegionswitch::ParallelExecutionBlockConfiguration

        def initialize(@value : AWS::ARCRegionswitch::ParallelExecutionBlockConfiguration)
        end

        include Readers
        override_variant_reader(as_parallel_config, AWS::ARCRegionswitch::ParallelExecutionBlockConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("parallelConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A Region switch plan execution block.
      class RegionSwitchPlanConfig
        getter value : AWS::ARCRegionswitch::RegionSwitchPlanConfiguration

        def initialize(@value : AWS::ARCRegionswitch::RegionSwitchPlanConfiguration)
        end

        include Readers
        override_variant_reader(as_region_switch_plan_config, AWS::ARCRegionswitch::RegionSwitchPlanConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("regionSwitchPlanConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The capacity increase specified for the configuration.
      class EcsCapacityIncreaseConfig
        getter value : AWS::ARCRegionswitch::EcsCapacityIncreaseConfiguration

        def initialize(@value : AWS::ARCRegionswitch::EcsCapacityIncreaseConfiguration)
        end

        include Readers
        override_variant_reader(as_ecs_capacity_increase_config, AWS::ARCRegionswitch::EcsCapacityIncreaseConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ecsCapacityIncreaseConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Amazon Web Services EKS resource scaling execution block.
      class EksResourceScalingConfig
        getter value : AWS::ARCRegionswitch::EksResourceScalingConfiguration

        def initialize(@value : AWS::ARCRegionswitch::EksResourceScalingConfiguration)
        end

        include Readers
        override_variant_reader(as_eks_resource_scaling_config, AWS::ARCRegionswitch::EksResourceScalingConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("eksResourceScalingConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The Amazon Route 53 health check configuration.
      class Route53HealthCheckConfig
        getter value : AWS::ARCRegionswitch::Route53HealthCheckConfiguration

        def initialize(@value : AWS::ARCRegionswitch::Route53HealthCheckConfiguration)
        end

        include Readers
        override_variant_reader(as_route53_health_check_config, AWS::ARCRegionswitch::Route53HealthCheckConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("route53HealthCheckConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      class DocumentDbConfig
        getter value : AWS::ARCRegionswitch::DocumentDbConfiguration

        def initialize(@value : AWS::ARCRegionswitch::DocumentDbConfiguration)
        end

        include Readers
        override_variant_reader(as_document_db_config, AWS::ARCRegionswitch::DocumentDbConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("documentDbConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Amazon RDS promote read replica execution block.
      class RdsPromoteReadReplicaConfig
        getter value : AWS::ARCRegionswitch::RdsPromoteReadReplicaConfiguration

        def initialize(@value : AWS::ARCRegionswitch::RdsPromoteReadReplicaConfiguration)
        end

        include Readers
        override_variant_reader(as_rds_promote_read_replica_config, AWS::ARCRegionswitch::RdsPromoteReadReplicaConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("rdsPromoteReadReplicaConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Amazon RDS create cross-Region replica execution block.
      class RdsCreateCrossRegionReadReplicaConfig
        getter value : AWS::ARCRegionswitch::RdsCreateCrossRegionReplicaConfiguration

        def initialize(@value : AWS::ARCRegionswitch::RdsCreateCrossRegionReplicaConfiguration)
        end

        include Readers
        override_variant_reader(as_rds_create_cross_region_read_replica_config, AWS::ARCRegionswitch::RdsCreateCrossRegionReplicaConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("rdsCreateCrossRegionReadReplicaConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A Lambda event source mapping execution block.
      class LambdaEventSourceMappingConfig
        getter value : AWS::ARCRegionswitch::LambdaEventSourceMappingConfiguration

        def initialize(@value : AWS::ARCRegionswitch::LambdaEventSourceMappingConfiguration)
        end

        include Readers
        override_variant_reader(as_lambda_event_source_mapping_config, AWS::ARCRegionswitch::LambdaEventSourceMappingConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("lambdaEventSourceMappingConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Aurora Serverless scaling execution block.
      class AuroraServerlessScalingConfig
        getter value : AWS::ARCRegionswitch::AuroraServerlessScalingConfiguration

        def initialize(@value : AWS::ARCRegionswitch::AuroraServerlessScalingConfiguration)
        end

        include Readers
        override_variant_reader(as_aurora_serverless_scaling_config, AWS::ARCRegionswitch::AuroraServerlessScalingConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("auroraServerlessScalingConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Aurora provisioned cluster scaling execution block.
      class AuroraProvisionedScalingConfig
        getter value : AWS::ARCRegionswitch::AuroraProvisionedScalingConfiguration

        def initialize(@value : AWS::ARCRegionswitch::AuroraProvisionedScalingConfiguration)
        end

        include Readers
        override_variant_reader(as_aurora_provisioned_scaling_config, AWS::ARCRegionswitch::AuroraProvisionedScalingConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("auroraProvisionedScalingConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A Neptune global database execution block.
      class NeptuneGlobalDatabaseConfig
        getter value : AWS::ARCRegionswitch::NeptuneGlobalDatabaseConfiguration

        def initialize(@value : AWS::ARCRegionswitch::NeptuneGlobalDatabaseConfiguration)
        end

        include Readers
        override_variant_reader(as_neptune_global_database_config, AWS::ARCRegionswitch::NeptuneGlobalDatabaseConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("neptuneGlobalDatabaseConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Amazon RDS switchover read replica execution block.
      class RdsSwitchoverReadReplicaConfig
        getter value : AWS::ARCRegionswitch::RdsSwitchoverReadReplicaConfiguration

        def initialize(@value : AWS::ARCRegionswitch::RdsSwitchoverReadReplicaConfiguration)
        end

        include Readers
        override_variant_reader(as_rds_switchover_read_replica_config, AWS::ARCRegionswitch::RdsSwitchoverReadReplicaConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("rdsSwitchoverReadReplicaConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Specifies an AWS Systems Manager `SendCommand` execution block.
      class SsmSendCommandConfig
        getter value : AWS::ARCRegionswitch::SsmSendCommandConfiguration

        def initialize(@value : AWS::ARCRegionswitch::SsmSendCommandConfiguration)
        end

        include Readers
        override_variant_reader(as_ssm_send_command_config, AWS::ARCRegionswitch::SsmSendCommandConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ssmSendCommandConfig")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::CustomActionLambdaConfig | Variants::Ec2AsgCapacityIncreaseConfig | Variants::ExecutionApprovalConfig | Variants::ArcRoutingControlConfig | Variants::GlobalAuroraConfig | Variants::ParallelConfig | Variants::RegionSwitchPlanConfig | Variants::EcsCapacityIncreaseConfig | Variants::EksResourceScalingConfig | Variants::Route53HealthCheckConfig | Variants::DocumentDbConfig | Variants::RdsPromoteReadReplicaConfig | Variants::RdsCreateCrossRegionReadReplicaConfig | Variants::LambdaEventSourceMappingConfig | Variants::AuroraServerlessScalingConfig | Variants::AuroraProvisionedScalingConfig | Variants::NeptuneGlobalDatabaseConfig | Variants::RdsSwitchoverReadReplicaConfig | Variants::SsmSendCommandConfig | Unknown

    define_variant_factories(
      {custom_action_lambda_config, CustomActionLambdaConfig, AWS::ARCRegionswitch::CustomActionLambdaConfiguration},
      {ec2_asg_capacity_increase_config, Ec2AsgCapacityIncreaseConfig, AWS::ARCRegionswitch::Ec2AsgCapacityIncreaseConfiguration},
      {execution_approval_config, ExecutionApprovalConfig, AWS::ARCRegionswitch::ExecutionApprovalConfiguration},
      {arc_routing_control_config, ArcRoutingControlConfig, AWS::ARCRegionswitch::ArcRoutingControlConfiguration},
      {global_aurora_config, GlobalAuroraConfig, AWS::ARCRegionswitch::GlobalAuroraConfiguration},
      {parallel_config, ParallelConfig, AWS::ARCRegionswitch::ParallelExecutionBlockConfiguration},
      {region_switch_plan_config, RegionSwitchPlanConfig, AWS::ARCRegionswitch::RegionSwitchPlanConfiguration},
      {ecs_capacity_increase_config, EcsCapacityIncreaseConfig, AWS::ARCRegionswitch::EcsCapacityIncreaseConfiguration},
      {eks_resource_scaling_config, EksResourceScalingConfig, AWS::ARCRegionswitch::EksResourceScalingConfiguration},
      {route53_health_check_config, Route53HealthCheckConfig, AWS::ARCRegionswitch::Route53HealthCheckConfiguration},
      {document_db_config, DocumentDbConfig, AWS::ARCRegionswitch::DocumentDbConfiguration},
      {rds_promote_read_replica_config, RdsPromoteReadReplicaConfig, AWS::ARCRegionswitch::RdsPromoteReadReplicaConfiguration},
      {rds_create_cross_region_read_replica_config, RdsCreateCrossRegionReadReplicaConfig, AWS::ARCRegionswitch::RdsCreateCrossRegionReplicaConfiguration},
      {lambda_event_source_mapping_config, LambdaEventSourceMappingConfig, AWS::ARCRegionswitch::LambdaEventSourceMappingConfiguration},
      {aurora_serverless_scaling_config, AuroraServerlessScalingConfig, AWS::ARCRegionswitch::AuroraServerlessScalingConfiguration},
      {aurora_provisioned_scaling_config, AuroraProvisionedScalingConfig, AWS::ARCRegionswitch::AuroraProvisionedScalingConfiguration},
      {neptune_global_database_config, NeptuneGlobalDatabaseConfig, AWS::ARCRegionswitch::NeptuneGlobalDatabaseConfiguration},
      {rds_switchover_read_replica_config, RdsSwitchoverReadReplicaConfig, AWS::ARCRegionswitch::RdsSwitchoverReadReplicaConfiguration},
      {ssm_send_command_config, SsmSendCommandConfig, AWS::ARCRegionswitch::SsmSendCommandConfiguration},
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
                 when "customActionLambdaConfig"              then Variants::CustomActionLambdaConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::CustomActionLambdaConfiguration))
                 when "ec2AsgCapacityIncreaseConfig"          then Variants::Ec2AsgCapacityIncreaseConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::Ec2AsgCapacityIncreaseConfiguration))
                 when "executionApprovalConfig"               then Variants::ExecutionApprovalConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::ExecutionApprovalConfiguration))
                 when "arcRoutingControlConfig"               then Variants::ArcRoutingControlConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::ArcRoutingControlConfiguration))
                 when "globalAuroraConfig"                    then Variants::GlobalAuroraConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::GlobalAuroraConfiguration))
                 when "parallelConfig"                        then Variants::ParallelConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::ParallelExecutionBlockConfiguration))
                 when "regionSwitchPlanConfig"                then Variants::RegionSwitchPlanConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::RegionSwitchPlanConfiguration))
                 when "ecsCapacityIncreaseConfig"             then Variants::EcsCapacityIncreaseConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::EcsCapacityIncreaseConfiguration))
                 when "eksResourceScalingConfig"              then Variants::EksResourceScalingConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::EksResourceScalingConfiguration))
                 when "route53HealthCheckConfig"              then Variants::Route53HealthCheckConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::Route53HealthCheckConfiguration))
                 when "documentDbConfig"                      then Variants::DocumentDbConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::DocumentDbConfiguration))
                 when "rdsPromoteReadReplicaConfig"           then Variants::RdsPromoteReadReplicaConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::RdsPromoteReadReplicaConfiguration))
                 when "rdsCreateCrossRegionReadReplicaConfig" then Variants::RdsCreateCrossRegionReadReplicaConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::RdsCreateCrossRegionReplicaConfiguration))
                 when "lambdaEventSourceMappingConfig"        then Variants::LambdaEventSourceMappingConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::LambdaEventSourceMappingConfiguration))
                 when "auroraServerlessScalingConfig"         then Variants::AuroraServerlessScalingConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::AuroraServerlessScalingConfiguration))
                 when "auroraProvisionedScalingConfig"        then Variants::AuroraProvisionedScalingConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::AuroraProvisionedScalingConfiguration))
                 when "neptuneGlobalDatabaseConfig"           then Variants::NeptuneGlobalDatabaseConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::NeptuneGlobalDatabaseConfiguration))
                 when "rdsSwitchoverReadReplicaConfig"        then Variants::RdsSwitchoverReadReplicaConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::RdsSwitchoverReadReplicaConfiguration))
                 when "ssmSendCommandConfig"                  then Variants::SsmSendCommandConfig.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::SsmSendCommandConfiguration))
                 else                                              (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ExecutionBlockConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ExecutionBlockConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::ExecutionBlockType, ExecutionBlockType,
    {CustomActionLambda, "CustomActionLambda", ""},
    {ExecutionApproval, "ManualApproval", ""},
    {Aurora, "AuroraGlobalDatabase", ""},
    {Ec2Asg, "EC2AutoScaling", ""},
    {RoutingControl, "ARCRoutingControl", ""},
    {RegionSwitch, "ARCRegionSwitchPlan", ""},
    {Parallel, "Parallel", ""},
    {Ecs, "ECSServiceScaling", ""},
    {EksResourceScaling, "EKSResourceScaling", ""},
    {Route53HealthCheck, "Route53HealthCheck", ""},
    {Documentdb, "DocumentDb", ""},
    {RdsPromoteReadReplica, "RdsPromoteReadReplica", ""},
    {RdsCreateCrossRegionReplica, "RdsCreateCrossRegionReplica", ""},
    {LambdaEventSourceMapping, "LambdaEventSourceMapping", ""},
    {AuroraServerlessScaling, "AuroraServerlessScaling", ""},
    {AuroraProvisionedScaling, "AuroraProvisionedScaling", ""},
    {Neptune, "NeptuneGlobalDatabase", ""},
    {RdsSwitchoverReadReplica, "RdsSwitchoverReadReplica", ""},
    {SsmSendCommand, "SSMSendCommand", ""},
  )

  # Represents an event that occurred during a plan execution. These events
  # provide a detailed timeline of the execution process.
  class ExecutionEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The event ID for an execution event.
    member event_id : ::String, "eventId", required: true

    # The timestamp for an execution event.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The type of an execution event.
    member type_ : (AWS::ARCRegionswitch::ExecutionEventType | ::String), "type", converter: AWS::ARCRegionswitch::Converters::ExecutionEventType

    # The step name for an execution event.
    member step_name : ::String, "stepName"

    # The execution block type for an execution event.
    member execution_block_type : (AWS::ARCRegionswitch::ExecutionBlockType | ::String), "executionBlockType", converter: AWS::ARCRegionswitch::Converters::ExecutionBlockType

    # The resources for an execution event.
    member resources : ::Array(::String), "resources"

    # Errors for an execution event.
    member error : ::String, "error"

    # The description for an execution event.
    member description : ::String, "description"

    # The event ID of the previous execution event.
    member previous_event_id : ::String, "previousEventId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::ExecutionEventType, ExecutionEventType,
    {Unknown, "unknown", ""},
    {ExecutionPending, "executionPending", ""},
    {ExecutionStarted, "executionStarted", ""},
    {ExecutionSucceeded, "executionSucceeded", ""},
    {ExecutionFailed, "executionFailed", ""},
    {ExecutionPausing, "executionPausing", ""},
    {ExecutionPaused, "executionPaused", ""},
    {ExecutionCanceling, "executionCanceling", ""},
    {ExecutionCanceled, "executionCanceled", ""},
    {ExecutionPendingApproval, "executionPendingApproval", ""},
    {ExecutionBehaviorChangedToUngraceful, "executionBehaviorChangedToUngraceful", ""},
    {ExecutionBehaviorChangedToGraceful, "executionBehaviorChangedToGraceful", ""},
    {ExecutionPendingChildPlanManualApproval, "executionPendingChildPlanManualApproval", ""},
    {ExecutionSuccessMonitoringApplicationHealth, "executionSuccessMonitoringApplicationHealth", ""},
    {StepStarted, "stepStarted", ""},
    {StepUpdate, "stepUpdate", ""},
    {StepSucceeded, "stepSucceeded", ""},
    {StepFailed, "stepFailed", ""},
    {StepSkipped, "stepSkipped", ""},
    {StepPausedByError, "stepPausedByError", ""},
    {StepPausedByOperator, "stepPausedByOperator", ""},
    {StepCanceled, "stepCanceled", ""},
    {StepPendingApproval, "stepPendingApproval", ""},
    {StepExecutionBehaviorChangedToUngraceful, "stepExecutionBehaviorChangedToUngraceful", ""},
    {StepPendingApplicationHealthMonitor, "stepPendingApplicationHealthMonitor", ""},
    {PlanEvaluationWarning, "planEvaluationWarning", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::ExecutionMode, ExecutionMode,
    {Graceful, "graceful", ""},
    {Ungraceful, "ungraceful", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::ExecutionState, ExecutionState,
    {InProgress, "inProgress", ""},
    {PausedByFailedStep, "pausedByFailedStep", ""},
    {PausedByOperator, "pausedByOperator", ""},
    {Completed, "completed", ""},
    {CompletedWithExceptions, "completedWithExceptions", ""},
    {Cancelled, "canceled", ""},
    {PlanExecutionTimedOut, "planExecutionTimedOut", ""},
    {PendingManualApproval, "pendingManualApproval", ""},
    {Failed, "failed", ""},
    {Pending, "pending", ""},
    {CompletedMonitoringApplicationHealth, "completedMonitoringApplicationHealth", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::FailedReportErrorCode, FailedReportErrorCode,
    {InsufficientPermissions, "insufficientPermissions", ""},
    {InvalidResource, "invalidResource", ""},
    {ConfigurationError, "configurationError", ""},
  )

  # Information about a report generation that failed.
  class FailedReportOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code for the failed report generation.
    member error_code : (AWS::ARCRegionswitch::FailedReportErrorCode | ::String), "errorCode", converter: AWS::ARCRegionswitch::Converters::FailedReportErrorCode

    # The error message for the failed report generation.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # Information about a generated execution report.
  class GeneratedReport
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The timestamp when the report was generated.
    member report_generation_time : ::Time, "reportGenerationTime", converter: AWS::JSON::EpochSecondsConverter

    # The output location or cause of a failure in report generation.
    member report_output : AWS::ARCRegionswitch::ReportOutput::Type, "reportOutput", converter: AWS::ARCRegionswitch::ReportOutput

    define_shape_methods
  end

  class GetPlanEvaluationStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Region switch plan to retrieve
    # evaluation status for.
    member plan_arn : ::String, "planArn", required: true

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetPlanEvaluationStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member plan_arn : ::String, "planArn", required: true

    # The time of the last time that Region switch ran an evaluation of the
    # plan.
    member last_evaluation_time : ::Time, "lastEvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # The version of the last evaluation of the plan.
    member last_evaluated_version : ::String, "lastEvaluatedVersion"

    # The Amazon Web Services Region for the plan.
    member region : ::String, "region"

    # The evaluation state for the plan.
    member evaluation_state : (AWS::ARCRegionswitch::EvaluationStatus | ::String), "evaluationState", converter: AWS::ARCRegionswitch::Converters::EvaluationStatus

    # The current evaluation warnings for the plan.
    member warnings : ::Array(AWS::ARCRegionswitch::ResourceWarning), "warnings"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetPlanExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan with the execution to
    # retrieve.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The execution identifier of a plan execution.
    member execution_id : ::String, "executionId", required: true

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetPlanExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The execution identifier of a plan execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The time (UTC) when the plan execution started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The plan execution mode. Valid values are `graceful`, for graceful
    # executions, or `ungraceful`, for ungraceful executions.
    member mode : (AWS::ARCRegionswitch::ExecutionMode | ::String), "mode", converter: AWS::ARCRegionswitch::Converters::ExecutionMode, required: true

    # **Required.**
    # The plan execution state. Provides the state of a plan execution, for
    # example, In Progress or Paused by Operator.
    member execution_state : (AWS::ARCRegionswitch::ExecutionState | ::String), "executionState", converter: AWS::ARCRegionswitch::Converters::ExecutionState, required: true

    # **Required.**
    # The plan execution action. Valid values are `activate`, to activate an
    # Amazon Web Services Region, or `deactivate`, to deactivate a Region.
    member execution_action : (AWS::ARCRegionswitch::ExecutionAction | ::String), "executionAction", converter: AWS::ARCRegionswitch::Converters::ExecutionAction, required: true

    # **Required.**
    # The Amazon Web Services Region for a plan execution.
    member execution_region : ::String, "executionRegion", required: true

    # The version for the plan.
    member version : ::String, "version"

    # The timestamp when the plan execution was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A comment included on the plan execution.
    member comment : ::String, "comment"

    # The time (UTC) when the plan execution ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The unique identifier of the most recent recovery execution. Required
    # when starting a post-recovery execution.
    member recovery_execution_id : ::String, "recoveryExecutionId"

    # The states of the steps in the plan execution.
    member step_states : ::Array(AWS::ARCRegionswitch::StepState), "stepStates"

    # The details of the Region switch plan.
    member plan : AWS::ARCRegionswitch::Plan, "plan"

    # The actual recovery time that Region switch calculates for a plan
    # execution. Actual recovery time includes the time for the plan to run
    # added to the time elapsed until the application health alarms that
    # you've specified are healthy again.
    member actual_recovery_time : ::String, "actualRecoveryTime"

    # Information about the location of a generated report, or the cause of
    # its failure.
    member generated_report_details : ::Array(AWS::ARCRegionswitch::GeneratedReport), "generatedReportDetails"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan_arn="
      @plan_arn.inspect(io)
      io << ", execution_id="
      @execution_id.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", execution_state="
      @execution_state.inspect(io)
      io << ", execution_action="
      @execution_action.inspect(io)
      io << ", execution_region="
      @execution_region.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", comment="
      @comment.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", recovery_execution_id="
      @recovery_execution_id.inspect(io)
      io << ", step_states="
      @step_states.inspect(io)
      io << ", plan="
      io << "[REDACTED]"
      io << ", actual_recovery_time="
      @actual_recovery_time.inspect(io)
      io << ", generated_report_details="
      @generated_report_details.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetPlanInRegionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan in Region.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetPlanInRegionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the Region switch plan.
    member plan : AWS::ARCRegionswitch::Plan, "plan"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetPlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The detailed information about the requested Region switch plan.
    member plan : AWS::ARCRegionswitch::Plan, "plan"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for Amazon Aurora global databases used in a Region switch
  # plan.
  class GlobalAuroraConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The default behavior for the Aurora global database execution block.
    # Valid values:
    #
    # - `switchoverOnly` - Calls `SwitchoverGlobalCluster` for a
    #   zero-data-loss switchover during graceful execution.
    # - `failover` - Calls `FailoverGlobalCluster` with `AllowDataLoss` set
    #   to `true`. This operation might cause data loss, including during
    #   graceful execution.
    member behavior : (AWS::ARCRegionswitch::GlobalAuroraDefaultBehavior | ::String), "behavior", default: AWS::ARCRegionswitch::GlobalAuroraDefaultBehavior::SwitchoverOnly, converter: AWS::ARCRegionswitch::Converters::GlobalAuroraDefaultBehavior, required: true

    # **Required.**
    # The global cluster identifier for a global database.
    member global_cluster_identifier : ::String, "globalClusterIdentifier", required: true

    # **Required.**
    # The database cluster Amazon Resource Names (ARNs) for a global
    # database.
    member database_cluster_arns : ::Array(::String), "databaseClusterArns", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The behavior to use when the plan runs in ungraceful mode. If you omit
    # this value, Region switch uses the value of `behavior`.
    member ungraceful : AWS::ARCRegionswitch::GlobalAuroraUngraceful, "ungraceful"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::GlobalAuroraDefaultBehavior, GlobalAuroraDefaultBehavior,
    {SwitchoverOnly, "switchoverOnly", ""},
    {Failover, "failover", ""},
  )

  # Configuration for an Aurora global database execution block in
  # ungraceful mode.
  class GlobalAuroraUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ungraceful behavior. The only valid value is `failover`, which
    # calls `FailoverGlobalCluster` with `AllowDataLoss` set to `true` and
    # might cause data loss.
    member ungraceful : (AWS::ARCRegionswitch::GlobalAuroraUngracefulBehavior | ::String), "ungraceful", converter: AWS::ARCRegionswitch::Converters::GlobalAuroraUngracefulBehavior

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::GlobalAuroraUngracefulBehavior, GlobalAuroraUngracefulBehavior,
    {Failover, "failover", ""},
  )

  struct IllegalArgumentExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has an invalid argument.
  class IllegalArgumentException < ServiceError
    cbor_error IllegalArgumentExceptionPayload, message: message
  end

  struct IllegalStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the current state of the resource doesn't
  # allow the operation to proceed.
  #
  # HTTP Status Code: 400
  class IllegalStateException < ServiceError
    cbor_error IllegalStateExceptionPayload, message: message
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure.
  #
  # HTTP Status Code: 500
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  # Defines the type of Kubernetes resource to scale in an Amazon EKS
  # cluster.
  class KubernetesResourceType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The API version type for the Kubernetes resource.
    member api_version : ::String, "apiVersion", required: true

    # **Required.**
    # The kind for the Kubernetes resource.
    member kind : ::String, "kind", required: true

    define_shape_methods
  end

  # Defines a Kubernetes resource to scale in an Amazon EKS cluster.
  class KubernetesScalingResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The namespace for the Kubernetes resource.
    member namespace : ::String, "namespace", required: true

    # **Required.**
    # The name for the Kubernetes resource.
    member name : ::String, "name", required: true

    # The hpaname for the Kubernetes resource.
    member hpa_name : ::String, "hpaName"

    define_shape_methods
  end

  # Configuration for Amazon Web Services Lambda event source mappings used
  # in a Region switch plan.
  class LambdaEventSourceMappingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The action to take - whether to `enable` or `disable` an event source
    # mapping.
    member action : (AWS::ARCRegionswitch::EventSourceMappingAction | ::String), "action", converter: AWS::ARCRegionswitch::Converters::EventSourceMappingAction, required: true

    # **Required.**
    # Per-region configuration for which Lambda event source mapping to
    # enable or disable when activating or deactivating a region.
    member region_event_source_mappings : ::Hash(::String, AWS::ARCRegionswitch::EventSourceMapping), "regionEventSourceMappings", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The settings for ungraceful execution.
    member ungraceful : AWS::ARCRegionswitch::LambdaEventSourceMappingUngraceful, "ungraceful"

    define_shape_methods
  end

  # Specifies whether to skip enabling or disabling an event source mapping
  # during an ungraceful execution.
  class LambdaEventSourceMappingUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Set to `skip` to skip executing this event source mapping step during
    # an ungraceful execution.
    member behavior : (AWS::ARCRegionswitch::LambdaEventSourceMappingUngracefulBehavior | ::String), "behavior", default: AWS::ARCRegionswitch::LambdaEventSourceMappingUngracefulBehavior::Skip, converter: AWS::ARCRegionswitch::Converters::LambdaEventSourceMappingUngracefulBehavior

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::LambdaEventSourceMappingUngracefulBehavior, LambdaEventSourceMappingUngracefulBehavior,
    {Skip, "skip", ""},
  )

  # Configuration for handling failures when invoking Lambda functions.
  class LambdaUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ungraceful behavior for a Lambda function, which must be set to
    # `skip`.
    member behavior : (AWS::ARCRegionswitch::LambdaUngracefulBehavior | ::String), "behavior", default: AWS::ARCRegionswitch::LambdaUngracefulBehavior::Skip, converter: AWS::ARCRegionswitch::Converters::LambdaUngracefulBehavior

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::LambdaUngracefulBehavior, LambdaUngracefulBehavior,
    {Skip, "skip", ""},
  )

  # Configuration for Amazon Web Services Lambda functions used in a Region
  # switch plan.
  class Lambdas
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The Amazon Resource Name (ARN) of the Lambda function.
    member arn : ::String, "arn"

    # The JSON payload to send to the Lambda function invocation. If you
    # don't specify a payload, Region switch invokes the function with only
    # the execution metadata.
    #
    # If you provide a JSON object, Region switch merges execution metadata
    # keys (`InvokedBy`, `PlanArn`, `ExecutionId`, `StepName`) into the top
    # level. If one of your keys has the same name as a metadata key, your
    # key takes precedence.
    #
    # If you provide any other JSON type (string, number, boolean, or
    # array), Region switch forwards it to the Lambda function unchanged,
    # without adding metadata.
    member payload : ::String, "payload"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cross_account_role="
      @cross_account_role.inspect(io)
      io << ", external_id="
      @external_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListPlanExecutionEventsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The execution identifier of a plan execution.
    member execution_id : ::String, "executionId", required: true

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # The name of the plan execution event.
    member name : ::String, "name"

    define_shape_methods
  end

  class ListPlanExecutionEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The items in the plan execution event.
    member items : ::Array(AWS::ARCRegionswitch::ExecutionEvent), "items"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPlanExecutionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN for the plan.
    member plan_arn : ::String, "planArn", required: true

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # The state of the plan execution. For example, the plan execution might
    # be In Progress.
    member state : (AWS::ARCRegionswitch::ExecutionState | ::String), "state", converter: AWS::ARCRegionswitch::Converters::ExecutionState

    define_shape_methods
  end

  class ListPlanExecutionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The items in the plan execution to return.
    member items : ::Array(AWS::ARCRegionswitch::AbbreviatedExecution), "items"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPlansInRegionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPlansInRegionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The plans that were requested.
    member plans : ::Array(AWS::ARCRegionswitch::AbbreviatedPlan), "plans"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPlansRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPlansResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The plans that were requested.
    member plans : ::Array(AWS::ARCRegionswitch::AbbreviatedPlan), "plans"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoute53HealthChecksInRegionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Arc Region Switch Plan.
    member arn : ::String, "arn", required: true

    # The hosted zone ID for the health checks.
    member hosted_zone_id : ::String, "hostedZoneId"

    # The record name for the health checks.
    member record_name : ::String, "recordName"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoute53HealthChecksInRegionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of the health checks requested.
    member health_checks : ::Array(AWS::ARCRegionswitch::Route53HealthCheck), "healthChecks"

    # A pagination token. A response may contain no results while still
    # including a `nextToken`. Continue paginating until `nextToken` is null
    # to retrieve all results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoute53HealthChecksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Route 53 health check
    # request.
    member arn : ::String, "arn", required: true

    # The hosted zone ID for the health checks.
    member hosted_zone_id : ::String, "hostedZoneId"

    # The record name for the health checks.
    member record_name : ::String, "recordName"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoute53HealthChecksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of the health checks requested.
    member health_checks : ::Array(AWS::ARCRegionswitch::Route53HealthCheck), "healthChecks"

    # A pagination token. A response may contain no results while still
    # including a `nextToken`. Continue paginating until `nextToken` is null
    # to retrieve all results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceQuotaWarningsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Names (ARNs) of the plans to return service quota
    # warnings for. You can specify up to 100 plan ARNs. Region switch
    # ignores any plan ARN that you can't access. If you omit this
    # parameter, Region switch returns the warnings for all of your
    # accessible plans.
    member plan_arns : ::Array(::String), "planArns"

    # The maximum number of results to return with this call. Valid values
    # are `1` to `100`. If you don't specify a value, the operation returns
    # up to the maximum number of results.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceQuotaWarningsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The service quota warnings for the plans that you can access.
    member service_quota_warning_summaries : ::Array(AWS::ARCRegionswitch::ServiceQuotaWarningSummary), "serviceQuotaWarningSummaries", required: true

    # A pagination token. A response may contain no results while still
    # including a `nextToken`. Continue paginating until `nextToken` is null
    # to retrieve all results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags for a resource.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    define_shape_methods
  end

  # A simplified representation of a workflow in a Region switch plan.
  class MinimalWorkflow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The action for a minimal workflow, which can be Activate or
    # Deactivate.
    member action : (AWS::ARCRegionswitch::ExecutionAction | ::String), "action", converter: AWS::ARCRegionswitch::Converters::ExecutionAction

    # The name for a minimal workflow
    member name : ::String, "name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::NeptuneDefaultBehavior, NeptuneDefaultBehavior,
    {SwitchoverOnly, "switchoverOnly", ""},
    {Failover, "failover", ""},
  )

  # Configuration for Amazon Neptune global databases used in a Region
  # switch plan.
  class NeptuneGlobalDatabaseConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The behavior for a global database, that is, only allow switchover or
    # also allow failover.
    member behavior : (AWS::ARCRegionswitch::NeptuneDefaultBehavior | ::String), "behavior", default: AWS::ARCRegionswitch::NeptuneDefaultBehavior::SwitchoverOnly, converter: AWS::ARCRegionswitch::Converters::NeptuneDefaultBehavior, required: true

    # **Required.**
    # The global cluster identifier for a Neptune global database.
    member global_cluster_identifier : ::String, "globalClusterIdentifier", required: true

    # **Required.**
    # The database cluster Amazon Resource Names (ARNs) for a Neptune global
    # database.
    member region_database_cluster_arns : ::Hash(::String, ::String), "regionDatabaseClusterArns", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The settings for ungraceful execution.
    member ungraceful : AWS::ARCRegionswitch::NeptuneUngraceful, "ungraceful"

    define_shape_methods
  end

  # Configuration for handling failures when performing operations on
  # Neptune global databases.
  class NeptuneUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The settings for ungraceful execution.
    member ungraceful : (AWS::ARCRegionswitch::NeptuneUngracefulBehavior | ::String), "ungraceful", converter: AWS::ARCRegionswitch::Converters::NeptuneUngracefulBehavior

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::NeptuneUngracefulBehavior, NeptuneUngracefulBehavior,
    {Failover, "failover", ""},
  )

  # Configuration for steps that should be executed in parallel during a
  # Region switch.
  class ParallelExecutionBlockConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The steps for a parallel execution block.
    member steps : ::Array(AWS::ARCRegionswitch::Step), "steps", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " steps="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a Region switch plan. A plan defines the steps required to
  # shift traffic from one Amazon Web Services Region to another.
  class Plan
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The workflows for a plan.
    member workflows : ::Array(AWS::ARCRegionswitch::Workflow), "workflows", required: true

    # **Required.**
    # The execution role for a plan.
    member execution_role : ::String, "executionRole", required: true

    # **Required.**
    # The name for a plan.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Regions for a plan.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The recovery approach for a Region switch plan, which can be
    # active/active (activeActive) or active/passive (activePassive).
    member recovery_approach : (AWS::ARCRegionswitch::RecoveryApproach | ::String), "recoveryApproach", converter: AWS::ARCRegionswitch::Converters::RecoveryApproach, required: true

    # **Required.**
    # The owner of a plan.
    member owner : ::String, "owner", required: true

    # The description for a plan.
    member description : ::String, "description"

    # The recovery time objective for a plan.
    member recovery_time_objective_minutes : ::Int32, "recoveryTimeObjectiveMinutes"

    # The associated application health alarms for a plan.
    member associated_alarms : ::Hash(::String, AWS::ARCRegionswitch::AssociatedAlarm), "associatedAlarms"

    # The triggers for a plan.
    member triggers : ::Array(AWS::ARCRegionswitch::Trigger), "triggers"

    # The report configuration for a plan.
    member report_configuration : AWS::ARCRegionswitch::ReportConfiguration, "reportConfiguration"

    # Indicates whether service quota checks are enabled for the Region
    # switch plan. When enabled, Region switch compares the applied service
    # quota values across the plan's Amazon Web Services Regions and creates
    # a warning when a quota in one Region is lower than the value required
    # for the matching resource in another Region. Service quota checks are
    # advisory and don't prevent you from creating, evaluating, or executing
    # a plan.
    member service_quota_checks_enabled : ::Bool, "serviceQuotaChecksEnabled"

    # The primary Region for a plan.
    member primary_region : ::String, "primaryRegion"

    # The version for the plan.
    member version : ::String, "version"

    # The timestamp when the plan was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", workflows="
      io << "[REDACTED]"
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", regions="
      @regions.inspect(io)
      io << ", recovery_approach="
      @recovery_approach.inspect(io)
      io << ", owner="
      @owner.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", recovery_time_objective_minutes="
      @recovery_time_objective_minutes.inspect(io)
      io << ", associated_alarms="
      @associated_alarms.inspect(io)
      io << ", triggers="
      @triggers.inspect(io)
      io << ", report_configuration="
      @report_configuration.inspect(io)
      io << ", service_quota_checks_enabled="
      @service_quota_checks_enabled.inspect(io)
      io << ", primary_region="
      @primary_region.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Configuration for creating an Amazon RDS cross-Region read replica
  # during post-recovery in a Region switch.
  class RdsCreateCrossRegionReplicaConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A map of database instance ARNs for each Region in the plan.
    member db_instance_arn_map : ::Hash(::String, ::String), "dbInstanceArnMap", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross-account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Configuration for promoting an Amazon RDS read replica to a standalone
  # database instance during a Region switch.
  class RdsPromoteReadReplicaConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A map of database instance ARNs for each Region in the plan.
    member db_instance_arn_map : ::Hash(::String, ::String), "dbInstanceArnMap", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross-account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Configuration for switching over an Amazon RDS read replica to become
  # the new primary database instance during a Region switch.
  class RdsSwitchoverReadReplicaConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A map of database instance ARNs for each Region in the plan.
    member db_instance_arn_map : ::Hash(::String, ::String), "dbInstanceArnMap", required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross-account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The ungraceful execution settings for the configuration.
    member ungraceful : AWS::ARCRegionswitch::RdsUngraceful, "ungraceful"

    define_shape_methods
  end

  # The ungraceful execution settings for an Amazon RDS switchover read
  # replica execution block.
  class RdsUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ungraceful behavior to perform if switching to ungraceful
    # execution.
    member ungraceful : (AWS::ARCRegionswitch::RdsUngracefulBehavior | ::String), "ungraceful", converter: AWS::ARCRegionswitch::Converters::RdsUngracefulBehavior

    define_shape_methods
  end

  # The ungraceful behavior for an Amazon RDS switchover read replica, that
  # is, promote the read replica to a standalone primary.
  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::RdsUngracefulBehavior, RdsUngracefulBehavior,
    {PromoteReadReplica, "promoteReadReplica", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::RecoveryApproach, RecoveryApproach,
    {ActiveActive, "activeActive", ""},
    {ActivePassive, "activePassive", ""},
  )

  # Configuration for nested Region switch plans. This allows one Region
  # switch plan to trigger another plan as part of its execution.
  class RegionSwitchPlanConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan configuration.
    member arn : ::String, "arn", required: true

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::RegionToRunIn, RegionToRunIn,
    {ActivatingRegion, "activatingRegion", ""},
    {DeactivatingRegion, "deactivatingRegion", ""},
    {ActiveRegion, "activeRegion", ""},
    {InactiveRegion, "inactiveRegion", ""},
  )

  # Configuration for automatic report generation for plan executions. When
  # configured, Region switch automatically generates a report after each
  # plan execution that includes execution events, plan configuration, and
  # CloudWatch alarm states.
  class ReportConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The output configuration for the report.
    member report_output : ::Array(AWS::ARCRegionswitch::ReportOutputConfiguration::Type), "reportOutput", converter: AWS::ARCRegionswitch::ReportOutputConfiguration::JSONArrayConverter

    define_shape_methods
  end

  # The output location or cause of a failure in report generation.
  module ReportOutput
    module Readers
      define_variant_readers(
        {as_s3_report_output, Variants::S3ReportOutput, AWS::ARCRegionswitch::S3ReportOutput},
        {as_failed_report_output, Variants::FailedReportOutput, AWS::ARCRegionswitch::FailedReportOutput},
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
      # Information about a report delivered to Amazon S3.
      class S3ReportOutput
        getter value : AWS::ARCRegionswitch::S3ReportOutput

        def initialize(@value : AWS::ARCRegionswitch::S3ReportOutput)
        end

        include Readers
        override_variant_reader(as_s3_report_output, AWS::ARCRegionswitch::S3ReportOutput)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("s3ReportOutput")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The details about a failed report generation.
      class FailedReportOutput
        getter value : AWS::ARCRegionswitch::FailedReportOutput

        def initialize(@value : AWS::ARCRegionswitch::FailedReportOutput)
        end

        include Readers
        override_variant_reader(as_failed_report_output, AWS::ARCRegionswitch::FailedReportOutput)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("failedReportOutput")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::S3ReportOutput | Variants::FailedReportOutput | Unknown

    define_variant_factories(
      {s3_report_output, S3ReportOutput, AWS::ARCRegionswitch::S3ReportOutput},
      {failed_report_output, FailedReportOutput, AWS::ARCRegionswitch::FailedReportOutput},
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
                 when "s3ReportOutput"     then Variants::S3ReportOutput.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::S3ReportOutput))
                 when "failedReportOutput" then Variants::FailedReportOutput.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::FailedReportOutput))
                 else                           (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ReportOutput", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ReportOutput", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Configuration for report output destinations used in a Region switch plan.
  module ReportOutputConfiguration
    module Readers
      define_variant_readers(
        {as_s3_configuration, Variants::S3Configuration, AWS::ARCRegionswitch::S3ReportOutputConfiguration},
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
      # Configuration for delivering reports to an Amazon S3 bucket.
      class S3Configuration
        getter value : AWS::ARCRegionswitch::S3ReportOutputConfiguration

        def initialize(@value : AWS::ARCRegionswitch::S3ReportOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_s3_configuration, AWS::ARCRegionswitch::S3ReportOutputConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("s3Configuration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::S3Configuration | Unknown

    define_variant_factories(
      {s3_configuration, S3Configuration, AWS::ARCRegionswitch::S3ReportOutputConfiguration},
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
                 when "s3Configuration" then Variants::S3Configuration.new(::AWS::Core::CBOR.read_value(decoder, AWS::ARCRegionswitch::S3ReportOutputConfiguration))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ReportOutputConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ReportOutputConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource was not found.
  #
  # HTTP Status Code: 404
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # Represents a warning about a resource in a Region switch plan.
  class ResourceWarning
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The version for the resource warning.
    member version : ::String, "version", required: true

    # **Required.**
    # The status of the resource warning.
    member warning_status : (AWS::ARCRegionswitch::ResourceWarningStatus | ::String), "warningStatus", converter: AWS::ARCRegionswitch::Converters::ResourceWarningStatus, required: true

    # **Required.**
    # The timestamp when the warning was last updated.
    member warning_updated_time : ::Time, "warningUpdatedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The warning message about what needs to be corrected.
    member warning_message : ::String, "warningMessage", required: true

    # The workflow for the resource warning.
    member workflow : AWS::ARCRegionswitch::MinimalWorkflow, "workflow"

    # The name of the step for the resource warning.
    member step_name : ::String, "stepName"

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::ResourceWarningStatus, ResourceWarningStatus,
    {Active, "active", ""},
    {Resolved, "resolved", ""},
  )

  struct RetryableConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    # The identifier of the resource involved in the concurrent
    # modification.
    member resource_id : ::String, "resourceId"

    # The type of the resource involved in the concurrent modification.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicted with a concurrent modification of the same
  # resource and did not take effect.
  class RetryableConflictException < ServiceError
    cbor_error RetryableConflictExceptionPayload, message: message
  end

  # The Amazon Route 53 health check.
  class Route53HealthCheck
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Route 53 health check hosted zone ID.
    member hosted_zone_id : ::String, "hostedZoneId", required: true

    # **Required.**
    # The Amazon Route 53 record name.
    member record_name : ::String, "recordName", required: true

    # **Required.**
    # The Amazon Route 53 Region.
    member region : ::String, "region", required: true

    # The Amazon Route 53 health check ID.
    member health_check_id : ::String, "healthCheckId"

    # The Amazon Route 53 health check status.
    member status : (AWS::ARCRegionswitch::Route53HealthCheckStatus | ::String), "status", converter: AWS::ARCRegionswitch::Converters::Route53HealthCheckStatus

    define_shape_methods
  end

  # The Amazon Route 53 health check configuration.
  class Route53HealthCheckConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Route 53 health check configuration hosted zone ID.
    member hosted_zone_id : ::String, "hostedZoneId", required: true

    # **Required.**
    # The Amazon Route 53 health check configuration record name.
    member record_name : ::String, "recordName", required: true

    # The Amazon Route 53 health check configuration time out (in minutes).
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # The cross account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The Amazon Route 53 health check configuration record sets.
    member record_sets : ::Array(AWS::ARCRegionswitch::Route53ResourceRecordSet), "recordSets"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::Route53HealthCheckStatus, Route53HealthCheckStatus,
    {Healthy, "healthy", ""},
    {Unhealthy, "unhealthy", ""},
    {Unknown, "unknown", ""},
  )

  # The Amazon Route 53 record set.
  class Route53ResourceRecordSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Route 53 record set identifier.
    member record_set_identifier : ::String, "recordSetIdentifier"

    # The Amazon Route 53 record set Region.
    member region : ::String, "region"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::RoutingControlStateChange, RoutingControlStateChange,
    {On, "On", ""},
    {Off, "Off", ""},
  )

  # Information about a report delivered to Amazon S3.
  class S3ReportOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The S3 object key where the generated report is stored.
    member s3_object_key : ::String, "s3ObjectKey"

    define_shape_methods
  end

  # Configuration for delivering generated reports to an Amazon S3 bucket.
  class S3ReportOutputConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The S3 bucket name and optional prefix where reports are stored.
    # Format: bucket-name or bucket-name/prefix.
    member bucket_path : ::String, "bucketPath"

    # The Amazon Web Services account ID that owns the S3 bucket. Required
    # to ensure the bucket is still owned by the same expected owner at
    # generation time.
    member bucket_owner : ::String, "bucketOwner"

    define_shape_methods
  end

  # The service for a cross account role.
  class Service
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The cross account role for a service.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the service.
    member external_id : ::String, "externalId"

    # The cluster Amazon Resource Name (ARN) for a service.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) for a service.
    member service_arn : ::String, "serviceArn"

    define_shape_methods
  end

  # The status of a service quota warning. Valid values:
  #
  # `pending` - Region switch submitted a quota increase request that is
  # still open.
  #
  # `denied` - The quota increase request was denied.
  #
  # `insufficientPermissions` - The plan's execution role is missing a
  # permission that service quota checks require.
  #
  # `maxRegionSwitchRequestsExceeded` - Region switch reached its limit on
  # the number of open quota increase requests.
  #
  # `maxAccountRequestsExceeded` - The account reached the maximum number of
  # open quota increase requests.
  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::ServiceQuotaWarningStatus, ServiceQuotaWarningStatus,
    {Pending, "pending", ""},
    {Denied, "denied", ""},
    {InsufficientPermissions, "insufficientPermissions", ""},
    {MaxRegionSwitchRequestsExceeded, "maxRegionSwitchRequestsExceeded", ""},
    {MaxAccountRequestsExceeded, "maxAccountRequestsExceeded", ""},
  )

  # A service quota warning for a plan. Region switch creates a warning when
  # the applied quota value in one Region of a plan is lower than the value
  # for the matching resource in another Region or account in the plan, or
  # when it can't complete a service quota check.
  class ServiceQuotaWarningSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services account ID that owns the plan that the warning
    # applies to.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The Amazon Web Services Region that the quota applies to.
    member quota_region : ::String, "quotaRegion", required: true

    # **Required.**
    # The status of the service quota warning.
    member status : (AWS::ARCRegionswitch::ServiceQuotaWarningStatus | ::String), "status", converter: AWS::ARCRegionswitch::Converters::ServiceQuotaWarningStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan that the warning applies
    # to.
    member plan_arn : ::String, "planArn", required: true

    # The service code of the service that the quota belongs to, as defined
    # in Service Quotas. For example, `ec2`.
    member service_code : ::String, "serviceCode"

    # The quota code of the quota that the warning applies to, as defined in
    # Service Quotas.
    member quota_code : ::String, "quotaCode"

    # The name of the quota that the warning applies to, as defined in
    # Service Quotas.
    member quota_name : ::String, "quotaName"

    # The ID of the quota increase request that Region switch submitted, if
    # it submitted one for this quota.
    member request_id : ::String, "requestId"

    # The ID of the support case associated with the quota increase request,
    # if Region switch submitted one for this quota.
    member case_id : ::String, "caseId"

    # A message that describes the service quota warning.
    member warning_message : ::String, "warningMessage"

    # The time (UTC) when Region switch last checked this quota.
    member last_checked_at : ::Time, "lastCheckedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time (UTC) when Region switch created this warning.
    member warning_created_at : ::Time, "warningCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The Systems Manager document to run and the managed nodes to target for
  # a single Amazon Web Services Region.
  class SsmDocumentConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Systems Manager document to run.
    member document_arn : ::String, "documentArn", required: true

    # **Required.**
    # The target filters that Systems Manager resolves to managed nodes when
    # the command runs. To target specific managed nodes, use the
    # `InstanceIds` key. You can specify up to five target filters.
    member targets : ::Array(AWS::ARCRegionswitch::SsmTarget), "targets", required: true

    # The cross-account role for the configuration.
    member cross_account_role : ::String, "crossAccountRole"

    # The external ID (secret key) for the configuration.
    member external_id : ::String, "externalId"

    # The parameters that are passed to this Region's Systems Manager
    # document. You set parameters for each document, so each Region can run
    # its document with its own parameters.
    member parameters : ::Hash(::String, ::Array(::String)), "parameters"

    # The version of the Systems Manager document to run for this Region.
    # When you omit it, Systems Manager runs the document's default version.
    member document_version : ::String, "documentVersion"

    define_shape_methods
  end

  # Configuration for an AWS Systems Manager `SendCommand` execution block
  # in a Region switch plan. This execution block runs a Systems Manager
  # document on the managed nodes that you target in each Amazon Web
  # Services Region of the plan.
  class SsmSendCommandConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Systems Manager document and target configuration for each Amazon
    # Web Services Region in the plan. Provide an entry for each Amazon Web
    # Services Region that you want the command to run in.
    member region_documents : ::Hash(::String, AWS::ARCRegionswitch::SsmDocumentConfig), "regionDocuments", required: true

    # **Required.**
    # How often, in minutes, Region switch retries the command if it returns
    # a failure.
    member retry_interval_minutes : ::Float32, "retryIntervalMinutes", converter: AWS::JSON::Float32Converter, required: true

    # The timeout value specified for the configuration.
    member timeout_minutes : ::Int32, "timeoutMinutes", default: 60

    # Specifies the settings that determine how the execution block behaves
    # when the plan runs ungracefully, such as whether to skip the command.
    member ungraceful : AWS::ARCRegionswitch::SsmSendCommandUngraceful, "ungraceful"

    define_shape_methods
  end

  # The ungraceful execution settings for an AWS Systems Manager
  # `SendCommand` execution block.
  class SsmSendCommandUngraceful
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether to skip running this command during an ungraceful
    # execution. Set to `skip` to skip the command.
    member behavior : (AWS::ARCRegionswitch::SsmSendCommandUngracefulBehavior | ::String), "behavior", converter: AWS::ARCRegionswitch::Converters::SsmSendCommandUngracefulBehavior

    define_shape_methods
  end

  # The ungraceful behavior for an AWS Systems Manager `SendCommand`
  # execution block, which must be set to `skip`.
  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::SsmSendCommandUngracefulBehavior, SsmSendCommandUngracefulBehavior,
    {Skip, "skip", ""},
  )

  # A single `SendCommand` target filter, consisting of a target key and the
  # values matched by that key.
  class SsmTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The target key, such as `tag:Environment` or `InstanceIds`.
    member key : ::String, "key", required: true

    # **Required.**
    # The values matched by this target key. Multiple values combine with a
    # logical OR.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class StartPlanExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan to execute.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The Amazon Web Services Region to target with this execution. This is
    # the Region that traffic will be shifted to or from, depending on the
    # action.
    member target_region : ::String, "targetRegion", required: true

    # **Required.**
    # The action to perform. Valid values are `activate` (to shift traffic
    # to the target Region) or `deactivate` (to shift traffic away from the
    # target Region).
    member action : (AWS::ARCRegionswitch::ExecutionAction | ::String), "action", converter: AWS::ARCRegionswitch::Converters::ExecutionAction, required: true

    # The plan execution mode. Valid values are `graceful`, for starting the
    # execution in graceful mode, or `ungraceful`, for starting the
    # execution in ungraceful mode.
    member mode : (AWS::ARCRegionswitch::ExecutionMode | ::String), "mode", converter: AWS::ARCRegionswitch::Converters::ExecutionMode

    # An optional comment explaining why the plan execution is being
    # started.
    member comment : ::String, "comment"

    # A boolean value indicating whether to use the latest version of the
    # plan. If set to false, you must specify a specific version.
    member latest_version : ::String, "latestVersion"

    # The execution identifier of the recovery execution that ran in the
    # opposite region post-recovery is ran in. Required when starting a
    # post-recovery execution.
    member recovery_execution_id : ::String, "recoveryExecutionId"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request and returns the result of the
    # original successful request. If you don't provide a client token, the
    # service automatically generates one. For more information about
    # idempotency, see [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartPlanExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The execution identifier of a plan execution.
    member execution_id : ::String, "executionId"

    # The details of the Region switch plan.
    member plan : ::String, "plan"

    # The version of the plan, a unique number generated by Region switch.
    member plan_version : ::String, "planVersion"

    # The Amazon Web Services Region to activate.
    member activate_region : ::String, "activateRegion"

    # The Amazon Web Services Region to deactivate.
    member deactivate_region : ::String, "deactivateRegion"

    define_shape_methods
  end

  # Represents a step in a Region switch plan workflow. Each step performs a
  # specific action during the Region switch process.
  class Step
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of a step in a workflow.
    member name : ::String, "name", required: true

    # **Required.**
    # The configuration for an execution block in a workflow.
    member execution_block_configuration : AWS::ARCRegionswitch::ExecutionBlockConfiguration::Type, "executionBlockConfiguration", converter: AWS::ARCRegionswitch::ExecutionBlockConfiguration, required: true

    # **Required.**
    # The type of an execution block in a workflow.
    member execution_block_type : (AWS::ARCRegionswitch::ExecutionBlockType | ::String), "executionBlockType", converter: AWS::ARCRegionswitch::Converters::ExecutionBlockType, required: true

    # The description of a step in a workflow.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", execution_block_configuration="
      io << "[REDACTED]"
      io << ", execution_block_type="
      @execution_block_type.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  # Represents the state of a step in a plan execution.
  class StepState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of a step in a workflow.
    member name : ::String, "name"

    # The status of a step in a workflow. For example, a status might be
    # Completed or Pending Approval.
    member status : (AWS::ARCRegionswitch::StepStatus | ::String), "status", converter: AWS::ARCRegionswitch::Converters::StepStatus

    # The timestamp when a step started execution.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when a step endeded execution.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The mode for a step execution. The mode can be Graceful or Ungraceful.
    member step_mode : (AWS::ARCRegionswitch::ExecutionMode | ::String), "stepMode", converter: AWS::ARCRegionswitch::Converters::ExecutionMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::StepStatus, StepStatus,
    {NotStarted, "notStarted", ""},
    {Running, "running", ""},
    {Failed, "failed", ""},
    {Completed, "completed", ""},
    {Cancelled, "canceled", ""},
    {Skipped, "skipped", ""},
    {PendingApproval, "pendingApproval", ""},
  )

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) for a tag that you add to a resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Tags that you add to a resource. You can add a maximum of 50 tags in
    # Region switch.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Defines a condition that can automatically trigger the execution of a
  # Region switch plan.
  class Trigger
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services Region for a trigger.
    member target_region : ::String, "targetRegion", required: true

    # **Required.**
    # The action to perform when the trigger fires. Valid values include
    # `activate` and `deactivate`.
    member action : (AWS::ARCRegionswitch::WorkflowTargetAction | ::String), "action", converter: AWS::ARCRegionswitch::Converters::WorkflowTargetAction, required: true

    # **Required.**
    # The conditions that must be met for the trigger to fire.
    member conditions : ::Array(AWS::ARCRegionswitch::TriggerCondition), "conditions", required: true

    # **Required.**
    # The minimum time, in minutes, that must elapse between automatic
    # executions of the plan.
    member min_delay_minutes_between_executions : ::Int32, "minDelayMinutesBetweenExecutions", required: true

    # The description for a trigger.
    member description : ::String, "description"

    define_shape_methods
  end

  # Defines a condition that must be met for a trigger to fire.
  class TriggerCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the CloudWatch alarm associated with the condition.
    member associated_alarm_name : ::String, "associatedAlarmName", required: true

    # **Required.**
    # The condition that must be met. Valid values include `green` and
    # `red`.
    member condition : (AWS::ARCRegionswitch::AlarmCondition | ::String), "condition", converter: AWS::ARCRegionswitch::Converters::AlarmCondition, required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) for a tag you remove a resource from.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Tag keys that you remove from a resource.
    member resource_tag_keys : ::Array(::String), "resourceTagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::UpdatePlanExecutionAction, UpdatePlanExecutionAction,
    {SwitchToGraceful, "switchToGraceful", ""},
    {SwitchToUngraceful, "switchToUngraceful", ""},
    {Pause, "pause", ""},
    {Resume, "resume", ""},
  )

  class UpdatePlanExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan with the execution to
    # update.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The execution identifier of a plan execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The action specified for a plan execution, for example, Switch to
    # Graceful or Pause.
    member action : (AWS::ARCRegionswitch::UpdatePlanExecutionAction | ::String), "action", converter: AWS::ARCRegionswitch::Converters::UpdatePlanExecutionAction, required: true

    # An optional comment about the plan execution.
    member comment : ::String, "comment"

    define_shape_methods
  end

  class UpdatePlanExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::UpdatePlanExecutionStepAction, UpdatePlanExecutionStepAction,
    {SwitchToUngraceful, "switchToUngraceful", ""},
    {Skip, "skip", ""},
  )

  class UpdatePlanExecutionStepRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan containing the execution
    # step to update.
    member plan_arn : ::String, "planArn", required: true

    # **Required.**
    # The unique identifier of the plan execution containing the step to
    # update.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # An optional comment about the plan execution.
    member comment : ::String, "comment", required: true

    # **Required.**
    # The name of the execution step to update.
    member step_name : ::String, "stepName", required: true

    # **Required.**
    # The updated action to take for the step. This can be used to skip or
    # retry a step.
    member action_to_take : (AWS::ARCRegionswitch::UpdatePlanExecutionStepAction | ::String), "actionToTake", converter: AWS::ARCRegionswitch::Converters::UpdatePlanExecutionStepAction, required: true

    define_shape_methods
  end

  class UpdatePlanExecutionStepResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdatePlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the plan.
    member arn : ::String, "arn", required: true

    # The updated description for the Region switch plan.
    member description : ::String, "description"

    # **Required.**
    # The updated workflows for the Region switch plan.
    member workflows : ::Array(AWS::ARCRegionswitch::Workflow), "workflows", required: true

    # **Required.**
    # The updated IAM role ARN that grants Region switch the permissions
    # needed to execute the plan steps.
    member execution_role : ::String, "executionRole", required: true

    # The updated target recovery time objective (RTO) in minutes for the
    # plan.
    member recovery_time_objective_minutes : ::Int32, "recoveryTimeObjectiveMinutes"

    # The updated CloudWatch alarms associated with the plan.
    member associated_alarms : ::Hash(::String, AWS::ARCRegionswitch::AssociatedAlarm), "associatedAlarms"

    # The updated conditions that can automatically trigger the execution of
    # the plan.
    member triggers : ::Array(AWS::ARCRegionswitch::Trigger), "triggers"

    # The updated report configuration for the plan.
    member report_configuration : AWS::ARCRegionswitch::ReportConfiguration, "reportConfiguration"

    # Specifies whether service quota checks are enabled for the Region
    # switch plan.
    member service_quota_checks_enabled : ::Bool, "serviceQuotaChecksEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", workflows="
      io << "[REDACTED]"
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", recovery_time_objective_minutes="
      @recovery_time_objective_minutes.inspect(io)
      io << ", associated_alarms="
      @associated_alarms.inspect(io)
      io << ", triggers="
      @triggers.inspect(io)
      io << ", report_configuration="
      @report_configuration.inspect(io)
      io << ", service_quota_checks_enabled="
      @service_quota_checks_enabled.inspect(io)
      io << ">"
    end
  end

  class UpdatePlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the updated Region switch plan.
    member plan : AWS::ARCRegionswitch::Plan, "plan"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::WaitELBTargetGroupHealthy, WaitELBTargetGroupHealthy,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # Represents a workflow in a Region switch plan. A workflow defines a
  # sequence of steps to execute during a Region switch.
  class Workflow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The action that the workflow performs. Valid values include `activate`
    # and `deactivate`.
    member workflow_target_action : (AWS::ARCRegionswitch::WorkflowTargetAction | ::String), "workflowTargetAction", converter: AWS::ARCRegionswitch::Converters::WorkflowTargetAction, required: true

    # The steps that make up the workflow.
    member steps : ::Array(AWS::ARCRegionswitch::Step), "steps"

    # The Amazon Web Services Region that the workflow targets.
    member workflow_target_region : ::String, "workflowTargetRegion"

    # The description of the workflow.
    member workflow_description : ::String, "workflowDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_target_action="
      @workflow_target_action.inspect(io)
      io << ", steps="
      io << "[REDACTED]"
      io << ", workflow_target_region="
      @workflow_target_region.inspect(io)
      io << ", workflow_description="
      @workflow_description.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCRegionswitch::WorkflowTargetAction, WorkflowTargetAction,
    {Activate, "activate", ""},
    {Deactivate, "deactivate", ""},
    {PostRecovery, "postRecovery", ""},
  )
end
