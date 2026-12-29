require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AutoScaling
  # Specifies the minimum and maximum for the `AcceleratorCount` object when
  # you specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  class AcceleratorCountRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum value.
    member min : ::Int32, "Min",
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_i32}

    # The maximum value.
    member max : ::Int32, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::AcceleratorManufacturer, AcceleratorManufacturer,
    {Nvidia, "nvidia", ""},
    {Amd, "amd", ""},
    {AmazonWebServices, "amazon-web-services", ""},
    {Xilinx, "xilinx", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::AcceleratorName, AcceleratorName,
    {A100, "a100", ""},
    {V100, "v100", ""},
    {K80, "k80", ""},
    {T4, "t4", ""},
    {M60, "m60", ""},
    {RadeonProV520, "radeon-pro-v520", ""},
    {Vu9P, "vu9p", ""},
  )

  # Specifies the minimum and maximum for the `AcceleratorTotalMemoryMiB`
  # object when you specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  class AcceleratorTotalMemoryMiBRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The memory minimum in MiB.
    member min : ::Int32, "Min",
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_i32}

    # The memory maximum in MiB.
    member max : ::Int32, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::AcceleratorType, AcceleratorType,
    {Gpu, "gpu", ""},
    {Fpga, "fpga", ""},
    {Inference, "inference", ""},
  )

  # Describes an account setting for Amazon EC2 Auto Scaling. Account
  # settings control how certain features behave for your account. Some
  # settings can be enforced after a specified date, meaning that after the
  # enforcement date, you can no longer modify the setting.
  class AccountSetting
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the account setting. Each account setting has a unique
    # name that identifies the specific feature it controls.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The current value of the account setting.
    member value : ::String, "Value",
      xml_read: {name: "Value", kind: :read_text}

    # The type of enforcement for the account setting. Valid values include:
    # `hard` (the setting has a hard enforcement date after which the
    # setting will be enforced and cannot be modified), `flexible` (the
    # setting has a flexible enforcement where you can always modify the
    # setting value), and `none` (the setting has no enforcement and can
    # always be modified).
    member enforcement_type : ::String, "EnforcementType",
      xml_read: {name: "EnforcementType", kind: :read_text}

    # The date when the account setting will be enforced. After this date,
    # for settings with hard enforcement type, you can no longer modify the
    # setting value. This parameter is only returned for settings with hard
    # or flexible enforcement types.
    member enforcement_date : ::Time, "EnforcementDate",
      xml_read: {name: "EnforcementDate", kind: :read_time}

    # The default value of the account setting before the enforcement date.
    # Valid values are enabled and disabled. This parameter is only returned
    # for settings with hard or flexible enforcement types.
    member default_value : ::String, "DefaultValue",
      xml_read: {name: "DefaultValue", kind: :read_text}

    # The value that will be enforced after the enforcement date. Valid
    # values are enabled and disabled. This parameter is only returned for
    # settings with hard or flexible enforcement types.
    member enforced_value : ::String, "EnforcedValue",
      xml_read: {name: "EnforcedValue", kind: :read_text}

    define_shape_methods
  end

  # The request failed because an active instance refresh or rollback for
  # the specified Auto Scaling group was not found.
  class ActiveInstanceRefreshNotFoundFault < ServiceError
    query_error
  end

  class ActivitiesType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The scaling activities. Activities are sorted by start time.
    # Activities still in progress are described first.
    member activities : ::Array(AWS::AutoScaling::Activity), "Activities", required: true,
      xml_read: {name: "Activities", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Describes scaling activity, which is a long-running process that
  # represents a change to your Auto Scaling group, such as changing its
  # size or replacing an instance.
  class Activity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID of the activity.
    member activity_id : ::String, "ActivityId", required: true,
      xml_read: {name: "ActivityId", kind: :read_text}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # A friendly, more verbose description of the activity.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # **Required.**
    # The reason the activity began.
    member cause : ::String, "Cause", required: true,
      xml_read: {name: "Cause", kind: :read_text}

    # **Required.**
    # The start time of the activity.
    member start_time : ::Time, "StartTime", required: true,
      xml_read: {name: "StartTime", kind: :read_time}

    # The end time of the activity.
    member end_time : ::Time, "EndTime",
      xml_read: {name: "EndTime", kind: :read_time}

    # **Required.**
    # The current status of the activity.
    member status_code : (AWS::AutoScaling::ScalingActivityStatusCode | ::String), "StatusCode", required: true,
      xml_read: {name: "StatusCode", kind: :enum}

    # A friendly, more verbose description of the activity status.
    member status_message : ::String, "StatusMessage",
      xml_read: {name: "StatusMessage", kind: :read_text}

    # A value between 0 and 100 that indicates the progress of the activity.
    member progress : ::Int32, "Progress",
      xml_read: {name: "Progress", kind: :read_i32}

    # The details about the activity.
    member details : ::String, "Details",
      xml_read: {name: "Details", kind: :read_text}

    # The state of the Auto Scaling group, which is either `InService` or
    # `Deleted`.
    member auto_scaling_group_state : ::String, "AutoScalingGroupState",
      xml_read: {name: "AutoScalingGroupState", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Auto Scaling group.
    member auto_scaling_group_arn : ::String, "AutoScalingGroupARN",
      xml_read: {name: "AutoScalingGroupARN", kind: :read_text}

    define_shape_methods
  end

  class ActivityType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A scaling activity.
    member activity : AWS::AutoScaling::Activity, "Activity",
      xml_read: {name: "Activity", kind: :struct}

    # The scaling activities related to terminating the instances from the
    # Auto Scaling group.
    member activities : ::Array(AWS::AutoScaling::Activity), "Activities",
      xml_read: {name: "Activities", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes a policy adjustment type.
  class AdjustmentType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The policy adjustment type. The valid values are `ChangeInCapacity`,
    # `ExactCapacity`, and `PercentChangeInCapacity`.
    member adjustment_type : ::String, "AdjustmentType",
      xml_read: {name: "AdjustmentType", kind: :read_text}

    define_shape_methods
  end

  # Describes an alarm.
  class Alarm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the alarm.
    member alarm_name : ::String, "AlarmName",
      xml_read: {name: "AlarmName", kind: :read_text}

    # The Amazon Resource Name (ARN) of the alarm.
    member alarm_arn : ::String, "AlarmARN",
      xml_read: {name: "AlarmARN", kind: :read_text}

    define_shape_methods
  end

  # Specifies the CloudWatch alarm specification to use in an instance
  # refresh.
  class AlarmSpecification
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The names of one or more CloudWatch alarms to monitor for the instance
    # refresh. You can specify up to 10 alarms.
    member alarms : ::Array(::String), "Alarms",
      query: {key: "Alarms", kind: :list},
      xml_read: {name: "Alarms", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # You already have an Auto Scaling group or launch configuration with this
  # name.
  class AlreadyExistsFault < ServiceError
    query_error
  end

  class AttachInstancesQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The IDs of the instances. You can specify up to 20 instances.
    member instance_ids : ::Array(::String), "InstanceIds",
      query: {key: "InstanceIds", kind: :list}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    define_shape_methods
  end

  class AttachLoadBalancerTargetGroupsResultType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class AttachLoadBalancerTargetGroupsType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Names (ARNs) of the target groups. You can specify
    # up to 10 target groups. To get the ARN of a target group, use the
    # Elastic Load Balancing
    # [DescribeTargetGroups](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeTargetGroups.html)
    # API operation.
    member target_group_ar_ns : ::Array(::String), "TargetGroupARNs", required: true,
      query: {key: "TargetGroupARNs", kind: :list}

    define_shape_methods
  end

  class AttachLoadBalancersResultType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class AttachLoadBalancersType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The names of the load balancers. You can specify up to 10 load
    # balancers.
    member load_balancer_names : ::Array(::String), "LoadBalancerNames", required: true,
      query: {key: "LoadBalancerNames", kind: :list}

    define_shape_methods
  end

  class AttachTrafficSourcesResultType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class AttachTrafficSourcesType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The unique identifiers of one or more traffic sources. You can specify
    # up to 10 traffic sources.
    member traffic_sources : ::Array(AWS::AutoScaling::TrafficSourceIdentifier), "TrafficSources", required: true,
      query: {key: "TrafficSources", kind: :list}

    # If you enable zonal shift with cross-zone disabled load balancers,
    # capacity could become imbalanced across Availability Zones. To skip
    # the validation, specify `true`. For more information, see [Auto
    # Scaling group zonal
    # shift](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-zonal-shift.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member skip_zonal_shift_validation : ::Bool, "SkipZonalShiftValidation",
      query: {key: "SkipZonalShiftValidation", kind: :scalar}

    define_shape_methods
  end

  # Describes an Auto Scaling group.
  class AutoScalingGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Auto Scaling group.
    member auto_scaling_group_arn : ::String, "AutoScalingGroupARN",
      xml_read: {name: "AutoScalingGroupARN", kind: :read_text}

    # The name of the associated launch configuration for the Auto Scaling
    # group.
    member launch_configuration_name : ::String, "LaunchConfigurationName",
      xml_read: {name: "LaunchConfigurationName", kind: :read_text}

    # The launch template for the Auto Scaling group.
    member launch_template : AWS::AutoScaling::LaunchTemplateSpecification, "LaunchTemplate",
      xml_read: {name: "LaunchTemplate", kind: :struct}

    # The mixed instances policy for the group.
    member mixed_instances_policy : AWS::AutoScaling::MixedInstancesPolicy, "MixedInstancesPolicy",
      xml_read: {name: "MixedInstancesPolicy", kind: :struct}

    # **Required.**
    # The minimum size of the Auto Scaling group.
    member min_size : ::Int32, "MinSize", required: true,
      xml_read: {name: "MinSize", kind: :read_i32}

    # **Required.**
    # The maximum size of the Auto Scaling group.
    member max_size : ::Int32, "MaxSize", required: true,
      xml_read: {name: "MaxSize", kind: :read_i32}

    # **Required.**
    # The desired size of the Auto Scaling group.
    member desired_capacity : ::Int32, "DesiredCapacity", required: true,
      xml_read: {name: "DesiredCapacity", kind: :read_i32}

    # The predicted capacity of the group when it has a predictive scaling
    # policy.
    member predicted_capacity : ::Int32, "PredictedCapacity",
      xml_read: {name: "PredictedCapacity", kind: :read_i32}

    # **Required.**
    # The duration of the default cooldown period, in seconds, for the Auto
    # Scaling group.
    member default_cooldown : ::Int32, "DefaultCooldown", required: true,
      xml_read: {name: "DefaultCooldown", kind: :read_i32}

    # **Required.**
    # One or more Availability Zones for the Auto Scaling group.
    member availability_zones : ::Array(::String), "AvailabilityZones", required: true,
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :read_text}

    # The Availability Zone IDs where the Auto Scaling group can launch
    # instances.
    member availability_zone_ids : ::Array(::String), "AvailabilityZoneIds",
      xml_read: {name: "AvailabilityZoneIds", kind: :list, elem: :read_text}

    # One or more load balancers associated with the group.
    member load_balancer_names : ::Array(::String), "LoadBalancerNames",
      xml_read: {name: "LoadBalancerNames", kind: :list, elem: :read_text}

    # The Amazon Resource Names (ARN) of the target groups for your load
    # balancer.
    member target_group_ar_ns : ::Array(::String), "TargetGroupARNs",
      xml_read: {name: "TargetGroupARNs", kind: :list, elem: :read_text}

    # **Required.**
    # One or more comma-separated health check types for the Auto Scaling
    # group.
    member health_check_type : ::String, "HealthCheckType", required: true,
      xml_read: {name: "HealthCheckType", kind: :read_text}

    # The duration of the health check grace period, in seconds, for the
    # Auto Scaling group.
    member health_check_grace_period : ::Int32, "HealthCheckGracePeriod",
      xml_read: {name: "HealthCheckGracePeriod", kind: :read_i32}

    # The EC2 instances associated with the Auto Scaling group.
    member instances : ::Array(AWS::AutoScaling::Instance), "Instances",
      xml_read: {name: "Instances", kind: :list, elem: :struct}

    # **Required.**
    # The date and time the Auto Scaling group was created.
    member created_time : ::Time, "CreatedTime", required: true,
      xml_read: {name: "CreatedTime", kind: :read_time}

    # The suspended processes associated with the Auto Scaling group.
    member suspended_processes : ::Array(AWS::AutoScaling::SuspendedProcess), "SuspendedProcesses",
      xml_read: {name: "SuspendedProcesses", kind: :list, elem: :struct}

    # The name of the placement group into which to launch EC2 instances for
    # the Auto Scaling group.
    member placement_group : ::String, "PlacementGroup",
      xml_read: {name: "PlacementGroup", kind: :read_text}

    # One or more comma-separated subnet IDs for the Auto Scaling group.
    member vpc_zone_identifier : ::String, "VPCZoneIdentifier",
      xml_read: {name: "VPCZoneIdentifier", kind: :read_text}

    # The metrics enabled for the Auto Scaling group.
    member enabled_metrics : ::Array(AWS::AutoScaling::EnabledMetric), "EnabledMetrics",
      xml_read: {name: "EnabledMetrics", kind: :list, elem: :struct}

    # The current state of the Auto Scaling group when the
    # [DeleteAutoScalingGroup](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DeleteAutoScalingGroup.html)
    # operation is in progress.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The tags for the Auto Scaling group.
    member tags : ::Array(AWS::AutoScaling::TagDescription), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # The termination policies for the Auto Scaling group.
    member termination_policies : ::Array(::String), "TerminationPolicies",
      xml_read: {name: "TerminationPolicies", kind: :list, elem: :read_text}

    # Indicates whether newly launched EC2 instances are protected from
    # termination when scaling in for the Auto Scaling group.
    #
    # For more information about preventing instances from terminating on
    # scale in, see [Use instance scale-in
    # protection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-instance-protection.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member new_instances_protected_from_scale_in : ::Bool, "NewInstancesProtectedFromScaleIn",
      xml_read: {name: "NewInstancesProtectedFromScaleIn", kind: :read_bool}

    # The Amazon Resource Name (ARN) of the service-linked role that the
    # Auto Scaling group uses to call other Amazon Web Services on your
    # behalf.
    member service_linked_role_arn : ::String, "ServiceLinkedRoleARN",
      xml_read: {name: "ServiceLinkedRoleARN", kind: :read_text}

    # The maximum amount of time, in seconds, that an EC2 instance can be in
    # service for the Auto Scaling group.
    member max_instance_lifetime : ::Int32, "MaxInstanceLifetime",
      xml_read: {name: "MaxInstanceLifetime", kind: :read_i32}

    # Indicates whether Capacity Rebalancing is enabled.
    member capacity_rebalance : ::Bool, "CapacityRebalance",
      xml_read: {name: "CapacityRebalance", kind: :read_bool}

    # The warm pool for the group.
    member warm_pool_configuration : AWS::AutoScaling::WarmPoolConfiguration, "WarmPoolConfiguration",
      xml_read: {name: "WarmPoolConfiguration", kind: :struct}

    # The current size of the warm pool.
    member warm_pool_size : ::Int32, "WarmPoolSize",
      xml_read: {name: "WarmPoolSize", kind: :read_i32}

    # Reserved.
    member context : ::String, "Context",
      xml_read: {name: "Context", kind: :read_text}

    # The unit of measurement for the value specified for desired capacity.
    # Amazon EC2 Auto Scaling supports `DesiredCapacityType` for
    # attribute-based instance type selection only.
    member desired_capacity_type : ::String, "DesiredCapacityType",
      xml_read: {name: "DesiredCapacityType", kind: :read_text}

    # The duration of the default EC2 instance warmup time, in seconds, for
    # the Auto Scaling group.
    member default_instance_warmup : ::Int32, "DefaultInstanceWarmup",
      xml_read: {name: "DefaultInstanceWarmup", kind: :read_i32}

    # The traffic sources associated with this Auto Scaling group.
    member traffic_sources : ::Array(AWS::AutoScaling::TrafficSourceIdentifier), "TrafficSources",
      xml_read: {name: "TrafficSources", kind: :list, elem: :struct}

    # An instance maintenance policy.
    member instance_maintenance_policy : AWS::AutoScaling::InstanceMaintenancePolicy, "InstanceMaintenancePolicy",
      xml_read: {name: "InstanceMaintenancePolicy", kind: :struct}

    # The deletion protection setting for the Auto Scaling group.
    member deletion_protection : (AWS::AutoScaling::DeletionProtection | ::String), "DeletionProtection",
      xml_read: {name: "DeletionProtection", kind: :enum}

    # The EC2 instance capacity distribution across Availability Zones for
    # the Auto Scaling group.
    member availability_zone_distribution : AWS::AutoScaling::AvailabilityZoneDistribution, "AvailabilityZoneDistribution",
      xml_read: {name: "AvailabilityZoneDistribution", kind: :struct}

    # The Availability Zone impairment policy for the Auto Scaling group.
    member availability_zone_impairment_policy : AWS::AutoScaling::AvailabilityZoneImpairmentPolicy, "AvailabilityZoneImpairmentPolicy",
      xml_read: {name: "AvailabilityZoneImpairmentPolicy", kind: :struct}

    # The capacity reservation specification for the Auto Scaling group.
    member capacity_reservation_specification : AWS::AutoScaling::CapacityReservationSpecification, "CapacityReservationSpecification",
      xml_read: {name: "CapacityReservationSpecification", kind: :struct}

    # The instance lifecycle policy for the Auto Scaling group.
    member instance_lifecycle_policy : AWS::AutoScaling::InstanceLifecyclePolicy, "InstanceLifecyclePolicy",
      xml_read: {name: "InstanceLifecyclePolicy", kind: :struct}

    # The entity that manages the Auto Scaling group, if applicable. When
    # set, only the designated operator can make changes to the group
    # configuration.
    member operator : AWS::AutoScaling::Operator, "Operator",
      xml_read: {name: "Operator", kind: :struct}

    define_shape_methods
  end

  class AutoScalingGroupNamesType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The names of the Auto Scaling groups. By default, you can only specify
    # up to 50 names. You can optionally increase this limit using the
    # `MaxRecords` property.
    #
    # If you omit this property, all Auto Scaling groups are described.
    member auto_scaling_group_names : ::Array(::String), "AutoScalingGroupNames",
      query: {key: "AutoScalingGroupNames", kind: :list}

    # Specifies whether to include information about Amazon EC2 instances in
    # the response. When set to `true` (default), the response includes
    # instance details.
    member include_instances : ::Bool, "IncludeInstances",
      query: {key: "IncludeInstances", kind: :scalar}

    # Specifies whether to include managed Auto Scaling groups in the
    # response. When set to `true` (default), the response includes managed
    # Auto Scaling groups.
    member include_managed_resources : ::Bool, "IncludeManagedResources",
      query: {key: "IncludeManagedResources", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `50` and the maximum value is `100`.
    #
    # A response can contain fewer items than the value specified by
    # `MaxRecords`, even when more items are available. To retrieve the
    # additional items, use the `NextToken` value in a subsequent call
    # rather than relying on the number of items in the response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # One or more filters to limit the results based on specific tags.
    member filters : ::Array(AWS::AutoScaling::Filter), "Filters",
      query: {key: "Filters", kind: :list}

    define_shape_methods
  end

  class AutoScalingGroupsType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The groups.
    member auto_scaling_groups : ::Array(AWS::AutoScaling::AutoScalingGroup), "AutoScalingGroups", required: true,
      xml_read: {name: "AutoScalingGroups", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Describes an EC2 instance associated with an Auto Scaling group.
  class AutoScalingInstanceDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID of the instance.
    member instance_id : ::String, "InstanceId", required: true,
      xml_read: {name: "InstanceId", kind: :read_text}

    # The instance type of the EC2 instance.
    member instance_type : ::String, "InstanceType",
      xml_read: {name: "InstanceType", kind: :read_text}

    # **Required.**
    # The name of the Auto Scaling group for the instance.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # **Required.**
    # The Availability Zone for the instance.
    member availability_zone : ::String, "AvailabilityZone", required: true,
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The Availability Zone ID where the instance is located.
    member availability_zone_id : ::String, "AvailabilityZoneId",
      xml_read: {name: "AvailabilityZoneId", kind: :read_text}

    # **Required.**
    # The lifecycle state for the instance. The `Quarantined` state is not
    # used. For more information, see [Amazon EC2 Auto Scaling instance
    # lifecycle](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-lifecycle.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Valid values: `Pending` | `Pending:Wait` | `Pending:Proceed` |
    # `Quarantined` | `InService` | `Terminating` | `Terminating:Wait` |
    # `Terminating:Proceed` | `Terminating:Retained` | `Terminated` |
    # `Detaching` | `Detached` | `EnteringStandby` | `Standby` |
    # `ReplacingRootVolume` | `ReplacingRootVolume:Wait` |
    # `ReplacingRootVolume:Proceed` | `RootVolumeReplaced` |
    # `Warmed:Pending` | `Warmed:Pending:Wait` | `Warmed:Pending:Proceed` |
    # `Warmed:Pending:Retained` | `Warmed:Terminating` |
    # `Warmed:Terminating:Wait` | `Warmed:Terminating:Proceed` |
    # `Warmed:Terminating:Retained` | `Warmed:Terminated` | `Warmed:Stopped`
    # | `Warmed:Running` | `Warmed:Hibernated`
    member lifecycle_state : ::String, "LifecycleState", required: true,
      xml_read: {name: "LifecycleState", kind: :read_text}

    # **Required.**
    # The last reported health status of this instance. `Healthy` means that
    # the instance is healthy and should remain in service. `Unhealthy`
    # means that the instance is unhealthy and Amazon EC2 Auto Scaling
    # should terminate and replace it.
    member health_status : ::String, "HealthStatus", required: true,
      xml_read: {name: "HealthStatus", kind: :read_text}

    # The launch configuration used to launch the instance. This value is
    # not available if you attached the instance to the Auto Scaling group.
    member launch_configuration_name : ::String, "LaunchConfigurationName",
      xml_read: {name: "LaunchConfigurationName", kind: :read_text}

    # The launch template for the instance.
    member launch_template : AWS::AutoScaling::LaunchTemplateSpecification, "LaunchTemplate",
      xml_read: {name: "LaunchTemplate", kind: :struct}

    # The ID of the Amazon Machine Image (AMI) associated with the instance.
    # This field shows the current AMI ID of the instance's root volume. It
    # may differ from the original AMI used when the instance was first
    # launched.
    #
    # This field appears for:
    #
    # - Instances with root volume replacements through Instance Refresh
    # - Instances launched with AMI overrides
    #
    # This field won't appear for:
    #
    # - Existing instances launched from Launch Templates without overrides
    # - Existing instances that didn’t have their root volume replaced
    #   through Instance Refresh
    member image_id : ::String, "ImageId",
      xml_read: {name: "ImageId", kind: :read_text}

    # **Required.**
    # Indicates whether the instance is protected from termination by Amazon
    # EC2 Auto Scaling when scaling in.
    member protected_from_scale_in : ::Bool, "ProtectedFromScaleIn", required: true,
      xml_read: {name: "ProtectedFromScaleIn", kind: :read_bool}

    # The number of capacity units contributed by the instance based on its
    # instance type.
    #
    # Valid Range: Minimum value of 1. Maximum value of 999.
    member weighted_capacity : ::String, "WeightedCapacity",
      xml_read: {name: "WeightedCapacity", kind: :read_text}

    define_shape_methods
  end

  class AutoScalingInstancesType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instances.
    member auto_scaling_instances : ::Array(AWS::AutoScaling::AutoScalingInstanceDetails), "AutoScalingInstances",
      xml_read: {name: "AutoScalingInstances", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Describes an Availability Zone distribution.
  class AvailabilityZoneDistribution
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # If launches fail in an Availability Zone, the following strategies are
    # available. The default is `balanced-best-effort`.
    #
    # - `balanced-only` - If launches fail in an Availability Zone, Auto
    #   Scaling will continue to attempt to launch in the unhealthy zone to
    #   preserve a balanced distribution.
    # - `balanced-best-effort` - If launches fail in an Availability Zone,
    #   Auto Scaling will attempt to launch in another healthy Availability
    #   Zone instead.
    # - `reservations-then-balanced` - Auto Scaling will first attempt to
    #   launch into your Capacity Reservations, and then balance any
    #   remaining capacity across healthy Availability Zones.
    member capacity_distribution_strategy : (AWS::AutoScaling::CapacityDistributionStrategy | ::String), "CapacityDistributionStrategy",
      query: {key: "CapacityDistributionStrategy", kind: :scalar},
      xml_read: {name: "CapacityDistributionStrategy", kind: :enum}

    define_shape_methods
  end

  # Describes an Availability Zone impairment policy.
  class AvailabilityZoneImpairmentPolicy
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # If `true`, enable zonal shift for your Auto Scaling group.
    member zonal_shift_enabled : ::Bool, "ZonalShiftEnabled",
      query: {key: "ZonalShiftEnabled", kind: :scalar},
      xml_read: {name: "ZonalShiftEnabled", kind: :read_bool}

    # Specifies the health check behavior for the impaired Availability Zone
    # in an active zonal shift. If you select `Replace unhealthy`, instances
    # that appear unhealthy will be replaced in all Availability Zones. If
    # you select `Ignore unhealthy`, instances will not be replaced in the
    # Availability Zone with the active zonal shift. For more information,
    # see [Auto Scaling group zonal
    # shift](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-zonal-shift.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member impaired_zone_health_check_behavior : (AWS::AutoScaling::ImpairedZoneHealthCheckBehavior | ::String), "ImpairedZoneHealthCheckBehavior",
      query: {key: "ImpairedZoneHealthCheckBehavior", kind: :scalar},
      xml_read: {name: "ImpairedZoneHealthCheckBehavior", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::BareMetal, BareMetal,
    {Included, "included", ""},
    {Excluded, "excluded", ""},
    {Required, "required", ""},
  )

  # Specifies the minimum and maximum for the `BaselineEbsBandwidthMbps`
  # object when you specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  class BaselineEbsBandwidthMbpsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum value in Mbps.
    member min : ::Int32, "Min",
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_i32}

    # The maximum value in Mbps.
    member max : ::Int32, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_i32}

    define_shape_methods
  end

  # The baseline performance to consider, using an instance family as a
  # baseline reference. The instance family establishes the lowest
  # acceptable level of performance. Auto Scaling uses this baseline to
  # guide instance type selection, but there is no guarantee that the
  # selected instance types will always exceed the baseline for every
  # application.
  #
  # Currently, this parameter only supports CPU performance as a baseline
  # performance factor. For example, specifying `c6i` uses the CPU
  # performance of the `c6i` family as the baseline reference.
  class BaselinePerformanceFactorsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The CPU performance to consider, using an instance family as the
    # baseline reference.
    member cpu : AWS::AutoScaling::CpuPerformanceFactorRequest, "Cpu",
      query: {key: "Cpu", kind: :nested},
      xml_read: {name: "Cpu", kind: :struct}

    define_shape_methods
  end

  class BatchDeleteScheduledActionAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The names of the scheduled actions that could not be deleted,
    # including an error message.
    member failed_scheduled_actions : ::Array(AWS::AutoScaling::FailedScheduledUpdateGroupActionRequest), "FailedScheduledActions",
      xml_read: {name: "FailedScheduledActions", kind: :list, elem: :struct}

    define_shape_methods
  end

  class BatchDeleteScheduledActionType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The names of the scheduled actions to delete. The maximum number
    # allowed is 50.
    member scheduled_action_names : ::Array(::String), "ScheduledActionNames", required: true,
      query: {key: "ScheduledActionNames", kind: :list}

    define_shape_methods
  end

  class BatchPutScheduledUpdateGroupActionAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The names of the scheduled actions that could not be created or
    # updated, including an error message.
    member failed_scheduled_update_group_actions : ::Array(AWS::AutoScaling::FailedScheduledUpdateGroupActionRequest), "FailedScheduledUpdateGroupActions",
      xml_read: {name: "FailedScheduledUpdateGroupActions", kind: :list, elem: :struct}

    define_shape_methods
  end

  class BatchPutScheduledUpdateGroupActionType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # One or more scheduled actions. The maximum number allowed is 50.
    member scheduled_update_group_actions : ::Array(AWS::AutoScaling::ScheduledUpdateGroupActionRequest), "ScheduledUpdateGroupActions", required: true,
      query: {key: "ScheduledUpdateGroupActions", kind: :list}

    define_shape_methods
  end

  # Describes a block device mapping.
  class BlockDeviceMapping
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the instance store volume (virtual device) to attach to an
    # instance at launch. The name must be in the form ephemeral*X* where
    # *X* is a number starting from zero (0), for example, `ephemeral0`.
    member virtual_name : ::String, "VirtualName",
      query: {key: "VirtualName", kind: :scalar},
      xml_read: {name: "VirtualName", kind: :read_text}

    # **Required.**
    # The device name assigned to the volume (for example, `/dev/sdh` or
    # `xvdh`). For more information, see [Device naming on Linux
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/device_naming.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # To define a block device mapping, set the device name and exactly one
    # of the following properties: `Ebs`, `NoDevice`, or `VirtualName`.
    member device_name : ::String, "DeviceName", required: true,
      query: {key: "DeviceName", kind: :scalar},
      xml_read: {name: "DeviceName", kind: :read_text}

    # Information to attach an EBS volume to an instance at launch.
    member ebs : AWS::AutoScaling::Ebs, "Ebs",
      query: {key: "Ebs", kind: :nested},
      xml_read: {name: "Ebs", kind: :struct}

    # Setting this value to `true` prevents a volume that is included in the
    # block device mapping of the AMI from being mapped to the specified
    # device name at launch.
    #
    # If `NoDevice` is `true` for the root device, instances might fail the
    # EC2 health check. In that case, Amazon EC2 Auto Scaling launches
    # replacement instances.
    member no_device : ::Bool, "NoDevice",
      query: {key: "NoDevice", kind: :scalar},
      xml_read: {name: "NoDevice", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::BurstablePerformance, BurstablePerformance,
    {Included, "included", ""},
    {Excluded, "excluded", ""},
    {Required, "required", ""},
  )

  class CancelInstanceRefreshAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance refresh ID associated with the request. This is the
    # unique ID assigned to the instance refresh when it was started.
    member instance_refresh_id : ::String, "InstanceRefreshId",
      xml_read: {name: "InstanceRefreshId", kind: :read_text}

    define_shape_methods
  end

  class CancelInstanceRefreshType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # When cancelling an instance refresh, this indicates whether to wait
    # for in-flight launches and terminations to complete. The default is
    # true.
    #
    # When set to false, Amazon EC2 Auto Scaling cancels the instance
    # refresh without waiting for any pending launches or terminations to
    # complete.
    member wait_for_transitioning_instances : ::Bool, "WaitForTransitioningInstances",
      query: {key: "WaitForTransitioningInstances", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::CapacityDistributionStrategy, CapacityDistributionStrategy,
    {BalancedOnly, "balanced-only", ""},
    {BalancedBestEffort, "balanced-best-effort", ""},
    {ReservationsThenBalanced, "reservations-then-balanced", ""},
  )

  # A `GetPredictiveScalingForecast` call returns the capacity forecast for
  # a predictive scaling policy. This structure includes the data points for
  # that capacity forecast, along with the timestamps of those data points.
  class CapacityForecast
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The timestamps for the data points, in UTC format.
    member timestamps : ::Array(::Time), "Timestamps", required: true,
      xml_read: {name: "Timestamps", kind: :list, elem: :read_time}

    # **Required.**
    # The values of the data points.
    member values : ::Array(::Float64), "Values", required: true,
      xml_read: {name: "Values", kind: :list, elem: :read_f64}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::CapacityReservationPreference, CapacityReservationPreference,
    {CapacityReservationsOnly, "capacity-reservations-only", ""},
    {CapacityReservationsFirst, "capacity-reservations-first", ""},
    {None, "none", ""},
    {Default, "default", ""},
  )

  # Describes the Capacity Reservation preference and targeting options. If
  # you specify `open` or `none` for `CapacityReservationPreference`, do not
  # specify a `CapacityReservationTarget`.
  class CapacityReservationSpecification
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The capacity reservation preference. The following options are
    # available:
    #
    # - `capacity-reservations-only` - Auto Scaling will only launch
    #   instances into a Capacity Reservation or Capacity Reservation
    #   resource group. If capacity isn't available, instances will fail to
    #   launch.
    # - `capacity-reservations-first` - Auto Scaling will try to launch
    #   instances into a Capacity Reservation or Capacity Reservation
    #   resource group first. If capacity isn't available, instances will
    #   run in On-Demand capacity.
    # - `none` - Auto Scaling will not launch instances into a Capacity
    #   Reservation. Instances will run in On-Demand capacity.
    # - `default` - Auto Scaling uses the Capacity Reservation preference
    #   from your launch template or an open Capacity Reservation.
    member capacity_reservation_preference : (AWS::AutoScaling::CapacityReservationPreference | ::String), "CapacityReservationPreference",
      query: {key: "CapacityReservationPreference", kind: :scalar},
      xml_read: {name: "CapacityReservationPreference", kind: :enum}

    # Describes a target Capacity Reservation or Capacity Reservation
    # resource group.
    member capacity_reservation_target : AWS::AutoScaling::CapacityReservationTarget, "CapacityReservationTarget",
      query: {key: "CapacityReservationTarget", kind: :nested},
      xml_read: {name: "CapacityReservationTarget", kind: :struct}

    define_shape_methods
  end

  # The target for the Capacity Reservation. Specify Capacity Reservations
  # IDs or Capacity Reservation resource group ARNs.
  class CapacityReservationTarget
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Capacity Reservation IDs to launch instances into.
    member capacity_reservation_ids : ::Array(::String), "CapacityReservationIds",
      query: {key: "CapacityReservationIds", kind: :list},
      xml_read: {name: "CapacityReservationIds", kind: :list, elem: :read_text}

    # The resource group ARNs of the Capacity Reservation to launch
    # instances into.
    member capacity_reservation_resource_group_arns : ::Array(::String), "CapacityReservationResourceGroupArns",
      query: {key: "CapacityReservationResourceGroupArns", kind: :list},
      xml_read: {name: "CapacityReservationResourceGroupArns", kind: :list, elem: :read_text}

    define_shape_methods
  end

  class CompleteLifecycleActionAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class CompleteLifecycleActionType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the lifecycle hook.
    member lifecycle_hook_name : ::String, "LifecycleHookName", required: true,
      query: {key: "LifecycleHookName", kind: :scalar}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # A universally unique identifier (UUID) that identifies a specific
    # lifecycle action associated with an instance. Amazon EC2 Auto Scaling
    # sends this token to the notification target you specified when you
    # created the lifecycle hook.
    member lifecycle_action_token : ::String, "LifecycleActionToken",
      query: {key: "LifecycleActionToken", kind: :scalar}

    # **Required.**
    # The action for the group to take. You can specify either `CONTINUE` or
    # `ABANDON`.
    member lifecycle_action_result : ::String, "LifecycleActionResult", required: true,
      query: {key: "LifecycleActionResult", kind: :scalar}

    # The ID of the instance.
    member instance_id : ::String, "InstanceId",
      query: {key: "InstanceId", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::CpuManufacturer, CpuManufacturer,
    {Intel, "intel", ""},
    {Amd, "amd", ""},
    {AmazonWebServices, "amazon-web-services", ""},
    {Apple, "apple", ""},
  )

  # The CPU performance to consider, using an instance family as the
  # baseline reference.
  class CpuPerformanceFactorRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specify an instance family to use as the baseline reference for CPU
    # performance. All instance types that match your specified attributes
    # will be compared against the CPU performance of the referenced
    # instance family, regardless of CPU manufacturer or architecture
    # differences.
    #
    # **Note:**
    #
    # Currently only one instance family can be specified in the list.
    member references : ::Array(AWS::AutoScaling::PerformanceFactorReferenceRequest), "Reference",
      query: {key: "Reference", kind: :list, member_name: "item"},
      xml_read: {name: "Reference", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CreateAutoScalingGroupType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group. This name must be unique per
    # Region per account.
    #
    # The name can contain any ASCII character 33 to 126 including most
    # punctuation characters, digits, and upper and lowercased letters.
    #
    # **Note:**
    #
    # You cannot use a colon (:) in the name.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The name of the launch configuration to use to launch instances.
    #
    # Conditional: You must specify either a launch template
    # (`LaunchTemplate` or `MixedInstancesPolicy`) or a launch configuration
    # (`LaunchConfigurationName` or `InstanceId`).
    member launch_configuration_name : ::String, "LaunchConfigurationName",
      query: {key: "LaunchConfigurationName", kind: :scalar}

    # Information used to specify the launch template and version to use to
    # launch instances.
    #
    # Conditional: You must specify either a launch template
    # (`LaunchTemplate` or `MixedInstancesPolicy`) or a launch configuration
    # (`LaunchConfigurationName` or `InstanceId`).
    #
    # **Note:**
    #
    # The launch template that is specified must be configured for use with
    # an Auto Scaling group. For more information, see [Create a launch
    # template for an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-launch-template.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member launch_template : AWS::AutoScaling::LaunchTemplateSpecification, "LaunchTemplate",
      query: {key: "LaunchTemplate", kind: :nested}

    # The mixed instances policy. For more information, see [Auto Scaling
    # groups with multiple instance types and purchase
    # options](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-mixed-instances-groups.html)
    # in the *Amazon EC2 Auto Scaling User Guide*. To learn how to
    # prioritize multiple capacity types, see [Use Distribution Segments to
    # target multiple capacity
    # types](https://docs.aws.amazon.com/autoscaling/ec2/userguide/use-distribution-segments.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member mixed_instances_policy : AWS::AutoScaling::MixedInstancesPolicy, "MixedInstancesPolicy",
      query: {key: "MixedInstancesPolicy", kind: :nested}

    # The ID of the instance used to base the launch configuration on. If
    # specified, Amazon EC2 Auto Scaling uses the configuration values from
    # the specified instance to create a new launch configuration. To get
    # the instance ID, use the Amazon EC2
    # [DescribeInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeInstances.html)
    # API operation. For more information, see [Create an Auto Scaling group
    # using parameters from an existing
    # instance](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-asg-from-instance.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member instance_id : ::String, "InstanceId",
      query: {key: "InstanceId", kind: :scalar}

    # **Required.**
    # The minimum size of the group.
    member min_size : ::Int32, "MinSize", required: true,
      query: {key: "MinSize", kind: :scalar}

    # **Required.**
    # The maximum size of the group.
    #
    # **Note:**
    #
    # With a mixed instances policy that uses instance weighting, Amazon EC2
    # Auto Scaling may need to go above `MaxSize` to meet your capacity
    # requirements. In this event, Amazon EC2 Auto Scaling will never go
    # above `MaxSize` by more than your largest instance weight (weights
    # that define how many units each instance contributes to the desired
    # capacity of the group).
    member max_size : ::Int32, "MaxSize", required: true,
      query: {key: "MaxSize", kind: :scalar}

    # The desired capacity is the initial capacity of the Auto Scaling group
    # at the time of its creation and the capacity it attempts to maintain.
    # It can scale beyond this capacity if you configure auto scaling. This
    # number must be greater than or equal to the minimum size of the group
    # and less than or equal to the maximum size of the group. If you do not
    # specify a desired capacity, the default is the minimum size of the
    # group.
    member desired_capacity : ::Int32, "DesiredCapacity",
      query: {key: "DesiredCapacity", kind: :scalar}

    # *Only needed if you use simple scaling policies.*
    #
    # The amount of time, in seconds, between one scaling activity ending
    # and another one starting due to simple scaling policies. For more
    # information, see [Scaling cooldowns for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-cooldowns.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Default: `300` seconds
    member default_cooldown : ::Int32, "DefaultCooldown",
      query: {key: "DefaultCooldown", kind: :scalar}

    # A list of Availability Zones where instances in the Auto Scaling group
    # can be created. Used for launching into the default VPC subnet in each
    # Availability Zone when not using the `VPCZoneIdentifier` property, or
    # for attaching a network interface when an existing network interface
    # ID is specified in a launch template.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      query: {key: "AvailabilityZones", kind: :list}

    # A list of Availability Zone IDs where the Auto Scaling group can
    # launch instances. You cannot specify both AvailabilityZones and
    # AvailabilityZoneIds in the same request.
    member availability_zone_ids : ::Array(::String), "AvailabilityZoneIds",
      query: {key: "AvailabilityZoneIds", kind: :list}

    # A list of Classic Load Balancers associated with this Auto Scaling
    # group. For Application Load Balancers, Network Load Balancers, and
    # Gateway Load Balancers, specify the `TargetGroupARNs` property
    # instead.
    member load_balancer_names : ::Array(::String), "LoadBalancerNames",
      query: {key: "LoadBalancerNames", kind: :list}

    # The Amazon Resource Names (ARN) of the Elastic Load Balancing target
    # groups to associate with the Auto Scaling group. Instances are
    # registered as targets with the target groups. The target groups
    # receive incoming traffic and route requests to one or more registered
    # targets. For more information, see [Use Elastic Load Balancing to
    # distribute traffic across the instances in your Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/autoscaling-load-balancer.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member target_group_ar_ns : ::Array(::String), "TargetGroupARNs",
      query: {key: "TargetGroupARNs", kind: :list}

    # A comma-separated value string of one or more health check types.
    #
    # The valid values are `EC2`, `EBS`, `ELB`, and `VPC_LATTICE`. `EC2` is
    # the default health check and cannot be disabled. For more information,
    # see [Health checks for instances in an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-health-checks.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Only specify `EC2` if you must clear a value that was previously set.
    member health_check_type : ::String, "HealthCheckType",
      query: {key: "HealthCheckType", kind: :scalar}

    # The amount of time, in seconds, that Amazon EC2 Auto Scaling waits
    # before checking the health status of an EC2 instance that has come
    # into service and marking it unhealthy due to a failed health check.
    # This is useful if your instances do not immediately pass their health
    # checks after they enter the `InService` state. For more information,
    # see [Set the health check grace period for an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/health-check-grace-period.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Default: `0` seconds
    member health_check_grace_period : ::Int32, "HealthCheckGracePeriod",
      query: {key: "HealthCheckGracePeriod", kind: :scalar}

    # The name of the placement group into which to launch your instances.
    # For more information, see [Placement
    # groups](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/placement-groups.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # A *cluster* placement group is a logical grouping of instances within
    # a single Availability Zone. You cannot specify multiple Availability
    # Zones and a cluster placement group.
    member placement_group : ::String, "PlacementGroup",
      query: {key: "PlacementGroup", kind: :scalar}

    # A comma-separated list of subnet IDs for a virtual private cloud (VPC)
    # where instances in the Auto Scaling group can be created. If you
    # specify `VPCZoneIdentifier` with `AvailabilityZones`, the subnets that
    # you specify must reside in those Availability Zones.
    member vpc_zone_identifier : ::String, "VPCZoneIdentifier",
      query: {key: "VPCZoneIdentifier", kind: :scalar}

    # A policy or a list of policies that are used to select the instance to
    # terminate. These policies are executed in the order that you list
    # them. For more information, see [Configure termination policies for
    # Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-termination-policies.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Valid values: `Default` | `AllocationStrategy` |
    # `ClosestToNextInstanceHour` | `NewestInstance` | `OldestInstance` |
    # `OldestLaunchConfiguration` | `OldestLaunchTemplate` |
    # `arn:aws:lambda:region:account-id:function:my-function:my-alias`
    member termination_policies : ::Array(::String), "TerminationPolicies",
      query: {key: "TerminationPolicies", kind: :list}

    # Indicates whether newly launched instances are protected from
    # termination by Amazon EC2 Auto Scaling when scaling in. For more
    # information about preventing instances from terminating on scale in,
    # see [Use instance scale-in
    # protection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-instance-protection.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member new_instances_protected_from_scale_in : ::Bool, "NewInstancesProtectedFromScaleIn",
      query: {key: "NewInstancesProtectedFromScaleIn", kind: :scalar}

    # Indicates whether Capacity Rebalancing is enabled. Otherwise, Capacity
    # Rebalancing is disabled. When you turn on Capacity Rebalancing, Amazon
    # EC2 Auto Scaling attempts to launch a Spot Instance whenever Amazon
    # EC2 notifies that a Spot Instance is at an elevated risk of
    # interruption. After launching a new instance, it then terminates an
    # old instance. For more information, see [Use Capacity Rebalancing to
    # handle Amazon EC2 Spot
    # Interruptions](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-capacity-rebalancing.html)
    # in the in the *Amazon EC2 Auto Scaling User Guide*.
    member capacity_rebalance : ::Bool, "CapacityRebalance",
      query: {key: "CapacityRebalance", kind: :scalar}

    # One or more lifecycle hooks to add to the Auto Scaling group before
    # instances are launched.
    member lifecycle_hook_specification_list : ::Array(AWS::AutoScaling::LifecycleHookSpecification), "LifecycleHookSpecificationList",
      query: {key: "LifecycleHookSpecificationList", kind: :list}

    # The deletion protection setting for the Auto Scaling group. This
    # setting helps safeguard your Auto Scaling group and its instances by
    # controlling whether the `DeleteAutoScalingGroup` operation is allowed.
    # When deletion protection is enabled, users cannot delete the Auto
    # Scaling group according to the specified protection level until the
    # setting is changed back to a less restrictive level.
    #
    # The valid values are `none`, `prevent-force-deletion`, and
    # `prevent-all-deletion`.
    #
    # Default: `none`
    #
    # For more information, see [Configure deletion protection for your
    # Amazon EC2 Auto Scaling
    # resources](https://docs.aws.amazon.com/autoscaling/ec2/userguide/resource-deletion-protection.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member deletion_protection : (AWS::AutoScaling::DeletionProtection | ::String), "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # One or more tags. You can tag your Auto Scaling group and propagate
    # the tags to the Amazon EC2 instances it launches. Tags are not
    # propagated to Amazon EBS volumes. To add tags to Amazon EBS volumes,
    # specify the tags in a launch template but use caution. If the launch
    # template specifies an instance tag with a key that is also specified
    # for the Auto Scaling group, Amazon EC2 Auto Scaling overrides the
    # value of that instance tag with the value specified by the Auto
    # Scaling group. For more information, see [Tag Auto Scaling groups and
    # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-tagging.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member tags : ::Array(AWS::AutoScaling::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The Amazon Resource Name (ARN) of the service-linked role that the
    # Auto Scaling group uses to call other Amazon Web Services service on
    # your behalf. By default, Amazon EC2 Auto Scaling uses a service-linked
    # role named `AWSServiceRoleForAutoScaling`, which it creates if it does
    # not exist. For more information, see [Service-linked
    # roles](https://docs.aws.amazon.com/autoscaling/ec2/userguide/autoscaling-service-linked-role.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member service_linked_role_arn : ::String, "ServiceLinkedRoleARN",
      query: {key: "ServiceLinkedRoleARN", kind: :scalar}

    # The maximum amount of time, in seconds, that an instance can be in
    # service. The default is null. If specified, the value must be either 0
    # or a number equal to or greater than 86,400 seconds (1 day). For more
    # information, see [Replace Auto Scaling instances based on maximum
    # instance
    # lifetime](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-max-instance-lifetime.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member max_instance_lifetime : ::Int32, "MaxInstanceLifetime",
      query: {key: "MaxInstanceLifetime", kind: :scalar}

    # Reserved.
    member context : ::String, "Context",
      query: {key: "Context", kind: :scalar}

    # The unit of measurement for the value specified for desired capacity.
    # Amazon EC2 Auto Scaling supports `DesiredCapacityType` for
    # attribute-based instance type selection only. For more information,
    # see [Create a mixed instances group using attribute-based instance
    # type
    # selection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-mixed-instances-group-attribute-based-instance-type-selection.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # By default, Amazon EC2 Auto Scaling specifies `units`, which
    # translates into number of instances.
    #
    # Valid values: `units` | `vcpu` | `memory-mib`
    member desired_capacity_type : ::String, "DesiredCapacityType",
      query: {key: "DesiredCapacityType", kind: :scalar}

    # The amount of time, in seconds, until a new instance is considered to
    # have finished initializing and resource consumption to become stable
    # after it enters the `InService` state.
    #
    # During an instance refresh, Amazon EC2 Auto Scaling waits for the
    # warm-up period after it replaces an instance before it moves on to
    # replacing the next instance. Amazon EC2 Auto Scaling also waits for
    # the warm-up period before aggregating the metrics for new instances
    # with existing instances in the Amazon CloudWatch metrics that are used
    # for scaling, resulting in more reliable usage data. For more
    # information, see [Set the default instance warmup for an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-default-instance-warmup.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # **Important:**
    #
    # To manage various warm-up settings at the group level, we recommend
    # that you set the default instance warmup, *even if it is set to 0
    # seconds*. To remove a value that you previously set, include the
    # property but specify `-1` for the value. However, we strongly
    # recommend keeping the default instance warmup enabled by specifying a
    # value of `0` or other nominal value.
    #
    # Default: None
    member default_instance_warmup : ::Int32, "DefaultInstanceWarmup",
      query: {key: "DefaultInstanceWarmup", kind: :scalar}

    # The list of traffic sources to attach to this Auto Scaling group. You
    # can use any of the following as traffic sources for an Auto Scaling
    # group: Classic Load Balancer, Application Load Balancer, Gateway Load
    # Balancer, Network Load Balancer, and VPC Lattice.
    member traffic_sources : ::Array(AWS::AutoScaling::TrafficSourceIdentifier), "TrafficSources",
      query: {key: "TrafficSources", kind: :list}

    # An instance maintenance policy. For more information, see [Set
    # instance maintenance
    # policy](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-instance-maintenance-policy.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member instance_maintenance_policy : AWS::AutoScaling::InstanceMaintenancePolicy, "InstanceMaintenancePolicy",
      query: {key: "InstanceMaintenancePolicy", kind: :nested}

    # The instance capacity distribution across Availability Zones.
    member availability_zone_distribution : AWS::AutoScaling::AvailabilityZoneDistribution, "AvailabilityZoneDistribution",
      query: {key: "AvailabilityZoneDistribution", kind: :nested}

    # The policy for Availability Zone impairment.
    member availability_zone_impairment_policy : AWS::AutoScaling::AvailabilityZoneImpairmentPolicy, "AvailabilityZoneImpairmentPolicy",
      query: {key: "AvailabilityZoneImpairmentPolicy", kind: :nested}

    # If you enable zonal shift with cross-zone disabled load balancers,
    # capacity could become imbalanced across Availability Zones. To skip
    # the validation, specify `true`. For more information, see [Auto
    # Scaling group zonal
    # shift](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-zonal-shift.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member skip_zonal_shift_validation : ::Bool, "SkipZonalShiftValidation",
      query: {key: "SkipZonalShiftValidation", kind: :scalar}

    # The capacity reservation specification for the Auto Scaling group.
    member capacity_reservation_specification : AWS::AutoScaling::CapacityReservationSpecification, "CapacityReservationSpecification",
      query: {key: "CapacityReservationSpecification", kind: :nested}

    # The instance lifecycle policy for the Auto Scaling group. This policy
    # controls instance behavior when an instance transitions through its
    # lifecycle states. Configure retention triggers to specify when
    # instances should move to a `Retained` state instead of automatic
    # termination.
    #
    # For more information, see [Control instance retention with instance
    # lifecycle
    # policies](https://docs.aws.amazon.com/autoscaling/ec2/userguide/instance-lifecycle-policy.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # **Note:**
    #
    # Instances in a Retained state will continue to incur standard EC2
    # charges until terminated.
    member instance_lifecycle_policy : AWS::AutoScaling::InstanceLifecyclePolicy, "InstanceLifecyclePolicy",
      query: {key: "InstanceLifecyclePolicy", kind: :nested}

    # The entity that manages the Auto Scaling group. If you specify this
    # parameter, Amazon EC2 Auto Scaling passes the operator identity to EC2
    # for instance launches and only allows the designated operator to make
    # changes to the Auto Scaling group. All mutating API calls from
    # non-operator callers are rejected with an `AccessDenied` exception.
    member operator : AWS::AutoScaling::Operator, "Operator",
      query: {key: "Operator", kind: :nested}

    define_shape_methods
  end

  class CreateLaunchConfigurationType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the launch configuration. This name must be unique per
    # Region per account.
    member launch_configuration_name : ::String, "LaunchConfigurationName", required: true,
      query: {key: "LaunchConfigurationName", kind: :scalar}

    # The ID of the Amazon Machine Image (AMI) that was assigned during
    # registration. For more information, see [Find a Linux
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/finding-an-ami.html)
    # in the *Amazon EC2 User Guide*.
    #
    # If you specify `InstanceId`, an `ImageId` is not required.
    member image_id : ::String, "ImageId",
      query: {key: "ImageId", kind: :scalar}

    # The name of the key pair. For more information, see [Amazon EC2 key
    # pairs and Amazon EC2
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html)
    # in the *Amazon EC2 User Guide*.
    member key_name : ::String, "KeyName",
      query: {key: "KeyName", kind: :scalar}

    # A list that contains the security group IDs to assign to the instances
    # in the Auto Scaling group. For more information, see [Control traffic
    # to your Amazon Web Services resources using security
    # groups](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-groups.html)
    # in the *Amazon Virtual Private Cloud User Guide*.
    member security_groups : ::Array(::String), "SecurityGroups",
      query: {key: "SecurityGroups", kind: :list}

    # Available for backward compatibility.
    member classic_link_vpc_id : ::String, "ClassicLinkVPCId",
      query: {key: "ClassicLinkVPCId", kind: :scalar}

    # Available for backward compatibility.
    member classic_link_vpc_security_groups : ::Array(::String), "ClassicLinkVPCSecurityGroups",
      query: {key: "ClassicLinkVPCSecurityGroups", kind: :list}

    # The user data to make available to the launched EC2 instances. For
    # more information, see [Instance metadata and user
    # data](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-metadata.html)
    # (Linux) and [Instance metadata and user
    # data](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/ec2-instance-metadata.html)
    # (Windows). If you are using a command line tool, base64-encoding is
    # performed for you, and you can load the text from a file. Otherwise,
    # you must provide base64-encoded text. User data is limited to 16 KB.
    member user_data : ::String, "UserData",
      query: {key: "UserData", kind: :scalar}

    # The ID of the instance to use to create the launch configuration. The
    # new launch configuration derives attributes from the instance, except
    # for the block device mapping.
    #
    # To create a launch configuration with a block device mapping or
    # override any other instance attributes, specify them as part of the
    # same request.
    #
    # For more information, see [Create a launch
    # configuration](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-launch-config.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member instance_id : ::String, "InstanceId",
      query: {key: "InstanceId", kind: :scalar}

    # Specifies the instance type of the EC2 instance. For information about
    # available instance types, see [Available instance
    # types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html#AvailableInstanceTypes)
    # in the *Amazon EC2 User Guide*.
    #
    # If you specify `InstanceId`, an `InstanceType` is not required.
    member instance_type : ::String, "InstanceType",
      query: {key: "InstanceType", kind: :scalar}

    # The ID of the kernel associated with the AMI.
    #
    # **Note:**
    #
    # We recommend that you use PV-GRUB instead of kernels and RAM disks.
    # For more information, see [User provided
    # kernels](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/UserProvidedKernels.html)
    # in the *Amazon EC2 User Guide*.
    member kernel_id : ::String, "KernelId",
      query: {key: "KernelId", kind: :scalar}

    # The ID of the RAM disk to select.
    #
    # **Note:**
    #
    # We recommend that you use PV-GRUB instead of kernels and RAM disks.
    # For more information, see [User provided
    # kernels](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/UserProvidedKernels.html)
    # in the *Amazon EC2 User Guide*.
    member ramdisk_id : ::String, "RamdiskId",
      query: {key: "RamdiskId", kind: :scalar}

    # The block device mapping entries that define the block devices to
    # attach to the instances at launch. By default, the block devices
    # specified in the block device mapping for the AMI are used. For more
    # information, see [Block device
    # mappings](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/block-device-mapping-concepts.html)
    # in the *Amazon EC2 User Guide*.
    member block_device_mappings : ::Array(AWS::AutoScaling::BlockDeviceMapping), "BlockDeviceMappings",
      query: {key: "BlockDeviceMappings", kind: :list}

    # Controls whether instances in this group are launched with detailed
    # (`true`) or basic (`false`) monitoring.
    #
    # The default value is `true` (enabled).
    #
    # **Important:**
    #
    # When detailed monitoring is enabled, Amazon CloudWatch generates
    # metrics every minute and your account is charged a fee. When you
    # disable detailed monitoring, CloudWatch generates metrics every 5
    # minutes. For more information, see [Configure monitoring for Auto
    # Scaling
    # instances](https://docs.aws.amazon.com/autoscaling/latest/userguide/enable-as-instance-metrics.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member instance_monitoring : AWS::AutoScaling::InstanceMonitoring, "InstanceMonitoring",
      query: {key: "InstanceMonitoring", kind: :nested}

    # The maximum hourly price to be paid for any Spot Instance launched to
    # fulfill the request. Spot Instances are launched when the price you
    # specify exceeds the current Spot price. For more information, see
    # [Request Spot Instances for fault-tolerant and flexible
    # applications](https://docs.aws.amazon.com/autoscaling/ec2/userguide/launch-template-spot-instances.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Valid Range: Minimum value of 0.001
    #
    # **Note:**
    #
    # When you change your maximum price by creating a new launch
    # configuration, running instances will continue to run as long as the
    # maximum price for those running instances is higher than the current
    # Spot price.
    member spot_price : ::String, "SpotPrice",
      query: {key: "SpotPrice", kind: :scalar}

    # The name or the Amazon Resource Name (ARN) of the instance profile
    # associated with the IAM role for the instance. The instance profile
    # contains the IAM role. For more information, see [IAM role for
    # applications that run on Amazon EC2
    # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/us-iam-role.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member iam_instance_profile : ::String, "IamInstanceProfile",
      query: {key: "IamInstanceProfile", kind: :scalar}

    # Specifies whether the launch configuration is optimized for EBS I/O
    # (`true`) or not (`false`). The optimization provides dedicated
    # throughput to Amazon EBS and an optimized configuration stack to
    # provide optimal I/O performance. This optimization is not available
    # with all instance types. Additional fees are incurred when you enable
    # EBS optimization for an instance type that is not EBS-optimized by
    # default. For more information, see [Amazon EBS-optimized
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-optimized.html)
    # in the *Amazon EC2 User Guide*.
    #
    # The default value is `false`.
    member ebs_optimized : ::Bool, "EbsOptimized",
      query: {key: "EbsOptimized", kind: :scalar}

    # Specifies whether to assign a public IPv4 address to the group's
    # instances. If the instance is launched into a default subnet, the
    # default is to assign a public IPv4 address, unless you disabled the
    # option to assign a public IPv4 address on the subnet. If the instance
    # is launched into a nondefault subnet, the default is not to assign a
    # public IPv4 address, unless you enabled the option to assign a public
    # IPv4 address on the subnet.
    #
    # If you specify `true`, each instance in the Auto Scaling group
    # receives a unique public IPv4 address. For more information, see
    # [Provide network connectivity for your Auto Scaling instances using
    # Amazon
    # VPC](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-in-vpc.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # If you specify this property, you must specify at least one subnet for
    # `VPCZoneIdentifier` when you create your group.
    member associate_public_ip_address : ::Bool, "AssociatePublicIpAddress",
      query: {key: "AssociatePublicIpAddress", kind: :scalar}

    # The tenancy of the instance, either `default` or `dedicated`. An
    # instance with `dedicated` tenancy runs on isolated, single-tenant
    # hardware and can only be launched into a VPC. To launch dedicated
    # instances into a shared tenancy VPC (a VPC with the instance placement
    # tenancy attribute set to `default`), you must set the value of this
    # property to `dedicated`.
    #
    # If you specify `PlacementTenancy`, you must specify at least one
    # subnet for `VPCZoneIdentifier` when you create your group.
    #
    # Valid values: `default` | `dedicated`
    member placement_tenancy : ::String, "PlacementTenancy",
      query: {key: "PlacementTenancy", kind: :scalar}

    # The metadata options for the instances. For more information, see
    # [Configure the instance metadata
    # options](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-launch-config.html#launch-configurations-imds)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member metadata_options : AWS::AutoScaling::InstanceMetadataOptions, "MetadataOptions",
      query: {key: "MetadataOptions", kind: :nested}

    define_shape_methods
  end

  class CreateOrUpdateTagsType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # One or more tags.
    member tags : ::Array(AWS::AutoScaling::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Represents a CloudWatch metric of your choosing for a target tracking
  # scaling policy to use with Amazon EC2 Auto Scaling.
  #
  # To create your customized metric specification:
  #
  # - Add values for each required property from CloudWatch. You can use an
  #   existing metric, or a new metric that you create. To use your own
  #   metric, you must first publish the metric to CloudWatch. For more
  #   information, see [Publish custom
  #   metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html)
  #   in the *Amazon CloudWatch User Guide*.
  # - Choose a metric that changes proportionally with capacity. The value
  #   of the metric should increase or decrease in inverse proportion to the
  #   number of capacity units. That is, the value of the metric should
  #   decrease when capacity increases.
  #
  # For more information about the CloudWatch terminology below, see [Amazon
  # CloudWatch
  # concepts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html).
  #
  # **Note:**
  #
  # Each individual service provides information about the metrics,
  # namespace, and dimensions they use. For more information, see [Amazon
  # Web Services services that publish CloudWatch
  # metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/aws-services-cloudwatch-metrics.html)
  # in the *Amazon CloudWatch User Guide*.
  class CustomizedMetricSpecification
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the metric. To get the exact metric name, namespace, and
    # dimensions, inspect the
    # [Metric](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_Metric.html)
    # object that is returned by a call to
    # [ListMetrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_ListMetrics.html).
    member metric_name : ::String, "MetricName",
      query: {key: "MetricName", kind: :scalar},
      xml_read: {name: "MetricName", kind: :read_text}

    # The namespace of the metric.
    member namespace : ::String, "Namespace",
      query: {key: "Namespace", kind: :scalar},
      xml_read: {name: "Namespace", kind: :read_text}

    # The dimensions of the metric.
    #
    # Conditional: If you published your metric with dimensions, you must
    # specify the same dimensions in your scaling policy.
    member dimensions : ::Array(AWS::AutoScaling::MetricDimension), "Dimensions",
      query: {key: "Dimensions", kind: :list},
      xml_read: {name: "Dimensions", kind: :list, elem: :struct}

    # The statistic of the metric.
    member statistic : (AWS::AutoScaling::MetricStatistic | ::String), "Statistic",
      query: {key: "Statistic", kind: :scalar},
      xml_read: {name: "Statistic", kind: :enum}

    # The unit of the metric. For a complete list of the units that
    # CloudWatch supports, see the
    # [MetricDatum](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html)
    # data type in the *Amazon CloudWatch API Reference*.
    member unit : ::String, "Unit",
      query: {key: "Unit", kind: :scalar},
      xml_read: {name: "Unit", kind: :read_text}

    # The period of the metric in seconds. The default value is 60. Accepted
    # values are 10, 30, and 60. For high resolution metric, set the value
    # to less than 60. For more information, see [Create a target tracking
    # policy using high-resolution metrics for faster
    # response](https://docs.aws.amazon.com/autoscaling/ec2/userguide/policy-creating-high-resolution-metrics.html).
    member period : ::Int32, "Period",
      query: {key: "Period", kind: :scalar},
      xml_read: {name: "Period", kind: :read_i32}

    # The metrics to include in the target tracking scaling policy, as a
    # metric data query. This can include both raw metric and metric math
    # expressions.
    member metrics : ::Array(AWS::AutoScaling::TargetTrackingMetricDataQuery), "Metrics",
      query: {key: "Metrics", kind: :list},
      xml_read: {name: "Metrics", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DeleteAutoScalingGroupType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # Specifies that the group is to be deleted along with all instances
    # associated with the group, without waiting for all instances to be
    # terminated. This action also deletes any outstanding lifecycle actions
    # associated with the group.
    member force_delete : ::Bool, "ForceDelete",
      query: {key: "ForceDelete", kind: :scalar}

    define_shape_methods
  end

  class DeleteLifecycleHookAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteLifecycleHookType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the lifecycle hook.
    member lifecycle_hook_name : ::String, "LifecycleHookName", required: true,
      query: {key: "LifecycleHookName", kind: :scalar}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteNotificationConfigurationType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic.
    member topic_arn : ::String, "TopicARN", required: true,
      query: {key: "TopicARN", kind: :scalar}

    define_shape_methods
  end

  class DeletePolicyType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the policy.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  class DeleteScheduledActionType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The name of the action to delete.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true,
      query: {key: "ScheduledActionName", kind: :scalar}

    define_shape_methods
  end

  class DeleteTagsType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # One or more tags.
    member tags : ::Array(AWS::AutoScaling::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class DeleteWarmPoolAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteWarmPoolType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # Specifies that the warm pool is to be deleted along with all of its
    # associated instances, without waiting for all instances to be
    # terminated. This parameter also deletes any outstanding lifecycle
    # actions associated with the warm pool instances.
    member force_delete : ::Bool, "ForceDelete",
      query: {key: "ForceDelete", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::DeletionProtection, DeletionProtection,
    {None, "none", ""},
    {PreventForceDeletion, "prevent-force-deletion", ""},
    {PreventAllDeletion, "prevent-all-deletion", ""},
  )

  class DescribeAccountLimitsAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The maximum number of groups allowed for your account. The default is
    # 200 groups per Region.
    member max_number_of_auto_scaling_groups : ::Int32, "MaxNumberOfAutoScalingGroups",
      xml_read: {name: "MaxNumberOfAutoScalingGroups", kind: :read_i32}

    # The maximum number of launch configurations allowed for your account.
    # The default is 200 launch configurations per Region.
    member max_number_of_launch_configurations : ::Int32, "MaxNumberOfLaunchConfigurations",
      xml_read: {name: "MaxNumberOfLaunchConfigurations", kind: :read_i32}

    # The current number of groups for your account.
    member number_of_auto_scaling_groups : ::Int32, "NumberOfAutoScalingGroups",
      xml_read: {name: "NumberOfAutoScalingGroups", kind: :read_i32}

    # The current number of launch configurations for your account.
    member number_of_launch_configurations : ::Int32, "NumberOfLaunchConfigurations",
      xml_read: {name: "NumberOfLaunchConfigurations", kind: :read_i32}

    define_shape_methods
  end

  class DescribeAccountSettingsAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the account settings.
    member settings : ::Array(AWS::AutoScaling::AccountSetting), "Settings",
      xml_read: {name: "Settings", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is `null` when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeAccountSettingsType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the account setting to describe. If you omit this
    # parameter, all account settings are described.
    member name : ::String, "Name",
      query: {key: "Name", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `50` and the maximum value is `100`.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeAdjustmentTypesAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The policy adjustment types.
    member adjustment_types : ::Array(AWS::AutoScaling::AdjustmentType), "AdjustmentTypes",
      xml_read: {name: "AdjustmentTypes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeAutoScalingInstancesType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The IDs of the instances. If you omit this property, all Auto Scaling
    # instances are described. If you specify an ID that does not exist, it
    # is ignored with no error.
    #
    # Array Members: Maximum number of 50 items.
    member instance_ids : ::Array(::String), "InstanceIds",
      query: {key: "InstanceIds", kind: :list}

    # Specifies whether to include managed Auto Scaling instances in the
    # response. When set to `true` (default), the response includes managed
    # Auto Scaling instances.
    member include_managed_resources : ::Bool, "IncludeManagedResources",
      query: {key: "IncludeManagedResources", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `50` and the maximum value is `50`.
    #
    # A response can contain fewer items than the value specified by
    # `MaxRecords`, even when more items are available. To retrieve the
    # additional items, use the `NextToken` value in a subsequent call
    # rather than relying on the number of items in the response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class DescribeAutoScalingNotificationTypesAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The notification types.
    member auto_scaling_notification_types : ::Array(::String), "AutoScalingNotificationTypes",
      xml_read: {name: "AutoScalingNotificationTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  class DescribeInstanceRefreshesAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance refreshes for the specified group, sorted by creation
    # timestamp in descending order.
    member instance_refreshes : ::Array(AWS::AutoScaling::InstanceRefresh), "InstanceRefreshes",
      xml_read: {name: "InstanceRefreshes", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeInstanceRefreshesType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # One or more instance refresh IDs.
    member instance_refresh_ids : ::Array(::String), "InstanceRefreshIds",
      query: {key: "InstanceRefreshIds", kind: :list}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `50` and the maximum value is `100`.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeLifecycleHookTypesAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The lifecycle hook types.
    member lifecycle_hook_types : ::Array(::String), "LifecycleHookTypes",
      xml_read: {name: "LifecycleHookTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  class DescribeLifecycleHooksAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The lifecycle hooks for the specified group.
    member lifecycle_hooks : ::Array(AWS::AutoScaling::LifecycleHook), "LifecycleHooks",
      xml_read: {name: "LifecycleHooks", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeLifecycleHooksType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The names of one or more lifecycle hooks. If you omit this property,
    # all lifecycle hooks are described.
    member lifecycle_hook_names : ::Array(::String), "LifecycleHookNames",
      query: {key: "LifecycleHookNames", kind: :list}

    define_shape_methods
  end

  class DescribeLoadBalancerTargetGroupsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `100` and the maximum value is `100`.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeLoadBalancerTargetGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the target groups.
    member load_balancer_target_groups : ::Array(AWS::AutoScaling::LoadBalancerTargetGroupState), "LoadBalancerTargetGroups",
      xml_read: {name: "LoadBalancerTargetGroups", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeLoadBalancersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `100` and the maximum value is `100`.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeLoadBalancersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The load balancers.
    member load_balancers : ::Array(AWS::AutoScaling::LoadBalancerState), "LoadBalancers",
      xml_read: {name: "LoadBalancers", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeMetricCollectionTypesAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The metrics.
    member metrics : ::Array(AWS::AutoScaling::MetricCollectionType), "Metrics",
      xml_read: {name: "Metrics", kind: :list, elem: :struct}

    # The granularities for the metrics.
    member granularities : ::Array(AWS::AutoScaling::MetricGranularityType), "Granularities",
      xml_read: {name: "Granularities", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeNotificationConfigurationsAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The notification configurations.
    member notification_configurations : ::Array(AWS::AutoScaling::NotificationConfiguration), "NotificationConfigurations", required: true,
      xml_read: {name: "NotificationConfigurations", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeNotificationConfigurationsType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Auto Scaling group.
    member auto_scaling_group_names : ::Array(::String), "AutoScalingGroupNames",
      query: {key: "AutoScalingGroupNames", kind: :list}

    # Specifies whether to include notification configurations for managed
    # Auto Scaling groups in the response. When set to `true` (default), the
    # response includes notification configurations for managed Auto Scaling
    # groups.
    member include_managed_resources : ::Bool, "IncludeManagedResources",
      query: {key: "IncludeManagedResources", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `50` and the maximum value is `100`.
    #
    # A response can contain fewer items than the value specified by
    # `MaxRecords`, even when more items are available. To retrieve the
    # additional items, use the `NextToken` value in a subsequent call
    # rather than relying on the number of items in the response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribePoliciesType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The names of one or more policies. If you omit this property, all
    # policies are described. If a group name is provided, the results are
    # limited to that group. If you specify an unknown policy name, it is
    # ignored with no error.
    #
    # Array Members: Maximum number of 50 items.
    member policy_names : ::Array(::String), "PolicyNames",
      query: {key: "PolicyNames", kind: :list}

    # One or more policy types. The valid values are `SimpleScaling`,
    # `StepScaling`, `TargetTrackingScaling`, and `PredictiveScaling`.
    member policy_types : ::Array(::String), "PolicyTypes",
      query: {key: "PolicyTypes", kind: :list}

    # Specifies whether to include scaling policies for managed Auto Scaling
    # groups in the response. When set to `true` (default), the response
    # includes scaling policies for managed Auto Scaling groups.
    member include_managed_resources : ::Bool, "IncludeManagedResources",
      query: {key: "IncludeManagedResources", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to be returned with each call. The default
    # value is `50` and the maximum value is `100`.
    #
    # A response can contain fewer items than the value specified by
    # `MaxRecords`, even when more items are available. To retrieve the
    # additional items, use the `NextToken` value in a subsequent call
    # rather than relying on the number of items in the response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeScalingActivitiesType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The activity IDs of the desired scaling activities. If unknown
    # activity IDs are requested, they are ignored with no error. Only
    # activities started within the last six weeks can be returned
    # regardless of the activity IDs specified. If other filters are
    # specified with the request, only results matching all filter criteria
    # can be returned.
    #
    # Array Members: Maximum number of 50 IDs.
    member activity_ids : ::Array(::String), "ActivityIds",
      query: {key: "ActivityIds", kind: :list}

    # The name of the Auto Scaling group.
    #
    # **Important:**
    #
    # Omitting this property performs an account-wide operation, which can
    # result in slower or timed-out requests.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # Indicates whether to include scaling activity from deleted Auto
    # Scaling groups.
    member include_deleted_groups : ::Bool, "IncludeDeletedGroups",
      query: {key: "IncludeDeletedGroups", kind: :scalar}

    # Specifies whether to include scaling activities for managed Auto
    # Scaling groups in the response. When set to `true` (default), the
    # response includes scaling activities for managed Auto Scaling groups.
    member include_managed_resources : ::Bool, "IncludeManagedResources",
      query: {key: "IncludeManagedResources", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `100` and the maximum value is `100`.
    #
    # A response can contain fewer items than the value specified by
    # `MaxRecords`, even when more items are available. To retrieve the
    # additional items, use the `NextToken` value in a subsequent call
    # rather than relying on the number of items in the response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # One or more filters to limit the results based on specific criteria.
    # The following filters are supported:
    #
    # - `StartTimeLowerBound` - The earliest scaling activities to return
    #   based on the activity start time. Scaling activities with a start
    #   time earlier than this value are not included in the results. Only
    #   activities started within the last six weeks can be returned
    #   regardless of the value specified.
    # - `StartTimeUpperBound` - The latest scaling activities to return
    #   based on the activity start time. Scaling activities with a start
    #   time later than this value are not included in the results. Only
    #   activities started within the last six weeks can be returned
    #   regardless of the value specified.
    # - `Status` - The `StatusCode` value of the scaling activity. This
    #   filter can only be used in combination with the
    #   `AutoScalingGroupName` parameter. For valid `StatusCode` values, see
    #   [Activity](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_Activity.html)
    #   in the *Amazon EC2 Auto Scaling API Reference*.
    #
    # `StartTimeLowerBound` and `StartTimeUpperBound` accept ISO 8601
    # formatted timestamps. Timestamps without a timezone offset are assumed
    # to be UTC.
    #
    # - `2000-01-18T08:15:00Z`
    # - `2000-01-18T16:15:00+08:00`
    member filters : ::Array(AWS::AutoScaling::Filter), "Filters",
      query: {key: "Filters", kind: :list}

    define_shape_methods
  end

  class DescribeScheduledActionsType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The names of one or more scheduled actions. If you omit this property,
    # all scheduled actions are described. If you specify an unknown
    # scheduled action, it is ignored with no error.
    #
    # Array Members: Maximum number of 50 actions.
    member scheduled_action_names : ::Array(::String), "ScheduledActionNames",
      query: {key: "ScheduledActionNames", kind: :list}

    # The earliest scheduled start time to return. If scheduled action names
    # are provided, this property is ignored.
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The latest scheduled start time to return. If scheduled action names
    # are provided, this property is ignored.
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # Specifies whether to include scheduled actions for managed Auto
    # Scaling groups in the response. When set to `true` (default), the
    # response includes scheduled actions for managed Auto Scaling groups.
    member include_managed_resources : ::Bool, "IncludeManagedResources",
      query: {key: "IncludeManagedResources", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `50` and the maximum value is `100`.
    #
    # A response can contain fewer items than the value specified by
    # `MaxRecords`, even when more items are available. To retrieve the
    # additional items, use the `NextToken` value in a subsequent call
    # rather than relying on the number of items in the response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeTagsType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # One or more filters to scope the tags to return. The maximum number of
    # filters per filter type (for example, `auto-scaling-group`) is 1000.
    member filters : ::Array(AWS::AutoScaling::Filter), "Filters",
      query: {key: "Filters", kind: :list}

    # Specifies whether to include tags for managed Auto Scaling groups in
    # the response. When set to `true` (default), the response includes tags
    # for managed Auto Scaling groups.
    member include_managed_resources : ::Bool, "IncludeManagedResources",
      query: {key: "IncludeManagedResources", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `50` and the maximum value is `100`.
    #
    # A response can contain fewer items than the value specified by
    # `MaxRecords`, even when more items are available. To retrieve the
    # additional items, use the `NextToken` value in a subsequent call
    # rather than relying on the number of items in the response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeTerminationPolicyTypesAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The termination policies supported by Amazon EC2 Auto Scaling:
    # `OldestInstance`, `OldestLaunchConfiguration`, `NewestInstance`,
    # `ClosestToNextInstanceHour`, `Default`, `OldestLaunchTemplate`, and
    # `AllocationStrategy`.
    member termination_policy_types : ::Array(::String), "TerminationPolicyTypes",
      xml_read: {name: "TerminationPolicyTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  class DescribeTrafficSourcesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The traffic source type that you want to describe.
    #
    # The following lists the valid values:
    #
    # - `elb` if the traffic source is a Classic Load Balancer.
    # - `elbv2` if the traffic source is a Application Load Balancer,
    #   Gateway Load Balancer, or Network Load Balancer.
    # - `vpc-lattice` if the traffic source is VPC Lattice.
    member traffic_source_type : ::String, "TrafficSourceType",
      query: {key: "TrafficSourceType", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The maximum
    # value is `50`.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeTrafficSourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the traffic sources.
    member traffic_sources : ::Array(AWS::AutoScaling::TrafficSourceState), "TrafficSources",
      xml_read: {name: "TrafficSources", kind: :list, elem: :struct}

    # This string indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeWarmPoolAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The warm pool configuration details.
    member warm_pool_configuration : AWS::AutoScaling::WarmPoolConfiguration, "WarmPoolConfiguration",
      xml_read: {name: "WarmPoolConfiguration", kind: :struct}

    # The instances that are currently in the warm pool.
    member instances : ::Array(AWS::AutoScaling::Instance), "Instances",
      xml_read: {name: "Instances", kind: :list, elem: :struct}

    # This string indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeWarmPoolType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The maximum number of instances to return with this call. The maximum
    # value is `50`.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # The token for the next set of instances to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # Describes the desired configuration for an instance refresh.
  #
  # If you specify a desired configuration, you must specify either a
  # `LaunchTemplate` or a `MixedInstancesPolicy`.
  class DesiredConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Describes the launch template and the version of the launch template
    # that Amazon EC2 Auto Scaling uses to launch Amazon EC2 instances. For
    # more information about launch templates, see [Launch
    # templates](https://docs.aws.amazon.com/autoscaling/ec2/userguide/launch-templates.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member launch_template : AWS::AutoScaling::LaunchTemplateSpecification, "LaunchTemplate",
      query: {key: "LaunchTemplate", kind: :nested},
      xml_read: {name: "LaunchTemplate", kind: :struct}

    # Use this structure to launch multiple instance types and configure how
    # capacity is distributed across On-Demand, Spot, and supported Capacity
    # Reservation types within a single Auto Scaling group.
    #
    # A mixed instances policy contains information that Amazon EC2 Auto
    # Scaling can use to launch instances, prioritize capacity types, and
    # help optimize your costs. For more information, see [Auto Scaling
    # groups with multiple instance types and purchase
    # options](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-mixed-instances-groups.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member mixed_instances_policy : AWS::AutoScaling::MixedInstancesPolicy, "MixedInstancesPolicy",
      query: {key: "MixedInstancesPolicy", kind: :nested},
      xml_read: {name: "MixedInstancesPolicy", kind: :struct}

    define_shape_methods
  end

  class DetachInstancesAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The activities related to detaching the instances from the Auto
    # Scaling group.
    member activities : ::Array(AWS::AutoScaling::Activity), "Activities",
      xml_read: {name: "Activities", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DetachInstancesQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The IDs of the instances. You can specify up to 20 instances.
    member instance_ids : ::Array(::String), "InstanceIds",
      query: {key: "InstanceIds", kind: :list}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # Indicates whether the Auto Scaling group decrements the desired
    # capacity value by the number of instances detached.
    member should_decrement_desired_capacity : ::Bool, "ShouldDecrementDesiredCapacity", required: true,
      query: {key: "ShouldDecrementDesiredCapacity", kind: :scalar}

    define_shape_methods
  end

  class DetachLoadBalancerTargetGroupsResultType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DetachLoadBalancerTargetGroupsType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Names (ARN) of the target groups. You can specify
    # up to 10 target groups.
    member target_group_ar_ns : ::Array(::String), "TargetGroupARNs", required: true,
      query: {key: "TargetGroupARNs", kind: :list}

    define_shape_methods
  end

  class DetachLoadBalancersResultType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DetachLoadBalancersType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The names of the load balancers. You can specify up to 10 load
    # balancers.
    member load_balancer_names : ::Array(::String), "LoadBalancerNames", required: true,
      query: {key: "LoadBalancerNames", kind: :list}

    define_shape_methods
  end

  class DetachTrafficSourcesResultType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DetachTrafficSourcesType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The unique identifiers of one or more traffic sources. You can specify
    # up to 10 traffic sources.
    member traffic_sources : ::Array(AWS::AutoScaling::TrafficSourceIdentifier), "TrafficSources", required: true,
      query: {key: "TrafficSources", kind: :list}

    define_shape_methods
  end

  class DisableMetricsCollectionQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # Identifies the metrics to disable.
    #
    # You can specify one or more of the following metrics:
    #
    # - `GroupMinSize`
    # - `GroupMaxSize`
    # - `GroupDesiredCapacity`
    # - `GroupInServiceInstances`
    # - `GroupPendingInstances`
    # - `GroupStandbyInstances`
    # - `GroupTerminatingInstances`
    # - `GroupTotalInstances`
    # - `GroupInServiceCapacity`
    # - `GroupPendingCapacity`
    # - `GroupStandbyCapacity`
    # - `GroupTerminatingCapacity`
    # - `GroupTotalCapacity`
    # - `WarmPoolDesiredCapacity`
    # - `WarmPoolWarmedCapacity`
    # - `WarmPoolPendingCapacity`
    # - `WarmPoolTerminatingCapacity`
    # - `WarmPoolTotalCapacity`
    # - `GroupAndWarmPoolDesiredCapacity`
    # - `GroupAndWarmPoolTotalCapacity`
    #
    # If you omit this property, all metrics are disabled.
    #
    # For more information, see [Amazon CloudWatch metrics for Amazon EC2
    # Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-metrics.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member metrics : ::Array(::String), "Metrics",
      query: {key: "Metrics", kind: :list}

    define_shape_methods
  end

  # Use this structure to specify the capacity types that Amazon EC2 Auto
  # Scaling prioritizes when it launches instances.
  class DistributionSegment
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The capacity types to prioritize, in order. Amazon EC2 Auto Scaling
    # attempts to launch instances in the priority order of the capacity
    # types, and within each capacity type, in the order of instance types
    # listed in your launch template `Overrides`.
    #
    # The following lists the valid values:
    #
    # on-demand-capacity-reservation
    #
    # On-Demand Capacity Reservations.
    #
    # capacity-block
    #
    # Capacity Blocks.
    #
    # interruptible-capacity-reservation
    #
    # Interruptible Capacity Reservations.
    #
    # on-demand
    #
    # On-Demand capacity. Include this value to allow the group to fall back
    # to On-Demand capacity when the preceding capacity types are
    # unavailable.
    member target_capacity_types : ::Array((AWS::AutoScaling::TargetCapacityType | ::String)), "TargetCapacityTypes",
      query: {key: "TargetCapacityTypes", kind: :list},
      xml_read: {name: "TargetCapacityTypes", kind: :list, elem: :enum}

    define_shape_methods
  end

  # Describes information used to set up an Amazon EBS volume specified in a
  # block device mapping.
  class Ebs
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The snapshot ID of the volume to use.
    #
    # You must specify either a `VolumeSize` or a `SnapshotId`.
    member snapshot_id : ::String, "SnapshotId",
      query: {key: "SnapshotId", kind: :scalar},
      xml_read: {name: "SnapshotId", kind: :read_text}

    # The volume size, in GiBs. The following are the supported volumes
    # sizes for each volume type:
    #
    # - `gp2` and `gp3`: 1-16,384
    # - `io1`: 4-16,384
    # - `st1` and `sc1`: 125-16,384
    # - `standard`: 1-1,024
    #
    # You must specify either a `SnapshotId` or a `VolumeSize`. If you
    # specify both `SnapshotId` and `VolumeSize`, the volume size must be
    # equal or greater than the size of the snapshot.
    member volume_size : ::Int32, "VolumeSize",
      query: {key: "VolumeSize", kind: :scalar},
      xml_read: {name: "VolumeSize", kind: :read_i32}

    # The volume type. For more information, see [Amazon EBS volume
    # types](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volume-types.html)
    # in the *Amazon EBS User Guide*.
    #
    # Valid values: `standard` | `io1` | `gp2` | `st1` | `sc1` | `gp3`
    member volume_type : ::String, "VolumeType",
      query: {key: "VolumeType", kind: :scalar},
      xml_read: {name: "VolumeType", kind: :read_text}

    # Indicates whether the volume is deleted on instance termination. For
    # Amazon EC2 Auto Scaling, the default value is `true`.
    member delete_on_termination : ::Bool, "DeleteOnTermination",
      query: {key: "DeleteOnTermination", kind: :scalar},
      xml_read: {name: "DeleteOnTermination", kind: :read_bool}

    # The number of input/output (I/O) operations per second (IOPS) to
    # provision for the volume. For `gp3` and `io1` volumes, this represents
    # the number of IOPS that are provisioned for the volume. For `gp2`
    # volumes, this represents the baseline performance of the volume and
    # the rate at which the volume accumulates I/O credits for bursting.
    #
    # The following are the supported values for each volume type:
    #
    # - `gp3`: 3,000-16,000 IOPS
    # - `io1`: 100-64,000 IOPS
    #
    # For `io1` volumes, we guarantee 64,000 IOPS only for [Instances built
    # on the Amazon Web Services Nitro
    # System](https://docs.aws.amazon.com/ec2/latest/instancetypes/ec2-nitro-instances.html).
    # Other instance families guarantee performance up to 32,000 IOPS.
    #
    # `Iops` is supported when the volume type is `gp3` or `io1` and
    # required only when the volume type is `io1`. (Not used with
    # `standard`, `gp2`, `st1`, or `sc1` volumes.)
    member iops : ::Int32, "Iops",
      query: {key: "Iops", kind: :scalar},
      xml_read: {name: "Iops", kind: :read_i32}

    # Specifies whether the volume should be encrypted. Encrypted EBS
    # volumes can only be attached to instances that support Amazon EBS
    # encryption. For more information, see [Requirements for Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption-requirements.html)
    # in the *Amazon EBS User Guide*. If your AMI uses encrypted volumes,
    # you can also only launch it on supported instance types.
    #
    # **Note:**
    #
    # If you are creating a volume from a snapshot, you cannot create an
    # unencrypted volume from an encrypted snapshot. Also, you cannot
    # specify a KMS key ID when using a launch configuration.
    #
    # If you enable encryption by default, the EBS volumes that you create
    # are always encrypted, either using the Amazon Web Services managed KMS
    # key or a customer-managed KMS key, regardless of whether the snapshot
    # was encrypted.
    #
    # For more information, see [Use Amazon Web Services KMS keys to encrypt
    # Amazon EBS
    # volumes](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-data-protection.html#encryption)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member encrypted : ::Bool, "Encrypted",
      query: {key: "Encrypted", kind: :scalar},
      xml_read: {name: "Encrypted", kind: :read_bool}

    # The throughput (MiBps) to provision for a `gp3` volume.
    member throughput : ::Int32, "Throughput",
      query: {key: "Throughput", kind: :scalar},
      xml_read: {name: "Throughput", kind: :read_i32}

    define_shape_methods
  end

  class EnableMetricsCollectionQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # Identifies the metrics to enable.
    #
    # You can specify one or more of the following metrics:
    #
    # - `GroupMinSize`
    # - `GroupMaxSize`
    # - `GroupDesiredCapacity`
    # - `GroupInServiceInstances`
    # - `GroupPendingInstances`
    # - `GroupStandbyInstances`
    # - `GroupTerminatingInstances`
    # - `GroupTotalInstances`
    # - `GroupInServiceCapacity`
    # - `GroupPendingCapacity`
    # - `GroupStandbyCapacity`
    # - `GroupTerminatingCapacity`
    # - `GroupTotalCapacity`
    # - `WarmPoolDesiredCapacity`
    # - `WarmPoolWarmedCapacity`
    # - `WarmPoolPendingCapacity`
    # - `WarmPoolTerminatingCapacity`
    # - `WarmPoolTotalCapacity`
    # - `GroupAndWarmPoolDesiredCapacity`
    # - `GroupAndWarmPoolTotalCapacity`
    #
    # If you specify `Granularity` and don't specify any metrics, all
    # metrics are enabled.
    #
    # For more information, see [Amazon CloudWatch metrics for Amazon EC2
    # Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-metrics.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member metrics : ::Array(::String), "Metrics",
      query: {key: "Metrics", kind: :list}

    # **Required.**
    # The frequency at which Amazon EC2 Auto Scaling sends aggregated data
    # to CloudWatch. The only valid value is `1Minute`.
    member granularity : ::String, "Granularity", required: true,
      query: {key: "Granularity", kind: :scalar}

    define_shape_methods
  end

  # Describes an enabled Auto Scaling group metric.
  class EnabledMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # One of the following metrics:
    #
    # - `GroupMinSize`
    # - `GroupMaxSize`
    # - `GroupDesiredCapacity`
    # - `GroupInServiceInstances`
    # - `GroupPendingInstances`
    # - `GroupStandbyInstances`
    # - `GroupTerminatingInstances`
    # - `GroupTotalInstances`
    # - `GroupInServiceCapacity`
    # - `GroupPendingCapacity`
    # - `GroupStandbyCapacity`
    # - `GroupTerminatingCapacity`
    # - `GroupTotalCapacity`
    # - `WarmPoolDesiredCapacity`
    # - `WarmPoolWarmedCapacity`
    # - `WarmPoolPendingCapacity`
    # - `WarmPoolTerminatingCapacity`
    # - `WarmPoolTotalCapacity`
    # - `GroupAndWarmPoolDesiredCapacity`
    # - `GroupAndWarmPoolTotalCapacity`
    #
    # For more information, see [Amazon CloudWatch metrics for Amazon EC2
    # Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-metrics.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member metric : ::String, "Metric",
      xml_read: {name: "Metric", kind: :read_text}

    # The granularity of the metric. The only valid value is `1Minute`.
    member granularity : ::String, "Granularity",
      xml_read: {name: "Granularity", kind: :read_text}

    define_shape_methods
  end

  class EnterStandbyAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The activities related to moving instances into `Standby` mode.
    member activities : ::Array(AWS::AutoScaling::Activity), "Activities",
      xml_read: {name: "Activities", kind: :list, elem: :struct}

    define_shape_methods
  end

  class EnterStandbyQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The IDs of the instances. You can specify up to 20 instances.
    member instance_ids : ::Array(::String), "InstanceIds",
      query: {key: "InstanceIds", kind: :list}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # Indicates whether to decrement the desired capacity of the Auto
    # Scaling group by the number of instances moved to `Standby` mode.
    member should_decrement_desired_capacity : ::Bool, "ShouldDecrementDesiredCapacity", required: true,
      query: {key: "ShouldDecrementDesiredCapacity", kind: :scalar}

    define_shape_methods
  end

  class ExecutePolicyType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The name or ARN of the policy.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # Indicates whether Amazon EC2 Auto Scaling waits for the cooldown
    # period to complete before executing the policy.
    #
    # Valid only if the policy type is `SimpleScaling`. For more
    # information, see [Scaling cooldowns for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-cooldowns.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member honor_cooldown : ::Bool, "HonorCooldown",
      query: {key: "HonorCooldown", kind: :scalar}

    # The metric value to compare to `BreachThreshold`. This enables you to
    # execute a policy of type `StepScaling` and determine which step
    # adjustment to use. For example, if the breach threshold is 50 and you
    # want to use a step adjustment with a lower bound of 0 and an upper
    # bound of 10, you can set the metric value to 59.
    #
    # If you specify a metric value that doesn't correspond to a step
    # adjustment for the policy, the call returns an error.
    #
    # Required if the policy type is `StepScaling` and not supported
    # otherwise.
    member metric_value : ::Float64, "MetricValue",
      query: {key: "MetricValue", kind: :scalar}

    # The breach threshold for the alarm.
    #
    # Required if the policy type is `StepScaling` and not supported
    # otherwise.
    member breach_threshold : ::Float64, "BreachThreshold",
      query: {key: "BreachThreshold", kind: :scalar}

    define_shape_methods
  end

  class ExitStandbyAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The activities related to moving instances out of `Standby` mode.
    member activities : ::Array(AWS::AutoScaling::Activity), "Activities",
      xml_read: {name: "Activities", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ExitStandbyQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The IDs of the instances. You can specify up to 20 instances.
    member instance_ids : ::Array(::String), "InstanceIds",
      query: {key: "InstanceIds", kind: :list}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    define_shape_methods
  end

  # Describes a scheduled action that could not be created, updated, or
  # deleted.
  class FailedScheduledUpdateGroupActionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the scheduled action.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true,
      xml_read: {name: "ScheduledActionName", kind: :read_text}

    # The error code.
    member error_code : ::String, "ErrorCode",
      xml_read: {name: "ErrorCode", kind: :read_text}

    # The error message accompanying the error code.
    member error_message : ::String, "ErrorMessage",
      xml_read: {name: "ErrorMessage", kind: :read_text}

    define_shape_methods
  end

  # Describes a filter that is used to return a more specific list of
  # results from a describe operation.
  #
  # If you specify multiple filters, the filters are automatically logically
  # joined with an `AND`, and the request returns only the results that
  # match all of the specified filters.
  #
  # For more information, see [Tag Auto Scaling groups and
  # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-tagging.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class Filter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the filter.
    #
    # The valid values for `Name` depend on which API operation you're using
    # with the filter.
    #
    # **[DescribeAutoScalingGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeAutoScalingGroups.html)**
    #
    # Valid values for `Name` include the following:
    #
    # - `tag-key` - Accepts tag keys. The results only include information
    #   about the Auto Scaling groups associated with these tag keys.
    # - `tag-value` - Accepts tag values. The results only include
    #   information about the Auto Scaling groups associated with these tag
    #   values.
    # - `tag:` - Accepts the key/value combination of the tag. Use the tag
    #   key in the filter name and the tag value as the filter value. The
    #   results only include information about the Auto Scaling groups
    #   associated with the specified key/value combination.
    #
    # **[DescribeTags](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeTags.html)**
    #
    # Valid values for `Name` include the following:
    #
    # - `auto-scaling-group` - Accepts the names of Auto Scaling groups. The
    #   results only include information about the tags associated with
    #   these Auto Scaling groups.
    # - `key` - Accepts tag keys. The results only include information about
    #   the tags associated with these tag keys.
    # - `value` - Accepts tag values. The results only include information
    #   about the tags associated with these tag values.
    # - `propagate-at-launch` - Accepts a Boolean value, which specifies
    #   whether tags propagate to instances at launch. The results only
    #   include information about the tags associated with the specified
    #   Boolean value.
    #
    # **[DescribeScalingActivities](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeScalingActivities.html)**
    #
    # Valid values for `Name` include the following:
    #
    # - `StartTimeLowerBound` - The earliest scaling activities to return
    #   based on the activity start time. Scaling activities with a start
    #   time earlier than this value are not included in the results. Only
    #   activities started within the last six weeks can be returned
    #   regardless of the value specified.
    # - `StartTimeUpperBound` - The latest scaling activities to return
    #   based on the activity start time. Scaling activities with a start
    #   time later than this value are not included in the results. Only
    #   activities started within the last six weeks can be returned
    #   regardless of the value specified.
    # - `Status` - The `StatusCode` value of the scaling activity. This
    #   filter can only be used in combination with the
    #   `AutoScalingGroupName` parameter. For valid `StatusCode` values, see
    #   [Activity](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_Activity.html)
    #   in the *Amazon EC2 Auto Scaling API Reference*.
    #
    # `StartTimeLowerBound` and `StartTimeUpperBound` accept ISO 8601
    # formatted timestamps. Timestamps without a timezone offset are assumed
    # to be UTC.
    #
    # - `2000-01-18T08:15:00Z`
    # - `2000-01-18T16:15:00+08:00`
    member name : ::String, "Name",
      query: {key: "Name", kind: :scalar}

    # One or more filter values. Filter values are case-sensitive.
    #
    # If you specify multiple values for a filter, the values are
    # automatically logically joined with an `OR`, and the request returns
    # all results that match any of the specified values.
    #
    # **DescribeAutoScalingGroups example:** Specify "tag:environment" for
    # the filter name and "production,development" for the filter values to
    # find Auto Scaling groups with the tag "environment=production" or
    # "environment=development".
    #
    # **DescribeScalingActivities example:** Specify "Status" for the filter
    # name and "Successful,Failed" for the filter values to find scaling
    # activities with a status of either "Successful" or "Failed".
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list}

    define_shape_methods
  end

  class GetPredictiveScalingForecastAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The load forecast.
    member load_forecast : ::Array(AWS::AutoScaling::LoadForecast), "LoadForecast", required: true,
      xml_read: {name: "LoadForecast", kind: :list, elem: :struct}

    # **Required.**
    # The capacity forecast.
    member capacity_forecast : AWS::AutoScaling::CapacityForecast, "CapacityForecast", required: true,
      xml_read: {name: "CapacityForecast", kind: :struct}

    # **Required.**
    # The time the forecast was made.
    member update_time : ::Time, "UpdateTime", required: true,
      xml_read: {name: "UpdateTime", kind: :read_time}

    define_shape_methods
  end

  class GetPredictiveScalingForecastType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # **Required.**
    # The inclusive start time of the time range for the forecast data to
    # get. At most, the date and time can be one year before the current
    # date and time.
    member start_time : ::Time, "StartTime", required: true,
      query: {key: "StartTime", kind: :scalar}

    # **Required.**
    # The exclusive end time of the time range for the forecast data to get.
    # The maximum time duration between the start and end time is 30 days.
    #
    # Although this parameter can accept a date and time that is more than
    # two days in the future, the availability of forecast data has limits.
    # Amazon EC2 Auto Scaling only issues forecasts for periods of two days
    # in advance.
    member end_time : ::Time, "EndTime", required: true,
      query: {key: "EndTime", kind: :scalar}

    define_shape_methods
  end

  # The service is currently processing another request with the same client
  # token. Retry the request with the same client token—the in-flight
  # operation will complete and return its result.
  class IdempotentCallInProgressFault < ServiceError
    query_error
  end

  # Indicates that the parameters in the current request do not match the
  # parameters from a previous request with the same client token within the
  # idempotency window.
  class IdempotentParameterMismatchError < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::ImpairedZoneHealthCheckBehavior, ImpairedZoneHealthCheckBehavior,
    {ReplaceUnhealthy, "ReplaceUnhealthy", ""},
    {IgnoreUnhealthy, "IgnoreUnhealthy", ""},
  )

  # Describes an EC2 instance.
  class Instance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID of the instance.
    member instance_id : ::String, "InstanceId", required: true,
      xml_read: {name: "InstanceId", kind: :read_text}

    # The instance type of the EC2 instance.
    member instance_type : ::String, "InstanceType",
      xml_read: {name: "InstanceType", kind: :read_text}

    # **Required.**
    # The Availability Zone in which the instance is running.
    member availability_zone : ::String, "AvailabilityZone", required: true,
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The Availability Zone ID where the instance was launched.
    member availability_zone_id : ::String, "AvailabilityZoneId",
      xml_read: {name: "AvailabilityZoneId", kind: :read_text}

    # **Required.**
    # A description of the current lifecycle state. The `Quarantined` state
    # is not used. For more information, see [Amazon EC2 Auto Scaling
    # instance
    # lifecycle](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-lifecycle.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member lifecycle_state : (AWS::AutoScaling::LifecycleState | ::String), "LifecycleState", required: true,
      xml_read: {name: "LifecycleState", kind: :enum}

    # **Required.**
    # The last reported health status of the instance. `Healthy` means that
    # the instance is healthy and should remain in service. `Unhealthy`
    # means that the instance is unhealthy and that Amazon EC2 Auto Scaling
    # should terminate and replace it.
    member health_status : ::String, "HealthStatus", required: true,
      xml_read: {name: "HealthStatus", kind: :read_text}

    # The launch configuration associated with the instance.
    member launch_configuration_name : ::String, "LaunchConfigurationName",
      xml_read: {name: "LaunchConfigurationName", kind: :read_text}

    # The launch template for the instance.
    member launch_template : AWS::AutoScaling::LaunchTemplateSpecification, "LaunchTemplate",
      xml_read: {name: "LaunchTemplate", kind: :struct}

    # The ID of the Amazon Machine Image (AMI) used for the instance's
    # current root volume. This value reflects the most recent AMI applied
    # to the instance, including updates made through root volume
    # replacement operations.
    #
    # This field appears for:
    #
    # - Instances with root volume replacements through Instance Refresh
    # - Instances launched with AMI overrides
    #
    # This field won't appear for:
    #
    # - Existing instances launched from Launch Templates without overrides
    # - Existing instances that didn’t have their root volume replaced
    #   through Instance Refresh
    member image_id : ::String, "ImageId",
      xml_read: {name: "ImageId", kind: :read_text}

    # **Required.**
    # Indicates whether the instance is protected from termination by Amazon
    # EC2 Auto Scaling when scaling in.
    member protected_from_scale_in : ::Bool, "ProtectedFromScaleIn", required: true,
      xml_read: {name: "ProtectedFromScaleIn", kind: :read_bool}

    # The number of capacity units contributed by the instance based on its
    # instance type.
    #
    # Valid Range: Minimum value of 1. Maximum value of 999.
    member weighted_capacity : ::String, "WeightedCapacity",
      xml_read: {name: "WeightedCapacity", kind: :read_text}

    define_shape_methods
  end

  # Contains details about a collection of instances launched in the Auto
  # Scaling group.
  class InstanceCollection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance type of the launched instances.
    member instance_type : ::String, "InstanceType",
      xml_read: {name: "InstanceType", kind: :read_text}

    # The market type for the instances (On-Demand or Spot).
    member market_type : ::String, "MarketType",
      xml_read: {name: "MarketType", kind: :read_text}

    # The ID of the subnet where the instances were launched.
    member subnet_id : ::String, "SubnetId",
      xml_read: {name: "SubnetId", kind: :read_text}

    # The Availability Zone where the instances were launched.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The Availability Zone ID where the instances in this collection were
    # launched.
    member availability_zone_id : ::String, "AvailabilityZoneId",
      xml_read: {name: "AvailabilityZoneId", kind: :read_text}

    # A list of instance IDs for the successfully launched instances.
    member instance_ids : ::Array(::String), "InstanceIds",
      xml_read: {name: "InstanceIds", kind: :list, elem: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::InstanceGeneration, InstanceGeneration,
    {Current, "current", ""},
    {Previous, "previous", ""},
  )

  # The instance lifecycle policy for the Auto Scaling group. This policy
  # controls instance behavior when an instance transitions through its
  # lifecycle states. Configure retention triggers to specify when instances
  # should move to a `Retained` state instead of automatic termination.
  #
  # For more information, see [Control instance retention with instance
  # lifecycle
  # policies](https://docs.aws.amazon.com/autoscaling/ec2/userguide/instance-lifecycle-policy.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class InstanceLifecyclePolicy
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the conditions that trigger instance retention behavior.
    # These triggers determine when instances should move to a `Retained`
    # state instead of automatic termination. This allows you to maintain
    # control over instance management when lifecycles transition and
    # operations fail.
    member retention_triggers : AWS::AutoScaling::RetentionTriggers, "RetentionTriggers",
      query: {key: "RetentionTriggers", kind: :nested},
      xml_read: {name: "RetentionTriggers", kind: :struct}

    define_shape_methods
  end

  # Describes an instance maintenance policy.
  #
  # For more information, see [Set instance maintenance
  # policy](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-instance-maintenance-policy.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class InstanceMaintenancePolicy
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the lower threshold as a percentage of the desired capacity
    # of the Auto Scaling group. It represents the minimum percentage of the
    # group to keep in service, healthy, and ready to use to support your
    # workload when replacing instances. Value range is 0 to 100. To clear a
    # previously set value, specify a value of `-1`.
    member min_healthy_percentage : ::Int32, "MinHealthyPercentage",
      query: {key: "MinHealthyPercentage", kind: :scalar},
      xml_read: {name: "MinHealthyPercentage", kind: :read_i32}

    # Specifies the upper threshold as a percentage of the desired capacity
    # of the Auto Scaling group. It represents the maximum percentage of the
    # group that can be in service and healthy, or pending, to support your
    # workload when replacing instances. Value range is 100 to 200. To clear
    # a previously set value, specify a value of `-1`.
    #
    # Both `MinHealthyPercentage` and `MaxHealthyPercentage` must be
    # specified, and the difference between them cannot be greater than 100.
    # A large range increases the number of instances that can be replaced
    # at the same time.
    member max_healthy_percentage : ::Int32, "MaxHealthyPercentage",
      query: {key: "MaxHealthyPercentage", kind: :scalar},
      xml_read: {name: "MaxHealthyPercentage", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::InstanceMetadataEndpointState, InstanceMetadataEndpointState,
    {Disabled, "disabled", ""},
    {Enabled, "enabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::InstanceMetadataHttpTokensState, InstanceMetadataHttpTokensState,
    {Optional, "optional", ""},
    {Required, "required", ""},
  )

  # The metadata options for the instances. For more information, see
  # [Configure the instance metadata
  # options](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-launch-config.html#launch-configurations-imds)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class InstanceMetadataOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The state of token usage for your instance metadata requests. If the
    # parameter is not specified in the request, the default state is
    # `optional`.
    #
    # If the state is `optional`, you can choose to retrieve instance
    # metadata with or without a signed token header on your request. If you
    # retrieve the IAM role credentials without a token, the version 1.0
    # role credentials are returned. If you retrieve the IAM role
    # credentials using a valid signed token, the version 2.0 role
    # credentials are returned.
    #
    # If the state is `required`, you must send a signed token header with
    # any instance metadata retrieval requests. In this state, retrieving
    # the IAM role credentials always returns the version 2.0 credentials;
    # the version 1.0 credentials are not available.
    member http_tokens : (AWS::AutoScaling::InstanceMetadataHttpTokensState | ::String), "HttpTokens",
      query: {key: "HttpTokens", kind: :scalar},
      xml_read: {name: "HttpTokens", kind: :enum}

    # The desired HTTP PUT response hop limit for instance metadata
    # requests. The larger the number, the further instance metadata
    # requests can travel.
    #
    # Default: 1
    member http_put_response_hop_limit : ::Int32, "HttpPutResponseHopLimit",
      query: {key: "HttpPutResponseHopLimit", kind: :scalar},
      xml_read: {name: "HttpPutResponseHopLimit", kind: :read_i32}

    # This parameter enables or disables the HTTP metadata endpoint on your
    # instances. If the parameter is not specified, the default state is
    # `enabled`.
    #
    # **Note:**
    #
    # If you specify a value of `disabled`, you will not be able to access
    # your instance metadata.
    member http_endpoint : (AWS::AutoScaling::InstanceMetadataEndpointState | ::String), "HttpEndpoint",
      query: {key: "HttpEndpoint", kind: :scalar},
      xml_read: {name: "HttpEndpoint", kind: :enum}

    define_shape_methods
  end

  # Describes whether detailed monitoring is enabled for the Auto Scaling
  # instances.
  class InstanceMonitoring
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # If `true`, detailed monitoring is enabled. Otherwise, basic monitoring
    # is enabled.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    define_shape_methods
  end

  # Describes an instance refresh for an Auto Scaling group.
  class InstanceRefresh
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance refresh ID.
    member instance_refresh_id : ::String, "InstanceRefreshId",
      xml_read: {name: "InstanceRefreshId", kind: :read_text}

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # The current status for the instance refresh operation:
    #
    # - `Pending` - The request was created, but the instance refresh has
    #   not started.
    # - `InProgress` - An instance refresh is in progress.
    # - `Successful` - An instance refresh completed successfully.
    # - `Failed` - An instance refresh failed to complete. You can
    #   troubleshoot using the status reason and the scaling activities.
    # - `Cancelling` - An ongoing instance refresh is being cancelled.
    # - `Cancelled` - The instance refresh is cancelled.
    # - `RollbackInProgress` - An instance refresh is being rolled back.
    # - `RollbackFailed` - The rollback failed to complete. You can
    #   troubleshoot using the status reason and the scaling activities.
    # - `RollbackSuccessful` - The rollback completed successfully.
    # - `Baking` - Waiting the specified bake time after an instance refresh
    #   has finished updating instances.
    member status : (AWS::AutoScaling::InstanceRefreshStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The explanation for the specific status assigned to this operation.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The date and time at which the instance refresh began.
    member start_time : ::Time, "StartTime",
      xml_read: {name: "StartTime", kind: :read_time}

    # The date and time at which the instance refresh ended.
    member end_time : ::Time, "EndTime",
      xml_read: {name: "EndTime", kind: :read_time}

    # The percentage of the instance refresh that is complete. For each
    # instance replacement, Amazon EC2 Auto Scaling tracks the instance's
    # health status and warm-up time. When the instance's health status
    # changes to healthy and the specified warm-up time passes, the instance
    # is considered updated and is added to the percentage complete.
    #
    # **Note:**
    #
    # `PercentageComplete` does not include instances that are replaced
    # during a rollback. This value gradually goes back down to zero during
    # a rollback.
    member percentage_complete : ::Int32, "PercentageComplete",
      xml_read: {name: "PercentageComplete", kind: :read_i32}

    # The number of instances remaining to update before the instance
    # refresh is complete.
    #
    # **Note:**
    #
    # If you roll back the instance refresh, `InstancesToUpdate` shows you
    # the number of instances that were not yet updated by the instance
    # refresh. Therefore, these instances don't need to be replaced as part
    # of the rollback.
    member instances_to_update : ::Int32, "InstancesToUpdate",
      xml_read: {name: "InstancesToUpdate", kind: :read_i32}

    # Additional progress details for an Auto Scaling group that has a warm
    # pool.
    member progress_details : AWS::AutoScaling::InstanceRefreshProgressDetails, "ProgressDetails",
      xml_read: {name: "ProgressDetails", kind: :struct}

    # The preferences for an instance refresh.
    member preferences : AWS::AutoScaling::RefreshPreferences, "Preferences",
      xml_read: {name: "Preferences", kind: :struct}

    # Describes the desired configuration for the instance refresh.
    member desired_configuration : AWS::AutoScaling::DesiredConfiguration, "DesiredConfiguration",
      xml_read: {name: "DesiredConfiguration", kind: :struct}

    # The rollback details.
    member rollback_details : AWS::AutoScaling::RollbackDetails, "RollbackDetails",
      xml_read: {name: "RollbackDetails", kind: :struct}

    # The strategy to use for the instance refresh. This determines how
    # instances in the Auto Scaling group are updated. Default is Rolling.
    #
    # - `Rolling` – Terminates instances and launches replacements in
    #   batches
    # - `ReplaceRootVolume` – Updates instances by replacing only the root
    #   volume without terminating the instance
    member strategy : (AWS::AutoScaling::RefreshStrategy | ::String), "Strategy",
      xml_read: {name: "Strategy", kind: :enum}

    define_shape_methods
  end

  # The request failed because an active instance refresh already exists for
  # the specified Auto Scaling group.
  class InstanceRefreshInProgressFault < ServiceError
    query_error
  end

  # Reports progress on replacing instances that are in the Auto Scaling
  # group.
  class InstanceRefreshLivePoolProgress
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The percentage of instances in the Auto Scaling group that have been
    # replaced. For each instance replacement, Amazon EC2 Auto Scaling
    # tracks the instance's health status and warm-up time. When the
    # instance's health status changes to healthy and the specified warm-up
    # time passes, the instance is considered updated and is added to the
    # percentage complete.
    member percentage_complete : ::Int32, "PercentageComplete",
      xml_read: {name: "PercentageComplete", kind: :read_i32}

    # The number of instances remaining to update.
    member instances_to_update : ::Int32, "InstancesToUpdate",
      xml_read: {name: "InstancesToUpdate", kind: :read_i32}

    define_shape_methods
  end

  # Reports progress on replacing instances in an Auto Scaling group that
  # has a warm pool. This includes separate details for instances in the
  # warm pool and instances in the Auto Scaling group (the live pool).
  class InstanceRefreshProgressDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Reports progress on replacing instances that are in the Auto Scaling
    # group.
    member live_pool_progress : AWS::AutoScaling::InstanceRefreshLivePoolProgress, "LivePoolProgress",
      xml_read: {name: "LivePoolProgress", kind: :struct}

    # Reports progress on replacing instances that are in the warm pool.
    member warm_pool_progress : AWS::AutoScaling::InstanceRefreshWarmPoolProgress, "WarmPoolProgress",
      xml_read: {name: "WarmPoolProgress", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::InstanceRefreshStatus, InstanceRefreshStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {Cancelling, "Cancelling", ""},
    {Cancelled, "Cancelled", ""},
    {RollbackInProgress, "RollbackInProgress", ""},
    {RollbackFailed, "RollbackFailed", ""},
    {RollbackSuccessful, "RollbackSuccessful", ""},
    {Baking, "Baking", ""},
  )

  # Reports progress on replacing instances that are in the warm pool.
  class InstanceRefreshWarmPoolProgress
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The percentage of instances in the warm pool that have been replaced.
    # For each instance replacement, Amazon EC2 Auto Scaling tracks the
    # instance's health status and warm-up time. When the instance's health
    # status changes to healthy and the specified warm-up time passes, the
    # instance is considered updated and is added to the percentage
    # complete.
    member percentage_complete : ::Int32, "PercentageComplete",
      xml_read: {name: "PercentageComplete", kind: :read_i32}

    # The number of instances remaining to update.
    member instances_to_update : ::Int32, "InstancesToUpdate",
      xml_read: {name: "InstancesToUpdate", kind: :read_i32}

    define_shape_methods
  end

  # The attributes for the instance types for a mixed instances policy.
  # Amazon EC2 Auto Scaling uses your specified requirements to identify
  # instance types. Then, it uses your On-Demand and Spot allocation
  # strategies to launch instances from these instance types.
  #
  # When you specify multiple attributes, you get instance types that
  # satisfy all of the specified attributes. If you specify multiple values
  # for an attribute, you get instance types that satisfy any of the
  # specified values.
  #
  # To limit the list of instance types from which Amazon EC2 Auto Scaling
  # can identify matching instance types, you can use one of the following
  # parameters, but not both in the same request:
  #
  # - `AllowedInstanceTypes` - The instance types to include in the list.
  #   All other instance types are ignored, even if they match your
  #   specified attributes.
  # - `ExcludedInstanceTypes` - The instance types to exclude from the list,
  #   even if they match your specified attributes.
  #
  # **Note:**
  #
  # You must specify `VCpuCount` and `MemoryMiB`. All other attributes are
  # optional. Any unspecified optional attribute is set to its default.
  #
  # For more information, see [Create a mixed instances group using
  # attribute-based instance type
  # selection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-mixed-instances-group-attribute-based-instance-type-selection.html)
  # in the *Amazon EC2 Auto Scaling User Guide*. For help determining which
  # instance types match your attributes before you apply them to your Auto
  # Scaling group, see [Preview instance types with specified
  # attributes](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-fleet-attribute-based-instance-type-selection.html#ec2fleet-get-instance-types-from-instance-requirements)
  # in the *Amazon EC2 User Guide*.
  class InstanceRequirements
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The minimum and maximum number of vCPUs for an instance type.
    member v_cpu_count : AWS::AutoScaling::VCpuCountRequest, "VCpuCount", required: true,
      query: {key: "VCpuCount", kind: :nested},
      xml_read: {name: "VCpuCount", kind: :struct}

    # **Required.**
    # The minimum and maximum instance memory size for an instance type, in
    # MiB.
    member memory_mi_b : AWS::AutoScaling::MemoryMiBRequest, "MemoryMiB", required: true,
      query: {key: "MemoryMiB", kind: :nested},
      xml_read: {name: "MemoryMiB", kind: :struct}

    # Lists which specific CPU manufacturers to include.
    #
    # - For instance types with Intel CPUs, specify `intel`.
    # - For instance types with AMD CPUs, specify `amd`.
    # - For instance types with Amazon Web Services CPUs, specify
    #   `amazon-web-services`.
    # - For instance types with Apple CPUs, specify `apple`.
    #
    # **Note:**
    #
    # Don't confuse the CPU hardware manufacturer with the CPU hardware
    # architecture. Instances will be launched with a compatible CPU
    # architecture based on the Amazon Machine Image (AMI) that you specify
    # in your launch template.
    #
    # Default: Any manufacturer
    member cpu_manufacturers : ::Array((AWS::AutoScaling::CpuManufacturer | ::String)), "CpuManufacturers",
      query: {key: "CpuManufacturers", kind: :list},
      xml_read: {name: "CpuManufacturers", kind: :list, elem: :enum}

    # The minimum and maximum amount of memory per vCPU for an instance
    # type, in GiB.
    #
    # Default: No minimum or maximum limits
    member memory_gi_b_per_v_cpu : AWS::AutoScaling::MemoryGiBPerVCpuRequest, "MemoryGiBPerVCpu",
      query: {key: "MemoryGiBPerVCpu", kind: :nested},
      xml_read: {name: "MemoryGiBPerVCpu", kind: :struct}

    # The instance types to exclude. You can use strings with one or more
    # wild cards, represented by an asterisk (`*`), to exclude an instance
    # family, type, size, or generation. The following are examples:
    # `m5.8xlarge`, `c5*.*`, `m5a.*`, `r*`, `*3*`.
    #
    # For example, if you specify `c5*`, you are excluding the entire C5
    # instance family, which includes all C5a and C5n instance types. If you
    # specify `m5a.*`, Amazon EC2 Auto Scaling will exclude all the M5a
    # instance types, but not the M5n instance types.
    #
    # **Note:**
    #
    # If you specify `ExcludedInstanceTypes`, you can't specify
    # `AllowedInstanceTypes`.
    #
    # Default: No excluded instance types
    member excluded_instance_types : ::Array(::String), "ExcludedInstanceTypes",
      query: {key: "ExcludedInstanceTypes", kind: :list},
      xml_read: {name: "ExcludedInstanceTypes", kind: :list, elem: :read_text}

    # Indicates whether current or previous generation instance types are
    # included.
    #
    # - For current generation instance types, specify `current`. The
    #   current generation includes EC2 instance types currently recommended
    #   for use. This typically includes the latest two to three generations
    #   in each instance family. For more information, see [Instance
    #   types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html)
    #   in the *Amazon EC2 User Guide*.
    # - For previous generation instance types, specify `previous`.
    #
    # Default: Any current or previous generation
    member instance_generations : ::Array((AWS::AutoScaling::InstanceGeneration | ::String)), "InstanceGenerations",
      query: {key: "InstanceGenerations", kind: :list},
      xml_read: {name: "InstanceGenerations", kind: :list, elem: :enum}

    # [Price protection] The price protection threshold for Spot Instances,
    # as a percentage higher than an identified Spot price. The identified
    # Spot price is the price of the lowest priced current generation C, M,
    # or R instance type with your specified attributes. If no current
    # generation C, M, or R instance type matches your attributes, then the
    # identified price is from either the lowest priced current generation
    # instance types or, failing that, the lowest priced previous generation
    # instance types that match your attributes. When Amazon EC2 Auto
    # Scaling selects instance types with your attributes, we will exclude
    # instance types whose price exceeds your specified threshold.
    #
    # The parameter accepts an integer, which Amazon EC2 Auto Scaling
    # interprets as a percentage.
    #
    # If you set `DesiredCapacityType` to `vcpu` or `memory-mib`, the price
    # protection threshold is based on the per-vCPU or per-memory price
    # instead of the per instance price.
    #
    # **Note:**
    #
    # Only one of `SpotMaxPricePercentageOverLowestPrice` or
    # `MaxSpotPriceAsPercentageOfOptimalOnDemandPrice` can be specified. If
    # you don't specify either, Amazon EC2 Auto Scaling will automatically
    # apply optimal price protection to consistently select from a wide
    # range of instance types. To indicate no price protection threshold for
    # Spot Instances, meaning you want to consider all instance types that
    # match your attributes, include one of these parameters and specify a
    # high value, such as `999999`.
    member spot_max_price_percentage_over_lowest_price : ::Int32, "SpotMaxPricePercentageOverLowestPrice",
      query: {key: "SpotMaxPricePercentageOverLowestPrice", kind: :scalar},
      xml_read: {name: "SpotMaxPricePercentageOverLowestPrice", kind: :read_i32}

    # [Price protection] The price protection threshold for Spot Instances,
    # as a percentage of an identified On-Demand price. The identified
    # On-Demand price is the price of the lowest priced current generation
    # C, M, or R instance type with your specified attributes. If no current
    # generation C, M, or R instance type matches your attributes, then the
    # identified price is from either the lowest priced current generation
    # instance types or, failing that, the lowest priced previous generation
    # instance types that match your attributes. When Amazon EC2 Auto
    # Scaling selects instance types with your attributes, we will exclude
    # instance types whose price exceeds your specified threshold.
    #
    # The parameter accepts an integer, which Amazon EC2 Auto Scaling
    # interprets as a percentage.
    #
    # If you set `DesiredCapacityType` to `vcpu` or `memory-mib`, the price
    # protection threshold is based on the per-vCPU or per-memory price
    # instead of the per instance price.
    #
    # **Note:**
    #
    # Only one of `SpotMaxPricePercentageOverLowestPrice` or
    # `MaxSpotPriceAsPercentageOfOptimalOnDemandPrice` can be specified. If
    # you don't specify either, Amazon EC2 Auto Scaling will automatically
    # apply optimal price protection to consistently select from a wide
    # range of instance types. To indicate no price protection threshold for
    # Spot Instances, meaning you want to consider all instance types that
    # match your attributes, include one of these parameters and specify a
    # high value, such as `999999`.
    member max_spot_price_as_percentage_of_optimal_on_demand_price : ::Int32, "MaxSpotPriceAsPercentageOfOptimalOnDemandPrice",
      query: {key: "MaxSpotPriceAsPercentageOfOptimalOnDemandPrice", kind: :scalar},
      xml_read: {name: "MaxSpotPriceAsPercentageOfOptimalOnDemandPrice", kind: :read_i32}

    # [Price protection] The price protection threshold for On-Demand
    # Instances, as a percentage higher than an identified On-Demand price.
    # The identified On-Demand price is the price of the lowest priced
    # current generation C, M, or R instance type with your specified
    # attributes. If no current generation C, M, or R instance type matches
    # your attributes, then the identified price is from either the lowest
    # priced current generation instance types or, failing that, the lowest
    # priced previous generation instance types that match your attributes.
    # When Amazon EC2 Auto Scaling selects instance types with your
    # attributes, we will exclude instance types whose price exceeds your
    # specified threshold.
    #
    # The parameter accepts an integer, which Amazon EC2 Auto Scaling
    # interprets as a percentage.
    #
    # To turn off price protection, specify a high value, such as `999999`.
    #
    # If you set `DesiredCapacityType` to `vcpu` or `memory-mib`, the price
    # protection threshold is applied based on the per-vCPU or per-memory
    # price instead of the per instance price.
    #
    # Default: `20`
    member on_demand_max_price_percentage_over_lowest_price : ::Int32, "OnDemandMaxPricePercentageOverLowestPrice",
      query: {key: "OnDemandMaxPricePercentageOverLowestPrice", kind: :scalar},
      xml_read: {name: "OnDemandMaxPricePercentageOverLowestPrice", kind: :read_i32}

    # Indicates whether bare metal instance types are included, excluded, or
    # required.
    #
    # Default: `excluded`
    member bare_metal : (AWS::AutoScaling::BareMetal | ::String), "BareMetal",
      query: {key: "BareMetal", kind: :scalar},
      xml_read: {name: "BareMetal", kind: :enum}

    # Indicates whether burstable performance instance types are included,
    # excluded, or required. For more information, see [Burstable
    # performance
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/burstable-performance-instances.html)
    # in the *Amazon EC2 User Guide*.
    #
    # Default: `excluded`
    member burstable_performance : (AWS::AutoScaling::BurstablePerformance | ::String), "BurstablePerformance",
      query: {key: "BurstablePerformance", kind: :scalar},
      xml_read: {name: "BurstablePerformance", kind: :enum}

    # Indicates whether instance types must provide On-Demand Instance
    # hibernation support.
    #
    # Default: `false`
    member require_hibernate_support : ::Bool, "RequireHibernateSupport",
      query: {key: "RequireHibernateSupport", kind: :scalar},
      xml_read: {name: "RequireHibernateSupport", kind: :read_bool}

    # The minimum and maximum number of network interfaces for an instance
    # type.
    #
    # Default: No minimum or maximum limits
    member network_interface_count : AWS::AutoScaling::NetworkInterfaceCountRequest, "NetworkInterfaceCount",
      query: {key: "NetworkInterfaceCount", kind: :nested},
      xml_read: {name: "NetworkInterfaceCount", kind: :struct}

    # Indicates whether instance types with instance store volumes are
    # included, excluded, or required. For more information, see [Amazon EC2
    # instance
    # store](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/InstanceStorage.html)
    # in the *Amazon EC2 User Guide*.
    #
    # Default: `included`
    member local_storage : (AWS::AutoScaling::LocalStorage | ::String), "LocalStorage",
      query: {key: "LocalStorage", kind: :scalar},
      xml_read: {name: "LocalStorage", kind: :enum}

    # Indicates the type of local storage that is required.
    #
    # - For instance types with hard disk drive (HDD) storage, specify
    #   `hdd`.
    # - For instance types with solid state drive (SSD) storage, specify
    #   `ssd`.
    #
    # Default: Any local storage type
    member local_storage_types : ::Array((AWS::AutoScaling::LocalStorageType | ::String)), "LocalStorageTypes",
      query: {key: "LocalStorageTypes", kind: :list},
      xml_read: {name: "LocalStorageTypes", kind: :list, elem: :enum}

    # The minimum and maximum total local storage size for an instance type,
    # in GB.
    #
    # Default: No minimum or maximum limits
    member total_local_storage_gb : AWS::AutoScaling::TotalLocalStorageGBRequest, "TotalLocalStorageGB",
      query: {key: "TotalLocalStorageGB", kind: :nested},
      xml_read: {name: "TotalLocalStorageGB", kind: :struct}

    # The minimum and maximum baseline bandwidth performance for an instance
    # type, in Mbps. For more information, see [Amazon EBS–optimized
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-optimized.html)
    # in the *Amazon EC2 User Guide*.
    #
    # Default: No minimum or maximum limits
    member baseline_ebs_bandwidth_mbps : AWS::AutoScaling::BaselineEbsBandwidthMbpsRequest, "BaselineEbsBandwidthMbps",
      query: {key: "BaselineEbsBandwidthMbps", kind: :nested},
      xml_read: {name: "BaselineEbsBandwidthMbps", kind: :struct}

    # Lists the accelerator types that must be on an instance type.
    #
    # - For instance types with GPU accelerators, specify `gpu`.
    # - For instance types with FPGA accelerators, specify `fpga`.
    # - For instance types with inference accelerators, specify `inference`.
    #
    # Default: Any accelerator type
    member accelerator_types : ::Array((AWS::AutoScaling::AcceleratorType | ::String)), "AcceleratorTypes",
      query: {key: "AcceleratorTypes", kind: :list},
      xml_read: {name: "AcceleratorTypes", kind: :list, elem: :enum}

    # The minimum and maximum number of accelerators (GPUs, FPGAs, or Amazon
    # Web Services Inferentia chips) for an instance type.
    #
    # To exclude accelerator-enabled instance types, set `Max` to `0`.
    #
    # Default: No minimum or maximum limits
    member accelerator_count : AWS::AutoScaling::AcceleratorCountRequest, "AcceleratorCount",
      query: {key: "AcceleratorCount", kind: :nested},
      xml_read: {name: "AcceleratorCount", kind: :struct}

    # Indicates whether instance types must have accelerators by specific
    # manufacturers.
    #
    # - For instance types with NVIDIA devices, specify `nvidia`.
    # - For instance types with AMD devices, specify `amd`.
    # - For instance types with Amazon Web Services devices, specify
    #   `amazon-web-services`.
    # - For instance types with Xilinx devices, specify `xilinx`.
    #
    # Default: Any manufacturer
    member accelerator_manufacturers : ::Array((AWS::AutoScaling::AcceleratorManufacturer | ::String)), "AcceleratorManufacturers",
      query: {key: "AcceleratorManufacturers", kind: :list},
      xml_read: {name: "AcceleratorManufacturers", kind: :list, elem: :enum}

    # Lists the accelerators that must be on an instance type.
    #
    # - For instance types with NVIDIA A100 GPUs, specify `a100`.
    # - For instance types with NVIDIA V100 GPUs, specify `v100`.
    # - For instance types with NVIDIA K80 GPUs, specify `k80`.
    # - For instance types with NVIDIA T4 GPUs, specify `t4`.
    # - For instance types with NVIDIA M60 GPUs, specify `m60`.
    # - For instance types with AMD Radeon Pro V520 GPUs, specify
    #   `radeon-pro-v520`.
    # - For instance types with Xilinx VU9P FPGAs, specify `vu9p`.
    #
    # Default: Any accelerator
    member accelerator_names : ::Array((AWS::AutoScaling::AcceleratorName | ::String)), "AcceleratorNames",
      query: {key: "AcceleratorNames", kind: :list},
      xml_read: {name: "AcceleratorNames", kind: :list, elem: :enum}

    # The minimum and maximum total memory size for the accelerators on an
    # instance type, in MiB.
    #
    # Default: No minimum or maximum limits
    member accelerator_total_memory_mi_b : AWS::AutoScaling::AcceleratorTotalMemoryMiBRequest, "AcceleratorTotalMemoryMiB",
      query: {key: "AcceleratorTotalMemoryMiB", kind: :nested},
      xml_read: {name: "AcceleratorTotalMemoryMiB", kind: :struct}

    # The minimum and maximum amount of network bandwidth, in gigabits per
    # second (Gbps).
    #
    # Default: No minimum or maximum limits
    member network_bandwidth_gbps : AWS::AutoScaling::NetworkBandwidthGbpsRequest, "NetworkBandwidthGbps",
      query: {key: "NetworkBandwidthGbps", kind: :nested},
      xml_read: {name: "NetworkBandwidthGbps", kind: :struct}

    # The instance types to apply your specified attributes against. All
    # other instance types are ignored, even if they match your specified
    # attributes.
    #
    # You can use strings with one or more wild cards, represented by an
    # asterisk (`*`), to allow an instance type, size, or generation. The
    # following are examples: `m5.8xlarge`, `c5*.*`, `m5a.*`, `r*`, `*3*`.
    #
    # For example, if you specify `c5*`, Amazon EC2 Auto Scaling will allow
    # the entire C5 instance family, which includes all C5a and C5n instance
    # types. If you specify `m5a.*`, Amazon EC2 Auto Scaling will allow all
    # the M5a instance types, but not the M5n instance types.
    #
    # **Note:**
    #
    # If you specify `AllowedInstanceTypes`, you can't specify
    # `ExcludedInstanceTypes`.
    #
    # Default: All instance types
    member allowed_instance_types : ::Array(::String), "AllowedInstanceTypes",
      query: {key: "AllowedInstanceTypes", kind: :list},
      xml_read: {name: "AllowedInstanceTypes", kind: :list, elem: :read_text}

    # The baseline performance factors for the instance requirements.
    member baseline_performance_factors : AWS::AutoScaling::BaselinePerformanceFactorsRequest, "BaselinePerformanceFactors",
      query: {key: "BaselinePerformanceFactors", kind: :nested},
      xml_read: {name: "BaselinePerformanceFactors", kind: :struct}

    define_shape_methods
  end

  # Describes an instance reuse policy for a warm pool.
  #
  # For more information, see [Warm pools for Amazon EC2 Auto
  # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-warm-pools.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class InstanceReusePolicy
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies whether instances in the Auto Scaling group can be returned
    # to the warm pool on scale in.
    member reuse_on_scale_in : ::Bool, "ReuseOnScaleIn",
      query: {key: "ReuseOnScaleIn", kind: :scalar},
      xml_read: {name: "ReuseOnScaleIn", kind: :read_bool}

    define_shape_methods
  end

  # Use this structure to specify how a mixed instances policy distributes
  # capacity across On-Demand, Spot, and supported Capacity Reservation
  # types, and to specify the allocation strategies that are used to fulfill
  # the capacity.
  class InstancesDistribution
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The allocation strategy to apply to your On-Demand Instances when they
    # are launched. Possible instance types are determined by the launch
    # template overrides that you specify.
    #
    # The following lists the valid values:
    #
    # lowest-price
    #
    # Uses price to determine which instance types are the highest priority,
    # launching the lowest priced instance types within an Availability Zone
    # first. This is the default value for Auto Scaling groups that specify
    # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html).
    #
    # prioritized
    #
    # You set the order of instance types for the launch template overrides
    # from highest to lowest priority (from first to last in the list).
    # Amazon EC2 Auto Scaling launches your highest priority instance types
    # first. If all your On-Demand capacity cannot be fulfilled using your
    # highest priority instance type, then Amazon EC2 Auto Scaling launches
    # the remaining capacity using the second priority instance type, and so
    # on. This is the default value for Auto Scaling groups that don't
    # specify
    # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
    # and cannot be used for groups that do.
    member on_demand_allocation_strategy : ::String, "OnDemandAllocationStrategy",
      query: {key: "OnDemandAllocationStrategy", kind: :scalar},
      xml_read: {name: "OnDemandAllocationStrategy", kind: :read_text}

    # The minimum amount of the Auto Scaling group's capacity that must be
    # fulfilled by On-Demand Instances. This base portion is launched first
    # as your group scales.
    #
    # This number has the same unit of measurement as the group's desired
    # capacity. If you change the default unit of measurement (number of
    # instances) by specifying weighted capacity values in your launch
    # template overrides list, or by changing the default desired capacity
    # type setting of the group, you must specify this number using the same
    # unit of measurement.
    #
    # Default: 0
    member on_demand_base_capacity : ::Int32, "OnDemandBaseCapacity",
      query: {key: "OnDemandBaseCapacity", kind: :scalar},
      xml_read: {name: "OnDemandBaseCapacity", kind: :read_i32}

    # Controls the percentages of On-Demand Instances and Spot Instances for
    # your additional capacity beyond `OnDemandBaseCapacity`. Expressed as a
    # number (for example, 20 specifies 20% On-Demand Instances, 80% Spot
    # Instances). If set to 100, only On-Demand Instances are used.
    #
    # Default: 100
    member on_demand_percentage_above_base_capacity : ::Int32, "OnDemandPercentageAboveBaseCapacity",
      query: {key: "OnDemandPercentageAboveBaseCapacity", kind: :scalar},
      xml_read: {name: "OnDemandPercentageAboveBaseCapacity", kind: :read_i32}

    # The allocation strategy to apply to your Spot Instances when they are
    # launched. Possible instance types are determined by the launch
    # template overrides that you specify.
    #
    # The following lists the valid values:
    #
    # capacity-optimized
    #
    # Requests Spot Instances using pools that are optimally chosen based on
    # the available Spot capacity. This strategy has the lowest risk of
    # interruption. To give certain instance types a higher chance of
    # launching first, use `capacity-optimized-prioritized`.
    #
    # capacity-optimized-prioritized
    #
    # You set the order of instance types for the launch template overrides
    # from highest to lowest priority (from first to last in the list).
    # Amazon EC2 Auto Scaling honors the instance type priorities on a best
    # effort basis but optimizes for capacity first. Note that if the
    # On-Demand allocation strategy is set to `prioritized`, the same
    # priority is applied when fulfilling On-Demand capacity. This is not a
    # valid value for Auto Scaling groups that specify
    # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html).
    #
    # lowest-price
    #
    # Requests Spot Instances using the lowest priced pools within an
    # Availability Zone, across the number of Spot pools that you specify
    # for the `SpotInstancePools` property. To ensure that your desired
    # capacity is met, you might receive Spot Instances from several pools.
    # This is the default value, but it might lead to high interruption
    # rates because this strategy only considers instance price and not
    # available capacity.
    #
    # price-capacity-optimized (recommended)
    #
    # The price and capacity optimized allocation strategy looks at both
    # price and capacity to select the Spot Instance pools that are the
    # least likely to be interrupted and have the lowest possible price.
    member spot_allocation_strategy : ::String, "SpotAllocationStrategy",
      query: {key: "SpotAllocationStrategy", kind: :scalar},
      xml_read: {name: "SpotAllocationStrategy", kind: :read_text}

    # The number of Spot Instance pools across which to allocate your Spot
    # Instances. The Spot pools are determined from the different instance
    # types in the overrides. Valid only when the `SpotAllocationStrategy`
    # is `lowest-price`. Value must be in the range of 1–20.
    #
    # Default: 2
    member spot_instance_pools : ::Int32, "SpotInstancePools",
      query: {key: "SpotInstancePools", kind: :scalar},
      xml_read: {name: "SpotInstancePools", kind: :read_i32}

    # The maximum price per unit hour that you are willing to pay for a Spot
    # Instance. If your maximum price is lower than the Spot price for the
    # instance types that you selected, your Spot Instances are not
    # launched. We do not recommend specifying a maximum price because it
    # can lead to increased interruptions. When Spot Instances launch, you
    # pay the current Spot price. To remove a maximum price that you
    # previously set, include the property but specify an empty string ("")
    # for the value.
    #
    # **Important:**
    #
    # If you specify a maximum price, your instances will be interrupted
    # more frequently than if you do not specify one.
    #
    # Valid Range: Minimum value of 0.001
    member spot_max_price : ::String, "SpotMaxPrice",
      query: {key: "SpotMaxPrice", kind: :scalar},
      xml_read: {name: "SpotMaxPrice", kind: :read_text}

    # The Distribution Segments configuration. Each segment contains an
    # ordered list of capacity types to prioritize.
    #
    # For more information, see [Use Distribution Segments to target
    # multiple capacity
    # types](https://docs.aws.amazon.com/autoscaling/ec2/userguide/use-distribution-segments.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member distribution_segments : ::Array(AWS::AutoScaling::DistributionSegment), "DistributionSegments",
      query: {key: "DistributionSegments", kind: :list},
      xml_read: {name: "DistributionSegments", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The `NextToken` value is not valid.
  class InvalidNextToken < ServiceError
    query_error
  end

  # The request failed because a desired configuration was not found or an
  # incompatible launch template (uses a Systems Manager parameter instead
  # of an AMI ID) or launch template version (`$Latest` or `$Default`) is
  # present on the Auto Scaling group.
  class IrreversibleInstanceRefreshFault < ServiceError
    query_error
  end

  # Describes a launch configuration.
  class LaunchConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the launch configuration.
    member launch_configuration_name : ::String, "LaunchConfigurationName", required: true,
      xml_read: {name: "LaunchConfigurationName", kind: :read_text}

    # The Amazon Resource Name (ARN) of the launch configuration.
    member launch_configuration_arn : ::String, "LaunchConfigurationARN",
      xml_read: {name: "LaunchConfigurationARN", kind: :read_text}

    # **Required.**
    # The ID of the Amazon Machine Image (AMI) to use to launch your EC2
    # instances. For more information, see [Find a Linux
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/finding-an-ami.html)
    # in the *Amazon EC2 User Guide*.
    member image_id : ::String, "ImageId", required: true,
      xml_read: {name: "ImageId", kind: :read_text}

    # The name of the key pair.
    #
    # For more information, see [Amazon EC2 key pairs and Amazon EC2
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html)
    # in the *Amazon EC2 User Guide*.
    member key_name : ::String, "KeyName",
      xml_read: {name: "KeyName", kind: :read_text}

    # A list that contains the security groups to assign to the instances in
    # the Auto Scaling group. For more information, see [Control traffic to
    # your Amazon Web Services resources using security
    # groups](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-groups.html)
    # in the *Amazon Virtual Private Cloud User Guide*.
    member security_groups : ::Array(::String), "SecurityGroups",
      xml_read: {name: "SecurityGroups", kind: :list, elem: :read_text}

    # Available for backward compatibility.
    member classic_link_vpc_id : ::String, "ClassicLinkVPCId",
      xml_read: {name: "ClassicLinkVPCId", kind: :read_text}

    # Available for backward compatibility.
    member classic_link_vpc_security_groups : ::Array(::String), "ClassicLinkVPCSecurityGroups",
      xml_read: {name: "ClassicLinkVPCSecurityGroups", kind: :list, elem: :read_text}

    # The user data to make available to the launched EC2 instances. For
    # more information, see [Instance metadata and user
    # data](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-metadata.html)
    # in the *Amazon EC2 User Guide*. If you are using a command line tool,
    # base64-encoding is performed for you, and you can load the text from a
    # file. Otherwise, you must provide base64-encoded text. User data is
    # limited to 16 KB.
    member user_data : ::String, "UserData",
      xml_read: {name: "UserData", kind: :read_text}

    # **Required.**
    # The instance type for the instances. For information about available
    # instance types, see [Available instance
    # types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html#AvailableInstanceTypes)
    # in the *Amazon EC2 User Guide*.
    member instance_type : ::String, "InstanceType", required: true,
      xml_read: {name: "InstanceType", kind: :read_text}

    # The ID of the kernel associated with the AMI.
    member kernel_id : ::String, "KernelId",
      xml_read: {name: "KernelId", kind: :read_text}

    # The ID of the RAM disk associated with the AMI.
    member ramdisk_id : ::String, "RamdiskId",
      xml_read: {name: "RamdiskId", kind: :read_text}

    # The block device mapping entries that define the block devices to
    # attach to the instances at launch. By default, the block devices
    # specified in the block device mapping for the AMI are used. For more
    # information, see [Block device
    # mappings](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/block-device-mapping-concepts.html)
    # in the *Amazon EC2 User Guide*.
    member block_device_mappings : ::Array(AWS::AutoScaling::BlockDeviceMapping), "BlockDeviceMappings",
      xml_read: {name: "BlockDeviceMappings", kind: :list, elem: :struct}

    # Controls whether instances in this group are launched with detailed
    # (`true`) or basic (`false`) monitoring.
    #
    # For more information, see [Configure monitoring for Auto Scaling
    # instances](https://docs.aws.amazon.com/autoscaling/latest/userguide/enable-as-instance-metrics.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member instance_monitoring : AWS::AutoScaling::InstanceMonitoring, "InstanceMonitoring",
      xml_read: {name: "InstanceMonitoring", kind: :struct}

    # The maximum hourly price to be paid for any Spot Instance launched to
    # fulfill the request. Spot Instances are launched when the price you
    # specify exceeds the current Spot price. For more information, see
    # [Requesting Spot Instances for fault-tolerant and flexible
    # applications](https://docs.aws.amazon.com/autoscaling/ec2/userguide/launch-template-spot-instances.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member spot_price : ::String, "SpotPrice",
      xml_read: {name: "SpotPrice", kind: :read_text}

    # The name or the Amazon Resource Name (ARN) of the instance profile
    # associated with the IAM role for the instance. The instance profile
    # contains the IAM role. For more information, see [IAM role for
    # applications that run on Amazon EC2
    # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/us-iam-role.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member iam_instance_profile : ::String, "IamInstanceProfile",
      xml_read: {name: "IamInstanceProfile", kind: :read_text}

    # **Required.**
    # The creation date and time for the launch configuration.
    member created_time : ::Time, "CreatedTime", required: true,
      xml_read: {name: "CreatedTime", kind: :read_time}

    # Specifies whether the launch configuration is optimized for EBS I/O
    # (`true`) or not (`false`). For more information, see [Amazon
    # EBS-optimized
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-optimized.html)
    # in the *Amazon EC2 User Guide*.
    member ebs_optimized : ::Bool, "EbsOptimized",
      xml_read: {name: "EbsOptimized", kind: :read_bool}

    # Specifies whether to assign a public IPv4 address to the group's
    # instances. If the instance is launched into a default subnet, the
    # default is to assign a public IPv4 address, unless you disabled the
    # option to assign a public IPv4 address on the subnet. If the instance
    # is launched into a nondefault subnet, the default is not to assign a
    # public IPv4 address, unless you enabled the option to assign a public
    # IPv4 address on the subnet. For more information, see [Provide network
    # connectivity for your Auto Scaling instances using Amazon
    # VPC](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-in-vpc.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member associate_public_ip_address : ::Bool, "AssociatePublicIpAddress",
      xml_read: {name: "AssociatePublicIpAddress", kind: :read_bool}

    # The tenancy of the instance, either `default` or `dedicated`. An
    # instance with `dedicated` tenancy runs on isolated, single-tenant
    # hardware and can only be launched into a VPC.
    member placement_tenancy : ::String, "PlacementTenancy",
      xml_read: {name: "PlacementTenancy", kind: :read_text}

    # The metadata options for the instances. For more information, see
    # [Configure the instance metadata
    # options](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-launch-config.html#launch-configurations-imds)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member metadata_options : AWS::AutoScaling::InstanceMetadataOptions, "MetadataOptions",
      xml_read: {name: "MetadataOptions", kind: :struct}

    define_shape_methods
  end

  class LaunchConfigurationNameType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the launch configuration.
    member launch_configuration_name : ::String, "LaunchConfigurationName", required: true,
      query: {key: "LaunchConfigurationName", kind: :scalar}

    define_shape_methods
  end

  class LaunchConfigurationNamesType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The launch configuration names. If you omit this property, all launch
    # configurations are described.
    #
    # Array Members: Maximum number of 50 items.
    member launch_configuration_names : ::Array(::String), "LaunchConfigurationNames",
      query: {key: "LaunchConfigurationNames", kind: :list}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return with this call. The default
    # value is `50` and the maximum value is `100`.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class LaunchConfigurationsType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The launch configurations.
    member launch_configurations : ::Array(AWS::AutoScaling::LaunchConfiguration), "LaunchConfigurations", required: true,
      xml_read: {name: "LaunchConfigurations", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Contains details about errors encountered during instance launch
  # attempts.
  class LaunchInstancesError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance type that failed to launch.
    member instance_type : ::String, "InstanceType",
      xml_read: {name: "InstanceType", kind: :read_text}

    # The market type (On-Demand or Spot) that encountered the launch error.
    member market_type : ::String, "MarketType",
      xml_read: {name: "MarketType", kind: :read_text}

    # The subnet ID where the instance launch was attempted.
    member subnet_id : ::String, "SubnetId",
      xml_read: {name: "SubnetId", kind: :read_text}

    # The Availability Zone where the instance launch was attempted.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The Availability Zone ID where the launch error occurred.
    member availability_zone_id : ::String, "AvailabilityZoneId",
      xml_read: {name: "AvailabilityZoneId", kind: :read_text}

    # The error code representing the type of error encountered (e.g.,
    # InsufficientInstanceCapacity).
    member error_code : ::String, "ErrorCode",
      xml_read: {name: "ErrorCode", kind: :read_text}

    # A descriptive message providing details about the error encountered
    # during the launch attempt.
    member error_message : ::String, "ErrorMessage",
      xml_read: {name: "ErrorMessage", kind: :read_text}

    define_shape_methods
  end

  class LaunchInstancesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group to launch instances into.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The number of instances to launch. Although this value can exceed 100
    # for instance weights, the actual instance count is limited to 100
    # instances per launch.
    member requested_capacity : ::Int32, "RequestedCapacity", required: true,
      query: {key: "RequestedCapacity", kind: :scalar}

    # **Required.**
    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "ClientToken", required: true,
      query: {key: "ClientToken", kind: :scalar}

    # The Availability Zones for the instance launch. Must match or be
    # included in the Auto Scaling group's Availability Zone configuration.
    # Either `AvailabilityZones` or `SubnetIds` must be specified for groups
    # with multiple Availability Zone configurations.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      query: {key: "AvailabilityZones", kind: :list}

    # A list of Availability Zone IDs where instances should be launched.
    # Must match or be included in the group's AZ configuration. You cannot
    # specify both AvailabilityZones and AvailabilityZoneIds. Required for
    # multi-AZ groups, optional for single-AZ groups.
    member availability_zone_ids : ::Array(::String), "AvailabilityZoneIds",
      query: {key: "AvailabilityZoneIds", kind: :list}

    # The subnet IDs for the instance launch. Either `AvailabilityZones` or
    # `SubnetIds` must be specified. If both are specified, the subnets must
    # reside in the specified Availability Zones.
    member subnet_ids : ::Array(::String), "SubnetIds",
      query: {key: "SubnetIds", kind: :list}

    # Specifies whether to retry asynchronously if the synchronous launch
    # fails. Valid values are NONE (default, no async retry) and
    # RETRY_WITH_GROUP_CONFIGURATION (increase desired capacity and retry
    # with group configuration).
    member retry_strategy : (AWS::AutoScaling::RetryStrategy | ::String), "RetryStrategy",
      query: {key: "RetryStrategy", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class LaunchInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Auto Scaling group where the instances were launched.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # The idempotency token used for the request, either customer-specified
    # or auto-generated.
    member client_token : ::String, "ClientToken",
      xml_read: {name: "ClientToken", kind: :read_text}

    # A list of successfully launched instances including details such as
    # instance type, Availability Zone, subnet, lifecycle state, and
    # instance IDs.
    member instances : ::Array(AWS::AutoScaling::InstanceCollection), "Instances",
      xml_read: {name: "Instances", kind: :list, elem: :struct}

    # A list of errors encountered during the launch attempt including
    # details about failed instance launches with their corresponding error
    # codes and messages.
    member errors : ::Array(AWS::AutoScaling::LaunchInstancesError), "Errors",
      xml_read: {name: "Errors", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Use this structure to specify the launch templates and instance types
  # (overrides) for a mixed instances policy.
  class LaunchTemplate
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The launch template.
    member launch_template_specification : AWS::AutoScaling::LaunchTemplateSpecification, "LaunchTemplateSpecification",
      query: {key: "LaunchTemplateSpecification", kind: :nested},
      xml_read: {name: "LaunchTemplateSpecification", kind: :struct}

    # Any properties that you specify override the same properties in the
    # launch template.
    member overrides : ::Array(AWS::AutoScaling::LaunchTemplateOverrides), "Overrides",
      query: {key: "Overrides", kind: :list},
      xml_read: {name: "Overrides", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Use this structure to let Amazon EC2 Auto Scaling do the following when
  # the Auto Scaling group has a mixed instances policy:
  #
  # - Override the instance type that is specified in the launch template.
  # - Use multiple instance types.
  #
  # Specify the instance types that you want, or define your instance
  # requirements instead and let Amazon EC2 Auto Scaling provision the
  # available instance types that meet your requirements. This can provide
  # Amazon EC2 Auto Scaling with a larger selection of instance types to
  # choose from when fulfilling Spot and On-Demand capacities. You can view
  # which instance types are matched before you apply the instance
  # requirements to your Auto Scaling group.
  #
  # After you define your instance requirements, you don't have to keep
  # updating these settings to get new EC2 instance types automatically.
  # Amazon EC2 Auto Scaling uses the instance requirements of the Auto
  # Scaling group to determine whether a new EC2 instance type can be used.
  class LaunchTemplateOverrides
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance type, such as `m3.xlarge`. You must specify an instance
    # type that is supported in your requested Region and Availability
    # Zones. For more information, see [Instance
    # types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html)
    # in the *Amazon EC2 User Guide*.
    #
    # You can specify up to 40 instance types per Auto Scaling group.
    member instance_type : ::String, "InstanceType",
      query: {key: "InstanceType", kind: :scalar},
      xml_read: {name: "InstanceType", kind: :read_text}

    # If you provide a list of instance types to use, you can specify the
    # number of capacity units provided by each instance type in terms of
    # virtual CPUs, memory, storage, throughput, or other relative
    # performance characteristic. When a Spot or On-Demand Instance is
    # launched, the capacity units count toward the desired capacity. Amazon
    # EC2 Auto Scaling launches instances until the desired capacity is
    # totally fulfilled, even if this results in an overage. For example, if
    # there are two units remaining to fulfill capacity, and Amazon EC2 Auto
    # Scaling can only launch an instance with a `WeightedCapacity` of five
    # units, the instance is launched, and the desired capacity is exceeded
    # by three units. For more information, see [Configure an Auto Scaling
    # group to use instance
    # weights](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-mixed-instances-groups-instance-weighting.html)
    # in the *Amazon EC2 Auto Scaling User Guide*. Value must be in the
    # range of 1–999.
    #
    # If you specify a value for `WeightedCapacity` for one instance type,
    # you must specify a value for `WeightedCapacity` for all of them.
    #
    # **Important:**
    #
    # Every Auto Scaling group has three size parameters (`DesiredCapacity`,
    # `MaxSize`, and `MinSize`). Usually, you set these sizes based on a
    # specific number of instances. However, if you configure a mixed
    # instances policy that defines weights for the instance types, you must
    # specify these sizes with the same units that you use for weighting
    # instances.
    member weighted_capacity : ::String, "WeightedCapacity",
      query: {key: "WeightedCapacity", kind: :scalar},
      xml_read: {name: "WeightedCapacity", kind: :read_text}

    # Provides a launch template for the specified instance type or set of
    # instance requirements. For example, some instance types might require
    # a launch template with a different AMI. If not provided, Amazon EC2
    # Auto Scaling uses the launch template that's specified in the
    # `LaunchTemplate` definition. For more information, see [Specifying a
    # different launch template for an instance
    # type](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-mixed-instances-groups-launch-template-overrides.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # You can specify up to 20 launch templates per Auto Scaling group. The
    # launch templates specified in the overrides and in the
    # `LaunchTemplate` definition count towards this limit.
    member launch_template_specification : AWS::AutoScaling::LaunchTemplateSpecification, "LaunchTemplateSpecification",
      query: {key: "LaunchTemplateSpecification", kind: :nested},
      xml_read: {name: "LaunchTemplateSpecification", kind: :struct}

    # The instance requirements. Amazon EC2 Auto Scaling uses your specified
    # requirements to identify instance types. Then, it uses your On-Demand
    # and Spot allocation strategies to launch instances from these instance
    # types.
    #
    # You can specify up to four separate sets of instance requirements per
    # Auto Scaling group. This is useful for provisioning instances from
    # different Amazon Machine Images (AMIs) in the same Auto Scaling group.
    # To do this, create the AMIs and create a new launch template for each
    # AMI. Then, create a compatible set of instance requirements for each
    # launch template.
    #
    # **Note:**
    #
    # If you specify `InstanceRequirements`, you can't specify
    # `InstanceType`.
    member instance_requirements : AWS::AutoScaling::InstanceRequirements, "InstanceRequirements",
      query: {key: "InstanceRequirements", kind: :nested},
      xml_read: {name: "InstanceRequirements", kind: :struct}

    # The ID of the Amazon Machine Image (AMI) to use for instances launched
    # with this override. When using Instance Refresh with
    # `ReplaceRootVolume` strategy, this specifies the AMI for root volume
    # replacement operations.
    #
    # For `ReplaceRootVolume` operations:
    #
    # - All overrides in the `MixedInstancesPolicy` must specify an ImageId
    # - The AMI must contain only a single root volume
    # - Root volume replacement doesn't support multi-volume AMIs
    member image_id : ::String, "ImageId",
      query: {key: "ImageId", kind: :scalar},
      xml_read: {name: "ImageId", kind: :read_text}

    define_shape_methods
  end

  # Describes the launch template and the version of the launch template
  # that Amazon EC2 Auto Scaling uses to launch Amazon EC2 instances. For
  # more information about launch templates, see [Launch
  # templates](https://docs.aws.amazon.com/autoscaling/ec2/userguide/launch-templates.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class LaunchTemplateSpecification
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the launch template. To get the template ID, use the Amazon
    # EC2
    # [DescribeLaunchTemplates](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeLaunchTemplates.html)
    # API operation. New launch templates can be created using the Amazon
    # EC2
    # [CreateLaunchTemplate](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateLaunchTemplate.html)
    # API.
    #
    # Conditional: You must specify either a `LaunchTemplateId` or a
    # `LaunchTemplateName`.
    member launch_template_id : ::String, "LaunchTemplateId",
      query: {key: "LaunchTemplateId", kind: :scalar},
      xml_read: {name: "LaunchTemplateId", kind: :read_text}

    # The name of the launch template. To get the template name, use the
    # Amazon EC2
    # [DescribeLaunchTemplates](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeLaunchTemplates.html)
    # API operation. New launch templates can be created using the Amazon
    # EC2
    # [CreateLaunchTemplate](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateLaunchTemplate.html)
    # API.
    #
    # Conditional: You must specify either a `LaunchTemplateId` or a
    # `LaunchTemplateName`.
    member launch_template_name : ::String, "LaunchTemplateName",
      query: {key: "LaunchTemplateName", kind: :scalar},
      xml_read: {name: "LaunchTemplateName", kind: :read_text}

    # The version number, `$Latest`, or `$Default`. To get the version
    # number, use the Amazon EC2
    # [DescribeLaunchTemplateVersions](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeLaunchTemplateVersions.html)
    # API operation. New launch template versions can be created using the
    # Amazon EC2
    # [CreateLaunchTemplateVersion](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateLaunchTemplateVersion.html)
    # API. If the value is `$Latest`, Amazon EC2 Auto Scaling selects the
    # latest version of the launch template when launching instances. If the
    # value is `$Default`, Amazon EC2 Auto Scaling selects the default
    # version of the launch template when launching instances. The default
    # value is `$Default`.
    member version : ::String, "Version",
      query: {key: "Version", kind: :scalar},
      xml_read: {name: "Version", kind: :read_text}

    define_shape_methods
  end

  # Describes a lifecycle hook. A lifecycle hook lets you create solutions
  # that are aware of events in the Auto Scaling instance lifecycle, and
  # then perform a custom action on instances when the corresponding
  # lifecycle event occurs.
  class LifecycleHook
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the lifecycle hook.
    member lifecycle_hook_name : ::String, "LifecycleHookName",
      xml_read: {name: "LifecycleHookName", kind: :read_text}

    # The name of the Auto Scaling group for the lifecycle hook.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # The lifecycle transition.
    #
    # Valid values: `autoscaling:EC2_INSTANCE_LAUNCHING` |
    # `autoscaling:EC2_INSTANCE_TERMINATING`
    member lifecycle_transition : ::String, "LifecycleTransition",
      xml_read: {name: "LifecycleTransition", kind: :read_text}

    # The ARN of the target that Amazon EC2 Auto Scaling sends notifications
    # to when an instance is in a wait state for the lifecycle hook.
    member notification_target_arn : ::String, "NotificationTargetARN",
      xml_read: {name: "NotificationTargetARN", kind: :read_text}

    # The ARN of the IAM role that allows the Auto Scaling group to publish
    # to the specified notification target (an Amazon SNS topic or an Amazon
    # SQS queue).
    member role_arn : ::String, "RoleARN",
      xml_read: {name: "RoleARN", kind: :read_text}

    # Additional information that is included any time Amazon EC2 Auto
    # Scaling sends a message to the notification target.
    member notification_metadata : ::String, "NotificationMetadata",
      xml_read: {name: "NotificationMetadata", kind: :read_text}

    # The maximum time, in seconds, that can elapse before the lifecycle
    # hook times out. If the lifecycle hook times out, Amazon EC2 Auto
    # Scaling performs the action that you specified in the `DefaultResult`
    # property.
    member heartbeat_timeout : ::Int32, "HeartbeatTimeout",
      xml_read: {name: "HeartbeatTimeout", kind: :read_i32}

    # The maximum time, in seconds, that an instance can remain in a wait
    # state. The maximum is 172800 seconds (48 hours) or 100 times
    # `HeartbeatTimeout`, whichever is smaller.
    member global_timeout : ::Int32, "GlobalTimeout",
      xml_read: {name: "GlobalTimeout", kind: :read_i32}

    # The action the Auto Scaling group takes when the lifecycle hook
    # timeout elapses or if an unexpected failure occurs.
    #
    # Valid values: `CONTINUE` | `ABANDON`
    member default_result : ::String, "DefaultResult",
      xml_read: {name: "DefaultResult", kind: :read_text}

    define_shape_methods
  end

  # Describes information used to specify a lifecycle hook for an Auto
  # Scaling group.
  #
  # For more information, see [Amazon EC2 Auto Scaling lifecycle
  # hooks](https://docs.aws.amazon.com/autoscaling/ec2/userguide/lifecycle-hooks.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class LifecycleHookSpecification
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the lifecycle hook.
    member lifecycle_hook_name : ::String, "LifecycleHookName", required: true,
      query: {key: "LifecycleHookName", kind: :scalar}

    # **Required.**
    # The lifecycle transition. For Auto Scaling groups, there are two major
    # lifecycle transitions.
    #
    # - To create a lifecycle hook for scale-out events, specify
    #   `autoscaling:EC2_INSTANCE_LAUNCHING`.
    # - To create a lifecycle hook for scale-in events, specify
    #   `autoscaling:EC2_INSTANCE_TERMINATING`.
    member lifecycle_transition : ::String, "LifecycleTransition", required: true,
      query: {key: "LifecycleTransition", kind: :scalar}

    # Additional information that you want to include any time Amazon EC2
    # Auto Scaling sends a message to the notification target.
    member notification_metadata : ::String, "NotificationMetadata",
      query: {key: "NotificationMetadata", kind: :scalar}

    # The maximum time, in seconds, that can elapse before the lifecycle
    # hook times out. The range is from `30` to `7200` seconds. The default
    # value is `3600` seconds (1 hour).
    member heartbeat_timeout : ::Int32, "HeartbeatTimeout",
      query: {key: "HeartbeatTimeout", kind: :scalar}

    # The action the Auto Scaling group takes when the lifecycle hook
    # timeout elapses or if an unexpected failure occurs. The default value
    # is `ABANDON`.
    #
    # Valid values: `CONTINUE` | `ABANDON`
    member default_result : ::String, "DefaultResult",
      query: {key: "DefaultResult", kind: :scalar}

    # The Amazon Resource Name (ARN) of the notification target that Amazon
    # EC2 Auto Scaling sends notifications to when an instance is in a wait
    # state for the lifecycle hook. You can specify an Amazon SNS topic or
    # an Amazon SQS queue.
    member notification_target_arn : ::String, "NotificationTargetARN",
      query: {key: "NotificationTargetARN", kind: :scalar}

    # The ARN of the IAM role that allows the Auto Scaling group to publish
    # to the specified notification target. For information about creating
    # this role, see [Prepare to add a lifecycle hook to your Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/prepare-for-lifecycle-notifications.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Valid only if the notification target is an Amazon SNS topic or an
    # Amazon SQS queue.
    member role_arn : ::String, "RoleARN",
      query: {key: "RoleARN", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::LifecycleState, LifecycleState,
    {Pending, "Pending", ""},
    {PendingWait, "Pending:Wait", ""},
    {PendingProceed, "Pending:Proceed", ""},
    {Quarantined, "Quarantined", ""},
    {InService, "InService", ""},
    {Terminating, "Terminating", ""},
    {TerminatingWait, "Terminating:Wait", ""},
    {TerminatingProceed, "Terminating:Proceed", ""},
    {TerminatingRetained, "Terminating:Retained", ""},
    {Terminated, "Terminated", ""},
    {Detaching, "Detaching", ""},
    {Detached, "Detached", ""},
    {EnteringStandby, "EnteringStandby", ""},
    {Standby, "Standby", ""},
    {ReplacingRootVolume, "ReplacingRootVolume", ""},
    {ReplacingRootVolumeWait, "ReplacingRootVolume:Wait", ""},
    {ReplacingRootVolumeProceed, "ReplacingRootVolume:Proceed", ""},
    {RootVolumeReplaced, "RootVolumeReplaced", ""},
    {WarmedPending, "Warmed:Pending", ""},
    {WarmedPendingWait, "Warmed:Pending:Wait", ""},
    {WarmedPendingProceed, "Warmed:Pending:Proceed", ""},
    {WarmedPendingRetained, "Warmed:Pending:Retained", ""},
    {WarmedTerminating, "Warmed:Terminating", ""},
    {WarmedTerminatingWait, "Warmed:Terminating:Wait", ""},
    {WarmedTerminatingProceed, "Warmed:Terminating:Proceed", ""},
    {WarmedTerminatingRetained, "Warmed:Terminating:Retained", ""},
    {WarmedTerminated, "Warmed:Terminated", ""},
    {WarmedStopped, "Warmed:Stopped", ""},
    {WarmedRunning, "Warmed:Running", ""},
    {WarmedHibernated, "Warmed:Hibernated", ""},
  )

  # You have already reached a limit for your Amazon EC2 Auto Scaling
  # resources (for example, Auto Scaling groups, launch configurations, or
  # lifecycle hooks). For more information, see
  # [DescribeAccountLimits](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeAccountLimits.html)
  # in the *Amazon EC2 Auto Scaling API Reference*.
  class LimitExceededFault < ServiceError
    query_error
  end

  # Describes the state of a Classic Load Balancer.
  class LoadBalancerState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName",
      xml_read: {name: "LoadBalancerName", kind: :read_text}

    # One of the following load balancer states:
    #
    # - `Adding` - The Auto Scaling instances are being registered with the
    #   load balancer.
    # - `Added` - All Auto Scaling instances are registered with the load
    #   balancer.
    # - `InService` - At least one Auto Scaling instance passed an `ELB`
    #   health check. Note that the load balancer enters this state
    #   immediately if you attach it in the
    #   [CreateAutoScalingGroup](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CreateAutoScalingGroup.html)
    #   API call.
    # - `Removing` - The Auto Scaling instances are being deregistered from
    #   the load balancer. If connection draining is enabled, Elastic Load
    #   Balancing waits for in-flight requests to complete before
    #   deregistering the instances.
    # - `Removed` - All Auto Scaling instances are deregistered from the
    #   load balancer.
    member state : ::String, "State",
      xml_read: {name: "State", kind: :read_text}

    define_shape_methods
  end

  # Describes the state of a target group.
  class LoadBalancerTargetGroupState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the target group.
    member load_balancer_target_group_arn : ::String, "LoadBalancerTargetGroupARN",
      xml_read: {name: "LoadBalancerTargetGroupARN", kind: :read_text}

    # The state of the target group.
    #
    # - `Adding` - The Auto Scaling instances are being registered with the
    #   target group.
    # - `Added` - All Auto Scaling instances are registered with the target
    #   group.
    # - `InService` - At least one Auto Scaling instance passed an `ELB`
    #   health check. Note that the target group enters this state
    #   immediately if you attach it in the
    #   [CreateAutoScalingGroup](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CreateAutoScalingGroup.html)
    #   API call.
    # - `Removing` - The Auto Scaling instances are being deregistered from
    #   the target group. If connection draining is enabled, Elastic Load
    #   Balancing waits for in-flight requests to complete before
    #   deregistering the instances.
    # - `Removed` - All Auto Scaling instances are deregistered from the
    #   target group.
    member state : ::String, "State",
      xml_read: {name: "State", kind: :read_text}

    define_shape_methods
  end

  # A `GetPredictiveScalingForecast` call returns the load forecast for a
  # predictive scaling policy. This structure includes the data points for
  # that load forecast, along with the timestamps of those data points and
  # the metric specification.
  class LoadForecast
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The timestamps for the data points, in UTC format.
    member timestamps : ::Array(::Time), "Timestamps", required: true,
      xml_read: {name: "Timestamps", kind: :list, elem: :read_time}

    # **Required.**
    # The values of the data points.
    member values : ::Array(::Float64), "Values", required: true,
      xml_read: {name: "Values", kind: :list, elem: :read_f64}

    # **Required.**
    # The metric specification for the load forecast.
    member metric_specification : AWS::AutoScaling::PredictiveScalingMetricSpecification, "MetricSpecification", required: true,
      xml_read: {name: "MetricSpecification", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::LocalStorage, LocalStorage,
    {Included, "included", ""},
    {Excluded, "excluded", ""},
    {Required, "required", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::LocalStorageType, LocalStorageType,
    {Hdd, "hdd", ""},
    {Ssd, "ssd", ""},
  )

  # Specifies the minimum and maximum for the `MemoryGiBPerVCpu` object when
  # you specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  class MemoryGiBPerVCpuRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The memory minimum in GiB.
    member min : ::Float64, "Min",
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_f64}

    # The memory maximum in GiB.
    member max : ::Float64, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_f64}

    define_shape_methods
  end

  # Specifies the minimum and maximum for the `MemoryMiB` object when you
  # specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  class MemoryMiBRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The memory minimum in MiB.
    member min : ::Int32, "Min", required: true,
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_i32}

    # The memory maximum in MiB.
    member max : ::Int32, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_i32}

    define_shape_methods
  end

  # Represents a specific metric.
  class Metric
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The namespace of the metric. For more information, see the table in
    # [Amazon Web Services services that publish CloudWatch
    # metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/aws-services-cloudwatch-metrics.html)
    # in the *Amazon CloudWatch User Guide*.
    member namespace : ::String, "Namespace", required: true,
      query: {key: "Namespace", kind: :scalar},
      xml_read: {name: "Namespace", kind: :read_text}

    # **Required.**
    # The name of the metric.
    member metric_name : ::String, "MetricName", required: true,
      query: {key: "MetricName", kind: :scalar},
      xml_read: {name: "MetricName", kind: :read_text}

    # The dimensions for the metric. For the list of available dimensions,
    # see the Amazon Web Services documentation available from the table in
    # [Amazon Web Services services that publish CloudWatch
    # metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/aws-services-cloudwatch-metrics.html)
    # in the *Amazon CloudWatch User Guide*.
    #
    # Conditional: If you published your metric with dimensions, you must
    # specify the same dimensions in your scaling policy.
    member dimensions : ::Array(AWS::AutoScaling::MetricDimension), "Dimensions",
      query: {key: "Dimensions", kind: :list},
      xml_read: {name: "Dimensions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes a metric.
  class MetricCollectionType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # One of the following metrics:
    #
    # - `GroupMinSize`
    # - `GroupMaxSize`
    # - `GroupDesiredCapacity`
    # - `GroupInServiceInstances`
    # - `GroupPendingInstances`
    # - `GroupStandbyInstances`
    # - `GroupTerminatingInstances`
    # - `GroupTotalInstances`
    # - `GroupInServiceCapacity`
    # - `GroupPendingCapacity`
    # - `GroupStandbyCapacity`
    # - `GroupTerminatingCapacity`
    # - `GroupTotalCapacity`
    # - `WarmPoolDesiredCapacity`
    # - `WarmPoolWarmedCapacity`
    # - `WarmPoolPendingCapacity`
    # - `WarmPoolTerminatingCapacity`
    # - `WarmPoolTotalCapacity`
    # - `GroupAndWarmPoolDesiredCapacity`
    # - `GroupAndWarmPoolTotalCapacity`
    member metric : ::String, "Metric",
      xml_read: {name: "Metric", kind: :read_text}

    define_shape_methods
  end

  # The metric data to return. Also defines whether this call is returning
  # data for one metric only, or whether it is performing a math expression
  # on the values of returned metric statistics to create a new time series.
  # A time series is a series of data points, each of which is associated
  # with a timestamp.
  #
  # For more information and examples, see [Advanced predictive scaling
  # policy configurations using custom
  # metrics](https://docs.aws.amazon.com/autoscaling/ec2/userguide/predictive-scaling-customized-metric-specification.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class MetricDataQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A short name that identifies the object's results in the response.
    # This name must be unique among all `MetricDataQuery` objects specified
    # for a single scaling policy. If you are performing math expressions on
    # this set of data, this name represents that data and can serve as a
    # variable in the mathematical expression. The valid characters are
    # letters, numbers, and underscores. The first character must be a
    # lowercase letter.
    member id : ::String, "Id", required: true,
      query: {key: "Id", kind: :scalar},
      xml_read: {name: "Id", kind: :read_text}

    # The math expression to perform on the returned data, if this object is
    # performing a math expression. This expression can use the `Id` of the
    # other metrics to refer to those metrics, and can also use the `Id` of
    # other expressions to use the result of those expressions.
    #
    # Conditional: Within each `MetricDataQuery` object, you must specify
    # either `Expression` or `MetricStat`, but not both.
    member expression : ::String, "Expression",
      query: {key: "Expression", kind: :scalar},
      xml_read: {name: "Expression", kind: :read_text}

    # Information about the metric data to return.
    #
    # Conditional: Within each `MetricDataQuery` object, you must specify
    # either `Expression` or `MetricStat`, but not both.
    member metric_stat : AWS::AutoScaling::MetricStat, "MetricStat",
      query: {key: "MetricStat", kind: :nested},
      xml_read: {name: "MetricStat", kind: :struct}

    # A human-readable label for this metric or expression. This is
    # especially useful if this is a math expression, so that you know what
    # the value represents.
    member label : ::String, "Label",
      query: {key: "Label", kind: :scalar},
      xml_read: {name: "Label", kind: :read_text}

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
    member return_data : ::Bool, "ReturnData",
      query: {key: "ReturnData", kind: :scalar},
      xml_read: {name: "ReturnData", kind: :read_bool}

    define_shape_methods
  end

  # Describes the dimension of a metric.
  class MetricDimension
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the dimension.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar},
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # The value of the dimension.
    member value : ::String, "Value", required: true,
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # Describes a granularity of a metric.
  class MetricGranularityType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The granularity. The only valid value is `1Minute`.
    member granularity : ::String, "Granularity",
      xml_read: {name: "Granularity", kind: :read_text}

    define_shape_methods
  end

  # This structure defines the CloudWatch metric to return, along with the
  # statistic and unit.
  #
  # For more information about the CloudWatch terminology below, see [Amazon
  # CloudWatch
  # concepts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html)
  # in the *Amazon CloudWatch User Guide*.
  class MetricStat
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The CloudWatch metric to return, including the metric name, namespace,
    # and dimensions. To get the exact metric name, namespace, and
    # dimensions, inspect the
    # [Metric](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_Metric.html)
    # object that is returned by a call to
    # [ListMetrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_ListMetrics.html).
    member metric : AWS::AutoScaling::Metric, "Metric", required: true,
      query: {key: "Metric", kind: :nested},
      xml_read: {name: "Metric", kind: :struct}

    # **Required.**
    # The statistic to return. It can include any CloudWatch statistic or
    # extended statistic. For a list of valid values, see the table in
    # [Statistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Statistic)
    # in the *Amazon CloudWatch User Guide*.
    #
    # The most commonly used metrics for predictive scaling are `Average`
    # and `Sum`.
    member stat : ::String, "Stat", required: true,
      query: {key: "Stat", kind: :scalar},
      xml_read: {name: "Stat", kind: :read_text}

    # The unit to use for the returned data points. For a complete list of
    # the units that CloudWatch supports, see the
    # [MetricDatum](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html)
    # data type in the *Amazon CloudWatch API Reference*.
    member unit : ::String, "Unit",
      query: {key: "Unit", kind: :scalar},
      xml_read: {name: "Unit", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::MetricStatistic, MetricStatistic,
    {Average, "Average", ""},
    {Minimum, "Minimum", ""},
    {Maximum, "Maximum", ""},
    {SampleCount, "SampleCount", ""},
    {Sum, "Sum", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::MetricType, MetricType,
    {AsgAverageCpuUtilization, "ASGAverageCPUUtilization", ""},
    {AsgAverageCpuUtilizationHighResolution, "ASGAverageCPUUtilizationHighResolution", ""},
    {AsgAverageNetworkIn, "ASGAverageNetworkIn", ""},
    {AsgAverageNetworkOut, "ASGAverageNetworkOut", ""},
    {AlbRequestCountPerTarget, "ALBRequestCountPerTarget", ""},
  )

  # Use this structure to launch multiple instance types and configure how
  # capacity is distributed across On-Demand, Spot, and supported Capacity
  # Reservation types within a single Auto Scaling group.
  #
  # A mixed instances policy contains information that Amazon EC2 Auto
  # Scaling can use to launch instances, prioritize capacity types, and help
  # optimize your costs. For more information, see [Auto Scaling groups with
  # multiple instance types and purchase
  # options](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-mixed-instances-groups.html)
  # in the *Amazon EC2 Auto Scaling User Guide*. To learn how to prioritize
  # multiple capacity types, see [Use Distribution Segments to target
  # multiple capacity
  # types](https://docs.aws.amazon.com/autoscaling/ec2/userguide/use-distribution-segments.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class MixedInstancesPolicy
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # One or more launch templates and the instance types (overrides) that
    # are used to launch EC2 instances to fulfill the configured capacities.
    member launch_template : AWS::AutoScaling::LaunchTemplate, "LaunchTemplate",
      query: {key: "LaunchTemplate", kind: :nested},
      xml_read: {name: "LaunchTemplate", kind: :struct}

    # The instances distribution.
    member instances_distribution : AWS::AutoScaling::InstancesDistribution, "InstancesDistribution",
      query: {key: "InstancesDistribution", kind: :nested},
      xml_read: {name: "InstancesDistribution", kind: :struct}

    define_shape_methods
  end

  # Specifies the minimum and maximum for the `NetworkBandwidthGbps` object
  # when you specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  #
  # **Note:**
  #
  # Setting the minimum bandwidth does not guarantee that your instance will
  # achieve the minimum bandwidth. Amazon EC2 will identify instance types
  # that support the specified minimum bandwidth, but the actual bandwidth
  # of your instance might go below the specified minimum at times. For more
  # information, see [Available instance
  # bandwidth](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-network-bandwidth.html#available-instance-bandwidth)
  # in the *Amazon EC2 User Guide*.
  class NetworkBandwidthGbpsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum amount of network bandwidth, in gigabits per second
    # (Gbps).
    member min : ::Float64, "Min",
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_f64}

    # The maximum amount of network bandwidth, in gigabits per second
    # (Gbps).
    member max : ::Float64, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_f64}

    define_shape_methods
  end

  # Specifies the minimum and maximum for the `NetworkInterfaceCount` object
  # when you specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  class NetworkInterfaceCountRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum number of network interfaces.
    member min : ::Int32, "Min",
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_i32}

    # The maximum number of network interfaces.
    member max : ::Int32, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_i32}

    define_shape_methods
  end

  # Describes a notification.
  class NotificationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic.
    member topic_arn : ::String, "TopicARN",
      xml_read: {name: "TopicARN", kind: :read_text}

    # One of the following event notification types:
    #
    # - `autoscaling:EC2_INSTANCE_LAUNCH`
    # - `autoscaling:EC2_INSTANCE_LAUNCH_ERROR`
    # - `autoscaling:EC2_INSTANCE_TERMINATE`
    # - `autoscaling:EC2_INSTANCE_TERMINATE_ERROR`
    # - `autoscaling:TEST_NOTIFICATION`
    member notification_type : ::String, "NotificationType",
      xml_read: {name: "NotificationType", kind: :read_text}

    define_shape_methods
  end

  # Describes the entity that manages an Auto Scaling group.
  class Operator
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The service principal that is authorized to manage the Auto Scaling
    # group. When an operator is specified, only the designated operator
    # service principal can make mutating changes to the Auto Scaling group.
    member principal : ::String, "Principal", required: true,
      query: {key: "Principal", kind: :scalar},
      xml_read: {name: "Principal", kind: :read_text}

    define_shape_methods
  end

  # Specify an instance family to use as the baseline reference for CPU
  # performance. All instance types that All instance types that match your
  # specified attributes will be compared against the CPU performance of the
  # referenced instance family, regardless of CPU manufacturer or
  # architecture differences.
  #
  # **Note:**
  #
  # Currently only one instance family can be specified in the list.
  class PerformanceFactorReferenceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance family to use as a baseline reference.
    #
    # **Note:**
    #
    # Make sure that you specify the correct value for the instance family.
    # The instance family is everything before the period (.) in the
    # instance type name. For example, in the instance `c6i.large`, the
    # instance family is `c6i`, not `c6`. For more information, see [Amazon
    # EC2 instance type naming
    # conventions](https://docs.aws.amazon.com/ec2/latest/instancetypes/instance-type-names.html)
    # in *Amazon EC2 Instance Types*.
    #
    # The following instance types are *not supported* for performance
    # protection.
    #
    # - `c1`
    # - `g3| g3s`
    # - `hpc7g`
    # - `m1| m2`
    # - `mac1 | mac2 | mac2-m1ultra | mac2-m2 | mac2-m2pro`
    # - `p3dn | p4d | p5`
    # - `t1`
    # - `u-12tb1 | u-18tb1 | u-24tb1 | u-3tb1 | u-6tb1 | u-9tb1 | u7i-12tb |
    #   u7in-16tb | u7in-24tb | u7in-32tb`
    #
    # If you performance protection by specifying a supported instance
    # family, the returned instance types will exclude the preceding
    # unsupported instance families.
    #
    # If you specify an unsupported instance family as a value for baseline
    # performance, the API returns an empty response.
    member instance_family : ::String, "InstanceFamily",
      query: {key: "InstanceFamily", kind: :scalar},
      xml_read: {name: "InstanceFamily", kind: :read_text}

    define_shape_methods
  end

  class PoliciesType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The scaling policies.
    member scaling_policies : ::Array(AWS::AutoScaling::ScalingPolicy), "ScalingPolicies",
      xml_read: {name: "ScalingPolicies", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Contains the output of PutScalingPolicy.
  class PolicyARNType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "PolicyARN",
      xml_read: {name: "PolicyARN", kind: :read_text}

    # The CloudWatch alarms created for the target tracking scaling policy.
    member alarms : ::Array(AWS::AutoScaling::Alarm), "Alarms",
      xml_read: {name: "Alarms", kind: :list, elem: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::PredefinedLoadMetricType, PredefinedLoadMetricType,
    {AsgTotalCpuUtilization, "ASGTotalCPUUtilization", ""},
    {AsgTotalNetworkIn, "ASGTotalNetworkIn", ""},
    {AsgTotalNetworkOut, "ASGTotalNetworkOut", ""},
    {AlbTargetGroupRequestCount, "ALBTargetGroupRequestCount", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::PredefinedMetricPairType, PredefinedMetricPairType,
    {AsgcpuUtilization, "ASGCPUUtilization", ""},
    {AsgNetworkIn, "ASGNetworkIn", ""},
    {AsgNetworkOut, "ASGNetworkOut", ""},
    {AlbRequestCount, "ALBRequestCount", ""},
  )

  # Represents a predefined metric for a target tracking scaling policy to
  # use with Amazon EC2 Auto Scaling.
  class PredefinedMetricSpecification
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The metric type. The following predefined metrics are available:
    #
    # - `ASGAverageCPUUtilization` - Average CPU utilization of the Auto
    #   Scaling group.
    # - `ASGAverageCPUUtilizationHighResolution` - Average CPU utilization
    #   of the Auto Scaling group using a high-resolution metric.
    # - `ASGAverageNetworkIn` - Average number of bytes received on all
    #   network interfaces by the Auto Scaling group.
    # - `ASGAverageNetworkOut` - Average number of bytes sent out on all
    #   network interfaces by the Auto Scaling group.
    # - `ALBRequestCountPerTarget` - Average Application Load Balancer
    #   request count per target for your Auto Scaling group.
    #
    # **Important:**
    #
    # To help ensure that target tracking has metric data to use for the
    # `ASGAverageCPUUtilizationHighResolution` metric type, configure the
    # Auto Scaling group's launch template and existing instances to publish
    # high-resolution CPU utilization metrics.
    member predefined_metric_type : (AWS::AutoScaling::MetricType | ::String), "PredefinedMetricType", required: true,
      query: {key: "PredefinedMetricType", kind: :scalar},
      xml_read: {name: "PredefinedMetricType", kind: :enum}

    # A label that uniquely identifies a specific Application Load Balancer
    # target group from which to determine the average request count served
    # by your Auto Scaling group. You can't specify a resource label unless
    # the target group is attached to the Auto Scaling group.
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
    member resource_label : ::String, "ResourceLabel",
      query: {key: "ResourceLabel", kind: :scalar},
      xml_read: {name: "ResourceLabel", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::PredefinedScalingMetricType, PredefinedScalingMetricType,
    {AsgAverageCpuUtilization, "ASGAverageCPUUtilization", ""},
    {AsgAverageNetworkIn, "ASGAverageNetworkIn", ""},
    {AsgAverageNetworkOut, "ASGAverageNetworkOut", ""},
    {AlbRequestCountPerTarget, "ALBRequestCountPerTarget", ""},
  )

  # Represents a predictive scaling policy configuration to use with Amazon
  # EC2 Auto Scaling.
  class PredictiveScalingConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # This structure includes the metrics and target utilization to use for
    # predictive scaling.
    #
    # This is an array, but we currently only support a single metric
    # specification. That is, you can specify a target value and a single
    # metric pair, or a target value and one scaling metric and one load
    # metric.
    member metric_specifications : ::Array(AWS::AutoScaling::PredictiveScalingMetricSpecification), "MetricSpecifications", required: true,
      query: {key: "MetricSpecifications", kind: :list},
      xml_read: {name: "MetricSpecifications", kind: :list, elem: :struct}

    # The predictive scaling mode. Defaults to `ForecastOnly` if not
    # specified.
    member mode : (AWS::AutoScaling::PredictiveScalingMode | ::String), "Mode",
      query: {key: "Mode", kind: :scalar},
      xml_read: {name: "Mode", kind: :enum}

    # The amount of time, in seconds, by which the instance launch time can
    # be advanced. For example, the forecast says to add capacity at 10:00
    # AM, and you choose to pre-launch instances by 5 minutes. In that case,
    # the instances will be launched at 9:55 AM. The intention is to give
    # resources time to be provisioned. It can take a few minutes to launch
    # an EC2 instance. The actual amount of time required depends on several
    # factors, such as the size of the instance and whether there are
    # startup scripts to complete.
    #
    # The value must be less than the forecast interval duration of 3600
    # seconds (60 minutes). Defaults to 300 seconds if not specified.
    member scheduling_buffer_time : ::Int32, "SchedulingBufferTime",
      query: {key: "SchedulingBufferTime", kind: :scalar},
      xml_read: {name: "SchedulingBufferTime", kind: :read_i32}

    # Defines the behavior that should be applied if the forecast capacity
    # approaches or exceeds the maximum capacity of the Auto Scaling group.
    # Defaults to `HonorMaxCapacity` if not specified.
    #
    # The following are possible values:
    #
    # - `HonorMaxCapacity` - Amazon EC2 Auto Scaling can't increase the
    #   maximum capacity of the group when the forecast capacity is close to
    #   or exceeds the maximum capacity.
    # - `IncreaseMaxCapacity` - Amazon EC2 Auto Scaling can increase the
    #   maximum capacity of the group when the forecast capacity is close to
    #   or exceeds the maximum capacity. The upper limit is determined by
    #   the forecasted capacity and the value for `MaxCapacityBuffer`.
    #
    # **Important:**
    #
    # Use caution when allowing the maximum capacity to be automatically
    # increased. This can lead to more instances being launched than
    # intended if the increased maximum capacity is not monitored and
    # managed. The increased maximum capacity then becomes the new normal
    # maximum capacity for the Auto Scaling group until you manually update
    # it. The maximum capacity does not automatically decrease back to the
    # original maximum.
    member max_capacity_breach_behavior : (AWS::AutoScaling::PredictiveScalingMaxCapacityBreachBehavior | ::String), "MaxCapacityBreachBehavior",
      query: {key: "MaxCapacityBreachBehavior", kind: :scalar},
      xml_read: {name: "MaxCapacityBreachBehavior", kind: :enum}

    # The size of the capacity buffer to use when the forecast capacity is
    # close to or exceeds the maximum capacity. The value is specified as a
    # percentage relative to the forecast capacity. For example, if the
    # buffer is 10, this means a 10 percent buffer, such that if the
    # forecast capacity is 50, and the maximum capacity is 40, then the
    # effective maximum capacity is 55.
    #
    # If set to 0, Amazon EC2 Auto Scaling may scale capacity higher than
    # the maximum capacity to equal but not exceed forecast capacity.
    #
    # Required if the `MaxCapacityBreachBehavior` property is set to
    # `IncreaseMaxCapacity`, and cannot be used otherwise.
    member max_capacity_buffer : ::Int32, "MaxCapacityBuffer",
      query: {key: "MaxCapacityBuffer", kind: :scalar},
      xml_read: {name: "MaxCapacityBuffer", kind: :read_i32}

    define_shape_methods
  end

  # Describes a customized capacity metric for a predictive scaling policy.
  class PredictiveScalingCustomizedCapacityMetric
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # One or more metric data queries to provide the data points for a
    # capacity metric. Use multiple metric data queries only if you are
    # performing a math expression on returned data.
    member metric_data_queries : ::Array(AWS::AutoScaling::MetricDataQuery), "MetricDataQueries", required: true,
      query: {key: "MetricDataQueries", kind: :list},
      xml_read: {name: "MetricDataQueries", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes a custom load metric for a predictive scaling policy.
  class PredictiveScalingCustomizedLoadMetric
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # One or more metric data queries to provide the data points for a load
    # metric. Use multiple metric data queries only if you are performing a
    # math expression on returned data.
    member metric_data_queries : ::Array(AWS::AutoScaling::MetricDataQuery), "MetricDataQueries", required: true,
      query: {key: "MetricDataQueries", kind: :list},
      xml_read: {name: "MetricDataQueries", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes a custom scaling metric for a predictive scaling policy.
  class PredictiveScalingCustomizedScalingMetric
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # One or more metric data queries to provide the data points for a
    # scaling metric. Use multiple metric data queries only if you are
    # performing a math expression on returned data.
    member metric_data_queries : ::Array(AWS::AutoScaling::MetricDataQuery), "MetricDataQueries", required: true,
      query: {key: "MetricDataQueries", kind: :list},
      xml_read: {name: "MetricDataQueries", kind: :list, elem: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::PredictiveScalingMaxCapacityBreachBehavior, PredictiveScalingMaxCapacityBreachBehavior,
    {HonorMaxCapacity, "HonorMaxCapacity", ""},
    {IncreaseMaxCapacity, "IncreaseMaxCapacity", ""},
  )

  # This structure specifies the metrics and target utilization settings for
  # a predictive scaling policy.
  #
  # You must specify either a metric pair, or a load metric and a scaling
  # metric individually. Specifying a metric pair instead of individual
  # metrics provides a simpler way to configure metrics for a scaling
  # policy. You choose the metric pair, and the policy automatically knows
  # the correct sum and average statistics to use for the load metric and
  # the scaling metric.
  #
  # Example
  #
  # - You create a predictive scaling policy and specify `ALBRequestCount`
  #   as the value for the metric pair and `1000.0` as the target value. For
  #   this type of metric, you must provide the metric dimension for the
  #   corresponding target group, so you also provide a resource label for
  #   the Application Load Balancer target group that is attached to your
  #   Auto Scaling group.
  # - The number of requests the target group receives per minute provides
  #   the load metric, and the request count averaged between the members of
  #   the target group provides the scaling metric. In CloudWatch, this
  #   refers to the `RequestCount` and `RequestCountPerTarget` metrics,
  #   respectively.
  # - For optimal use of predictive scaling, you adhere to the best practice
  #   of using a dynamic scaling policy to automatically scale between the
  #   minimum capacity and maximum capacity in response to real-time changes
  #   in resource utilization.
  # - Amazon EC2 Auto Scaling consumes data points for the load metric over
  #   the last 14 days and creates an hourly load forecast for predictive
  #   scaling. (A minimum of 24 hours of data is required.)
  # - After creating the load forecast, Amazon EC2 Auto Scaling determines
  #   when to reduce or increase the capacity of your Auto Scaling group in
  #   each hour of the forecast period so that the average number of
  #   requests received by each instance is as close to 1000 requests per
  #   minute as possible at all times.
  #
  # For information about using custom metrics with predictive scaling, see
  # [Advanced predictive scaling policy configurations using custom
  # metrics](https://docs.aws.amazon.com/autoscaling/ec2/userguide/predictive-scaling-customized-metric-specification.html)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class PredictiveScalingMetricSpecification
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Specifies the target utilization.
    #
    # **Note:**
    #
    # Some metrics are based on a count instead of a percentage, such as the
    # request count for an Application Load Balancer or the number of
    # messages in an SQS queue. If the scaling policy specifies one of these
    # metrics, specify the target utilization as the optimal average request
    # or message count per instance during any one-minute interval.
    member target_value : ::Float64, "TargetValue", required: true,
      query: {key: "TargetValue", kind: :scalar},
      xml_read: {name: "TargetValue", kind: :read_f64}

    # The predefined metric pair specification from which Amazon EC2 Auto
    # Scaling determines the appropriate scaling metric and load metric to
    # use.
    member predefined_metric_pair_specification : AWS::AutoScaling::PredictiveScalingPredefinedMetricPair, "PredefinedMetricPairSpecification",
      query: {key: "PredefinedMetricPairSpecification", kind: :nested},
      xml_read: {name: "PredefinedMetricPairSpecification", kind: :struct}

    # The predefined scaling metric specification.
    member predefined_scaling_metric_specification : AWS::AutoScaling::PredictiveScalingPredefinedScalingMetric, "PredefinedScalingMetricSpecification",
      query: {key: "PredefinedScalingMetricSpecification", kind: :nested},
      xml_read: {name: "PredefinedScalingMetricSpecification", kind: :struct}

    # The predefined load metric specification.
    member predefined_load_metric_specification : AWS::AutoScaling::PredictiveScalingPredefinedLoadMetric, "PredefinedLoadMetricSpecification",
      query: {key: "PredefinedLoadMetricSpecification", kind: :nested},
      xml_read: {name: "PredefinedLoadMetricSpecification", kind: :struct}

    # The customized scaling metric specification.
    member customized_scaling_metric_specification : AWS::AutoScaling::PredictiveScalingCustomizedScalingMetric, "CustomizedScalingMetricSpecification",
      query: {key: "CustomizedScalingMetricSpecification", kind: :nested},
      xml_read: {name: "CustomizedScalingMetricSpecification", kind: :struct}

    # The customized load metric specification.
    member customized_load_metric_specification : AWS::AutoScaling::PredictiveScalingCustomizedLoadMetric, "CustomizedLoadMetricSpecification",
      query: {key: "CustomizedLoadMetricSpecification", kind: :nested},
      xml_read: {name: "CustomizedLoadMetricSpecification", kind: :struct}

    # The customized capacity metric specification.
    member customized_capacity_metric_specification : AWS::AutoScaling::PredictiveScalingCustomizedCapacityMetric, "CustomizedCapacityMetricSpecification",
      query: {key: "CustomizedCapacityMetricSpecification", kind: :nested},
      xml_read: {name: "CustomizedCapacityMetricSpecification", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::PredictiveScalingMode, PredictiveScalingMode,
    {ForecastAndScale, "ForecastAndScale", ""},
    {ForecastOnly, "ForecastOnly", ""},
  )

  # Describes a load metric for a predictive scaling policy.
  #
  # When returned in the output of `DescribePolicies`, it indicates that a
  # predictive scaling policy uses individually specified load and scaling
  # metrics instead of a metric pair.
  class PredictiveScalingPredefinedLoadMetric
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The metric type.
    member predefined_metric_type : (AWS::AutoScaling::PredefinedLoadMetricType | ::String), "PredefinedMetricType", required: true,
      query: {key: "PredefinedMetricType", kind: :scalar},
      xml_read: {name: "PredefinedMetricType", kind: :enum}

    # A label that uniquely identifies a specific Application Load Balancer
    # target group from which to determine the request count served by your
    # Auto Scaling group. You can't specify a resource label unless the
    # target group is attached to the Auto Scaling group.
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
    member resource_label : ::String, "ResourceLabel",
      query: {key: "ResourceLabel", kind: :scalar},
      xml_read: {name: "ResourceLabel", kind: :read_text}

    define_shape_methods
  end

  # Represents a metric pair for a predictive scaling policy.
  class PredictiveScalingPredefinedMetricPair
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Indicates which metrics to use. There are two different types of
    # metrics for each metric type: one is a load metric and one is a
    # scaling metric. For example, if the metric type is
    # `ASGCPUUtilization`, the Auto Scaling group's total CPU metric is used
    # as the load metric, and the average CPU metric is used for the scaling
    # metric.
    member predefined_metric_type : (AWS::AutoScaling::PredefinedMetricPairType | ::String), "PredefinedMetricType", required: true,
      query: {key: "PredefinedMetricType", kind: :scalar},
      xml_read: {name: "PredefinedMetricType", kind: :enum}

    # A label that uniquely identifies a specific Application Load Balancer
    # target group from which to determine the total and average request
    # count served by your Auto Scaling group. You can't specify a resource
    # label unless the target group is attached to the Auto Scaling group.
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
    member resource_label : ::String, "ResourceLabel",
      query: {key: "ResourceLabel", kind: :scalar},
      xml_read: {name: "ResourceLabel", kind: :read_text}

    define_shape_methods
  end

  # Describes a scaling metric for a predictive scaling policy.
  #
  # When returned in the output of `DescribePolicies`, it indicates that a
  # predictive scaling policy uses individually specified load and scaling
  # metrics instead of a metric pair.
  class PredictiveScalingPredefinedScalingMetric
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The metric type.
    member predefined_metric_type : (AWS::AutoScaling::PredefinedScalingMetricType | ::String), "PredefinedMetricType", required: true,
      query: {key: "PredefinedMetricType", kind: :scalar},
      xml_read: {name: "PredefinedMetricType", kind: :enum}

    # A label that uniquely identifies a specific Application Load Balancer
    # target group from which to determine the average request count served
    # by your Auto Scaling group. You can't specify a resource label unless
    # the target group is attached to the Auto Scaling group.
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
    member resource_label : ::String, "ResourceLabel",
      query: {key: "ResourceLabel", kind: :scalar},
      xml_read: {name: "ResourceLabel", kind: :read_text}

    define_shape_methods
  end

  # Describes a process type.
  #
  # For more information, see [Types of
  # processes](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-suspend-resume-processes.html#process-types)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class ProcessType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # One of the following processes:
    #
    # - `Launch`
    # - `Terminate`
    # - `AddToLoadBalancer`
    # - `AlarmNotification`
    # - `AZRebalance`
    # - `HealthCheck`
    # - `InstanceRefresh`
    # - `ReplaceUnhealthy`
    # - `ScheduledActions`
    member process_name : ::String, "ProcessName", required: true,
      xml_read: {name: "ProcessName", kind: :read_text}

    define_shape_methods
  end

  class ProcessesType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The names of the process types.
    member processes : ::Array(AWS::AutoScaling::ProcessType), "Processes",
      xml_read: {name: "Processes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class PutAccountSettingAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class PutAccountSettingType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the account setting to modify. Each account setting has a
    # unique name that identifies the specific feature it controls.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # The value for the account setting.
    member value : ::String, "Value", required: true,
      query: {key: "Value", kind: :scalar}

    define_shape_methods
  end

  class PutLifecycleHookAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class PutLifecycleHookType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the lifecycle hook.
    member lifecycle_hook_name : ::String, "LifecycleHookName", required: true,
      query: {key: "LifecycleHookName", kind: :scalar}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The lifecycle transition. For Auto Scaling groups, there are two major
    # lifecycle transitions.
    #
    # - To create a lifecycle hook for scale-out events, specify
    #   `autoscaling:EC2_INSTANCE_LAUNCHING`.
    # - To create a lifecycle hook for scale-in events, specify
    #   `autoscaling:EC2_INSTANCE_TERMINATING`.
    #
    # Required for new lifecycle hooks, but optional when updating existing
    # hooks.
    member lifecycle_transition : ::String, "LifecycleTransition",
      query: {key: "LifecycleTransition", kind: :scalar}

    # The ARN of the IAM role that allows the Auto Scaling group to publish
    # to the specified notification target.
    #
    # Valid only if the notification target is an Amazon SNS topic or an
    # Amazon SQS queue. Required for new lifecycle hooks, but optional when
    # updating existing hooks.
    member role_arn : ::String, "RoleARN",
      query: {key: "RoleARN", kind: :scalar}

    # The Amazon Resource Name (ARN) of the notification target that Amazon
    # EC2 Auto Scaling uses to notify you when an instance is in a wait
    # state for the lifecycle hook. You can specify either an Amazon SNS
    # topic or an Amazon SQS queue.
    #
    # If you specify an empty string, this overrides the current ARN.
    #
    # This operation uses the JSON format when sending notifications to an
    # Amazon SQS queue, and an email key-value pair format when sending
    # notifications to an Amazon SNS topic.
    #
    # When you specify a notification target, Amazon EC2 Auto Scaling sends
    # it a test message. Test messages contain the following additional
    # key-value pair: `"Event": "autoscaling:TEST_NOTIFICATION"`.
    member notification_target_arn : ::String, "NotificationTargetARN",
      query: {key: "NotificationTargetARN", kind: :scalar}

    # Additional information that you want to include any time Amazon EC2
    # Auto Scaling sends a message to the notification target.
    member notification_metadata : ::String, "NotificationMetadata",
      query: {key: "NotificationMetadata", kind: :scalar}

    # The maximum time, in seconds, that can elapse before the lifecycle
    # hook times out. The range is from `30` to `7200` seconds. The default
    # value is `3600` seconds (1 hour).
    member heartbeat_timeout : ::Int32, "HeartbeatTimeout",
      query: {key: "HeartbeatTimeout", kind: :scalar}

    # The action the Auto Scaling group takes when the lifecycle hook
    # timeout elapses or if an unexpected failure occurs. The default value
    # is `ABANDON`.
    #
    # Valid values: `CONTINUE` | `ABANDON`
    member default_result : ::String, "DefaultResult",
      query: {key: "DefaultResult", kind: :scalar}

    define_shape_methods
  end

  class PutNotificationConfigurationType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic.
    member topic_arn : ::String, "TopicARN", required: true,
      query: {key: "TopicARN", kind: :scalar}

    # **Required.**
    # The type of event that causes the notification to be sent. To query
    # the notification types supported by Amazon EC2 Auto Scaling, call the
    # [DescribeAutoScalingNotificationTypes](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeAutoScalingNotificationTypes.html)
    # API.
    member notification_types : ::Array(::String), "NotificationTypes", required: true,
      query: {key: "NotificationTypes", kind: :list}

    define_shape_methods
  end

  class PutScalingPolicyType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # One of the following policy types:
    #
    # - `TargetTrackingScaling`
    # - `StepScaling`
    # - `SimpleScaling` (default)
    # - `PredictiveScaling`
    member policy_type : ::String, "PolicyType",
      query: {key: "PolicyType", kind: :scalar}

    # Specifies how the scaling adjustment is interpreted (for example, an
    # absolute number or a percentage). The valid values are
    # `ChangeInCapacity`, `ExactCapacity`, and `PercentChangeInCapacity`.
    #
    # Required if the policy type is `StepScaling` or `SimpleScaling`. For
    # more information, see [Scaling adjustment
    # types](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-scaling-simple-step.html#as-scaling-adjustment)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member adjustment_type : ::String, "AdjustmentType",
      query: {key: "AdjustmentType", kind: :scalar}

    # Available for backward compatibility. Use `MinAdjustmentMagnitude`
    # instead.
    member min_adjustment_step : ::Int32, "MinAdjustmentStep",
      query: {key: "MinAdjustmentStep", kind: :scalar}

    # The minimum value to scale by when the adjustment type is
    # `PercentChangeInCapacity`. For example, suppose that you create a step
    # scaling policy to scale out an Auto Scaling group by 25 percent and
    # you specify a `MinAdjustmentMagnitude` of 2. If the group has 4
    # instances and the scaling policy is performed, 25 percent of 4 is 1.
    # However, because you specified a `MinAdjustmentMagnitude` of 2, Amazon
    # EC2 Auto Scaling scales out the group by 2 instances.
    #
    # Valid only if the policy type is `StepScaling` or `SimpleScaling`. For
    # more information, see [Scaling adjustment
    # types](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-scaling-simple-step.html#as-scaling-adjustment)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # **Note:**
    #
    # Some Auto Scaling groups use instance weights. In this case, set the
    # `MinAdjustmentMagnitude` to a value that is at least as large as your
    # largest instance weight.
    member min_adjustment_magnitude : ::Int32, "MinAdjustmentMagnitude",
      query: {key: "MinAdjustmentMagnitude", kind: :scalar}

    # The amount by which to scale, based on the specified adjustment type.
    # A positive value adds to the current capacity while a negative number
    # removes from the current capacity. For exact capacity, you must
    # specify a non-negative value.
    #
    # Required if the policy type is `SimpleScaling`. (Not used with any
    # other policy type.)
    member scaling_adjustment : ::Int32, "ScalingAdjustment",
      query: {key: "ScalingAdjustment", kind: :scalar}

    # A cooldown period, in seconds, that applies to a specific simple
    # scaling policy. When a cooldown period is specified here, it overrides
    # the default cooldown.
    #
    # Valid only if the policy type is `SimpleScaling`. For more
    # information, see [Scaling cooldowns for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-cooldowns.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Default: None
    member cooldown : ::Int32, "Cooldown",
      query: {key: "Cooldown", kind: :scalar}

    # The aggregation type for the CloudWatch metrics. The valid values are
    # `Minimum`, `Maximum`, and `Average`. If the aggregation type is null,
    # the value is treated as `Average`.
    #
    # Valid only if the policy type is `StepScaling`.
    member metric_aggregation_type : ::String, "MetricAggregationType",
      query: {key: "MetricAggregationType", kind: :scalar}

    # A set of adjustments that enable you to scale based on the size of the
    # alarm breach.
    #
    # Required if the policy type is `StepScaling`. (Not used with any other
    # policy type.)
    member step_adjustments : ::Array(AWS::AutoScaling::StepAdjustment), "StepAdjustments",
      query: {key: "StepAdjustments", kind: :list}

    # *Not needed if the default instance warmup is defined for the group.*
    #
    # The estimated time, in seconds, until a newly launched instance can
    # contribute to the CloudWatch metrics. This warm-up period applies to
    # instances launched due to a specific target tracking or step scaling
    # policy. When a warm-up period is specified here, it overrides the
    # default instance warmup.
    #
    # Valid only if the policy type is `TargetTrackingScaling` or
    # `StepScaling`.
    #
    # **Note:**
    #
    # The default is to use the value for the default instance warmup
    # defined for the group. If default instance warmup is null, then
    # `EstimatedInstanceWarmup` falls back to the value of default cooldown.
    member estimated_instance_warmup : ::Int32, "EstimatedInstanceWarmup",
      query: {key: "EstimatedInstanceWarmup", kind: :scalar}

    # A target tracking scaling policy. Provides support for predefined or
    # custom metrics.
    #
    # The following predefined metrics are available:
    #
    # - `ASGAverageCPUUtilization`
    # - `ASGAverageCPUUtilizationHighResolution`
    # - `ASGAverageNetworkIn`
    # - `ASGAverageNetworkOut`
    # - `ALBRequestCountPerTarget`
    #
    # If you specify `ALBRequestCountPerTarget` for the metric, you must
    # specify the `ResourceLabel` property with the
    # `PredefinedMetricSpecification`.
    #
    # For more information, see
    # [TargetTrackingConfiguration](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_TargetTrackingConfiguration.html)
    # in the *Amazon EC2 Auto Scaling API Reference*.
    #
    # Required if the policy type is `TargetTrackingScaling`.
    member target_tracking_configuration : AWS::AutoScaling::TargetTrackingConfiguration, "TargetTrackingConfiguration",
      query: {key: "TargetTrackingConfiguration", kind: :nested}

    # Indicates whether the scaling policy is enabled or disabled. The
    # default is enabled. For more information, see [Disable a scaling
    # policy for an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-enable-disable-scaling-policy.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    # A predictive scaling policy. Provides support for predefined and
    # custom metrics.
    #
    # Predefined metrics include CPU utilization, network in/out, and the
    # Application Load Balancer request count.
    #
    # For more information, see
    # [PredictiveScalingConfiguration](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_PredictiveScalingConfiguration.html)
    # in the *Amazon EC2 Auto Scaling API Reference*.
    #
    # Required if the policy type is `PredictiveScaling`.
    member predictive_scaling_configuration : AWS::AutoScaling::PredictiveScalingConfiguration, "PredictiveScalingConfiguration",
      query: {key: "PredictiveScalingConfiguration", kind: :nested}

    define_shape_methods
  end

  class PutScheduledUpdateGroupActionType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The name of this scaling action.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true,
      query: {key: "ScheduledActionName", kind: :scalar}

    # This property is no longer used.
    member time : ::Time, "Time",
      query: {key: "Time", kind: :scalar}

    # The date and time for this action to start, in YYYY-MM-DDThh:mm:ssZ
    # format in UTC/GMT only and in quotes (for example,
    # `"2021-06-01T00:00:00Z"`).
    #
    # If you specify `Recurrence` and `StartTime`, Amazon EC2 Auto Scaling
    # performs the action at this time, and then performs the action based
    # on the specified recurrence.
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The date and time for the recurring schedule to end, in UTC. For
    # example, `"2021-06-01T00:00:00Z"`.
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # The recurring schedule for this action. This format consists of five
    # fields separated by white spaces: [Minute] [Hour] [Day_of_Month]
    # [Month_of_Year] [Day_of_Week]. The value must be in quotes (for
    # example, `"30 0 1 1,6,12 *"`). For more information about this format,
    # see [Crontab](http://crontab.org).
    #
    # When `StartTime` and `EndTime` are specified with `Recurrence`, they
    # form the boundaries of when the recurring action starts and stops.
    #
    # Cron expressions use Universal Coordinated Time (UTC) by default.
    member recurrence : ::String, "Recurrence",
      query: {key: "Recurrence", kind: :scalar}

    # The minimum size of the Auto Scaling group.
    member min_size : ::Int32, "MinSize",
      query: {key: "MinSize", kind: :scalar}

    # The maximum size of the Auto Scaling group.
    member max_size : ::Int32, "MaxSize",
      query: {key: "MaxSize", kind: :scalar}

    # The desired capacity is the initial capacity of the Auto Scaling group
    # after the scheduled action runs and the capacity it attempts to
    # maintain. It can scale beyond this capacity if you add more scaling
    # conditions.
    #
    # **Note:**
    #
    # You must specify at least one of the following properties: `MaxSize`,
    # `MinSize`, or `DesiredCapacity`.
    member desired_capacity : ::Int32, "DesiredCapacity",
      query: {key: "DesiredCapacity", kind: :scalar}

    # Specifies the time zone for a cron expression. If a time zone is not
    # provided, UTC is used by default.
    #
    # Valid values are the canonical names of the IANA time zones, derived
    # from the IANA Time Zone Database (such as `Etc/GMT+9` or
    # `Pacific/Tahiti`). For more information, see
    # [https://en.wikipedia.org/wiki/List_of_tz_database_time_zones](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones).
    member time_zone : ::String, "TimeZone",
      query: {key: "TimeZone", kind: :scalar}

    define_shape_methods
  end

  class PutWarmPoolAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class PutWarmPoolType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # Specifies the maximum number of instances that are allowed to be in
    # the warm pool or in any state except `Terminated` for the Auto Scaling
    # group. This is an optional property. Specify it only if you do not
    # want the warm pool size to be determined by the difference between the
    # group's maximum capacity and its desired capacity.
    #
    # **Important:**
    #
    # If a value for `MaxGroupPreparedCapacity` is not specified, Amazon EC2
    # Auto Scaling launches and maintains the difference between the group's
    # maximum capacity and its desired capacity. If you specify a value for
    # `MaxGroupPreparedCapacity`, Amazon EC2 Auto Scaling uses the
    # difference between the `MaxGroupPreparedCapacity` and the desired
    # capacity instead.
    #
    # The size of the warm pool is dynamic. Only when
    # `MaxGroupPreparedCapacity` and `MinSize` are set to the same value
    # does the warm pool have an absolute size.
    #
    # If the desired capacity of the Auto Scaling group is higher than the
    # `MaxGroupPreparedCapacity`, the capacity of the warm pool is 0, unless
    # you specify a value for `MinSize`. To remove a value that you
    # previously set, include the property but specify -1 for the value.
    member max_group_prepared_capacity : ::Int32, "MaxGroupPreparedCapacity",
      query: {key: "MaxGroupPreparedCapacity", kind: :scalar}

    # Specifies the minimum number of instances to maintain in the warm
    # pool. This helps you to ensure that there is always a certain number
    # of warmed instances available to handle traffic spikes. Defaults to 0
    # if not specified.
    member min_size : ::Int32, "MinSize",
      query: {key: "MinSize", kind: :scalar}

    # Sets the instance state to transition to after the lifecycle actions
    # are complete. Default is `Stopped`.
    member pool_state : (AWS::AutoScaling::WarmPoolState | ::String), "PoolState",
      query: {key: "PoolState", kind: :scalar}

    # Indicates whether instances in the Auto Scaling group can be returned
    # to the warm pool on scale in. The default is to terminate instances in
    # the Auto Scaling group when the group scales in.
    member instance_reuse_policy : AWS::AutoScaling::InstanceReusePolicy, "InstanceReusePolicy",
      query: {key: "InstanceReusePolicy", kind: :nested}

    define_shape_methods
  end

  class RecordLifecycleActionHeartbeatAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class RecordLifecycleActionHeartbeatType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the lifecycle hook.
    member lifecycle_hook_name : ::String, "LifecycleHookName", required: true,
      query: {key: "LifecycleHookName", kind: :scalar}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # A token that uniquely identifies a specific lifecycle action
    # associated with an instance. Amazon EC2 Auto Scaling sends this token
    # to the notification target that you specified when you created the
    # lifecycle hook.
    member lifecycle_action_token : ::String, "LifecycleActionToken",
      query: {key: "LifecycleActionToken", kind: :scalar}

    # The ID of the instance.
    member instance_id : ::String, "InstanceId",
      query: {key: "InstanceId", kind: :scalar}

    define_shape_methods
  end

  # Describes the preferences for an instance refresh.
  class RefreshPreferences
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the minimum percentage of the group to keep in service,
    # healthy, and ready to use to support your workload to allow the
    # operation to continue. The value is expressed as a percentage of the
    # desired capacity of the Auto Scaling group. Value range is 0 to 100.
    #
    # If you do not specify this property, the default is 90 percent, or the
    # percentage set in the instance maintenance policy for the Auto Scaling
    # group, if defined.
    member min_healthy_percentage : ::Int32, "MinHealthyPercentage",
      query: {key: "MinHealthyPercentage", kind: :scalar},
      xml_read: {name: "MinHealthyPercentage", kind: :read_i32}

    # A time period, in seconds, during which an instance refresh waits
    # before moving on to replacing the next instance after a new instance
    # enters the `InService` state.
    #
    # This property is not required for normal usage. Instead, use the
    # `DefaultInstanceWarmup` property of the Auto Scaling group. The
    # `InstanceWarmup` and `DefaultInstanceWarmup` properties work the same
    # way. Only specify this property if you must override the
    # `DefaultInstanceWarmup` property.
    #
    # If you do not specify this property, the instance warmup by default is
    # the value of the `DefaultInstanceWarmup` property, if defined (which
    # is recommended in all cases), or the `HealthCheckGracePeriod` property
    # otherwise.
    member instance_warmup : ::Int32, "InstanceWarmup",
      query: {key: "InstanceWarmup", kind: :scalar},
      xml_read: {name: "InstanceWarmup", kind: :read_i32}

    # (Optional) Threshold values for each checkpoint in ascending order.
    # Each number must be unique. To replace all instances in the Auto
    # Scaling group, the last number in the array must be `100`.
    #
    # For usage examples, see [Add checkpoints to an instance
    # refresh](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-adding-checkpoints-instance-refresh.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member checkpoint_percentages : ::Array(::Int32), "CheckpointPercentages",
      query: {key: "CheckpointPercentages", kind: :list},
      xml_read: {name: "CheckpointPercentages", kind: :list, elem: :read_i32}

    # (Optional) The amount of time, in seconds, to wait after a checkpoint
    # before continuing. This property is optional, but if you specify a
    # value for it, you must also specify a value for
    # `CheckpointPercentages`. If you specify a value for
    # `CheckpointPercentages` and not for `CheckpointDelay`, the
    # `CheckpointDelay` defaults to `3600` (1 hour).
    member checkpoint_delay : ::Int32, "CheckpointDelay",
      query: {key: "CheckpointDelay", kind: :scalar},
      xml_read: {name: "CheckpointDelay", kind: :read_i32}

    # (Optional) Indicates whether skip matching is enabled. If enabled
    # (`true`), then Amazon EC2 Auto Scaling skips replacing instances that
    # match the desired configuration. If no desired configuration is
    # specified, then it skips replacing instances that have the same launch
    # template and instance types that the Auto Scaling group was using
    # before the start of the instance refresh. The default is `false`.
    #
    # For more information, see [Use an instance refresh with skip
    # matching](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-refresh-skip-matching.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member skip_matching : ::Bool, "SkipMatching",
      query: {key: "SkipMatching", kind: :scalar},
      xml_read: {name: "SkipMatching", kind: :read_bool}

    # (Optional) Indicates whether to roll back the Auto Scaling group to
    # its previous configuration if the instance refresh fails or a
    # CloudWatch alarm threshold is met. The default is `false`.
    #
    # A rollback is not supported in the following situations:
    #
    # - There is no desired configuration specified for the instance
    #   refresh.
    # - The Auto Scaling group has a launch template that uses an Amazon Web
    #   Services Systems Manager parameter instead of an AMI ID for the
    #   `ImageId` property.
    # - The Auto Scaling group uses the launch template's `$Latest` or
    #   `$Default` version.
    #
    # For more information, see [Undo changes with a
    # rollback](https://docs.aws.amazon.com/autoscaling/ec2/userguide/instance-refresh-rollback.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member auto_rollback : ::Bool, "AutoRollback",
      query: {key: "AutoRollback", kind: :scalar},
      xml_read: {name: "AutoRollback", kind: :read_bool}

    # Choose the behavior that you want Amazon EC2 Auto Scaling to use if
    # instances protected from scale in are found.
    #
    # The following lists the valid values:
    #
    # Refresh
    #
    # Amazon EC2 Auto Scaling replaces instances that are protected from
    # scale in.
    #
    # Ignore
    #
    # Amazon EC2 Auto Scaling ignores instances that are protected from
    # scale in and continues to replace instances that are not protected.
    #
    # Wait (default)
    #
    # Amazon EC2 Auto Scaling waits one hour for you to remove scale-in
    # protection. Otherwise, the instance refresh will fail.
    member scale_in_protected_instances : (AWS::AutoScaling::ScaleInProtectedInstances | ::String), "ScaleInProtectedInstances",
      query: {key: "ScaleInProtectedInstances", kind: :scalar},
      xml_read: {name: "ScaleInProtectedInstances", kind: :enum}

    # Choose the behavior that you want Amazon EC2 Auto Scaling to use if
    # instances in `Standby` state are found.
    #
    # The following lists the valid values:
    #
    # Terminate
    #
    # Amazon EC2 Auto Scaling terminates instances that are in `Standby`.
    #
    # Ignore
    #
    # Amazon EC2 Auto Scaling ignores instances that are in `Standby` and
    # continues to replace instances that are in the `InService` state.
    #
    # Wait (default)
    #
    # Amazon EC2 Auto Scaling waits one hour for you to return the instances
    # to service. Otherwise, the instance refresh will fail.
    member standby_instances : (AWS::AutoScaling::StandbyInstances | ::String), "StandbyInstances",
      query: {key: "StandbyInstances", kind: :scalar},
      xml_read: {name: "StandbyInstances", kind: :enum}

    # (Optional) The CloudWatch alarm specification. CloudWatch alarms can
    # be used to identify any issues and fail the operation if an alarm
    # threshold is met.
    member alarm_specification : AWS::AutoScaling::AlarmSpecification, "AlarmSpecification",
      query: {key: "AlarmSpecification", kind: :nested},
      xml_read: {name: "AlarmSpecification", kind: :struct}

    # Specifies the maximum percentage of the group that can be in service
    # and healthy, or pending, to support your workload when replacing
    # instances. The value is expressed as a percentage of the desired
    # capacity of the Auto Scaling group. Value range is 100 to 200.
    #
    # If you specify `MaxHealthyPercentage`, you must also specify
    # `MinHealthyPercentage`, and the difference between them cannot be
    # greater than 100. A larger range increases the number of instances
    # that can be replaced at the same time.
    #
    # If you do not specify this property, the default is 100 percent, or
    # the percentage set in the instance maintenance policy for the Auto
    # Scaling group, if defined.
    #
    # **Important:**
    #
    # Explicitly setting `MaxHealthyPercentage` to 100 is not equivalent to
    # omitting it. When `MaxHealthyPercentage` is explicitly set and it is
    # mathematically impossible to replace instances while honoring both
    # `MinHealthyPercentage` and `MaxHealthyPercentage` bounds
    # simultaneously, Auto Scaling launches a new instance before
    # terminating an old one (temporarily exceeding the desired capacity).
    # When `MaxHealthyPercentage` is omitted, Auto Scaling terminates an
    # instance and launches its replacement simultaneously. This behavioral
    # difference can affect workflows that depend on instance replacement
    # ordering.
    member max_healthy_percentage : ::Int32, "MaxHealthyPercentage",
      query: {key: "MaxHealthyPercentage", kind: :scalar},
      xml_read: {name: "MaxHealthyPercentage", kind: :read_i32}

    # The amount of time, in seconds, to wait at the end of an instance
    # refresh before the instance refresh is considered complete.
    member bake_time : ::Int32, "BakeTime",
      query: {key: "BakeTime", kind: :scalar},
      xml_read: {name: "BakeTime", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::RefreshStrategy, RefreshStrategy,
    {Rolling, "Rolling", ""},
    {ReplaceRootVolume, "ReplaceRootVolume", ""},
  )

  # You already have a pending update to an Amazon EC2 Auto Scaling resource
  # (for example, an Auto Scaling group, instance, or load balancer).
  class ResourceContentionFault < ServiceError
    query_error
  end

  # The operation can't be performed because the resource is in use.
  class ResourceInUseFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::RetentionAction, RetentionAction,
    {Retain, "retain", ""},
    {Terminate, "terminate", ""},
  )

  # Defines the specific triggers that cause instances to be retained in a
  # Retained state rather than terminated. Each trigger corresponds to a
  # different failure scenario during the instance lifecycle. This allows
  # fine-grained control over when to preserve instances for manual
  # intervention.
  class RetentionTriggers
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the action when a termination lifecycle hook is abandoned
    # due to failure, timeout, or explicit abandonment (calling
    # CompleteLifecycleAction).
    #
    # Set to `retain` to move instances to a retained state. Set to
    # `terminate` for default termination behavior.
    #
    # Retained instances don't count toward desired capacity and remain
    # until you call `TerminateInstanceInAutoScalingGroup`.
    member terminate_hook_abandon : (AWS::AutoScaling::RetentionAction | ::String), "TerminateHookAbandon",
      query: {key: "TerminateHookAbandon", kind: :scalar},
      xml_read: {name: "TerminateHookAbandon", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::RetryStrategy, RetryStrategy,
    {RetryWithGroupConfiguration, "retry-with-group-configuration", ""},
    {None, "none", ""},
  )

  # Details about an instance refresh rollback.
  class RollbackDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The reason for this instance refresh rollback (for example, whether a
    # manual or automatic rollback was initiated).
    member rollback_reason : ::String, "RollbackReason",
      xml_read: {name: "RollbackReason", kind: :read_text}

    # The date and time at which the rollback began.
    member rollback_start_time : ::Time, "RollbackStartTime",
      xml_read: {name: "RollbackStartTime", kind: :read_time}

    # Indicates the value of `PercentageComplete` at the time the rollback
    # started.
    member percentage_complete_on_rollback : ::Int32, "PercentageCompleteOnRollback",
      xml_read: {name: "PercentageCompleteOnRollback", kind: :read_i32}

    # Indicates the value of `InstancesToUpdate` at the time the rollback
    # started.
    member instances_to_update_on_rollback : ::Int32, "InstancesToUpdateOnRollback",
      xml_read: {name: "InstancesToUpdateOnRollback", kind: :read_i32}

    # Reports progress on replacing instances in an Auto Scaling group that
    # has a warm pool. This includes separate details for instances in the
    # warm pool and instances in the Auto Scaling group (the live pool).
    member progress_details_on_rollback : AWS::AutoScaling::InstanceRefreshProgressDetails, "ProgressDetailsOnRollback",
      xml_read: {name: "ProgressDetailsOnRollback", kind: :struct}

    define_shape_methods
  end

  class RollbackInstanceRefreshAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance refresh ID associated with the request. This is the
    # unique ID assigned to the instance refresh when it was started.
    member instance_refresh_id : ::String, "InstanceRefreshId",
      xml_read: {name: "InstanceRefreshId", kind: :read_text}

    define_shape_methods
  end

  class RollbackInstanceRefreshType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::ScaleInProtectedInstances, ScaleInProtectedInstances,
    {Refresh, "Refresh", ""},
    {Ignore, "Ignore", ""},
    {Wait, "Wait", ""},
  )

  # The operation can't be performed because there are scaling activities in
  # progress.
  class ScalingActivityInProgressFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::ScalingActivityStatusCode, ScalingActivityStatusCode,
    {PendingSpotBidPlacement, "PendingSpotBidPlacement", ""},
    {WaitingForSpotInstanceRequestId, "WaitingForSpotInstanceRequestId", ""},
    {WaitingForSpotInstanceId, "WaitingForSpotInstanceId", ""},
    {WaitingForInstanceId, "WaitingForInstanceId", ""},
    {PreInService, "PreInService", ""},
    {InProgress, "InProgress", ""},
    {WaitingForElbConnectionDraining, "WaitingForELBConnectionDraining", ""},
    {MidLifecycleAction, "MidLifecycleAction", ""},
    {WaitingForInstanceWarmup, "WaitingForInstanceWarmup", ""},
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {Cancelled, "Cancelled", ""},
    {WaitingForConnectionDraining, "WaitingForConnectionDraining", ""},
    {WaitingForInPlaceUpdateToStart, "WaitingForInPlaceUpdateToStart", ""},
    {WaitingForInPlaceUpdateToFinalize, "WaitingForInPlaceUpdateToFinalize", ""},
    {InPlaceUpdateInProgress, "InPlaceUpdateInProgress", ""},
  )

  # Describes a scaling policy.
  class ScalingPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # The name of the scaling policy.
    member policy_name : ::String, "PolicyName",
      xml_read: {name: "PolicyName", kind: :read_text}

    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "PolicyARN",
      xml_read: {name: "PolicyARN", kind: :read_text}

    # One of the following policy types:
    #
    # - `TargetTrackingScaling`
    # - `StepScaling`
    # - `SimpleScaling` (default)
    # - `PredictiveScaling`
    #
    # For more information, see [Target tracking scaling
    # policies](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-scaling-target-tracking.html)
    # and [Step and simple scaling
    # policies](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-scaling-simple-step.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member policy_type : ::String, "PolicyType",
      xml_read: {name: "PolicyType", kind: :read_text}

    # Specifies how the scaling adjustment is interpreted (for example, an
    # absolute number or a percentage). The valid values are
    # `ChangeInCapacity`, `ExactCapacity`, and `PercentChangeInCapacity`.
    member adjustment_type : ::String, "AdjustmentType",
      xml_read: {name: "AdjustmentType", kind: :read_text}

    # Available for backward compatibility. Use `MinAdjustmentMagnitude`
    # instead.
    member min_adjustment_step : ::Int32, "MinAdjustmentStep",
      xml_read: {name: "MinAdjustmentStep", kind: :read_i32}

    # The minimum value to scale by when the adjustment type is
    # `PercentChangeInCapacity`.
    member min_adjustment_magnitude : ::Int32, "MinAdjustmentMagnitude",
      xml_read: {name: "MinAdjustmentMagnitude", kind: :read_i32}

    # The amount by which to scale, based on the specified adjustment type.
    # A positive value adds to the current capacity while a negative number
    # removes from the current capacity.
    member scaling_adjustment : ::Int32, "ScalingAdjustment",
      xml_read: {name: "ScalingAdjustment", kind: :read_i32}

    # The duration of the policy's cooldown period, in seconds.
    member cooldown : ::Int32, "Cooldown",
      xml_read: {name: "Cooldown", kind: :read_i32}

    # A set of adjustments that enable you to scale based on the size of the
    # alarm breach.
    member step_adjustments : ::Array(AWS::AutoScaling::StepAdjustment), "StepAdjustments",
      xml_read: {name: "StepAdjustments", kind: :list, elem: :struct}

    # The aggregation type for the CloudWatch metrics. The valid values are
    # `Minimum`, `Maximum`, and `Average`.
    member metric_aggregation_type : ::String, "MetricAggregationType",
      xml_read: {name: "MetricAggregationType", kind: :read_text}

    # The estimated time, in seconds, until a newly launched instance can
    # contribute to the CloudWatch metrics.
    member estimated_instance_warmup : ::Int32, "EstimatedInstanceWarmup",
      xml_read: {name: "EstimatedInstanceWarmup", kind: :read_i32}

    # The CloudWatch alarms related to the policy.
    member alarms : ::Array(AWS::AutoScaling::Alarm), "Alarms",
      xml_read: {name: "Alarms", kind: :list, elem: :struct}

    # A target tracking scaling policy.
    member target_tracking_configuration : AWS::AutoScaling::TargetTrackingConfiguration, "TargetTrackingConfiguration",
      xml_read: {name: "TargetTrackingConfiguration", kind: :struct}

    # Indicates whether the policy is enabled (`true`) or disabled
    # (`false`).
    member enabled : ::Bool, "Enabled",
      xml_read: {name: "Enabled", kind: :read_bool}

    # A predictive scaling policy.
    member predictive_scaling_configuration : AWS::AutoScaling::PredictiveScalingConfiguration, "PredictiveScalingConfiguration",
      xml_read: {name: "PredictiveScalingConfiguration", kind: :struct}

    define_shape_methods
  end

  class ScalingProcessQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # One or more of the following processes:
    #
    # - `Launch`
    # - `Terminate`
    # - `AddToLoadBalancer`
    # - `AlarmNotification`
    # - `AZRebalance`
    # - `HealthCheck`
    # - `InstanceRefresh`
    # - `ReplaceUnhealthy`
    # - `ScheduledActions`
    #
    # If you omit this property, all processes are specified.
    member scaling_processes : ::Array(::String), "ScalingProcesses",
      query: {key: "ScalingProcesses", kind: :list}

    define_shape_methods
  end

  class ScheduledActionsType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The scheduled actions.
    member scheduled_update_group_actions : ::Array(AWS::AutoScaling::ScheduledUpdateGroupAction), "ScheduledUpdateGroupActions",
      xml_read: {name: "ScheduledUpdateGroupActions", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Describes a scheduled scaling action.
  class ScheduledUpdateGroupAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      xml_read: {name: "AutoScalingGroupName", kind: :read_text}

    # The name of the scheduled action.
    member scheduled_action_name : ::String, "ScheduledActionName",
      xml_read: {name: "ScheduledActionName", kind: :read_text}

    # The Amazon Resource Name (ARN) of the scheduled action.
    member scheduled_action_arn : ::String, "ScheduledActionARN",
      xml_read: {name: "ScheduledActionARN", kind: :read_text}

    # This property is no longer used.
    member time : ::Time, "Time",
      xml_read: {name: "Time", kind: :read_time}

    # The date and time in UTC for this action to start. For example,
    # `"2019-06-01T00:00:00Z"`.
    member start_time : ::Time, "StartTime",
      xml_read: {name: "StartTime", kind: :read_time}

    # The date and time in UTC for the recurring schedule to end. For
    # example, `"2019-06-01T00:00:00Z"`.
    member end_time : ::Time, "EndTime",
      xml_read: {name: "EndTime", kind: :read_time}

    # The recurring schedule for the action, in Unix cron syntax format.
    #
    # When `StartTime` and `EndTime` are specified with `Recurrence`, they
    # form the boundaries of when the recurring action starts and stops.
    member recurrence : ::String, "Recurrence",
      xml_read: {name: "Recurrence", kind: :read_text}

    # The minimum size of the Auto Scaling group.
    member min_size : ::Int32, "MinSize",
      xml_read: {name: "MinSize", kind: :read_i32}

    # The maximum size of the Auto Scaling group.
    member max_size : ::Int32, "MaxSize",
      xml_read: {name: "MaxSize", kind: :read_i32}

    # The desired capacity is the initial capacity of the Auto Scaling group
    # after the scheduled action runs and the capacity it attempts to
    # maintain.
    member desired_capacity : ::Int32, "DesiredCapacity",
      xml_read: {name: "DesiredCapacity", kind: :read_i32}

    # The time zone for the cron expression.
    member time_zone : ::String, "TimeZone",
      xml_read: {name: "TimeZone", kind: :read_text}

    define_shape_methods
  end

  # Describes information used for one or more scheduled scaling action
  # updates in a
  # [BatchPutScheduledUpdateGroupAction](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_BatchPutScheduledUpdateGroupAction.html)
  # operation.
  class ScheduledUpdateGroupActionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the scaling action.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true,
      query: {key: "ScheduledActionName", kind: :scalar}

    # The date and time for the action to start, in YYYY-MM-DDThh:mm:ssZ
    # format in UTC/GMT only and in quotes (for example,
    # `"2019-06-01T00:00:00Z"`).
    #
    # If you specify `Recurrence` and `StartTime`, Amazon EC2 Auto Scaling
    # performs the action at this time, and then performs the action based
    # on the specified recurrence.
    #
    # If you try to schedule the action in the past, Amazon EC2 Auto Scaling
    # returns an error message.
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The date and time for the recurring schedule to end, in UTC.
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # The recurring schedule for the action, in Unix cron syntax format.
    # This format consists of five fields separated by white spaces:
    # [Minute] [Hour] [Day_of_Month] [Month_of_Year] [Day_of_Week]. The
    # value must be in quotes (for example, `"30 0 1 1,6,12 *"`). For more
    # information about this format, see [Crontab](http://crontab.org).
    #
    # When `StartTime` and `EndTime` are specified with `Recurrence`, they
    # form the boundaries of when the recurring action starts and stops.
    #
    # Cron expressions use Universal Coordinated Time (UTC) by default.
    member recurrence : ::String, "Recurrence",
      query: {key: "Recurrence", kind: :scalar}

    # The minimum size of the Auto Scaling group.
    member min_size : ::Int32, "MinSize",
      query: {key: "MinSize", kind: :scalar}

    # The maximum size of the Auto Scaling group.
    member max_size : ::Int32, "MaxSize",
      query: {key: "MaxSize", kind: :scalar}

    # The desired capacity is the initial capacity of the Auto Scaling group
    # after the scheduled action runs and the capacity it attempts to
    # maintain.
    member desired_capacity : ::Int32, "DesiredCapacity",
      query: {key: "DesiredCapacity", kind: :scalar}

    # Specifies the time zone for a cron expression. If a time zone is not
    # provided, UTC is used by default.
    #
    # Valid values are the canonical names of the IANA time zones, derived
    # from the IANA Time Zone Database (such as `Etc/GMT+9` or
    # `Pacific/Tahiti`). For more information, see
    # [https://en.wikipedia.org/wiki/List_of_tz_database_time_zones](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones).
    member time_zone : ::String, "TimeZone",
      query: {key: "TimeZone", kind: :scalar}

    define_shape_methods
  end

  # The service-linked role is not yet ready for use.
  class ServiceLinkedRoleFailure < ServiceError
    query_error
  end

  class SetDesiredCapacityType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # The desired capacity is the initial capacity of the Auto Scaling group
    # after this operation completes and the capacity it attempts to
    # maintain.
    member desired_capacity : ::Int32, "DesiredCapacity", required: true,
      query: {key: "DesiredCapacity", kind: :scalar}

    # Indicates whether Amazon EC2 Auto Scaling waits for the cooldown
    # period to complete before initiating a scaling activity to set your
    # Auto Scaling group to its new capacity. By default, Amazon EC2 Auto
    # Scaling does not honor the cooldown period during manual scaling
    # activities.
    member honor_cooldown : ::Bool, "HonorCooldown",
      query: {key: "HonorCooldown", kind: :scalar}

    define_shape_methods
  end

  class SetInstanceHealthQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the instance.
    member instance_id : ::String, "InstanceId", required: true,
      query: {key: "InstanceId", kind: :scalar}

    # **Required.**
    # The health status of the instance. Set to `Healthy` to have the
    # instance remain in service. Set to `Unhealthy` to have the instance be
    # out of service. Amazon EC2 Auto Scaling terminates and replaces the
    # unhealthy instance.
    member health_status : ::String, "HealthStatus", required: true,
      query: {key: "HealthStatus", kind: :scalar}

    # If the Auto Scaling group of the specified instance has a
    # `HealthCheckGracePeriod` specified for the group, by default, this
    # call respects the grace period. Set this to `False`, to have the call
    # not respect the grace period associated with the group.
    #
    # For more information about the health check grace period, see [Set the
    # health check grace period for an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/health-check-grace-period.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member should_respect_grace_period : ::Bool, "ShouldRespectGracePeriod",
      query: {key: "ShouldRespectGracePeriod", kind: :scalar}

    define_shape_methods
  end

  class SetInstanceProtectionAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class SetInstanceProtectionQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # One or more instance IDs. You can specify up to 50 instances.
    member instance_ids : ::Array(::String), "InstanceIds", required: true,
      query: {key: "InstanceIds", kind: :list}

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # Indicates whether the instance is protected from termination by Amazon
    # EC2 Auto Scaling when scaling in.
    member protected_from_scale_in : ::Bool, "ProtectedFromScaleIn", required: true,
      query: {key: "ProtectedFromScaleIn", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::StandbyInstances, StandbyInstances,
    {Terminate, "Terminate", ""},
    {Ignore, "Ignore", ""},
    {Wait, "Wait", ""},
  )

  class StartInstanceRefreshAnswer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique ID for tracking the progress of the instance refresh.
    member instance_refresh_id : ::String, "InstanceRefreshId",
      xml_read: {name: "InstanceRefreshId", kind: :read_text}

    define_shape_methods
  end

  class StartInstanceRefreshType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The strategy to use for the instance refresh. The default value is
    # `Rolling`.
    member strategy : (AWS::AutoScaling::RefreshStrategy | ::String), "Strategy",
      query: {key: "Strategy", kind: :scalar}

    # The desired configuration. For example, the desired configuration can
    # specify a new launch template or a new version of the current launch
    # template.
    #
    # Once the instance refresh succeeds, Amazon EC2 Auto Scaling updates
    # the settings of the Auto Scaling group to reflect the new desired
    # configuration.
    #
    # **Note:**
    #
    # When you specify a new launch template or a new version of the current
    # launch template for your desired configuration, consider enabling the
    # `SkipMatching` property in preferences. If it's enabled, Amazon EC2
    # Auto Scaling skips replacing instances that already use the specified
    # launch template and instance types. This can help you reduce the
    # number of replacements that are required to apply updates.
    member desired_configuration : AWS::AutoScaling::DesiredConfiguration, "DesiredConfiguration",
      query: {key: "DesiredConfiguration", kind: :nested}

    # Sets your preferences for the instance refresh so that it performs as
    # expected when you start it. Includes the instance warmup time, the
    # minimum and maximum healthy percentages, and the behaviors that you
    # want Amazon EC2 Auto Scaling to use if instances that are in `Standby`
    # state or protected from scale in are found. You can also choose to
    # enable additional features, such as the following:
    #
    # - Auto rollback
    # - Checkpoints
    # - CloudWatch alarms
    # - Skip matching
    # - Bake time
    member preferences : AWS::AutoScaling::RefreshPreferences, "Preferences",
      query: {key: "Preferences", kind: :nested}

    define_shape_methods
  end

  # Describes information used to create a step adjustment for a step
  # scaling policy.
  #
  # For the following examples, suppose that you have an alarm with a breach
  # threshold of 50:
  #
  # - To trigger the adjustment when the metric is greater than or equal to
  #   50 and less than 60, specify a lower bound of 0 and an upper bound of
  #   10.
  # - To trigger the adjustment when the metric is greater than 40 and less
  #   than or equal to 50, specify a lower bound of -10 and an upper bound
  #   of 0.
  #
  # There are a few rules for the step adjustments for your step policy:
  #
  # - The ranges of your step adjustments can't overlap or have a gap.
  # - At most, one step adjustment can have a null lower bound. If one step
  #   adjustment has a negative lower bound, then there must be a step
  #   adjustment with a null lower bound.
  # - At most, one step adjustment can have a null upper bound. If one step
  #   adjustment has a positive upper bound, then there must be a step
  #   adjustment with a null upper bound.
  # - The upper and lower bound can't be null in the same step adjustment.
  #
  # For more information, see [Step
  # adjustments](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-scaling-simple-step.html#as-scaling-steps)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class StepAdjustment
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The lower bound for the difference between the alarm threshold and the
    # CloudWatch metric. If the metric value is above the breach threshold,
    # the lower bound is inclusive (the metric must be greater than or equal
    # to the threshold plus the lower bound). Otherwise, it is exclusive
    # (the metric must be greater than the threshold plus the lower bound).
    # A null value indicates negative infinity.
    member metric_interval_lower_bound : ::Float64, "MetricIntervalLowerBound",
      query: {key: "MetricIntervalLowerBound", kind: :scalar},
      xml_read: {name: "MetricIntervalLowerBound", kind: :read_f64}

    # The upper bound for the difference between the alarm threshold and the
    # CloudWatch metric. If the metric value is above the breach threshold,
    # the upper bound is exclusive (the metric must be less than the
    # threshold plus the upper bound). Otherwise, it is inclusive (the
    # metric must be less than or equal to the threshold plus the upper
    # bound). A null value indicates positive infinity.
    #
    # The upper bound must be greater than the lower bound.
    member metric_interval_upper_bound : ::Float64, "MetricIntervalUpperBound",
      query: {key: "MetricIntervalUpperBound", kind: :scalar},
      xml_read: {name: "MetricIntervalUpperBound", kind: :read_f64}

    # **Required.**
    # The amount by which to scale, based on the specified adjustment type.
    # A positive value adds to the current capacity while a negative number
    # removes from the current capacity. For exact capacity, you must
    # specify a non-negative value.
    member scaling_adjustment : ::Int32, "ScalingAdjustment", required: true,
      query: {key: "ScalingAdjustment", kind: :scalar},
      xml_read: {name: "ScalingAdjustment", kind: :read_i32}

    define_shape_methods
  end

  # Describes an auto scaling process that has been suspended.
  #
  # For more information, see [Types of
  # processes](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-suspend-resume-processes.html#process-types)
  # in the *Amazon EC2 Auto Scaling User Guide*.
  class SuspendedProcess
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the suspended process.
    member process_name : ::String, "ProcessName",
      xml_read: {name: "ProcessName", kind: :read_text}

    # The reason that the process was suspended.
    member suspension_reason : ::String, "SuspensionReason",
      xml_read: {name: "SuspensionReason", kind: :read_text}

    define_shape_methods
  end

  # Describes a tag for an Auto Scaling group.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Auto Scaling group.
    member resource_id : ::String, "ResourceId",
      query: {key: "ResourceId", kind: :scalar}

    # The type of resource. The only supported value is
    # `auto-scaling-group`.
    member resource_type : ::String, "ResourceType",
      query: {key: "ResourceType", kind: :scalar}

    # **Required.**
    # The tag key.
    member key : ::String, "Key", required: true,
      query: {key: "Key", kind: :scalar}

    # The tag value.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar}

    # Determines whether the tag is added to new instances as they are
    # launched in the group.
    member propagate_at_launch : ::Bool, "PropagateAtLaunch",
      query: {key: "PropagateAtLaunch", kind: :scalar}

    define_shape_methods
  end

  # Describes a tag for an Auto Scaling group.
  class TagDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the group.
    member resource_id : ::String, "ResourceId",
      xml_read: {name: "ResourceId", kind: :read_text}

    # The type of resource. The only supported value is
    # `auto-scaling-group`.
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    # The tag key.
    member key : ::String, "Key",
      xml_read: {name: "Key", kind: :read_text}

    # The tag value.
    member value : ::String, "Value",
      xml_read: {name: "Value", kind: :read_text}

    # Determines whether the tag is added to new instances as they are
    # launched in the group.
    member propagate_at_launch : ::Bool, "PropagateAtLaunch",
      xml_read: {name: "PropagateAtLaunch", kind: :read_bool}

    define_shape_methods
  end

  class TagsType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # One or more tags.
    member tags : ::Array(AWS::AutoScaling::TagDescription), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A string that indicates that the response contains more items than can
    # be returned in a single response. To receive additional items, specify
    # this string for the `NextToken` value when requesting the next set of
    # items. This value is null when there are no more items to return.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::TargetCapacityType, TargetCapacityType,
    {OnDemandCapacityReservation, "on-demand-capacity-reservation", ""},
    {CapacityBlock, "capacity-block", ""},
    {InterruptibleCapacityReservation, "interruptible-capacity-reservation", ""},
    {OnDemand, "on-demand", ""},
  )

  # Represents a target tracking scaling policy configuration to use with
  # Amazon EC2 Auto Scaling.
  class TargetTrackingConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A predefined metric. You must specify either a predefined metric or a
    # customized metric.
    member predefined_metric_specification : AWS::AutoScaling::PredefinedMetricSpecification, "PredefinedMetricSpecification",
      query: {key: "PredefinedMetricSpecification", kind: :nested},
      xml_read: {name: "PredefinedMetricSpecification", kind: :struct}

    # A customized metric. You must specify either a predefined metric or a
    # customized metric.
    member customized_metric_specification : AWS::AutoScaling::CustomizedMetricSpecification, "CustomizedMetricSpecification",
      query: {key: "CustomizedMetricSpecification", kind: :nested},
      xml_read: {name: "CustomizedMetricSpecification", kind: :struct}

    # **Required.**
    # The target value for the metric.
    #
    # **Note:**
    #
    # Some metrics are based on a count instead of a percentage, such as the
    # request count for an Application Load Balancer or the number of
    # messages in an SQS queue. If the scaling policy specifies one of these
    # metrics, specify the target utilization as the optimal average request
    # or message count per instance during any one-minute interval.
    member target_value : ::Float64, "TargetValue", required: true,
      query: {key: "TargetValue", kind: :scalar},
      xml_read: {name: "TargetValue", kind: :read_f64}

    # Indicates whether scaling in by the target tracking scaling policy is
    # disabled. If scaling in is disabled, the target tracking scaling
    # policy doesn't remove instances from the Auto Scaling group.
    # Otherwise, the target tracking scaling policy can remove instances
    # from the Auto Scaling group. The default is `false`.
    member disable_scale_in : ::Bool, "DisableScaleIn",
      query: {key: "DisableScaleIn", kind: :scalar},
      xml_read: {name: "DisableScaleIn", kind: :read_bool}

    define_shape_methods
  end

  # The metric data to return. Also defines whether this call is returning
  # data for one metric only, or whether it is performing a math expression
  # on the values of returned metric statistics to create a new time series.
  # A time series is a series of data points, each of which is associated
  # with a timestamp.
  class TargetTrackingMetricDataQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A short name that identifies the object's results in the response.
    # This name must be unique among all `TargetTrackingMetricDataQuery`
    # objects specified for a single scaling policy. If you are performing
    # math expressions on this set of data, this name represents that data
    # and can serve as a variable in the mathematical expression. The valid
    # characters are letters, numbers, and underscores. The first character
    # must be a lowercase letter.
    member id : ::String, "Id", required: true,
      query: {key: "Id", kind: :scalar},
      xml_read: {name: "Id", kind: :read_text}

    # The math expression to perform on the returned data, if this object is
    # performing a math expression. This expression can use the `Id` of the
    # other metrics to refer to those metrics, and can also use the `Id` of
    # other expressions to use the result of those expressions.
    #
    # Conditional: Within each `TargetTrackingMetricDataQuery` object, you
    # must specify either `Expression` or `MetricStat`, but not both.
    member expression : ::String, "Expression",
      query: {key: "Expression", kind: :scalar},
      xml_read: {name: "Expression", kind: :read_text}

    # Information about the metric data to return.
    #
    # Conditional: Within each `TargetTrackingMetricDataQuery` object, you
    # must specify either `Expression` or `MetricStat`, but not both.
    member metric_stat : AWS::AutoScaling::TargetTrackingMetricStat, "MetricStat",
      query: {key: "MetricStat", kind: :nested},
      xml_read: {name: "MetricStat", kind: :struct}

    # A human-readable label for this metric or expression. This is
    # especially useful if this is a math expression, so that you know what
    # the value represents.
    member label : ::String, "Label",
      query: {key: "Label", kind: :scalar},
      xml_read: {name: "Label", kind: :read_text}

    # The period of the metric in seconds. The default value is 60. Accepted
    # values are 10, 30, and 60. For high resolution metric, set the value
    # to less than 60. For more information, see [Create a target tracking
    # policy using high-resolution metrics for faster
    # response](https://docs.aws.amazon.com/autoscaling/ec2/userguide/policy-creating-high-resolution-metrics.html).
    member period : ::Int32, "Period",
      query: {key: "Period", kind: :scalar},
      xml_read: {name: "Period", kind: :read_i32}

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
    member return_data : ::Bool, "ReturnData",
      query: {key: "ReturnData", kind: :scalar},
      xml_read: {name: "ReturnData", kind: :read_bool}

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
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The metric to use.
    member metric : AWS::AutoScaling::Metric, "Metric", required: true,
      query: {key: "Metric", kind: :nested},
      xml_read: {name: "Metric", kind: :struct}

    # **Required.**
    # The statistic to return. It can include any CloudWatch statistic or
    # extended statistic. For a list of valid values, see the table in
    # [Statistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Statistic)
    # in the *Amazon CloudWatch User Guide*.
    #
    # The most commonly used metric for scaling is `Average`.
    member stat : ::String, "Stat", required: true,
      query: {key: "Stat", kind: :scalar},
      xml_read: {name: "Stat", kind: :read_text}

    # The unit to use for the returned data points. For a complete list of
    # the units that CloudWatch supports, see the
    # [MetricDatum](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html)
    # data type in the *Amazon CloudWatch API Reference*.
    member unit : ::String, "Unit",
      query: {key: "Unit", kind: :scalar},
      xml_read: {name: "Unit", kind: :read_text}

    # The period of the metric in seconds. The default value is 60. Accepted
    # values are 10, 30, and 60. For high resolution metric, set the value
    # to less than 60. For more information, see [Create a target tracking
    # policy using high-resolution metrics for faster
    # response](https://docs.aws.amazon.com/autoscaling/ec2/userguide/policy-creating-high-resolution-metrics.html).
    member period : ::Int32, "Period",
      query: {key: "Period", kind: :scalar},
      xml_read: {name: "Period", kind: :read_i32}

    define_shape_methods
  end

  class TerminateInstanceInAutoScalingGroupType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the instance.
    member instance_id : ::String, "InstanceId",
      query: {key: "InstanceId", kind: :scalar}

    # The IDs of the instances. You can specify up to 100 instances.
    #
    # This parameter requires that you also specify `AutoScalingGroupName`.
    member instance_ids : ::Array(::String), "InstanceIds",
      query: {key: "InstanceIds", kind: :list}

    # The name of the Auto Scaling group. Required when using `InstanceIds`.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName",
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # **Required.**
    # Indicates whether terminating the instance also decrements the size of
    # the Auto Scaling group.
    member should_decrement_desired_capacity : ::Bool, "ShouldDecrementDesiredCapacity", required: true,
      query: {key: "ShouldDecrementDesiredCapacity", kind: :scalar}

    define_shape_methods
  end

  # Specifies the minimum and maximum for the `TotalLocalStorageGB` object
  # when you specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  class TotalLocalStorageGBRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The storage minimum in GB.
    member min : ::Float64, "Min",
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_f64}

    # The storage maximum in GB.
    member max : ::Float64, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_f64}

    define_shape_methods
  end

  # Identifying information for a traffic source.
  class TrafficSourceIdentifier
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Identifies the traffic source.
    #
    # For Application Load Balancers, Gateway Load Balancers, Network Load
    # Balancers, and VPC Lattice, this will be the Amazon Resource Name
    # (ARN) for a target group in this account and Region. For Classic Load
    # Balancers, this will be the name of the Classic Load Balancer in this
    # account and Region.
    #
    # For example:
    #
    # - Application Load Balancer ARN:
    #   `arn:aws:elasticloadbalancing:us-west-2:123456789012:targetgroup/my-targets/1234567890123456`
    # - Classic Load Balancer name: `my-classic-load-balancer`
    # - VPC Lattice ARN:
    #   `arn:aws:vpc-lattice:us-west-2:123456789012:targetgroup/tg-1234567890123456`
    #
    # To get the ARN of a target group for a Application Load Balancer,
    # Gateway Load Balancer, or Network Load Balancer, or the name of a
    # Classic Load Balancer, use the Elastic Load Balancing
    # [DescribeTargetGroups](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeTargetGroups.html)
    # and
    # [DescribeLoadBalancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeLoadBalancers.html)
    # API operations.
    #
    # To get the ARN of a target group for VPC Lattice, use the VPC Lattice
    # [GetTargetGroup](https://docs.aws.amazon.com/vpc-lattice/latest/APIReference/API_GetTargetGroup.html)
    # API operation.
    member identifier : ::String, "Identifier", required: true,
      query: {key: "Identifier", kind: :scalar},
      xml_read: {name: "Identifier", kind: :read_text}

    # Provides additional context for the value of `Identifier`.
    #
    # The following lists the valid values:
    #
    # - `elb` if `Identifier` is the name of a Classic Load Balancer.
    # - `elbv2` if `Identifier` is the ARN of an Application Load Balancer,
    #   Gateway Load Balancer, or Network Load Balancer target group.
    # - `vpc-lattice` if `Identifier` is the ARN of a VPC Lattice target
    #   group.
    #
    # Required if the identifier is the name of a Classic Load Balancer.
    member type_ : ::String, "Type",
      query: {key: "Type", kind: :scalar},
      xml_read: {name: "Type", kind: :read_text}

    define_shape_methods
  end

  # Describes the state of a traffic source.
  class TrafficSourceState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Deprecated.** TrafficSource has been replaced by Identifier
    #
    # This is replaced by `Identifier`.
    member traffic_source : ::String, "TrafficSource",
      xml_read: {name: "TrafficSource", kind: :read_text}

    # Describes the current state of a traffic source.
    #
    # The state values are as follows:
    #
    # - `Adding` - The Auto Scaling instances are being registered with the
    #   load balancer or target group.
    # - `Added` - All Auto Scaling instances are registered with the load
    #   balancer or target group.
    # - `InService` - For an Elastic Load Balancing load balancer or target
    #   group, at least one Auto Scaling instance passed an `ELB` health
    #   check. For VPC Lattice, at least one Auto Scaling instance passed an
    #   `VPC_LATTICE` health check.
    # - `Removing` - The Auto Scaling instances are being deregistered from
    #   the load balancer or target group. If connection draining
    #   (deregistration delay) is enabled, Elastic Load Balancing or VPC
    #   Lattice waits for in-flight requests to complete before
    #   deregistering the instances.
    # - `Removed` - All Auto Scaling instances are deregistered from the
    #   load balancer or target group.
    member state : ::String, "State",
      xml_read: {name: "State", kind: :read_text}

    # The unique identifier of the traffic source.
    member identifier : ::String, "Identifier",
      xml_read: {name: "Identifier", kind: :read_text}

    # Provides additional context for the value of `Identifier`.
    #
    # The following lists the valid values:
    #
    # - `elb` if `Identifier` is the name of a Classic Load Balancer.
    # - `elbv2` if `Identifier` is the ARN of an Application Load Balancer,
    #   Gateway Load Balancer, or Network Load Balancer target group.
    # - `vpc-lattice` if `Identifier` is the ARN of a VPC Lattice target
    #   group.
    #
    # Required if the identifier is the name of a Classic Load Balancer.
    member type_ : ::String, "Type",
      xml_read: {name: "Type", kind: :read_text}

    define_shape_methods
  end

  class UpdateAutoScalingGroupType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "AutoScalingGroupName", required: true,
      query: {key: "AutoScalingGroupName", kind: :scalar}

    # The name of the launch configuration. If you specify
    # `LaunchConfigurationName` in your update request, you can't specify
    # `LaunchTemplate` or `MixedInstancesPolicy`.
    member launch_configuration_name : ::String, "LaunchConfigurationName",
      query: {key: "LaunchConfigurationName", kind: :scalar}

    # The launch template and version to use to specify the updates. If you
    # specify `LaunchTemplate` in your update request, you can't specify
    # `LaunchConfigurationName` or `MixedInstancesPolicy`.
    member launch_template : AWS::AutoScaling::LaunchTemplateSpecification, "LaunchTemplate",
      query: {key: "LaunchTemplate", kind: :nested}

    # The mixed instances policy. For more information, see [Auto Scaling
    # groups with multiple instance types and purchase
    # options](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-mixed-instances-groups.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # You can remove the Distribution Segments configuration by specifying
    # `OnDemandBaseCapacity` or `OnDemandPercentageAboveBaseCapacity`. You
    # can also remove it explicitly by specifying an empty list for
    # `DistributionSegments`.
    member mixed_instances_policy : AWS::AutoScaling::MixedInstancesPolicy, "MixedInstancesPolicy",
      query: {key: "MixedInstancesPolicy", kind: :nested}

    # The minimum size of the Auto Scaling group.
    member min_size : ::Int32, "MinSize",
      query: {key: "MinSize", kind: :scalar}

    # The maximum size of the Auto Scaling group.
    #
    # **Note:**
    #
    # With a mixed instances policy that uses instance weighting, Amazon EC2
    # Auto Scaling may need to go above `MaxSize` to meet your capacity
    # requirements. In this event, Amazon EC2 Auto Scaling will never go
    # above `MaxSize` by more than your largest instance weight (weights
    # that define how many units each instance contributes to the desired
    # capacity of the group).
    member max_size : ::Int32, "MaxSize",
      query: {key: "MaxSize", kind: :scalar}

    # The desired capacity is the initial capacity of the Auto Scaling group
    # after this operation completes and the capacity it attempts to
    # maintain. This number must be greater than or equal to the minimum
    # size of the group and less than or equal to the maximum size of the
    # group.
    member desired_capacity : ::Int32, "DesiredCapacity",
      query: {key: "DesiredCapacity", kind: :scalar}

    # *Only needed if you use simple scaling policies.*
    #
    # The amount of time, in seconds, between one scaling activity ending
    # and another one starting due to simple scaling policies. For more
    # information, see [Scaling cooldowns for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-cooldowns.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member default_cooldown : ::Int32, "DefaultCooldown",
      query: {key: "DefaultCooldown", kind: :scalar}

    # One or more Availability Zones for the group.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      query: {key: "AvailabilityZones", kind: :list}

    # A list of Availability Zone IDs for the Auto Scaling group. You cannot
    # specify both AvailabilityZones and AvailabilityZoneIds in the same
    # request.
    member availability_zone_ids : ::Array(::String), "AvailabilityZoneIds",
      query: {key: "AvailabilityZoneIds", kind: :list}

    # A comma-separated value string of one or more health check types.
    #
    # The valid values are `EC2`, `EBS`, `ELB`, and `VPC_LATTICE`. `EC2` is
    # the default health check and cannot be disabled. For more information,
    # see [Health checks for instances in an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-health-checks.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Only specify `EC2` if you must clear a value that was previously set.
    member health_check_type : ::String, "HealthCheckType",
      query: {key: "HealthCheckType", kind: :scalar}

    # The amount of time, in seconds, that Amazon EC2 Auto Scaling waits
    # before checking the health status of an EC2 instance that has come
    # into service and marking it unhealthy due to a failed health check.
    # This is useful if your instances do not immediately pass their health
    # checks after they enter the `InService` state. For more information,
    # see [Set the health check grace period for an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/health-check-grace-period.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member health_check_grace_period : ::Int32, "HealthCheckGracePeriod",
      query: {key: "HealthCheckGracePeriod", kind: :scalar}

    # The name of an existing placement group into which to launch your
    # instances. To remove the placement group setting, pass an empty string
    # for `placement-group`. For more information about placement groups,
    # see [Placement
    # groups](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/placement-groups.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # A *cluster* placement group is a logical grouping of instances within
    # a single Availability Zone. You cannot specify multiple Availability
    # Zones and a cluster placement group.
    member placement_group : ::String, "PlacementGroup",
      query: {key: "PlacementGroup", kind: :scalar}

    # A comma-separated list of subnet IDs for a virtual private cloud
    # (VPC). If you specify `VPCZoneIdentifier` with `AvailabilityZones`,
    # the subnets that you specify must reside in those Availability Zones.
    member vpc_zone_identifier : ::String, "VPCZoneIdentifier",
      query: {key: "VPCZoneIdentifier", kind: :scalar}

    # A policy or a list of policies that are used to select the instances
    # to terminate. The policies are executed in the order that you list
    # them. For more information, see [Configure termination policies for
    # Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-termination-policies.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Valid values: `Default` | `AllocationStrategy` |
    # `ClosestToNextInstanceHour` | `NewestInstance` | `OldestInstance` |
    # `OldestLaunchConfiguration` | `OldestLaunchTemplate` |
    # `arn:aws:lambda:region:account-id:function:my-function:my-alias`
    member termination_policies : ::Array(::String), "TerminationPolicies",
      query: {key: "TerminationPolicies", kind: :list}

    # Indicates whether newly launched instances are protected from
    # termination by Amazon EC2 Auto Scaling when scaling in. For more
    # information about preventing instances from terminating on scale in,
    # see [Use instance scale-in
    # protection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-instance-protection.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member new_instances_protected_from_scale_in : ::Bool, "NewInstancesProtectedFromScaleIn",
      query: {key: "NewInstancesProtectedFromScaleIn", kind: :scalar}

    # The Amazon Resource Name (ARN) of the service-linked role that the
    # Auto Scaling group uses to call other Amazon Web Services on your
    # behalf. For more information, see [Service-linked
    # roles](https://docs.aws.amazon.com/autoscaling/ec2/userguide/autoscaling-service-linked-role.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member service_linked_role_arn : ::String, "ServiceLinkedRoleARN",
      query: {key: "ServiceLinkedRoleARN", kind: :scalar}

    # The maximum amount of time, in seconds, that an instance can be in
    # service. The default is null. If specified, the value must be either 0
    # or a number equal to or greater than 86,400 seconds (1 day). To clear
    # a previously set value, specify a new value of 0. For more
    # information, see [Replacing Auto Scaling instances based on maximum
    # instance
    # lifetime](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-max-instance-lifetime.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member max_instance_lifetime : ::Int32, "MaxInstanceLifetime",
      query: {key: "MaxInstanceLifetime", kind: :scalar}

    # Enables or disables Capacity Rebalancing. If Capacity Rebalancing is
    # disabled, proactive replacement of at-risk Spot Instances does not
    # occur. For more information, see [Capacity Rebalancing in Auto Scaling
    # to replace at-risk Spot
    # Instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-capacity-rebalancing.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # **Note:**
    #
    # To suspend rebalancing across Availability Zones, use the
    # [SuspendProcesses](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_SuspendedProcess.html)
    # API.
    member capacity_rebalance : ::Bool, "CapacityRebalance",
      query: {key: "CapacityRebalance", kind: :scalar}

    # Reserved.
    member context : ::String, "Context",
      query: {key: "Context", kind: :scalar}

    # The unit of measurement for the value specified for desired capacity.
    # Amazon EC2 Auto Scaling supports `DesiredCapacityType` for
    # attribute-based instance type selection only. For more information,
    # see [Create a mixed instances group using attribute-based instance
    # type
    # selection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-mixed-instances-group-attribute-based-instance-type-selection.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # By default, Amazon EC2 Auto Scaling specifies `units`, which
    # translates into number of instances.
    #
    # Valid values: `units` | `vcpu` | `memory-mib`
    member desired_capacity_type : ::String, "DesiredCapacityType",
      query: {key: "DesiredCapacityType", kind: :scalar}

    # The amount of time, in seconds, until a new instance is considered to
    # have finished initializing and resource consumption to become stable
    # after it enters the `InService` state.
    #
    # During an instance refresh, Amazon EC2 Auto Scaling waits for the
    # warm-up period after it replaces an instance before it moves on to
    # replacing the next instance. Amazon EC2 Auto Scaling also waits for
    # the warm-up period before aggregating the metrics for new instances
    # with existing instances in the Amazon CloudWatch metrics that are used
    # for scaling, resulting in more reliable usage data. For more
    # information, see [Set the default instance warmup for an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-default-instance-warmup.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # **Important:**
    #
    # To manage various warm-up settings at the group level, we recommend
    # that you set the default instance warmup, *even if it is set to 0
    # seconds*. To remove a value that you previously set, include the
    # property but specify `-1` for the value. However, we strongly
    # recommend keeping the default instance warmup enabled by specifying a
    # value of `0` or other nominal value.
    member default_instance_warmup : ::Int32, "DefaultInstanceWarmup",
      query: {key: "DefaultInstanceWarmup", kind: :scalar}

    # An instance maintenance policy. For more information, see [Set
    # instance maintenance
    # policy](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-instance-maintenance-policy.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member instance_maintenance_policy : AWS::AutoScaling::InstanceMaintenancePolicy, "InstanceMaintenancePolicy",
      query: {key: "InstanceMaintenancePolicy", kind: :nested}

    # The instance capacity distribution across Availability Zones.
    member availability_zone_distribution : AWS::AutoScaling::AvailabilityZoneDistribution, "AvailabilityZoneDistribution",
      query: {key: "AvailabilityZoneDistribution", kind: :nested}

    # The policy for Availability Zone impairment.
    member availability_zone_impairment_policy : AWS::AutoScaling::AvailabilityZoneImpairmentPolicy, "AvailabilityZoneImpairmentPolicy",
      query: {key: "AvailabilityZoneImpairmentPolicy", kind: :nested}

    # If you enable zonal shift with cross-zone disabled load balancers,
    # capacity could become imbalanced across Availability Zones. To skip
    # the validation, specify `true`. For more information, see [Auto
    # Scaling group zonal
    # shift](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-zonal-shift.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member skip_zonal_shift_validation : ::Bool, "SkipZonalShiftValidation",
      query: {key: "SkipZonalShiftValidation", kind: :scalar}

    # The capacity reservation specification for the Auto Scaling group.
    member capacity_reservation_specification : AWS::AutoScaling::CapacityReservationSpecification, "CapacityReservationSpecification",
      query: {key: "CapacityReservationSpecification", kind: :nested}

    # The instance lifecycle policy for the Auto Scaling group. This policy
    # controls instance behavior when an instance transitions through its
    # lifecycle states. Configure retention triggers to specify when
    # instances should move to a `Retained` state instead of automatic
    # termination.
    #
    # For more information, see [Control instance retention with instance
    # lifecycle
    # policies](https://docs.aws.amazon.com/autoscaling/ec2/userguide/instance-lifecycle-policy.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member instance_lifecycle_policy : AWS::AutoScaling::InstanceLifecyclePolicy, "InstanceLifecyclePolicy",
      query: {key: "InstanceLifecyclePolicy", kind: :nested}

    # The deletion protection setting for the Auto Scaling group. This
    # setting helps safeguard your Auto Scaling group and its instances by
    # controlling whether the `DeleteAutoScalingGroup` operation is allowed.
    # When deletion protection is enabled, users cannot delete the Auto
    # Scaling group according to the specified protection level until the
    # setting is changed back to a less restrictive level.
    #
    # The valid values are `none`, `prevent-force-deletion`, and
    # `prevent-all-deletion`.
    #
    # Default: `none`
    #
    # For more information, see [Configure deletion protection for your
    # Amazon EC2 Auto Scaling
    # resources](https://docs.aws.amazon.com/autoscaling/ec2/userguide/resource-deletion-protection.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    member deletion_protection : (AWS::AutoScaling::DeletionProtection | ::String), "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    define_shape_methods
  end

  # Specifies the minimum and maximum for the `VCpuCount` object when you
  # specify
  # [InstanceRequirements](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_InstanceRequirements.html)
  # for an Auto Scaling group.
  class VCpuCountRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The minimum number of vCPUs.
    member min : ::Int32, "Min", required: true,
      query: {key: "Min", kind: :scalar},
      xml_read: {name: "Min", kind: :read_i32}

    # The maximum number of vCPUs.
    member max : ::Int32, "Max",
      query: {key: "Max", kind: :scalar},
      xml_read: {name: "Max", kind: :read_i32}

    define_shape_methods
  end

  # Describes a warm pool configuration.
  class WarmPoolConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The maximum number of instances that are allowed to be in the warm
    # pool or in any state except `Terminated` for the Auto Scaling group.
    member max_group_prepared_capacity : ::Int32, "MaxGroupPreparedCapacity",
      xml_read: {name: "MaxGroupPreparedCapacity", kind: :read_i32}

    # The minimum number of instances to maintain in the warm pool.
    member min_size : ::Int32, "MinSize",
      xml_read: {name: "MinSize", kind: :read_i32}

    # The instance state to transition to after the lifecycle actions are
    # complete.
    member pool_state : (AWS::AutoScaling::WarmPoolState | ::String), "PoolState",
      xml_read: {name: "PoolState", kind: :enum}

    # The status of a warm pool that is marked for deletion.
    member status : (AWS::AutoScaling::WarmPoolStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The instance reuse policy.
    member instance_reuse_policy : AWS::AutoScaling::InstanceReusePolicy, "InstanceReusePolicy",
      xml_read: {name: "InstanceReusePolicy", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::WarmPoolState, WarmPoolState,
    {Stopped, "Stopped", ""},
    {Running, "Running", ""},
    {Hibernated, "Hibernated", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AutoScaling::WarmPoolStatus, WarmPoolStatus,
    {PendingDelete, "PendingDelete", ""},
  )
end
