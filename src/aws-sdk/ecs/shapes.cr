require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ECS
  # The minimum and maximum number of accelerators (such as GPUs) for
  # instance type selection. This is used for workloads that require
  # specific numbers of accelerators.
  class AcceleratorCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum number of accelerators. Instance types with fewer
    # accelerators are excluded from selection.
    member min : ::Int32, "min"

    # The maximum number of accelerators. Instance types with more
    # accelerators are excluded from selection.
    member max : ::Int32, "max"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::AcceleratorManufacturer, AcceleratorManufacturer,
    {AmazonWebServices, "amazon-web-services", ""},
    {Amd, "amd", ""},
    {Nvidia, "nvidia", ""},
    {Xilinx, "xilinx", ""},
    {Habana, "habana", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::AcceleratorName, AcceleratorName,
    {A100, "a100", ""},
    {Inferentia, "inferentia", ""},
    {K520, "k520", ""},
    {K80, "k80", ""},
    {M60, "m60", ""},
    {RadeonProV520, "radeon-pro-v520", ""},
    {T4, "t4", ""},
    {Vu9P, "vu9p", ""},
    {V100, "v100", ""},
    {A10G, "a10g", ""},
    {H100, "h100", ""},
    {T4G, "t4g", ""},
    {L40S, "l40s", ""},
    {L4, "l4", ""},
  )

  # The minimum and maximum total accelerator memory in mebibytes (MiB) for
  # instance type selection. This is important for GPU workloads that
  # require specific amounts of video memory.
  class AcceleratorTotalMemoryMiBRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum total accelerator memory in MiB. Instance types with less
    # accelerator memory are excluded from selection.
    member min : ::Int32, "min"

    # The maximum total accelerator memory in MiB. Instance types with more
    # accelerator memory are excluded from selection.
    member max : ::Int32, "max"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::AcceleratorType, AcceleratorType,
    {Gpu, "gpu", ""},
    {Fpga, "fpga", ""},
    {Inference, "inference", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have authorization to perform the requested action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Specifies whether a resource is publicly accessible from the internet or
  # private to a VPC.
  ::AWS::Core.define_aws_enum(::AWS::ECS::AccessType, AccessType,
    {Public, "PUBLIC", "The resource is publicly accessible from the internet."},
    {Private, "PRIVATE", "The resource is private and reachable only from within the VPC."},
  )

  # The advanced settings for a load balancer used in blue/green
  # deployments. Specify the alternate target group, listener rules, and IAM
  # role required for traffic shifting during blue/green deployments. For
  # more information, see [Required resources for Amazon ECS blue/green
  # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/blue-green-deployment-implementation.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class AdvancedConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the alternate target group for
    # Amazon ECS blue/green deployments.
    member alternate_target_group_arn : ::String, "alternateTargetGroupArn"

    # The Amazon Resource Name (ARN) that that identifies the production
    # listener rule (in the case of an Application Load Balancer) or
    # listener (in the case for an Network Load Balancer) for routing
    # production traffic.
    member production_listener_rule : ::String, "productionListenerRule"

    # The Amazon Resource Name (ARN) that identifies ) that identifies the
    # test listener rule (in the case of an Application Load Balancer) or
    # listener (in the case for an Network Load Balancer) for routing test
    # traffic.
    member test_listener_rule : ::String, "testListenerRule"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon ECS
    # permission to call the Elastic Load Balancing APIs for you.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::AgentUpdateStatus, AgentUpdateStatus,
    {Pending, "PENDING", ""},
    {Staging, "STAGING", ""},
    {Staged, "STAGED", ""},
    {Updating, "UPDATING", ""},
    {Updated, "UPDATED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::ApplicationProtocol, ApplicationProtocol,
    {Http, "http", ""},
    {Http2, "http2", ""},
    {Grpc, "grpc", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::AssignPublicIp, AssignPublicIp,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class AssociateGatewayWithClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the gateway to associate.
    member gateway : ::String, "gateway", required: true

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the cluster to associate the
    # gateway with.
    member cluster : ::String, "cluster", required: true

    define_shape_methods
  end

  class AssociateGatewayWithClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The status of the association. A new association is `ACTIVE`.
    member status : (AWS::ECS::GatewayClusterAssociationStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayClusterAssociationStatus

    define_shape_methods
  end

  # An object representing a container instance or task attachment.
  class Attachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the attachment.
    member id : ::String, "id"

    # The type of the attachment, such as `ElasticNetworkInterface`,
    # `Service Connect`, and `AmazonElasticBlockStorage`.
    member type_ : ::String, "type"

    # The status of the attachment. Valid values are `PRECREATED`,
    # `CREATED`, `ATTACHING`, `ATTACHED`, `DETACHING`, `DETACHED`,
    # `DELETED`, and `FAILED`.
    member status : ::String, "status"

    # Details of the attachment.
    #
    # For elastic network interfaces, this includes the network interface
    # ID, the MAC address, the subnet ID, and the private IPv4 address.
    #
    # For Service Connect services, this includes `portName`,
    # `clientAliases`, `discoveryName`, and `ingressPortOverride`.
    #
    # For Elastic Block Storage, this includes `roleArn`,
    # `deleteOnTermination`, `volumeName`, `volumeId`, and `statusReason`
    # (only when the attachment fails to create or attach).
    member details : ::Array(AWS::ECS::KeyValuePair), "details"

    define_shape_methods
  end

  # An object representing a change in state for a task attachment.
  class AttachmentStateChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the attachment.
    member attachment_arn : ::String, "attachmentArn", required: true

    # **Required.**
    # The status of the attachment.
    member status : ::String, "status", required: true

    define_shape_methods
  end

  # The status of the attestation policy for a task that uses the
  # `CONFIDENTIAL_SANDBOX` isolation mode.
  ::AWS::Core.define_aws_enum(::AWS::ECS::AttestationPolicyStatus, AttestationPolicyStatus,
    {Configured, "CONFIGURED", "An attestation policy is configured for the task."},
  )

  # An attribute is a name-value pair that's associated with an Amazon ECS
  # object. Use attributes to extend the Amazon ECS data model by adding
  # custom metadata to your resources. For more information, see
  # [Attributes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-constraints.html#attributes)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class Attribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute. The `name` must contain between 1 and 128
    # characters. The name may contain letters (uppercase and lowercase),
    # numbers, hyphens (-), underscores (_), forward slashes (/), back
    # slashes (\), or periods (.).
    member name : ::String, "name", required: true

    # The value of the attribute. The `value` must contain between 1 and 128
    # characters. It can contain letters (uppercase and lowercase), numbers,
    # hyphens (-), underscores (_), periods (.), at signs (@), forward
    # slashes (/), back slashes (\), colons (:), or spaces. The value can't
    # start or end with a space.
    member value : ::String, "value"

    # The type of the target to attach the attribute with. This parameter is
    # required if you use the short form ID for a resource instead of the
    # full ARN.
    member target_type : (AWS::ECS::TargetType | ::String), "targetType", converter: AWS::ECS::Converters::TargetType

    # The ID of the target. You can specify the short form ID for a resource
    # or the full Amazon Resource Name (ARN).
    member target_id : ::String, "targetId"

    define_shape_methods
  end

  struct AttributeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You can apply up to 10 custom attributes for each resource. You can view
  # the attributes of a resource with
  # [ListAttributes](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListAttributes.html).
  # You can remove existing attributes on a resource with
  # [DeleteAttributes](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DeleteAttributes.html).
  class AttributeLimitExceededException < ServiceError
    json_error AttributeLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::AutoRepairActionsStatus, AutoRepairActionsStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The auto repair configuration for an Amazon ECS Managed Instances
  # capacity provider. When enabled, Amazon ECS automatically replaces
  # container instances that are detected as unhealthy based on container
  # instance health checks, including accelerated compute device and daemon
  # health checks.
  class AutoRepairConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of auto repair actions for the capacity provider. When set
    # to `ENABLED`, Amazon ECS automatically replaces container instances
    # with an `IMPAIRED` health status. When set to `DISABLED`, Amazon ECS
    # still monitors container instance health but does not automatically
    # replace impaired instances.
    member actions_status : (AWS::ECS::AutoRepairActionsStatus | ::String), "actionsStatus", converter: AWS::ECS::Converters::AutoRepairActionsStatus

    define_shape_methods
  end

  # The details of the Auto Scaling group for the capacity provider.
  class AutoScalingGroupProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the Auto Scaling group,
    # or the Auto Scaling group name.
    member auto_scaling_group_arn : ::String, "autoScalingGroupArn", required: true

    # The managed scaling settings for the Auto Scaling group capacity
    # provider.
    member managed_scaling : AWS::ECS::ManagedScaling, "managedScaling"

    # The managed termination protection setting to use for the Auto Scaling
    # group capacity provider. This determines whether the Auto Scaling
    # group has managed termination protection. The default is off.
    #
    # **Important:**
    #
    # When using managed termination protection, managed scaling must also
    # be used otherwise managed termination protection doesn't work.
    #
    # When managed termination protection is on, Amazon ECS prevents the
    # Amazon EC2 instances in an Auto Scaling group that contain tasks from
    # being terminated during a scale-in action. The Auto Scaling group and
    # each instance in the Auto Scaling group must have instance protection
    # from scale-in actions on as well. For more information, see [Instance
    # Protection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-instance-termination.html#instance-protection)
    # in the *Auto Scaling User Guide*.
    #
    # When managed termination protection is off, your Amazon EC2 instances
    # aren't protected from termination when the Auto Scaling group scales
    # in.
    member managed_termination_protection : (AWS::ECS::ManagedTerminationProtection | ::String), "managedTerminationProtection", converter: AWS::ECS::Converters::ManagedTerminationProtection

    # The managed draining option for the Auto Scaling group capacity
    # provider. When you enable this, Amazon ECS manages and gracefully
    # drains the EC2 container instances that are in the Auto Scaling group
    # capacity provider.
    member managed_draining : (AWS::ECS::ManagedDraining | ::String), "managedDraining", converter: AWS::ECS::Converters::ManagedDraining

    define_shape_methods
  end

  # The details of the Auto Scaling group capacity provider to update.
  class AutoScalingGroupProviderUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The managed scaling settings for the Auto Scaling group capacity
    # provider.
    member managed_scaling : AWS::ECS::ManagedScaling, "managedScaling"

    # The managed termination protection setting to use for the Auto Scaling
    # group capacity provider. This determines whether the Auto Scaling
    # group has managed termination protection.
    #
    # **Important:**
    #
    # When using managed termination protection, managed scaling must also
    # be used otherwise managed termination protection doesn't work.
    #
    # When managed termination protection is on, Amazon ECS prevents the
    # Amazon EC2 instances in an Auto Scaling group that contain tasks from
    # being terminated during a scale-in action. The Auto Scaling group and
    # each instance in the Auto Scaling group must have instance protection
    # from scale-in actions on. For more information, see [Instance
    # Protection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-instance-termination.html#instance-protection)
    # in the *Auto Scaling User Guide*.
    #
    # When managed termination protection is off, your Amazon EC2 instances
    # aren't protected from termination when the Auto Scaling group scales
    # in.
    member managed_termination_protection : (AWS::ECS::ManagedTerminationProtection | ::String), "managedTerminationProtection", converter: AWS::ECS::Converters::ManagedTerminationProtection

    # The managed draining option for the Auto Scaling group capacity
    # provider. When you enable this, Amazon ECS manages and gracefully
    # drains the EC2 container instances that are in the Auto Scaling group
    # capacity provider.
    member managed_draining : (AWS::ECS::ManagedDraining | ::String), "managedDraining", converter: AWS::ECS::Converters::ManagedDraining

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::AvailabilityZoneRebalancing, AvailabilityZoneRebalancing,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # An object representing the networking details for a task or service. For
  # example
  # `awsVpcConfiguration={subnets=["subnet-12344321"],securityGroups=["sg-12344321"]}`.
  class AwsVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the subnets associated with the task or service. There's a
    # limit of 16 subnets that can be specified.
    #
    # **Note:**
    #
    # All specified subnets must be from the same VPC.
    member subnets : ::Array(::String), "subnets", required: true

    # The IDs of the security groups associated with the task or service. If
    # you don't specify a security group, the default security group for the
    # VPC is used. There's a limit of 5 security groups that can be
    # specified.
    #
    # **Note:**
    #
    # All specified security groups must be from the same VPC.
    member security_groups : ::Array(::String), "securityGroups"

    # Whether the task's elastic network interface receives a public IP
    # address.
    #
    # Consider the following when you set this value:
    #
    # - When you use `create-service` or `update-service`, the default is
    #   `DISABLED`.
    # - When the service `deploymentController` is `ECS`, the value must be
    #   `DISABLED`.
    member assign_public_ip : (AWS::ECS::AssignPublicIp | ::String), "assignPublicIp", converter: AWS::ECS::Converters::AssignPublicIp

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::BareMetal, BareMetal,
    {Included, "included", ""},
    {Required, "required", ""},
    {Excluded, "excluded", ""},
  )

  # The minimum and maximum baseline Amazon EBS bandwidth in megabits per
  # second (Mbps) for instance type selection. This is important for
  # workloads with high storage I/O requirements.
  class BaselineEbsBandwidthMbpsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum baseline Amazon EBS bandwidth in Mbps. Instance types with
    # lower Amazon EBS bandwidth are excluded from selection.
    member min : ::Int32, "min"

    # The maximum baseline Amazon EBS bandwidth in Mbps. Instance types with
    # higher Amazon EBS bandwidth are excluded from selection.
    member max : ::Int32, "max"

    define_shape_methods
  end

  struct BlockedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Your Amazon Web Services account was blocked. For more information,
  # contact [Amazon Web Services
  # Support](http://aws.amazon.com/contact-us/).
  class BlockedException < ServiceError
    json_error BlockedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::BurstablePerformance, BurstablePerformance,
    {Included, "included", ""},
    {Required, "required", ""},
    {Excluded, "excluded", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::CPUArchitecture, CPUArchitecture,
    {X8664, "X86_64", ""},
    {Arm64, "ARM64", ""},
  )

  # Configuration for a canary deployment strategy that shifts a fixed
  # percentage of traffic to the new service revision, waits for a specified
  # bake time, then shifts the remaining traffic.
  #
  # This is only valid when you run `CreateService` or `UpdateService` with
  # `deploymentController` set to `ECS` and a `deploymentConfiguration` with
  # a strategy set to `CANARY`.
  class CanaryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percentage of production traffic to shift to the new service
    # revision during the canary phase. Valid values are multiples of 0.1
    # from 0.1 to 100.0. The default value is 5.0.
    member canary_percent : ::Float64, "canaryPercent", converter: AWS::JSON::Float64Converter

    # The amount of time in minutes to wait during the canary phase before
    # shifting the remaining production traffic to the new service revision.
    # Valid values are 0 to 1440 minutes (24 hours). The default value is
    # 10.
    member canary_bake_time_in_minutes : ::Int32, "canaryBakeTimeInMinutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::CapacityOptionType, CapacityOptionType,
    {OnDemand, "ON_DEMAND", ""},
    {Spot, "SPOT", ""},
    {Reserved, "RESERVED", ""},
  )

  # The details for a capacity provider.
  class CapacityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that identifies the capacity provider.
    member capacity_provider_arn : ::String, "capacityProviderArn"

    # The name of the capacity provider.
    member name : ::String, "name"

    # The cluster that this capacity provider is associated with. Managed
    # instances capacity providers are cluster-scoped, meaning they can only
    # be used within their associated cluster.
    #
    # This is required for Managed instances.
    member cluster : ::String, "cluster"

    # The current status of the capacity provider. Only capacity providers
    # in an `ACTIVE` state can be used in a cluster. When a capacity
    # provider is successfully deleted, it has an `INACTIVE` status.
    member status : (AWS::ECS::CapacityProviderStatus | ::String), "status", converter: AWS::ECS::Converters::CapacityProviderStatus

    # The Auto Scaling group settings for the capacity provider.
    member auto_scaling_group_provider : AWS::ECS::AutoScalingGroupProvider, "autoScalingGroupProvider"

    # The configuration for the Amazon ECS Managed Instances provider. This
    # includes the infrastructure role, the launch template configuration,
    # and tag propagation settings.
    member managed_instances_provider : AWS::ECS::ManagedInstancesProvider, "managedInstancesProvider"

    # The update status of the capacity provider. The following are the
    # possible states that is returned.
    #
    # DELETE_IN_PROGRESS
    #
    # The capacity provider is in the process of being deleted.
    #
    # DELETE_COMPLETE
    #
    # The capacity provider was successfully deleted and has an `INACTIVE`
    # status.
    #
    # DELETE_FAILED
    #
    # The capacity provider can't be deleted. The update status reason
    # provides further details about why the delete failed.
    member update_status : (AWS::ECS::CapacityProviderUpdateStatus | ::String), "updateStatus", converter: AWS::ECS::Converters::CapacityProviderUpdateStatus

    # The update status reason. This provides further details about the
    # update status for the capacity provider.
    member update_status_reason : ::String, "updateStatusReason"

    # The metadata that you apply to the capacity provider to help you
    # categorize and organize it. Each tag consists of a key and an optional
    # value. You define both.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The type of capacity provider. For Amazon ECS Managed Instances, this
    # value is `MANAGED_INSTANCES`, indicating that Amazon ECS manages the
    # underlying Amazon EC2 instances on your behalf.
    member type_ : (AWS::ECS::CapacityProviderType | ::String), "type", converter: AWS::ECS::Converters::CapacityProviderType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::CapacityProviderField, CapacityProviderField,
    {Tags, "TAGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::CapacityProviderStatus, CapacityProviderStatus,
    {Provisioning, "PROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Deprovisioning, "DEPROVISIONING", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The details of a capacity provider strategy. A capacity provider
  # strategy can be set when using the
  # [RunTask](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html)or
  # [CreateCluster](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateCluster.html)
  # APIs or as the default capacity provider strategy for a cluster with the
  # `CreateCluster` API.
  #
  # Only capacity providers that are already associated with a cluster and
  # have an `ACTIVE` or `UPDATING` status can be used in a capacity provider
  # strategy. The
  # [PutClusterCapacityProviders](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutClusterCapacityProviders.html)
  # API is used to associate a capacity provider with a cluster.
  #
  # If specifying a capacity provider that uses an Auto Scaling group, the
  # capacity provider must already be created. New Auto Scaling group
  # capacity providers can be created with the
  # [CreateClusterCapacityProvider](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateClusterCapacityProvider.html)
  # API operation.
  #
  # To use a Fargate capacity provider, specify either the `FARGATE` or
  # `FARGATE_SPOT` capacity providers. The Fargate capacity providers are
  # available to all accounts and only need to be associated with a cluster
  # to be used in a capacity provider strategy.
  #
  # With `FARGATE_SPOT`, you can run interruption tolerant tasks at a rate
  # that's discounted compared to the `FARGATE` price. `FARGATE_SPOT` runs
  # tasks on spare compute capacity. When Amazon Web Services needs the
  # capacity back, your tasks are interrupted with a two-minute warning.
  # `FARGATE_SPOT` supports Linux tasks with the X86_64 architecture on
  # platform version 1.3.0 or later. `FARGATE_SPOT` supports Linux tasks
  # with the ARM64 architecture on platform version 1.4.0 or later.
  #
  # A capacity provider strategy can contain a maximum of 20 capacity
  # providers.
  class CapacityProviderStrategyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name of the capacity provider.
    member capacity_provider : ::String, "capacityProvider", required: true

    # The *weight* value designates the relative percentage of the total
    # number of tasks launched that should use the specified capacity
    # provider. The `weight` value is taken into consideration after the
    # `base` value, if defined, is satisfied.
    #
    # If no `weight` value is specified, the default value of `0` is used.
    # When multiple capacity providers are specified within a capacity
    # provider strategy, at least one of the capacity providers must have a
    # weight value greater than zero and any capacity providers with a
    # weight of `0` can't be used to place tasks. If you specify multiple
    # capacity providers in a strategy that all have a weight of `0`, any
    # `RunTask` or `CreateService` actions using the capacity provider
    # strategy will fail.
    #
    # Weight value characteristics:
    #
    # - Weight is considered after the base value is satisfied
    # - The default value is `0` if not specified
    # - The valid range is 0 to 1,000
    # - At least one capacity provider must have a weight greater than zero
    # - Capacity providers with weight of `0` cannot place tasks
    #
    # Task distribution logic:
    #
    # - Base satisfaction: The minimum number of tasks specified by the base
    #   value are placed on that capacity provider
    # - Weight distribution: After base requirements are met, additional
    #   tasks are distributed according to weight ratios
    #
    # Examples:
    #
    # Equal Distribution: Two capacity providers both with weight `1` will
    # split tasks evenly after base requirements are met.
    #
    # Weighted Distribution: If capacityProviderA has weight `1` and
    # capacityProviderB has weight `4`, then for every 1 task on A, 4 tasks
    # will run on B.
    member weight : ::Int32, "weight", default: 0

    # The *base* value designates how many tasks, at a minimum, to run on
    # the specified capacity provider for each service. Only one capacity
    # provider in a capacity provider strategy can have a *base* defined. If
    # no value is specified, the default value of `0` is used.
    #
    # Base value characteristics:
    #
    # - Only one capacity provider in a strategy can have a base defined
    # - The default value is `0` if not specified
    # - The valid range is 0 to 100,000
    # - Base requirements are satisfied first before weight distribution
    member base : ::Int32, "base", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::CapacityProviderType, CapacityProviderType,
    {Ec2Autoscaling, "EC2_AUTOSCALING", ""},
    {ManagedInstances, "MANAGED_INSTANCES", ""},
    {Fargate, "FARGATE", ""},
    {FargateSpot, "FARGATE_SPOT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::CapacityProviderUpdateStatus, CapacityProviderUpdateStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::CapacityReservationPreference, CapacityReservationPreference,
    {ReservationsOnly, "RESERVATIONS_ONLY", ""},
    {ReservationsFirst, "RESERVATIONS_FIRST", ""},
    {ReservationsExcluded, "RESERVATIONS_EXCLUDED", ""},
  )

  # The Capacity Reservation configurations to be used when using the
  # `RESERVED` capacity option type.
  class CapacityReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Capacity Reservation resource group in which to run the
    # instance.
    member reservation_group_arn : ::String, "reservationGroupArn"

    # The preference on when capacity reservations should be used.
    #
    # Valid values are:
    #
    # - `RESERVATIONS_ONLY` - Exclusively launch instances into capacity
    #   reservations that match the instance requirements configured for the
    #   capacity provider. If none exist, instances will fail to provision.
    # - `RESERVATIONS_FIRST` - Prefer to launch instances into a capacity
    #   reservation if any exist that match the instance requirements
    #   configured for the capacity provider. If none exist, fall back to
    #   launching instances On-Demand.
    # - `RESERVATIONS_EXCLUDED` - Avoid using capacity reservations and
    #   launch exclusively On-Demand.
    member reservation_preference : (AWS::ECS::CapacityReservationPreference | ::String), "reservationPreference", converter: AWS::ECS::Converters::CapacityReservationPreference

    define_shape_methods
  end

  struct ClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # These errors are usually caused by a client action. This client action
  # might be using an action or resource on behalf of a user that doesn't
  # have permissions to use the action or resource. Or, it might be
  # specifying an identifier that isn't valid.
  class ClientException < ServiceError
    json_error ClientExceptionPayload, message: message, message_key: "message"
  end

  # A regional grouping of one or more container instances where you can run
  # task requests. Each account receives a default cluster the first time
  # you use the Amazon ECS service, but you may also create other clusters.
  # Clusters may contain more than one instance type simultaneously.
  class Cluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that identifies the cluster. For more
    # information about the ARN format, see [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-account-settings.html#ecs-resource-ids)
    # in the *Amazon ECS Developer Guide*.
    member cluster_arn : ::String, "clusterArn"

    # A user-generated string that you use to identify your cluster.
    member cluster_name : ::String, "clusterName"

    # The execute command and managed storage configuration for the cluster.
    member configuration : AWS::ECS::ClusterConfiguration, "configuration"

    # The status of the cluster. The following are the possible states that
    # are returned.
    #
    # ACTIVE
    #
    # The cluster is ready to accept tasks and if applicable you can
    # register container instances with the cluster.
    #
    # PROVISIONING
    #
    # The cluster has capacity providers that are associated with it and the
    # resources needed for the capacity provider are being created.
    #
    # DEPROVISIONING
    #
    # The cluster has capacity providers that are associated with it and the
    # resources needed for the capacity provider are being deleted.
    #
    # FAILED
    #
    # The cluster has capacity providers that are associated with it and the
    # resources needed for the capacity provider have failed to create.
    #
    # INACTIVE
    #
    # The cluster has been deleted. Clusters with an `INACTIVE` status may
    # remain discoverable in your account for a period of time. However,
    # this behavior is subject to change in the future. We don't recommend
    # that you rely on `INACTIVE` clusters persisting.
    member status : ::String, "status"

    # The number of container instances registered into the cluster. This
    # includes container instances in both `ACTIVE` and `DRAINING` status.
    member registered_container_instances_count : ::Int32, "registeredContainerInstancesCount", default: 0

    # The number of tasks in the cluster that are in the `RUNNING` state.
    member running_tasks_count : ::Int32, "runningTasksCount", default: 0

    # The number of tasks in the cluster that are in the `PENDING` state.
    member pending_tasks_count : ::Int32, "pendingTasksCount", default: 0

    # The number of services that are running on the cluster in an `ACTIVE`
    # state. You can view these services with
    # [ListServices](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListServices.html).
    member active_services_count : ::Int32, "activeServicesCount", default: 0

    # Additional information about your clusters that are separated by
    # launch type. They include the following:
    #
    # - runningEC2TasksCount
    # - RunningFargateTasksCount
    # - pendingEC2TasksCount
    # - pendingFargateTasksCount
    # - activeEC2ServiceCount
    # - activeFargateServiceCount
    # - drainingEC2ServiceCount
    # - drainingFargateServiceCount
    member statistics : ::Array(AWS::ECS::KeyValuePair), "statistics"

    # The metadata that you apply to the cluster to help you categorize and
    # organize them. Each tag consists of a key and an optional value. You
    # define both.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The settings for the cluster. This parameter indicates whether
    # CloudWatch Container Insights is on or off for a cluster.
    member settings : ::Array(AWS::ECS::ClusterSetting), "settings"

    # The capacity providers associated with the cluster.
    member capacity_providers : ::Array(::String), "capacityProviders"

    # The default capacity provider strategy for the cluster. When services
    # or tasks are run in the cluster with no launch type or capacity
    # provider strategy specified, the default capacity provider strategy is
    # used.
    member default_capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "defaultCapacityProviderStrategy"

    # The resources attached to a cluster. When using a capacity provider
    # with a cluster, the capacity provider and associated resources are
    # returned as cluster attachments.
    member attachments : ::Array(AWS::ECS::Attachment), "attachments"

    # The status of the capacity providers associated with the cluster. The
    # following are the states that are returned.
    #
    # UPDATE_IN_PROGRESS
    #
    # The available capacity providers for the cluster are updating.
    #
    # UPDATE_COMPLETE
    #
    # The capacity providers have successfully updated.
    #
    # UPDATE_FAILED
    #
    # The capacity provider updates failed.
    member attachments_status : ::String, "attachmentsStatus"

    # Use this parameter to set a default Service Connect namespace. After
    # you set a default Service Connect namespace, any new services with
    # Service Connect turned on that are created in the cluster are added as
    # client services in the namespace. This setting only applies to new
    # services that set the `enabled` parameter to `true` in the
    # `ServiceConnectConfiguration`. You can set the namespace of each
    # service individually in the `ServiceConnectConfiguration` to override
    # this default parameter.
    #
    # Tasks that run in a namespace can use short names to connect to
    # services in the namespace. Tasks can connect to services across all of
    # the clusters in the namespace. Tasks connect through a managed proxy
    # container that collects logs and metrics for increased visibility.
    # Only the tasks that Amazon ECS services create are supported with
    # Service Connect. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member service_connect_defaults : AWS::ECS::ClusterServiceConnectDefaults, "serviceConnectDefaults"

    define_shape_methods
  end

  # The execute command and managed storage configuration for the cluster.
  class ClusterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the execute command configuration.
    member execute_command_configuration : AWS::ECS::ExecuteCommandConfiguration, "executeCommandConfiguration"

    # The details of the managed storage configuration.
    member managed_storage_configuration : AWS::ECS::ManagedStorageConfiguration, "managedStorageConfiguration"

    define_shape_methods
  end

  struct ClusterContainsCapacityProviderExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The cluster contains one or more capacity providers that prevent the
  # requested operation. This exception occurs when you try to delete a
  # cluster that still has active capacity providers, including Amazon ECS
  # Managed Instances capacity providers. You must first delete all capacity
  # providers from the cluster before you can delete the cluster itself.
  class ClusterContainsCapacityProviderException < ServiceError
    json_error ClusterContainsCapacityProviderExceptionPayload, message: message, message_key: "message"
  end

  struct ClusterContainsContainerInstancesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You can't delete a cluster that has registered container instances.
  # First, deregister the container instances before you can delete the
  # cluster. For more information, see
  # [DeregisterContainerInstance](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DeregisterContainerInstance.html).
  class ClusterContainsContainerInstancesException < ServiceError
    json_error ClusterContainsContainerInstancesExceptionPayload, message: message, message_key: "message"
  end

  struct ClusterContainsServicesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You can't delete a cluster that contains services. First, update the
  # service to reduce its desired task count to 0, and then delete the
  # service. For more information, see
  # [UpdateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateService.html)
  # and
  # [DeleteService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DeleteService.html).
  class ClusterContainsServicesException < ServiceError
    json_error ClusterContainsServicesExceptionPayload, message: message, message_key: "message"
  end

  struct ClusterContainsTasksExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You can't delete a cluster that has active tasks.
  class ClusterContainsTasksException < ServiceError
    json_error ClusterContainsTasksExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ClusterField, ClusterField,
    {Attachments, "ATTACHMENTS", ""},
    {Configurations, "CONFIGURATIONS", ""},
    {Settings, "SETTINGS", ""},
    {Statistics, "STATISTICS", ""},
    {Tags, "TAGS", ""},
  )

  struct ClusterNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified cluster wasn't found. You can view your available clusters
  # with
  # [ListClusters](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListClusters.html).
  # Amazon ECS clusters are Region specific.
  class ClusterNotFoundException < ServiceError
    json_error ClusterNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Use this parameter to set a default Service Connect namespace. After you
  # set a default Service Connect namespace, any new services with Service
  # Connect turned on that are created in the cluster are added as client
  # services in the namespace. This setting only applies to new services
  # that set the `enabled` parameter to `true` in the
  # `ServiceConnectConfiguration`. You can set the namespace of each service
  # individually in the `ServiceConnectConfiguration` to override this
  # default parameter.
  #
  # Tasks that run in a namespace can use short names to connect to services
  # in the namespace. Tasks can connect to services across all of the
  # clusters in the namespace. Tasks connect through a managed proxy
  # container that collects logs and metrics for increased visibility. Only
  # the tasks that Amazon ECS services create are supported with Service
  # Connect. For more information, see [Service
  # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ClusterServiceConnectDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The namespace name or full Amazon Resource Name (ARN) of the Cloud Map
    # namespace. When you create a service and don't specify a Service
    # Connect configuration, this namespace is used.
    member namespace : ::String, "namespace"

    define_shape_methods
  end

  # Use this parameter to set a default Service Connect namespace. After you
  # set a default Service Connect namespace, any new services with Service
  # Connect turned on that are created in the cluster are added as client
  # services in the namespace. This setting only applies to new services
  # that set the `enabled` parameter to `true` in the
  # `ServiceConnectConfiguration`. You can set the namespace of each service
  # individually in the `ServiceConnectConfiguration` to override this
  # default parameter.
  #
  # Tasks that run in a namespace can use short names to connect to services
  # in the namespace. Tasks can connect to services across all of the
  # clusters in the namespace. Tasks connect through a managed proxy
  # container that collects logs and metrics for increased visibility. Only
  # the tasks that Amazon ECS services create are supported with Service
  # Connect. For more information, see [Service
  # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ClusterServiceConnectDefaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace name or full Amazon Resource Name (ARN) of the Cloud Map
    # namespace that's used when you create a service and don't specify a
    # Service Connect configuration. The namespace name can include up to
    # 1024 characters. The name is case-sensitive. The name can't include
    # greater than (>), less than (<), double quotation marks ("), or slash
    # (/).
    #
    # If you enter an existing namespace name or ARN, then that namespace
    # will be used. Any namespace type is supported. The namespace must be
    # in this account and this Amazon Web Services Region.
    #
    # If you enter a new name, a Cloud Map namespace will be created. Amazon
    # ECS creates a Cloud Map namespace with the "API calls" method of
    # instance discovery only. This instance discovery method is the "HTTP"
    # namespace type in the Command Line Interface. Other types of instance
    # discovery aren't used by Service Connect.
    #
    # If you update the cluster with an empty string `""` for the namespace
    # name, the cluster configuration for Service Connect is removed. Note
    # that the namespace will remain in Cloud Map and must be deleted
    # separately.
    #
    # For more information about Cloud Map, see [Working with
    # Services](https://docs.aws.amazon.com/cloud-map/latest/dg/working-with-services.html)
    # in the *Cloud Map Developer Guide*.
    member namespace : ::String, "namespace", required: true

    define_shape_methods
  end

  # The settings to use when creating a cluster. This parameter is used to
  # turn on CloudWatch Container Insights with enhanced observability or
  # CloudWatch Container Insights for a cluster.
  #
  # Container Insights with enhanced observability provides all the
  # Container Insights metrics, plus additional task and container metrics.
  # This version supports enhanced observability for Amazon ECS clusters
  # using the Amazon EC2 and Fargate launch types. After you configure
  # Container Insights with enhanced observability on Amazon ECS, Container
  # Insights auto-collects detailed infrastructure telemetry from the
  # cluster level down to the container level in your environment and
  # displays these critical performance data in curated dashboards removing
  # the heavy lifting in observability set-up.
  #
  # For more information, see [Monitor Amazon ECS containers using Container
  # Insights with enhanced
  # observability](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cloudwatch-container-insights.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ClusterSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the cluster setting. The value is `containerInsights`.
    member name : (AWS::ECS::ClusterSettingName | ::String), "name", converter: AWS::ECS::Converters::ClusterSettingName

    # The value to set for the cluster setting. The supported values are
    # `enhanced`, `enabled`, and `disabled`.
    #
    # To use Container Insights with enhanced observability, set the
    # `containerInsights` account setting to `enhanced`.
    #
    # To use Container Insights, set the `containerInsights` account setting
    # to `enabled`.
    #
    # If a cluster value is specified, it will override the
    # `containerInsights` value set with
    # [PutAccountSetting](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutAccountSetting.html)
    # or
    # [PutAccountSettingDefault](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutAccountSettingDefault.html).
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ClusterSettingName, ClusterSettingName,
    {ContainerInsights, "containerInsights", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::Compatibility, Compatibility,
    {Ec2, "EC2", ""},
    {Fargate, "FARGATE", ""},
    {External, "EXTERNAL", ""},
    {ManagedInstances, "MANAGED_INSTANCES", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The existing task ARNs which are already associated with the
    # `clientToken`.
    member resource_ids : ::Array(::String), "resourceIds"

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::Connectivity, Connectivity,
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
  )

  # A Docker container that's part of a task.
  class Container
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the container.
    member container_arn : ::String, "containerArn"

    # The ARN of the task.
    member task_arn : ::String, "taskArn"

    # The name of the container.
    member name : ::String, "name"

    # The image used for the container.
    member image : ::String, "image"

    # The container image manifest digest.
    member image_digest : ::String, "imageDigest"

    # The ID of the Docker container.
    member runtime_id : ::String, "runtimeId"

    # The last known status of the container.
    member last_status : ::String, "lastStatus"

    # The exit code returned from the container.
    member exit_code : ::Int32, "exitCode"

    # A short (1024 max characters) human-readable string to provide
    # additional details about a running or stopped container.
    member reason : ::String, "reason"

    # The network bindings associated with the container.
    member network_bindings : ::Array(AWS::ECS::NetworkBinding), "networkBindings"

    # The network interfaces associated with the container.
    member network_interfaces : ::Array(AWS::ECS::NetworkInterface), "networkInterfaces"

    # The health status of the container. If health checks aren't configured
    # for this container in its task definition, then it reports the health
    # status as `UNKNOWN`.
    member health_status : (AWS::ECS::HealthStatus | ::String), "healthStatus", converter: AWS::ECS::Converters::HealthStatus

    # The details of any Amazon ECS managed agents associated with the
    # container.
    member managed_agents : ::Array(AWS::ECS::ManagedAgent), "managedAgents"

    # The number of CPU units set for the container. The value is `0` if no
    # value was specified in the container definition when the task
    # definition was registered.
    member cpu : ::String, "cpu"

    # The hard limit (in MiB) of memory set for the container.
    member memory : ::String, "memory"

    # The soft limit (in MiB) of memory set for the container.
    member memory_reservation : ::String, "memoryReservation"

    # The IDs of each GPU assigned to the container.
    member gpu_ids : ::Array(::String), "gpuIds"

    # The IDs of each Neuron device assigned to the container.
    member neuron_device_ids : ::Array(::String), "neuronDeviceIds"

    # The GPU sharing strategy that the task definition specifies for the
    # container. This field is present only for containers whose resource
    # requirements include `sharingStrategy`.
    member gpu_sharing_strategy : AWS::ECS::SharingStrategy::Type, "gpuSharingStrategy", converter: AWS::ECS::SharingStrategy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ContainerCondition, ContainerCondition,
    {Start, "START", ""},
    {Complete, "COMPLETE", ""},
    {Success, "SUCCESS", ""},
    {Healthy, "HEALTHY", ""},
  )

  # Container definitions are used in task definitions to describe the
  # different containers that are launched as part of a task.
  class ContainerDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a container. If you're linking multiple containers
    # together in a task definition, the `name` of one container can be
    # entered in the `links` of another container to connect the containers.
    # Up to 255 letters (uppercase and lowercase), numbers, underscores, and
    # hyphens are allowed. This parameter maps to `name` in the docker
    # container create command and the `--name` option to docker run.
    member name : ::String, "name"

    # The image used to start a container. This string is passed directly to
    # the Docker daemon. By default, images in the Docker Hub registry are
    # available. Other repositories are specified with either
    # `repository-url/image:tag` or `repository-url/image@digest`. For
    # images using tags (repository-url/image:tag), up to 255 characters
    # total are allowed, including letters (uppercase and lowercase),
    # numbers, hyphens, underscores, colons, periods, forward slashes, and
    # number signs (#). For images using digests
    # (repository-url/image@digest), the 255 character limit applies only to
    # the repository URL and image name (everything before the @ sign). The
    # only supported hash function is sha256, and the hash value after
    # sha256: must be exactly 64 characters (only letters A-F, a-f, and
    # numbers 0-9 are allowed). This parameter maps to `Image` in the docker
    # container create command and the `IMAGE` parameter of docker run.
    #
    # - When a new task starts, the Amazon ECS container agent pulls the
    #   latest version of the specified image and tag for the container to
    #   use. However, subsequent updates to a repository image aren't
    #   propagated to already running tasks.
    # - Images in Amazon ECR repositories can be specified by either using
    #   the full `registry/repository:tag` or `registry/repository@digest`.
    #   For example, `012345678910.dkr.ecr..amazonaws.com/:latest` or
    #   `012345678910.dkr.ecr..amazonaws.com/@sha256:94afd1f2e64d908bc90dbca0035a5b567EXAMPLE`.
    # - Images in official repositories on Docker Hub use a single name (for
    #   example, `ubuntu` or `mongo`).
    # - Images in other repositories on Docker Hub are qualified with an
    #   organization name (for example, `amazon/amazon-ecs-agent`).
    # - Images in other online repositories are qualified further by a
    #   domain name (for example, `quay.io/assemblyline/ubuntu`).
    member image : ::String, "image"

    # The private repository authentication credentials to use.
    member repository_credentials : AWS::ECS::RepositoryCredentials, "repositoryCredentials"

    # The number of `cpu` units reserved for the container. This parameter
    # maps to `CpuShares` in the docker container create command and the
    # `--cpu-shares` option to docker run.
    #
    # This field is optional for tasks using the Fargate launch type, and
    # the only requirement is that the total amount of CPU reserved for all
    # containers within a task be lower than the task-level `cpu` value.
    #
    # **Note:**
    #
    # You can determine the number of CPU units that are available per EC2
    # instance type by multiplying the vCPUs listed for that instance type
    # on the [Amazon EC2
    # Instances](http://aws.amazon.com/ec2/instance-types/) detail page by
    # 1,024.
    #
    # Linux containers share unallocated CPU units with other containers on
    # the container instance with the same ratio as their allocated amount.
    # For example, if you run a single-container task on a single-core
    # instance type with 512 CPU units specified for that container, and
    # that's the only task running on the container instance, that container
    # could use the full 1,024 CPU unit share at any given time. However, if
    # you launched another copy of the same task on that container instance,
    # each task is guaranteed a minimum of 512 CPU units when needed.
    # Moreover, each container could float to higher CPU usage if the other
    # container was not using it. If both tasks were 100% active all of the
    # time, they would be limited to 512 CPU units.
    #
    # On Linux container instances, the Docker daemon on the container
    # instance uses the CPU value to calculate the relative CPU share ratios
    # for running containers. The minimum valid CPU share value that the
    # Linux kernel allows is 2, and the maximum valid CPU share value that
    # the Linux kernel allows is 262144. However, the CPU parameter isn't
    # required, and you can use CPU values below 2 or above 262144 in your
    # container definitions. For CPU values below 2 (including null) or
    # above 262144, the behavior varies based on your Amazon ECS container
    # agent version:
    #
    # - **Agent versions less than or equal to 1.1.0:** Null and zero CPU
    #   values are passed to Docker as 0, which Docker then converts to
    #   1,024 CPU shares. CPU values of 1 are passed to Docker as 1, which
    #   the Linux kernel converts to two CPU shares.
    # - **Agent versions greater than or equal to 1.2.0:** Null, zero, and
    #   CPU values of 1 are passed to Docker as 2.
    # - **Agent versions greater than or equal to 1.84.0:** CPU values
    #   greater than 256 vCPU are passed to Docker as 256, which is
    #   equivalent to 262144 CPU shares.
    #
    # On Windows container instances, the CPU limit is enforced as an
    # absolute limit, or a quota. Windows containers only have access to the
    # specified amount of CPU that's described in the task definition. A
    # null or zero CPU value is passed to Docker as `0`, which Windows
    # interprets as 1% of one CPU.
    member cpu : ::Int32, "cpu", default: 0

    # The amount (in MiB) of memory to present to the container. If your
    # container attempts to exceed the memory specified here, the container
    # is killed. The total amount of memory reserved for all containers
    # within a task must be lower than the task `memory` value, if one is
    # specified. This parameter maps to `Memory` in the docker container
    # create command and the `--memory` option to docker run.
    #
    # If using the Fargate launch type, this parameter is optional.
    #
    # If using the EC2 launch type, you must specify either a task-level
    # memory value or a container-level memory value. If you specify both a
    # container-level `memory` and `memoryReservation` value, `memory` must
    # be greater than `memoryReservation`. If you specify
    # `memoryReservation`, then that value is subtracted from the available
    # memory resources for the container instance where the container is
    # placed. Otherwise, the value of `memory` is used.
    #
    # The Docker 20.10.0 or later daemon reserves a minimum of 6 MiB of
    # memory for a container. So, don't specify less than 6 MiB of memory
    # for your containers.
    #
    # The Docker 19.03.13-ce or earlier daemon reserves a minimum of 4 MiB
    # of memory for a container. So, don't specify less than 4 MiB of memory
    # for your containers.
    member memory : ::Int32, "memory"

    # The soft limit (in MiB) of memory to reserve for the container. When
    # system memory is under heavy contention, Docker attempts to keep the
    # container memory to this soft limit. However, your container can
    # consume more memory when it needs to, up to either the hard limit
    # specified with the `memory` parameter (if applicable), or all of the
    # available memory on the container instance, whichever comes first.
    # This parameter maps to `MemoryReservation` in the docker container
    # create command and the `--memory-reservation` option to docker run.
    #
    # If a task-level memory value is not specified, you must specify a
    # non-zero integer for one or both of `memory` or `memoryReservation` in
    # a container definition. If you specify both, `memory` must be greater
    # than `memoryReservation`. If you specify `memoryReservation`, then
    # that value is subtracted from the available memory resources for the
    # container instance where the container is placed. Otherwise, the value
    # of `memory` is used.
    #
    # For example, if your container normally uses 128 MiB of memory, but
    # occasionally bursts to 256 MiB of memory for short periods of time,
    # you can set a `memoryReservation` of 128 MiB, and a `memory` hard
    # limit of 300 MiB. This configuration would allow the container to only
    # reserve 128 MiB of memory from the remaining resources on the
    # container instance, but also allow the container to consume more
    # memory resources when needed.
    #
    # The Docker 20.10.0 or later daemon reserves a minimum of 6 MiB of
    # memory for a container. So, don't specify less than 6 MiB of memory
    # for your containers.
    #
    # The Docker 19.03.13-ce or earlier daemon reserves a minimum of 4 MiB
    # of memory for a container. So, don't specify less than 4 MiB of memory
    # for your containers.
    member memory_reservation : ::Int32, "memoryReservation"

    # The `links` parameter allows containers to communicate with each other
    # without the need for port mappings. This parameter is only supported
    # if the network mode of a task definition is `bridge`. The
    # `name:internalName` construct is analogous to `name:alias` in Docker
    # links. Up to 255 letters (uppercase and lowercase), numbers,
    # underscores, and hyphens are allowed.. This parameter maps to `Links`
    # in the docker container create command and the `--link` option to
    # docker run.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    #
    # **Important:**
    #
    # Containers that are collocated on a single container instance may be
    # able to communicate with each other without requiring links or host
    # port mappings. Network isolation is achieved on the container instance
    # using security groups and VPC settings.
    member links : ::Array(::String), "links"

    # The list of port mappings for the container. Port mappings allow
    # containers to access ports on the host container instance to send or
    # receive traffic.
    #
    # For task definitions that use the `awsvpc` network mode, only specify
    # the `containerPort`. The `hostPort` can be left blank or it must be
    # the same value as the `containerPort`.
    #
    # Port mappings on Windows use the `NetNAT` gateway address rather than
    # `localhost`. There's no loopback for port mappings on Windows, so you
    # can't access a container's mapped port from the host itself.
    #
    # This parameter maps to `PortBindings` in the docker container create
    # command and the `--publish` option to docker run. If the network mode
    # of a task definition is set to `none`, then you can't specify port
    # mappings. If the network mode of a task definition is set to `host`,
    # then host ports must either be undefined or they must match the
    # container port in the port mapping.
    #
    # **Note:**
    #
    # After a task reaches the `RUNNING` status, manual and automatic host
    # and container port assignments are visible in the **Network Bindings**
    # section of a container description for a selected task in the Amazon
    # ECS console. The assignments are also visible in the `networkBindings`
    # section
    # [DescribeTasks](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeTasks.html)
    # responses.
    member port_mappings : ::Array(AWS::ECS::PortMapping), "portMappings"

    # If the `essential` parameter of a container is marked as `true`, and
    # that container fails or stops for any reason, all other containers
    # that are part of the task are stopped. If the `essential` parameter of
    # a container is marked as `false`, its failure doesn't affect the rest
    # of the containers in a task. If this parameter is omitted, a container
    # is assumed to be essential.
    #
    # All tasks must have at least one essential container. If you have an
    # application that's composed of multiple containers, group containers
    # that are used for a common purpose into components, and separate the
    # different components into multiple task definitions. For more
    # information, see [Application
    # Architecture](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/application_architecture.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member essential : ::Bool, "essential"

    # The restart policy for a container. When you set up a restart policy,
    # Amazon ECS can restart the container without needing to replace the
    # task. For more information, see [Restart individual containers in
    # Amazon ECS tasks with container restart
    # policies](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/container-restart-policy.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member restart_policy : AWS::ECS::ContainerRestartPolicy, "restartPolicy"

    # **Important:**
    #
    # Early versions of the Amazon ECS container agent don't properly handle
    # `entryPoint` parameters. If you have problems using `entryPoint`,
    # update your container agent or enter your commands and arguments as
    # `command` array items instead.
    #
    # The entry point that's passed to the container. This parameter maps to
    # `Entrypoint` in the docker container create command and the
    # `--entrypoint` option to docker run.
    member entry_point : ::Array(::String), "entryPoint"

    # The command that's passed to the container. This parameter maps to
    # `Cmd` in the docker container create command and the `COMMAND`
    # parameter to docker run. If there are multiple arguments, each
    # argument is a separated string in the array.
    member command : ::Array(::String), "command"

    # The environment variables to pass to a container. This parameter maps
    # to `Env` in the docker container create command and the `--env` option
    # to docker run.
    #
    # **Important:**
    #
    # We don't recommend that you use plaintext environment variables for
    # sensitive information, such as credential data.
    member environment : ::Array(AWS::ECS::KeyValuePair), "environment"

    # A list of files containing the environment variables to pass to a
    # container. This parameter maps to the `--env-file` option to docker
    # run.
    #
    # You can specify up to ten environment files. The file must have a
    # `.env` file extension. Each line in an environment file contains an
    # environment variable in `VARIABLE=VALUE` format. Lines beginning with
    # `#` are treated as comments and are ignored.
    #
    # If there are environment variables specified using the `environment`
    # parameter in a container definition, they take precedence over the
    # variables contained within an environment file. If multiple
    # environment files are specified that contain the same variable,
    # they're processed from the top down. We recommend that you use unique
    # variable names. For more information, see [Specifying Environment
    # Variables](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/taskdef-envfiles.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member environment_files : ::Array(AWS::ECS::EnvironmentFile), "environmentFiles"

    # The mount points for data volumes in your container.
    #
    # This parameter maps to `Volumes` in the docker container create
    # command and the `--volume` option to docker run.
    #
    # Windows containers can mount whole directories on the same drive as
    # `$env:ProgramData`. Windows containers can't mount directories on a
    # different drive, and mount point can't be across drives.
    member mount_points : ::Array(AWS::ECS::MountPoint), "mountPoints"

    # Data volumes to mount from another container. This parameter maps to
    # `VolumesFrom` in the docker container create command and the
    # `--volumes-from` option to docker run.
    member volumes_from : ::Array(AWS::ECS::VolumeFrom), "volumesFrom"

    # Linux-specific modifications that are applied to the default Docker
    # container configuration, such as Linux kernel capabilities. For more
    # information see
    # [KernelCapabilities](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_KernelCapabilities.html).
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    member linux_parameters : AWS::ECS::LinuxParameters, "linuxParameters"

    # The secrets to pass to the container. For more information, see
    # [Specifying Sensitive
    # Data](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/specifying-sensitive-data.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member secrets : ::Array(AWS::ECS::Secret), "secrets"

    # The dependencies defined for container startup and shutdown. A
    # container can contain multiple dependencies on other containers in a
    # task definition. When a dependency is defined for container startup,
    # for container shutdown it is reversed.
    #
    # For tasks using the EC2 launch type, the container instances require
    # at least version 1.26.0 of the container agent to turn on container
    # dependencies. However, we recommend using the latest container agent
    # version. For information about checking your agent version and
    # updating to the latest version, see [Updating the Amazon ECS Container
    # Agent](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-update.html)
    # in the *Amazon Elastic Container Service Developer Guide*. If you're
    # using an Amazon ECS-optimized Linux AMI, your instance needs at least
    # version 1.26.0-1 of the `ecs-init` package. If your container
    # instances are launched from version `20190301` or later, then they
    # contain the required versions of the container agent and `ecs-init`.
    # For more information, see [Amazon ECS-optimized Linux
    # AMI](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-optimized_AMI.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # For tasks using the Fargate launch type, the task or service requires
    # the following platforms:
    #
    # - Linux platform version `1.3.0` or later.
    # - Windows platform version `1.0.0` or later.
    member depends_on : ::Array(AWS::ECS::ContainerDependency), "dependsOn"

    # Time duration (in seconds) to wait before giving up on resolving
    # dependencies for a container. For example, you specify two containers
    # in a task definition with containerA having a dependency on containerB
    # reaching a `COMPLETE`, `SUCCESS`, or `HEALTHY` status. If a
    # `startTimeout` value is specified for containerB and it doesn't reach
    # the desired status within that time then containerA gives up and not
    # start. This results in the task transitioning to a `STOPPED` state.
    #
    # **Note:**
    #
    # When the `ECS_CONTAINER_START_TIMEOUT` container agent configuration
    # variable is used, it's enforced independently from this start timeout
    # value.
    #
    # For tasks using the Fargate launch type, the task or service requires
    # the following platforms:
    #
    # - Linux platform version `1.3.0` or later.
    # - Windows platform version `1.0.0` or later.
    #
    # For tasks using the EC2 launch type, your container instances require
    # at least version `1.26.0` of the container agent to use a container
    # start timeout value. However, we recommend using the latest container
    # agent version. For information about checking your agent version and
    # updating to the latest version, see [Updating the Amazon ECS Container
    # Agent](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-update.html)
    # in the *Amazon Elastic Container Service Developer Guide*. If you're
    # using an Amazon ECS-optimized Linux AMI, your instance needs at least
    # version `1.26.0-1` of the `ecs-init` package. If your container
    # instances are launched from version `20190301` or later, then they
    # contain the required versions of the container agent and `ecs-init`.
    # For more information, see [Amazon ECS-optimized Linux
    # AMI](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-optimized_AMI.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # The valid values for Fargate are 2-120 seconds.
    member start_timeout : ::Int32, "startTimeout"

    # Time duration (in seconds) to wait before the container is forcefully
    # killed if it doesn't exit normally on its own.
    #
    # For tasks using the Fargate launch type, the task or service requires
    # the following platforms:
    #
    # - Linux platform version `1.3.0` or later.
    # - Windows platform version `1.0.0` or later.
    #
    # For tasks that use the Fargate launch type, the max stop timeout value
    # is 120 seconds and if the parameter is not specified, the default
    # value of 30 seconds is used.
    #
    # For tasks that use the EC2 launch type, if the `stopTimeout` parameter
    # isn't specified, the value set for the Amazon ECS container agent
    # configuration variable `ECS_CONTAINER_STOP_TIMEOUT` is used. If
    # neither the `stopTimeout` parameter or the
    # `ECS_CONTAINER_STOP_TIMEOUT` agent configuration variable are set,
    # then the default values of 30 seconds for Linux containers and 30
    # seconds on Windows containers are used. Your container instances
    # require at least version 1.26.0 of the container agent to use a
    # container stop timeout value. However, we recommend using the latest
    # container agent version. For information about checking your agent
    # version and updating to the latest version, see [Updating the Amazon
    # ECS Container
    # Agent](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-update.html)
    # in the *Amazon Elastic Container Service Developer Guide*. If you're
    # using an Amazon ECS-optimized Linux AMI, your instance needs at least
    # version 1.26.0-1 of the `ecs-init` package. If your container
    # instances are launched from version `20190301` or later, then they
    # contain the required versions of the container agent and `ecs-init`.
    # For more information, see [Amazon ECS-optimized Linux
    # AMI](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-optimized_AMI.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # The valid values for Fargate are 2-120 seconds.
    member stop_timeout : ::Int32, "stopTimeout"

    # Specifies whether Amazon ECS will resolve the container image tag
    # provided in the container definition to an image digest. By default,
    # the value is `enabled`. If you set the value for a container as
    # `disabled`, Amazon ECS will not resolve the provided container image
    # tag to a digest and will use the original image URI specified in the
    # container definition for deployment. For more information about
    # container image resolution, see [Container image
    # resolution](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-ecs.html#deployment-container-image-stability)
    # in the *Amazon ECS Developer Guide*.
    member version_consistency : (AWS::ECS::VersionConsistency | ::String), "versionConsistency", converter: AWS::ECS::Converters::VersionConsistency

    # The hostname to use for your container. This parameter maps to
    # `Hostname` in the docker container create command and the `--hostname`
    # option to docker run.
    #
    # **Note:**
    #
    # The `hostname` parameter is not supported if you're using the `awsvpc`
    # network mode.
    member hostname : ::String, "hostname"

    # The user to use inside the container. This parameter maps to `User` in
    # the docker container create command and the `--user` option to docker
    # run.
    #
    # **Important:**
    #
    # When running tasks using the `host` network mode, don't run containers
    # using the root user (UID 0). We recommend using a non-root user for
    # better security.
    #
    # You can specify the `user` using the following formats. If specifying
    # a UID or GID, you must specify it as a positive integer.
    #
    # - `user`
    # - `user:group`
    # - `uid`
    # - `uid:gid`
    # - `user:gid`
    # - `uid:group`
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    member user : ::String, "user"

    # The working directory to run commands inside the container in. This
    # parameter maps to `WorkingDir` in the docker container create command
    # and the `--workdir` option to docker run.
    member working_directory : ::String, "workingDirectory"

    # When this parameter is true, networking is off within the container.
    # This parameter maps to `NetworkDisabled` in the docker container
    # create command.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    member disable_networking : ::Bool, "disableNetworking"

    # When this parameter is true, the container is given elevated
    # privileges on the host container instance (similar to the `root`
    # user). This parameter maps to `Privileged` in the docker container
    # create command and the `--privileged` option to docker run
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers or tasks run on
    # Fargate.
    member privileged : ::Bool, "privileged"

    # When this parameter is true, the container is given read-only access
    # to its root file system. This parameter maps to `ReadonlyRootfs` in
    # the docker container create command and the `--read-only` option to
    # docker run.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    member readonly_root_filesystem : ::Bool, "readonlyRootFilesystem"

    # A list of DNS servers that are presented to the container. This
    # parameter maps to `Dns` in the docker container create command and the
    # `--dns` option to docker run.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    member dns_servers : ::Array(::String), "dnsServers"

    # A list of DNS search domains that are presented to the container. This
    # parameter maps to `DnsSearch` in the docker container create command
    # and the `--dns-search` option to docker run.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    member dns_search_domains : ::Array(::String), "dnsSearchDomains"

    # A list of hostnames and IP address mappings to append to the
    # `/etc/hosts` file on the container. This parameter maps to
    # `ExtraHosts` in the docker container create command and the
    # `--add-host` option to docker run.
    #
    # **Note:**
    #
    # This parameter isn't supported for Windows containers or tasks that
    # use the `awsvpc` network mode.
    member extra_hosts : ::Array(AWS::ECS::HostEntry), "extraHosts"

    # A list of strings to provide custom configuration for multiple
    # security systems. This field isn't valid for containers in tasks using
    # the Fargate launch type.
    #
    # For Linux tasks on EC2, this parameter can be used to reference custom
    # labels for SELinux and AppArmor multi-level security systems.
    #
    # For any tasks on EC2, this parameter can be used to reference a
    # credential spec file that configures a container for Active Directory
    # authentication. For more information, see [Using gMSAs for Windows
    # Containers](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/windows-gmsa.html)
    # and [Using gMSAs for Linux
    # Containers](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/linux-gmsa.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # This parameter maps to `SecurityOpt` in the docker container create
    # command and the `--security-opt` option to docker run.
    #
    # **Note:**
    #
    # The Amazon ECS container agent running on a container instance must
    # register with the `ECS_SELINUX_CAPABLE=true` or
    # `ECS_APPARMOR_CAPABLE=true` environment variables before containers
    # placed on that instance can use these security options. For more
    # information, see [Amazon ECS Container Agent
    # Configuration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-config.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # Valid values: "no-new-privileges" | "apparmor:PROFILE" | "label:value"
    # | "credentialspec:CredentialSpecFilePath"
    member docker_security_options : ::Array(::String), "dockerSecurityOptions"

    # When this parameter is `true`, you can deploy containerized
    # applications that require `stdin` or a `tty` to be allocated. This
    # parameter maps to `OpenStdin` in the docker container create command
    # and the `--interactive` option to docker run.
    member interactive : ::Bool, "interactive"

    # When this parameter is `true`, a TTY is allocated. This parameter maps
    # to `Tty` in the docker container create command and the `--tty` option
    # to docker run.
    member pseudo_terminal : ::Bool, "pseudoTerminal"

    # A key/value map of labels to add to the container. This parameter maps
    # to `Labels` in the docker container create command and the `--label`
    # option to docker run. This parameter requires version 1.18 of the
    # Docker Remote API or greater on your container instance. To check the
    # Docker Remote API version on your container instance, log in to your
    # container instance and run the following command: `sudo docker version
    # --format '{{.Server.APIVersion}}'`
    member docker_labels : ::Hash(::String, ::String), "dockerLabels"

    # A list of `ulimits` to set in the container. If a `ulimit` value is
    # specified in a task definition, it overrides the default values set by
    # Docker. This parameter maps to `Ulimits` in the docker container
    # create command and the `--ulimit` option to docker run. Valid naming
    # values are displayed in the
    # [Ulimit](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_Ulimit.html)
    # data type.
    #
    # Amazon ECS tasks hosted on Fargate use the default resource limit
    # values set by the operating system with the exception of the `nofile`
    # resource limit parameter which Fargate overrides. The `nofile`
    # resource limit sets a restriction on the number of open files that a
    # container can use. The default `nofile` soft limit is `65535` and the
    # default hard limit is `65535`.
    #
    # This parameter requires version 1.18 of the Docker Remote API or
    # greater on your container instance. To check the Docker Remote API
    # version on your container instance, log in to your container instance
    # and run the following command: `sudo docker version --format
    # '{{.Server.APIVersion}}'`
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    member ulimits : ::Array(AWS::ECS::Ulimit), "ulimits"

    # The log configuration specification for the container.
    #
    # This parameter maps to `LogConfig` in the docker container create
    # command and the `--log-driver` option to docker run. By default,
    # containers use the same logging driver that the Docker daemon uses.
    # However the container can use a different logging driver than the
    # Docker daemon by specifying a log driver with this parameter in the
    # container definition. To use a different logging driver for a
    # container, the log system must be configured properly on the container
    # instance (or on a different log server for remote logging options).
    #
    # **Note:**
    #
    # Amazon ECS currently supports a subset of the logging drivers
    # available to the Docker daemon (shown in the
    # [LogConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_LogConfiguration.html)
    # data type). Additional log drivers may be available in future releases
    # of the Amazon ECS container agent.
    #
    # This parameter requires version 1.18 of the Docker Remote API or
    # greater on your container instance. To check the Docker Remote API
    # version on your container instance, log in to your container instance
    # and run the following command: `sudo docker version --format
    # '{{.Server.APIVersion}}'`
    #
    # **Note:**
    #
    # The Amazon ECS container agent running on a container instance must
    # register the logging drivers available on that instance with the
    # `ECS_AVAILABLE_LOGGING_DRIVERS` environment variable before containers
    # placed on that instance can use these log configuration options. For
    # more information, see [Amazon ECS Container Agent
    # Configuration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-config.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member log_configuration : AWS::ECS::LogConfiguration, "logConfiguration"

    # The container health check command and associated configuration
    # parameters for the container. This parameter maps to `HealthCheck` in
    # the docker container create command and the `HEALTHCHECK` parameter of
    # docker run.
    member health_check : AWS::ECS::HealthCheck, "healthCheck"

    # A list of namespaced kernel parameters to set in the container. This
    # parameter maps to `Sysctls` in the docker container create command and
    # the `--sysctl` option to docker run. For example, you can configure
    # `net.ipv4.tcp_keepalive_time` setting to maintain longer lived
    # connections.
    member system_controls : ::Array(AWS::ECS::SystemControl), "systemControls"

    # The type and amount of a resource to assign to a container. The
    # supported resources are GPUs and Neuron devices.
    member resource_requirements : ::Array(AWS::ECS::ResourceRequirement), "resourceRequirements"

    # The FireLens configuration for the container. This is used to specify
    # and configure a log router for container logs. For more information,
    # see [Custom Log
    # Routing](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_firelens.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member firelens_configuration : AWS::ECS::FirelensConfiguration, "firelensConfiguration"

    # A list of ARNs in SSM or Amazon S3 to a credential spec (`CredSpec`)
    # file that configures the container for Active Directory
    # authentication. We recommend that you use this parameter instead of
    # the `dockerSecurityOptions`. The maximum number of ARNs is 1.
    #
    # There are two formats for each ARN.
    #
    # credentialspecdomainless:MyARN
    #
    # You use `credentialspecdomainless:MyARN` to provide a `CredSpec` with
    # an additional section for a secret in Secrets Manager. You provide the
    # login credentials to the domain in the secret.
    #
    # Each task that runs on any container instance can join different
    # domains.
    #
    # You can use this format without joining the container instance to a
    # domain.
    #
    # credentialspec:MyARN
    #
    # You use `credentialspec:MyARN` to provide a `CredSpec` for a single
    # domain.
    #
    # You must join the container instance to the domain before you start
    # any tasks that use this task definition.
    #
    # In both formats, replace `MyARN` with the ARN in SSM or Amazon S3.
    #
    # If you provide a `credentialspecdomainless:MyARN`, the `credspec` must
    # provide a ARN in Secrets Manager for a secret containing the username,
    # password, and the domain to connect to. For better security, the
    # instance isn't joined to the domain for domainless authentication.
    # Other applications on the instance can't use the domainless
    # credentials. You can use this parameter to run tasks on the same
    # instance, even it the tasks need to join different domains. For more
    # information, see [Using gMSAs for Windows
    # Containers](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/windows-gmsa.html)
    # and [Using gMSAs for Linux
    # Containers](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/linux-gmsa.html).
    member credential_specs : ::Array(::String), "credentialSpecs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", image="
      @image.inspect(io)
      io << ", repository_credentials="
      io << "[REDACTED]"
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", memory_reservation="
      @memory_reservation.inspect(io)
      io << ", links="
      @links.inspect(io)
      io << ", port_mappings="
      @port_mappings.inspect(io)
      io << ", essential="
      @essential.inspect(io)
      io << ", restart_policy="
      @restart_policy.inspect(io)
      io << ", entry_point="
      @entry_point.inspect(io)
      io << ", command="
      @command.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", environment_files="
      @environment_files.inspect(io)
      io << ", mount_points="
      @mount_points.inspect(io)
      io << ", volumes_from="
      @volumes_from.inspect(io)
      io << ", linux_parameters="
      @linux_parameters.inspect(io)
      io << ", secrets="
      @secrets.inspect(io)
      io << ", depends_on="
      @depends_on.inspect(io)
      io << ", start_timeout="
      @start_timeout.inspect(io)
      io << ", stop_timeout="
      @stop_timeout.inspect(io)
      io << ", version_consistency="
      @version_consistency.inspect(io)
      io << ", hostname="
      @hostname.inspect(io)
      io << ", user="
      @user.inspect(io)
      io << ", working_directory="
      @working_directory.inspect(io)
      io << ", disable_networking="
      @disable_networking.inspect(io)
      io << ", privileged="
      @privileged.inspect(io)
      io << ", readonly_root_filesystem="
      @readonly_root_filesystem.inspect(io)
      io << ", dns_servers="
      @dns_servers.inspect(io)
      io << ", dns_search_domains="
      @dns_search_domains.inspect(io)
      io << ", extra_hosts="
      @extra_hosts.inspect(io)
      io << ", docker_security_options="
      @docker_security_options.inspect(io)
      io << ", interactive="
      @interactive.inspect(io)
      io << ", pseudo_terminal="
      @pseudo_terminal.inspect(io)
      io << ", docker_labels="
      @docker_labels.inspect(io)
      io << ", ulimits="
      @ulimits.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", health_check="
      @health_check.inspect(io)
      io << ", system_controls="
      @system_controls.inspect(io)
      io << ", resource_requirements="
      @resource_requirements.inspect(io)
      io << ", firelens_configuration="
      @firelens_configuration.inspect(io)
      io << ", credential_specs="
      @credential_specs.inspect(io)
      io << ">"
    end
  end

  # The dependencies defined for container startup and shutdown. A container
  # can contain multiple dependencies. When a dependency is defined for
  # container startup, for container shutdown it is reversed.
  #
  # Your Amazon ECS container instances require at least version 1.26.0 of
  # the container agent to use container dependencies. However, we recommend
  # using the latest container agent version. For information about checking
  # your agent version and updating to the latest version, see [Updating the
  # Amazon ECS Container
  # Agent](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-update.html)
  # in the *Amazon Elastic Container Service Developer Guide*. If you're
  # using an Amazon ECS-optimized Linux AMI, your instance needs at least
  # version 1.26.0-1 of the `ecs-init` package. If your container instances
  # are launched from version `20190301` or later, then they contain the
  # required versions of the container agent and `ecs-init`. For more
  # information, see [Amazon ECS-optimized Linux
  # AMI](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-optimized_AMI.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # **Note:**
  #
  # For tasks that use the Fargate launch type, the task or service requires
  # the following platforms:
  #
  # - Linux platform version `1.3.0` or later.
  # - Windows platform version `1.0.0` or later.
  #
  # For more information about how to create a container dependency, see
  # [Container
  # dependency](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/example_task_definitions.html#example_task_definition-containerdependency)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ContainerDependency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a container.
    member container_name : ::String, "containerName", required: true

    # **Required.**
    # The dependency condition of the container. The following are the
    # available conditions and their behavior:
    #
    # - `START` - This condition emulates the behavior of links and volumes
    #   today. It validates that a dependent container is started before
    #   permitting other containers to start.
    # - `COMPLETE` - This condition validates that a dependent container
    #   runs to completion (exits) before permitting other containers to
    #   start. This can be useful for nonessential containers that run a
    #   script and then exit. This condition can't be set on an essential
    #   container.
    # - `SUCCESS` - This condition is the same as `COMPLETE`, but it also
    #   requires that the container exits with a `zero` status. This
    #   condition can't be set on an essential container.
    # - `HEALTHY` - This condition validates that the dependent container
    #   passes its Docker health check before permitting other containers to
    #   start. This requires that the dependent container has health checks
    #   configured. This condition is confirmed only at task startup.
    member condition : (AWS::ECS::ContainerCondition | ::String), "condition", converter: AWS::ECS::Converters::ContainerCondition, required: true

    define_shape_methods
  end

  # The details about the container image a service revision uses.
  #
  # To ensure that all tasks in a service use the same container image,
  # Amazon ECS resolves container image names and any image tags specified
  # in the task definition to container image digests.
  #
  # After the container image digest has been established, Amazon ECS uses
  # the digest to start any other desired tasks, and for any future service
  # and service revision updates. This leads to all tasks in a service
  # always running identical container images, resulting in version
  # consistency for your software. For more information, see [Container
  # image
  # resolution](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-ecs.html#deployment-container-image-stability)
  # in the Amazon ECS Developer Guide.
  class ContainerImage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container.
    member container_name : ::String, "containerName"

    # The container image digest.
    member image_digest : ::String, "imageDigest"

    # The container image.
    member image : ::String, "image"

    define_shape_methods
  end

  # An Amazon EC2 or External instance that's running the Amazon ECS agent
  # and has been registered with a cluster.
  class ContainerInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the container instance. For more
    # information about the ARN format, see [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-account-settings.html#ecs-resource-ids)
    # in the *Amazon ECS Developer Guide*.
    member container_instance_arn : ::String, "containerInstanceArn"

    # The ID of the container instance. For Amazon EC2 instances, this value
    # is the Amazon EC2 instance ID. For external instances, this value is
    # the Amazon Web Services Systems Manager managed instance ID.
    member ec2_instance_id : ::String, "ec2InstanceId"

    # The capacity provider that's associated with the container instance.
    member capacity_provider_name : ::String, "capacityProviderName"

    # The version counter for the container instance. Every time a container
    # instance experiences a change that triggers a CloudWatch event, the
    # version counter is incremented. If you're replicating your Amazon ECS
    # container instance state with CloudWatch Events, you can compare the
    # version of a container instance reported by the Amazon ECS APIs with
    # the version reported in CloudWatch Events for the container instance
    # (inside the `detail` object) to verify that the version in your event
    # stream is current.
    member version : ::Int64, "version", default: 0_i64

    # The version information for the Amazon ECS container agent and Docker
    # daemon running on the container instance.
    member version_info : AWS::ECS::VersionInfo, "versionInfo"

    # For CPU and memory resource types, this parameter describes the
    # remaining CPU and memory that wasn't already allocated to tasks and is
    # therefore available for new tasks. For port resource types, this
    # parameter describes the ports that were reserved by the Amazon ECS
    # container agent (at instance registration time) and any task
    # containers that have reserved port mappings on the host (with the
    # `host` or `bridge` network mode). Any port that's not specified here
    # is available for new tasks.
    member remaining_resources : ::Array(AWS::ECS::Resource), "remainingResources"

    # For CPU and memory resource types, this parameter describes the amount
    # of each resource that was available on the container instance when the
    # container agent registered it with Amazon ECS. This value represents
    # the total amount of CPU and memory that can be allocated on this
    # container instance to tasks. For port resource types, this parameter
    # describes the ports that were reserved by the Amazon ECS container
    # agent when it registered the container instance with Amazon ECS.
    member registered_resources : ::Array(AWS::ECS::Resource), "registeredResources"

    # The status of the container instance. The valid values are
    # `REGISTERING`, `REGISTRATION_FAILED`, `ACTIVE`, `INACTIVE`,
    # `DEREGISTERING`, or `DRAINING`.
    #
    # If your account has opted in to the `awsvpcTrunking` account setting,
    # then any newly registered container instance will transition to a
    # `REGISTERING` status while the trunk elastic network interface is
    # provisioned for the instance. If the registration fails, the instance
    # will transition to a `REGISTRATION_FAILED` status. You can describe
    # the container instance and see the reason for failure in the
    # `statusReason` parameter. Once the container instance is terminated,
    # the instance transitions to a `DEREGISTERING` status while the trunk
    # elastic network interface is deprovisioned. The instance then
    # transitions to an `INACTIVE` status.
    #
    # The `ACTIVE` status indicates that the container instance can accept
    # tasks. The `DRAINING` indicates that new tasks aren't placed on the
    # container instance and any service tasks running on the container
    # instance are removed if possible. For more information, see [Container
    # instance
    # draining](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/container-instance-draining.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member status : ::String, "status"

    # The reason that the container instance reached its current status.
    member status_reason : ::String, "statusReason"

    # This parameter returns `true` if the agent is connected to Amazon ECS.
    # An instance with an agent that may be unhealthy or stopped return
    # `false`. Only instances connected to an agent can accept task
    # placement requests.
    member agent_connected : ::Bool, "agentConnected", default: false

    # The number of tasks on the container instance that have a desired
    # status (`desiredStatus`) of `RUNNING`.
    member running_tasks_count : ::Int32, "runningTasksCount", default: 0

    # The number of tasks on the container instance that are in the
    # `PENDING` status.
    member pending_tasks_count : ::Int32, "pendingTasksCount", default: 0

    # The status of the most recent agent update. If an update wasn't ever
    # requested, this value is `NULL`.
    member agent_update_status : (AWS::ECS::AgentUpdateStatus | ::String), "agentUpdateStatus", converter: AWS::ECS::Converters::AgentUpdateStatus

    # The attributes set for the container instance, either by the Amazon
    # ECS container agent at instance registration or manually with the
    # [PutAttributes](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutAttributes.html)
    # operation.
    member attributes : ::Array(AWS::ECS::Attribute), "attributes"

    # The Unix timestamp for the time when the container instance was
    # registered.
    member registered_at : ::Time, "registeredAt", converter: AWS::JSON::EpochSecondsConverter

    # The resources attached to a container instance, such as an elastic
    # network interface.
    member attachments : ::Array(AWS::ECS::Attachment), "attachments"

    # The metadata that you apply to the container instance to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value. You define both.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # An object representing the health status of the container instance.
    member health_status : AWS::ECS::ContainerInstanceHealthStatus, "healthStatus"

    # The state of each GPU on the container instance, including its sharing
    # mode and available memory. This field is present only for container
    # instances that support GPU sharing.
    member gpu_devices : ::Array(AWS::ECS::GpuDevice), "gpuDevices"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ContainerInstanceField, ContainerInstanceField,
    {Tags, "TAGS", ""},
    {ContainerInstanceHealth, "CONTAINER_INSTANCE_HEALTH", ""},
  )

  # An object representing the health status of the container instance.
  class ContainerInstanceHealthStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The overall health status of the container instance. This is an
    # aggregate status of all container instance health checks.
    member overall_status : (AWS::ECS::InstanceHealthCheckState | ::String), "overallStatus", converter: AWS::ECS::Converters::InstanceHealthCheckState

    # An array of objects representing the details of the container instance
    # health status.
    member details : ::Array(AWS::ECS::InstanceHealthCheckResult), "details"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ContainerInstanceStatus, ContainerInstanceStatus,
    {Active, "ACTIVE", ""},
    {Draining, "DRAINING", ""},
    {Registering, "REGISTERING", ""},
    {Deregistering, "DEREGISTERING", ""},
    {RegistrationFailed, "REGISTRATION_FAILED", ""},
  )

  # The overrides that are sent to a container. An empty container override
  # can be passed in. An example of an empty container override is
  # `{"containerOverrides": [ ] }`. If a non-empty container override is
  # specified, the `name` parameter must be included.
  #
  # You can use Secrets Manager or Amazon Web Services Systems Manager
  # Parameter Store to store the sensitive data. For more information, see
  # [Retrieve secrets through environment
  # variables](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar.html)
  # in the Amazon ECS Developer Guide.
  class ContainerOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container that receives the override. This parameter
    # is required if any override is specified.
    member name : ::String, "name"

    # The command to send to the container that overrides the default
    # command from the Docker image or the task definition. You must also
    # specify a container name.
    member command : ::Array(::String), "command"

    # The environment variables to send to the container. You can add new
    # environment variables, which are added to the container at launch, or
    # you can override the existing environment variables from the Docker
    # image or the task definition. You must also specify a container name.
    member environment : ::Array(AWS::ECS::KeyValuePair), "environment"

    # A list of files containing the environment variables to pass to a
    # container, instead of the value from the container definition.
    member environment_files : ::Array(AWS::ECS::EnvironmentFile), "environmentFiles"

    # The number of `cpu` units reserved for the container, instead of the
    # default value from the task definition. You must also specify a
    # container name.
    member cpu : ::Int32, "cpu"

    # The hard limit (in MiB) of memory to present to the container, instead
    # of the default value from the task definition. If your container
    # attempts to exceed the memory specified here, the container is killed.
    # You must also specify a container name.
    member memory : ::Int32, "memory"

    # The soft limit (in MiB) of memory to reserve for the container,
    # instead of the default value from the task definition. You must also
    # specify a container name.
    member memory_reservation : ::Int32, "memoryReservation"

    # The type and amount of a resource to assign to a container, instead of
    # the default value from the task definition. The supported resources
    # are GPUs and Neuron devices.
    member resource_requirements : ::Array(AWS::ECS::ResourceRequirement), "resourceRequirements"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", command="
      @command.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", environment_files="
      @environment_files.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", memory_reservation="
      @memory_reservation.inspect(io)
      io << ", resource_requirements="
      @resource_requirements.inspect(io)
      io << ">"
    end
  end

  # You can enable a restart policy for each container defined in your task
  # definition, to overcome transient failures faster and maintain task
  # availability. When you enable a restart policy for a container, Amazon
  # ECS can restart the container if it exits, without needing to replace
  # the task. For more information, see [Restart individual containers in
  # Amazon ECS tasks with container restart
  # policies](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/container-restart-policy.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ContainerRestartPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether a restart policy is enabled for the container.
    member enabled : ::Bool, "enabled", required: true

    # A list of exit codes that Amazon ECS will ignore and not attempt a
    # restart on. You can specify a maximum of 50 container exit codes. By
    # default, Amazon ECS does not ignore any exit codes.
    member ignored_exit_codes : ::Array(::Int32), "ignoredExitCodes"

    # A period of time (in seconds) that the container must run for before a
    # restart can be attempted. A container can be restarted only once every
    # `restartAttemptPeriod` seconds. If a container isn't able to run for
    # this time period and exits early, it will not be restarted. You can
    # set a minimum `restartAttemptPeriod` of 60 seconds and a maximum
    # `restartAttemptPeriod` of 1800 seconds. By default, a container must
    # run for 300 seconds before it can be restarted.
    member restart_attempt_period : ::Int32, "restartAttemptPeriod"

    define_shape_methods
  end

  # An object that represents a change in state for a container.
  class ContainerStateChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container.
    member container_name : ::String, "containerName"

    # The container image SHA 256 digest.
    member image_digest : ::String, "imageDigest"

    # The ID of the Docker container.
    member runtime_id : ::String, "runtimeId"

    # The exit code for the container, if the state change is a result of
    # the container exiting.
    member exit_code : ::Int32, "exitCode"

    # Any network bindings that are associated with the container.
    member network_bindings : ::Array(AWS::ECS::NetworkBinding), "networkBindings"

    # The reason for the state change.
    member reason : ::String, "reason"

    # The status of the container.
    member status : ::String, "status"

    define_shape_methods
  end

  class ContinueServiceDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the service deployment to continue or roll back.
    member service_deployment_arn : ::String, "serviceDeploymentArn", required: true

    # **Required.**
    # The ID of the paused lifecycle hook to act on. You can find the
    # `hookId` by calling
    # [DescribeServiceDeployments](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeServiceDeployments.html)
    # and inspecting the `lifecycleHookDetails` field of the service
    # deployment.
    member hook_id : ::String, "hookId", required: true

    # The action to take on the paused lifecycle hook. Valid values are:
    #
    # - `CONTINUE` - Proceeds the deployment to the next lifecycle stage.
    # - `ROLLBACK` - Rolls back the deployment to the previous service
    #   revision.
    #
    # If no value is specified, the default action is `CONTINUE`.
    member action : (AWS::ECS::DeploymentLifecycleHookAction | ::String), "action", converter: AWS::ECS::Converters::DeploymentLifecycleHookAction

    define_shape_methods
  end

  class ContinueServiceDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the service deployment that was continued or rolled back.
    member service_deployment_arn : ::String, "serviceDeploymentArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::CpuManufacturer, CpuManufacturer,
    {Intel, "intel", ""},
    {Amd, "amd", ""},
    {AmazonWebServices, "amazon-web-services", ""},
  )

  class CreateCapacityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the capacity provider. Up to 255 characters are allowed.
    # They include letters (both upper and lowercase letters), numbers,
    # underscores (_), and hyphens (-). The name can't be prefixed with
    # "`aws`", "`ecs`", or "`fargate`".
    member name : ::String, "name", required: true

    # The name of the cluster to associate with the capacity provider. When
    # you create a capacity provider with Amazon ECS Managed Instances, it
    # becomes available only within the specified cluster.
    member cluster : ::String, "cluster"

    # The details of the Auto Scaling group for the capacity provider.
    member auto_scaling_group_provider : AWS::ECS::AutoScalingGroupProvider, "autoScalingGroupProvider"

    # The configuration for the Amazon ECS Managed Instances provider. This
    # configuration specifies how Amazon ECS manages Amazon EC2 instances on
    # your behalf, including the infrastructure role, instance launch
    # template, and tag propagation settings.
    member managed_instances_provider : AWS::ECS::CreateManagedInstancesProviderConfiguration, "managedInstancesProvider"

    # The metadata that you apply to the capacity provider to categorize and
    # organize them more conveniently. Each tag consists of a key and an
    # optional value. You define both of them.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    define_shape_methods
  end

  class CreateCapacityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the new capacity provider.
    member capacity_provider : AWS::ECS::CapacityProvider, "capacityProvider"

    define_shape_methods
  end

  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your cluster. If you don't specify a name for your
    # cluster, you create a cluster that's named `default`. Up to 255
    # letters (uppercase and lowercase), numbers, underscores, and hyphens
    # are allowed.
    member cluster_name : ::String, "clusterName"

    # The metadata that you apply to the cluster to help you categorize and
    # organize them. Each tag consists of a key and an optional value. You
    # define both.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The setting to use when creating a cluster. This parameter is used to
    # turn on CloudWatch Container Insights for a cluster. If this value is
    # specified, it overrides the `containerInsights` value set with
    # [PutAccountSetting](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutAccountSetting.html)
    # or
    # [PutAccountSettingDefault](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutAccountSettingDefault.html).
    member settings : ::Array(AWS::ECS::ClusterSetting), "settings"

    # The `execute` command configuration for the cluster.
    member configuration : AWS::ECS::ClusterConfiguration, "configuration"

    # The short name of one or more capacity providers to associate with the
    # cluster. A capacity provider must be associated with a cluster before
    # it can be included as part of the default capacity provider strategy
    # of the cluster or used in a capacity provider strategy when calling
    # the
    # [CreateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateService.html)
    # or
    # [RunTask](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html)
    # actions.
    #
    # If specifying a capacity provider that uses an Auto Scaling group, the
    # capacity provider must be created but not associated with another
    # cluster. New Auto Scaling group capacity providers can be created with
    # the
    # [CreateCapacityProvider](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateCapacityProvider.html)
    # API operation.
    #
    # To use a Fargate capacity provider, specify either the `FARGATE` or
    # `FARGATE_SPOT` capacity providers. The Fargate capacity providers are
    # available to all accounts and only need to be associated with a
    # cluster to be used.
    #
    # The
    # [PutCapacityProvider](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutCapacityProvider.html)
    # API operation is used to update the list of available capacity
    # providers for a cluster after the cluster is created.
    member capacity_providers : ::Array(::String), "capacityProviders"

    # The capacity provider strategy to set as the default for the cluster.
    # After a default capacity provider strategy is set for a cluster, when
    # you call the
    # [CreateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateService.html)
    # or
    # [RunTask](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html)
    # APIs with no capacity provider strategy or launch type specified, the
    # default capacity provider strategy for the cluster is used.
    #
    # If a default capacity provider strategy isn't defined for a cluster
    # when it was created, it can be defined later with the
    # [PutClusterCapacityProviders](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutClusterCapacityProviders.html)
    # API operation.
    member default_capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "defaultCapacityProviderStrategy"

    # Use this parameter to set a default Service Connect namespace. After
    # you set a default Service Connect namespace, any new services with
    # Service Connect turned on that are created in the cluster are added as
    # client services in the namespace. This setting only applies to new
    # services that set the `enabled` parameter to `true` in the
    # `ServiceConnectConfiguration`. You can set the namespace of each
    # service individually in the `ServiceConnectConfiguration` to override
    # this default parameter.
    #
    # Tasks that run in a namespace can use short names to connect to
    # services in the namespace. Tasks can connect to services across all of
    # the clusters in the namespace. Tasks connect through a managed proxy
    # container that collects logs and metrics for increased visibility.
    # Only the tasks that Amazon ECS services create are supported with
    # Service Connect. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member service_connect_defaults : AWS::ECS::ClusterServiceConnectDefaultsRequest, "serviceConnectDefaults"

    define_shape_methods
  end

  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your new cluster.
    member cluster : AWS::ECS::Cluster, "cluster"

    define_shape_methods
  end

  class CreateDaemonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the daemon. Up to 255 letters (uppercase and lowercase),
    # numbers, underscores, and hyphens are allowed.
    member daemon_name : ::String, "daemonName", required: true

    # The Amazon Resource Name (ARN) of the cluster to create the daemon in.
    member cluster_arn : ::String, "clusterArn"

    # **Required.**
    # The Amazon Resource Name (ARN) of the daemon task definition to use
    # for the daemon.
    member daemon_task_definition_arn : ::String, "daemonTaskDefinitionArn", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the capacity providers to
    # associate with the daemon. The daemon deploys tasks on container
    # instances managed by these capacity providers.
    member capacity_provider_arns : ::Array(::String), "capacityProviderArns", required: true

    # Optional deployment parameters that control how the daemon rolls out
    # updates, including the drain percentage, alarm-based rollback, and
    # bake time.
    member deployment_configuration : AWS::ECS::DaemonDeploymentConfiguration, "deploymentConfiguration"

    # The metadata that you apply to the daemon to help you categorize and
    # organize them. Each tag consists of a key and an optional value. You
    # define both of them.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # Specifies whether to propagate the tags from the daemon to the daemon
    # tasks. If you don't specify a value, the tags aren't propagated. You
    # can only propagate tags to daemon tasks during task creation. To add
    # tags to a task after task creation, use the
    # [TagResource](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_TagResource.html)
    # API action.
    member propagate_tags : (AWS::ECS::DaemonPropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::DaemonPropagateTags

    # Specifies whether to turn on Amazon ECS managed tags for the tasks in
    # the daemon. For more information, see [Tagging your Amazon ECS
    # resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member enable_ecs_managed_tags : ::Bool, "enableECSManagedTags"

    # Determines whether the execute command functionality is turned on for
    # the daemon. If `true`, the execute command functionality is turned on
    # for all tasks in the daemon.
    member enable_execute_command : ::Bool, "enableExecuteCommand"

    # An identifier that you provide to ensure the idempotency of the
    # request. It must be unique and is case sensitive. Up to 36 ASCII
    # characters in the range of 33-126 (inclusive) are allowed.
    member client_token : ::String, "clientToken"

    # If the `critical` parameter of a daemon is `true`, and the daemon task
    # fails, stops, or becomes unhealthy, Amazon ECS drains the container
    # instance and stops the other tasks running on it. If the `critical`
    # parameter is `false`, the daemon task failure doesn't affect the other
    # tasks on the instance. The default value is `true`.
    #
    # A non-critical daemon doesn't block instance registration. The
    # container instance becomes active and continues to run your other
    # tasks, whether the daemon task fails during scale-out or during a
    # deployment.
    #
    # Amazon ECS emits an EventBridge event when a daemon task fails to
    # start, for both critical and non-critical daemons.
    #
    # Daemon task launch failures during a deployment are still counted by
    # the deployment circuit breaker. The circuit breaker can roll back an
    # unstable target revision.
    member critical : ::Bool, "critical"

    define_shape_methods
  end

  class CreateDaemonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon.
    member daemon_arn : ::String, "daemonArn"

    # The status of the daemon.
    member status : (AWS::ECS::DaemonStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonStatus

    # The Unix timestamp for the time when the daemon was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the initial daemon deployment. This
    # deployment places daemon tasks on each container instance of the
    # specified capacity providers.
    member deployment_arn : ::String, "deploymentArn"

    define_shape_methods
  end

  class CreateExpressGatewayServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the task execution role that grants
    # the Amazon ECS container agent permission to make Amazon Web Services
    # API calls on your behalf. This role is required for Amazon ECS to pull
    # container images from Amazon ECR, send container logs to Amazon
    # CloudWatch Logs, and retrieve sensitive data from Amazon Web Services
    # Systems Manager Parameter Store or Amazon Web Services Secrets
    # Manager.
    #
    # The execution role must include the `AmazonECSTaskExecutionRolePolicy`
    # managed policy or equivalent permissions. For Express services, this
    # role is used during task startup and runtime for container management
    # operations.
    member execution_role_arn : ::String, "executionRoleArn"

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure role that grants
    # Amazon ECS permission to create and manage Amazon Web Services
    # resources on your behalf for the Express service. This role is used to
    # provision and manage Application Load Balancers, target groups,
    # security groups, auto-scaling policies, and other Amazon Web Services
    # infrastructure components.
    #
    # The infrastructure role must include permissions for Elastic Load
    # Balancing, Application Auto Scaling, Amazon EC2 (for security groups),
    # and other services required for managed infrastructure. This role is
    # only used during Express service creation, updates, and deletion
    # operations.
    member infrastructure_role_arn : ::String, "infrastructureRoleArn", required: true

    # The name of the Express service. This name must be unique within the
    # specified cluster and can contain up to 255 letters (uppercase and
    # lowercase), numbers, underscores, and hyphens. The name is used to
    # identify the service in the Amazon ECS console and API operations.
    #
    # If you don't specify a service name, Amazon ECS generates a unique
    # name for the service. The service name becomes part of the service ARN
    # and cannot be changed after the service is created.
    member service_name : ::String, "serviceName"

    # The short name or full Amazon Resource Name (ARN) of the cluster on
    # which to create the Express service. If you do not specify a cluster,
    # the `default` cluster is assumed.
    member cluster : ::String, "cluster"

    # The path on the container that the Application Load Balancer uses for
    # health checks. This should be a valid HTTP endpoint that returns a
    # successful response (HTTP 200) when the application is healthy.
    #
    # If not specified, the default health check path is `/ping`. The health
    # check path must start with a forward slash and can include query
    # parameters. Examples: `/health`, `/api/status`, `/ping?format=json`.
    member health_check_path : ::String, "healthCheckPath"

    # The primary container configuration for the Express service. This
    # defines the main application container that will receive traffic from
    # the Application Load Balancer.
    #
    # The primary container must specify at minimum a container image. You
    # can also configure the container port (defaults to 80), logging
    # configuration, environment variables, secrets, and startup commands.
    # The container image can be from Amazon ECR, Docker Hub, or any other
    # container registry accessible to your execution role.
    member primary_container : AWS::ECS::ExpressGatewayContainer, "primaryContainer"

    # The Amazon Resource Name (ARN) of the IAM role that containers in this
    # task can assume. This role allows your application code to access
    # other Amazon Web Services services securely.
    #
    # The task role is different from the execution role. While the
    # execution role is used by the Amazon ECS agent to set up the task, the
    # task role is used by your application code running inside the
    # container to make Amazon Web Services API calls. If your application
    # doesn't need to access Amazon Web Services services, you can omit this
    # parameter.
    member task_role_arn : ::String, "taskRoleArn"

    # The network configuration for the Express service tasks. This
    # specifies the VPC subnets and security groups for the tasks.
    #
    # For Express services, you can specify custom security groups and
    # subnets. If not provided, Amazon ECS will use the default VPC
    # configuration and create appropriate security groups automatically.
    # The network configuration determines how your service integrates with
    # your VPC and what network access it has.
    member network_configuration : AWS::ECS::ExpressGatewayServiceNetworkConfiguration, "networkConfiguration"

    # The number of CPU units used by the task. This parameter determines
    # the CPU allocation for each task in the Express service. The default
    # value for an Express service is 256 (.25 vCPU).
    member cpu : ::String, "cpu"

    # The amount of memory (in MiB) used by the task. This parameter
    # determines the memory allocation for each task in the Express service.
    # The default value for an express service is 512 MiB.
    member memory : ::String, "memory"

    # The CPU architecture that the task runs on. If you don't specify a
    # value, the default is `X86_64`.
    #
    # Valid values:
    #
    # - `X86_64` - The x86 64-bit architecture.
    # - `ARM64` - The 64-bit ARM architecture.
    #
    # Ensure that the container image you specify supports the architecture
    # you choose. The operating system family for an Express service is
    # always `LINUX`.
    #
    # You can't specify `cpuArchitecture` together with `taskDefinitionArn`.
    member cpu_architecture : (AWS::ECS::ExpressCpuArchitecture | ::String), "cpuArchitecture", converter: AWS::ECS::Converters::ExpressCpuArchitecture

    # The auto-scaling configuration for the Express service. This defines
    # how the service automatically adjusts the number of running tasks
    # based on demand.
    #
    # You can specify the minimum and maximum number of tasks, the scaling
    # metric (CPU utilization, memory utilization, or request count per
    # target), and the target value for the metric. If not specified, the
    # default target value for an Express service is 60.
    member scaling_target : AWS::ECS::ExpressGatewayScalingTarget, "scalingTarget"

    # The metadata that you apply to the Express service to help categorize
    # and organize it. Each tag consists of a key and an optional value. You
    # can apply up to 50 tags to a service.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The Amazon Resource Name (ARN) of a task definition to use to create
    # the Express Gateway service. This allows you to manage your own task
    # definition, giving you more control over the service configuration
    # such as adding sidecar containers.
    #
    # The task definition must have a container named `Main` with a single
    # TCP port mapping that includes a container port and port name. The
    # task definition must also have `FARGATE` compatibility.
    #
    # If you provide a task definition ARN, you cannot also specify
    # `primaryContainer`, `executionRoleArn`, `taskRoleArn`, `cpu`,
    # `memory`, or `cpuArchitecture`.
    member task_definition_arn : ::String, "taskDefinitionArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", infrastructure_role_arn="
      @infrastructure_role_arn.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", cluster="
      @cluster.inspect(io)
      io << ", health_check_path="
      @health_check_path.inspect(io)
      io << ", primary_container="
      io << "[REDACTED]"
      io << ", task_role_arn="
      @task_role_arn.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", cpu_architecture="
      @cpu_architecture.inspect(io)
      io << ", scaling_target="
      @scaling_target.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", task_definition_arn="
      @task_definition_arn.inspect(io)
      io << ">"
    end
  end

  class CreateExpressGatewayServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your Express service following the create
    # operation.
    member service : AWS::ECS::ECSExpressGatewayService, "service"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the gateway. The name must be unique within your account
    # and can be up to 255 characters.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that the gateway
    # assumes to create and manage infrastructure on your behalf.
    member infrastructure_role_arn : ::String, "infrastructureRoleArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request, the service ignores the request, but does not return
    # an error.
    member client_token : ::String, "clientToken"

    # Specifies whether to enable deletion protection for the gateway. When
    # enabled, the gateway can't be deleted, and the gateway propagates this
    # setting to the load balancers it manages. The default is `true`.
    member deletion_protection : ::Bool, "deletionProtection"

    # **Required.**
    # The type-specific configuration for the gateway. Exactly one
    # configuration variant must be set, and it determines the gateway type.
    # For example, `hostSharedAlb` configures a gateway that uses
    # Application Load Balancers with host-based routing.
    member configuration : AWS::ECS::GatewayConfiguration::Type, "configuration", converter: AWS::ECS::GatewayConfiguration, required: true

    # The metadata that you apply to the gateway to help you categorize and
    # organize it. Each tag consists of a key and an optional value.
    # Depending on `propagateTags`, these tags can be applied to the
    # infrastructure the gateway manages.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # Specifies whether to propagate the tags from the gateway to the
    # infrastructure that the gateway manages. The default is `GATEWAY`.
    member propagate_tags : (AWS::ECS::PropagateGatewayTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateGatewayTags

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The name of the gateway.
    member name : ::String, "name"

    # The status of the gateway. A newly created gateway is always `ACTIVE`.
    member status : (AWS::ECS::GatewayStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayStatus

    define_shape_methods
  end

  # The configuration for creating a Amazon ECS Managed Instances provider.
  # This specifies how Amazon ECS should manage Amazon EC2 instances,
  # including the infrastructure role, instance launch template, and whether
  # to propagate tags from the capacity provider to the instances.
  class CreateManagedInstancesProviderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure role that Amazon
    # ECS uses to manage instances on your behalf. This role must have
    # permissions to launch, terminate, and manage Amazon EC2 instances, as
    # well as access to other Amazon Web Services services required for
    # Amazon ECS Managed Instances functionality.
    #
    # For more information, see [Amazon ECS infrastructure IAM
    # role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/infrastructure_IAM_role.html)
    # in the *Amazon ECS Developer Guide*.
    member infrastructure_role_arn : ::String, "infrastructureRoleArn", required: true

    # **Required.**
    # The launch template configuration that specifies how Amazon ECS should
    # launch Amazon EC2 instances. This includes the instance profile,
    # network configuration, storage settings, and instance requirements for
    # attribute-based instance type selection.
    #
    # For more information, see [Store instance launch parameters in Amazon
    # EC2 launch
    # templates](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-templates.html)
    # in the *Amazon EC2 User Guide*.
    member instance_launch_template : AWS::ECS::InstanceLaunchTemplate, "instanceLaunchTemplate", required: true

    # Specifies whether to propagate tags from the capacity provider to the
    # Amazon ECS Managed Instances. When enabled, tags applied to the
    # capacity provider are automatically applied to all instances launched
    # by this provider.
    member propagate_tags : (AWS::ECS::PropagateMITags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateMITags

    # Defines how Amazon ECS Managed Instances optimizes the
    # infrastastructure in your capacity provider. Provides control over the
    # delay between when EC2 instances become idle or underutilized and when
    # Amazon ECS optimizes them.
    member infrastructure_optimization : AWS::ECS::InfrastructureOptimization, "infrastructureOptimization"

    # The auto repair configuration for the Amazon ECS Managed Instances
    # capacity provider. Use this to enable or disable automatic replacement
    # of container instances that are detected as unhealthy.
    member auto_repair_configuration : AWS::ECS::AutoRepairConfiguration, "autoRepairConfiguration"

    define_shape_methods
  end

  class CreateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # you run your service on. If you do not specify a cluster, the default
    # cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # The name of your service. Up to 255 letters (uppercase and lowercase),
    # numbers, underscores, and hyphens are allowed. Service names must be
    # unique within a cluster, but you can have similarly named services in
    # multiple clusters within a Region or across multiple Regions.
    member service_name : ::String, "serviceName", required: true

    # The `family` and `revision` (`family:revision`) or full ARN of the
    # task definition to run in your service. If a `revision` isn't
    # specified, the latest `ACTIVE` revision is used.
    #
    # A task definition must be specified if the service uses either the
    # `ECS` or `CODE_DEPLOY` deployment controllers.
    #
    # For more information about deployment types, see [Amazon ECS
    # deployment
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-types.html).
    member task_definition : ::String, "taskDefinition"

    # Indicates whether to use Availability Zone rebalancing for the
    # service.
    #
    # For more information, see [Balancing an Amazon ECS service across
    # Availability
    # Zones](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-rebalancing.html)
    # in the *Amazon Elastic Container Service Developer Guide* .
    #
    # The default behavior of `AvailabilityZoneRebalancing` differs between
    # create and update requests:
    #
    # - For create service requests, when no value is specified for
    #   `AvailabilityZoneRebalancing`, Amazon ECS defaults the value to
    #   `ENABLED`.
    # - For update service requests, when no value is specified for
    #   `AvailabilityZoneRebalancing`, Amazon ECS defaults to the existing
    #   service’s `AvailabilityZoneRebalancing` value. If the service
    #   never had an `AvailabilityZoneRebalancing` value set, Amazon ECS
    #   treats this as `DISABLED`.
    member availability_zone_rebalancing : (AWS::ECS::AvailabilityZoneRebalancing | ::String), "availabilityZoneRebalancing", converter: AWS::ECS::Converters::AvailabilityZoneRebalancing

    # A load balancer object representing the load balancers to use with
    # your service. For more information, see [Service load
    # balancing](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-load-balancing.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # If the service uses the `ECS` deployment controller and using either
    # an Application Load Balancer or Network Load Balancer, you must
    # specify one or more target group ARNs to attach to the service. The
    # service-linked role is required for services that use multiple target
    # groups. For more information, see [Using service-linked roles for
    # Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using-service-linked-roles.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # If the service uses the `CODE_DEPLOY` deployment controller, the
    # service is required to use either an Application Load Balancer or
    # Network Load Balancer. When creating an CodeDeploy deployment group,
    # you specify two target groups (referred to as a `targetGroupPair`).
    # During a deployment, CodeDeploy determines which task set in your
    # service has the status `PRIMARY`, and it associates one target group
    # with it. Then, it also associates the other target group with the
    # replacement task set. The load balancer can also have up to two
    # listeners: a required listener for production traffic and an optional
    # listener that you can use to perform validation tests with Lambda
    # functions before routing production traffic to it.
    #
    # If you use the `CODE_DEPLOY` deployment controller, these values can
    # be changed when updating the service.
    #
    # For Application Load Balancers and Network Load Balancers, this object
    # must contain the load balancer target group ARN, the container name,
    # and the container port to access from the load balancer. The container
    # name must be as it appears in a container definition. The load
    # balancer name parameter must be omitted. When a task from this service
    # is placed on a container instance, the container instance and port
    # combination is registered as a target in the target group that's
    # specified here.
    #
    # For Classic Load Balancers, this object must contain the load balancer
    # name, the container name , and the container port to access from the
    # load balancer. The container name must be as it appears in a container
    # definition. The target group ARN parameter must be omitted. When a
    # task from this service is placed on a container instance, the
    # container instance is registered with the load balancer that's
    # specified here.
    #
    # Services with tasks that use the `awsvpc` network mode (for example,
    # those with the Fargate launch type) only support Application Load
    # Balancers and Network Load Balancers. Classic Load Balancers aren't
    # supported. Also, when you create any target groups for these services,
    # you must choose `ip` as the target type, not `instance`. This is
    # because tasks that use the `awsvpc` network mode are associated with
    # an elastic network interface, not an Amazon EC2 instance.
    member load_balancers : ::Array(AWS::ECS::LoadBalancer), "loadBalancers"

    # The details of the service discovery registry to associate with this
    # service. For more information, see [Service
    # discovery](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-discovery.html).
    #
    # **Note:**
    #
    # Each service may be associated with one service registry. Multiple
    # service registries for each service isn't supported.
    member service_registries : ::Array(AWS::ECS::ServiceRegistry), "serviceRegistries"

    # The number of instantiations of the specified task definition to place
    # and keep running in your service.
    #
    # This is required if `schedulingStrategy` is `REPLICA` or isn't
    # specified. If `schedulingStrategy` is `DAEMON` then this isn't
    # required.
    member desired_count : ::Int32, "desiredCount"

    # An identifier that you provide to ensure the idempotency of the
    # request. It must be unique and is case sensitive. Up to 36 ASCII
    # characters in the range of 33-126 (inclusive) are allowed.
    member client_token : ::String, "clientToken"

    # The infrastructure that you run your service on. For more information,
    # see [Amazon ECS launch
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # If you want to use Amazon ECS Managed Instances, you must use the
    # `capacityProviderStrategy` request parameter and omit the `launchType`
    # request parameter.
    #
    # The `FARGATE` launch type runs your tasks on Fargate On-Demand
    # infrastructure.
    #
    # **Note:**
    #
    # Fargate Spot infrastructure is available for use but a capacity
    # provider strategy must be used. For more information, see [Fargate
    # capacity
    # providers](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/fargate-capacity-providers.html)
    # in the *Amazon ECS Developer Guide*.
    #
    # The `EC2` launch type runs your tasks on Amazon EC2 instances
    # registered to your cluster.
    #
    # The `EXTERNAL` launch type runs your tasks on your on-premises server
    # or virtual machine (VM) capacity registered to your cluster.
    #
    # A service can use either a launch type or a capacity provider
    # strategy. If a `launchType` is specified, the
    # `capacityProviderStrategy` parameter must be omitted.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The capacity provider strategy to use for the service.
    #
    # **Note:**
    #
    # If you want to use Amazon ECS Managed Instances, you must use the
    # `capacityProviderStrategy` request parameter and omit the `launchType`
    # request parameter.
    #
    # If a `capacityProviderStrategy` is specified, the `launchType`
    # parameter must be omitted. If no `capacityProviderStrategy` or
    # `launchType` is specified, the `defaultCapacityProviderStrategy` for
    # the cluster is used.
    #
    # A capacity provider strategy can contain a maximum of 20 capacity
    # providers.
    member capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "capacityProviderStrategy"

    # The platform version that your tasks in the service are running on. A
    # platform version is specified only for tasks using the Fargate launch
    # type. If one isn't specified, the `LATEST` platform version is used.
    # For more information, see [Fargate platform
    # versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member platform_version : ::String, "platformVersion"

    # The name or full Amazon Resource Name (ARN) of the IAM role that
    # allows Amazon ECS to make calls to your load balancer on your behalf.
    # This parameter is only permitted if you are using a load balancer with
    # your service and your task definition doesn't use the `awsvpc` network
    # mode. If you specify the `role` parameter, you must also specify a
    # load balancer object with the `loadBalancers` parameter.
    #
    # **Important:**
    #
    # If your account has already created the Amazon ECS service-linked
    # role, that role is used for your service unless you specify a role
    # here. The service-linked role is required if your task definition uses
    # the `awsvpc` network mode or if the service is configured to use
    # service discovery, an external deployment controller, multiple target
    # groups, or Elastic Inference accelerators in which case you don't
    # specify a role here. For more information, see [Using service-linked
    # roles for Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using-service-linked-roles.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # If your specified role has a path other than `/`, then you must either
    # specify the full role ARN (this is recommended) or prefix the role
    # name with the path. For example, if a role with the name `bar` has a
    # path of `/foo/` then you would specify `/foo/bar` as the role name.
    # For more information, see [Friendly names and
    # paths](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-friendly-names)
    # in the *IAM User Guide*.
    member role : ::String, "role"

    # Optional deployment parameters that control how many tasks run during
    # the deployment and the ordering of stopping and starting tasks.
    member deployment_configuration : AWS::ECS::DeploymentConfiguration, "deploymentConfiguration"

    # An array of placement constraint objects to use for tasks in your
    # service. You can specify a maximum of 10 constraints for each task.
    # This limit includes constraints in the task definition and those
    # specified at runtime.
    member placement_constraints : ::Array(AWS::ECS::PlacementConstraint), "placementConstraints"

    # The placement strategy objects to use for tasks in your service. You
    # can specify a maximum of 5 strategy rules for each service.
    member placement_strategy : ::Array(AWS::ECS::PlacementStrategy), "placementStrategy"

    # The network configuration for the service. This parameter is required
    # for task definitions that use the `awsvpc` network mode to receive
    # their own elastic network interface, and it isn't supported for other
    # network modes. For more information, see [Task
    # networking](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-networking.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # The period of time, in seconds, that the Amazon ECS service scheduler
    # ignores unhealthy Elastic Load Balancing, VPC Lattice, and container
    # health checks after a task has first started. If you do not specify a
    # health check grace period value, the default value of 0 is used. If
    # you do not use any of the health checks, then
    # `healthCheckGracePeriodSeconds` is unused.
    #
    # If your service has more running tasks than desired, unhealthy tasks
    # in the grace period might be stopped to reach the desired count.
    member health_check_grace_period_seconds : ::Int32, "healthCheckGracePeriodSeconds"

    # The scheduling strategy to use for the service. For more information,
    # see
    # [Services](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs_services.html).
    #
    # There are two service scheduler strategies available:
    #
    # - `REPLICA`-The replica scheduling strategy places and maintains the
    #   desired number of tasks across your cluster. By default, the service
    #   scheduler spreads tasks across Availability Zones. You can use task
    #   placement strategies and constraints to customize task placement
    #   decisions. This scheduler strategy is required if the service uses
    #   the `CODE_DEPLOY` or `EXTERNAL` deployment controller types.
    # - `DAEMON`-The daemon scheduling strategy deploys exactly one task on
    #   each active container instance that meets all of the task placement
    #   constraints that you specify in your cluster. The service scheduler
    #   also evaluates the task placement constraints for running tasks and
    #   will stop tasks that don't meet the placement constraints. When
    #   you're using this strategy, you don't need to specify a desired
    #   number of tasks, a task placement strategy, or use Service Auto
    #   Scaling policies. Tasks using the Fargate launch type or the
    #   `CODE_DEPLOY` or `EXTERNAL` deployment controller types don't
    #   support the `DAEMON` scheduling strategy.
    member scheduling_strategy : (AWS::ECS::SchedulingStrategy | ::String), "schedulingStrategy", converter: AWS::ECS::Converters::SchedulingStrategy

    # The deployment controller to use for the service. If no deployment
    # controller is specified, the default value of `ECS` is used.
    member deployment_controller : AWS::ECS::DeploymentController, "deploymentController"

    # The metadata that you apply to the service to help you categorize and
    # organize them. Each tag consists of a key and an optional value, both
    # of which you define. When a service is deleted, the tags are deleted
    # as well.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # Specifies whether to turn on Amazon ECS managed tags for the tasks
    # within the service. For more information, see [Tagging your Amazon ECS
    # resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # When you use Amazon ECS managed tags, you must set the `propagateTags`
    # request parameter.
    member enable_ecs_managed_tags : ::Bool, "enableECSManagedTags"

    # Specifies whether to propagate the tags from the task definition to
    # the task. If no value is specified, the tags aren't propagated. Tags
    # can only be propagated to the task during task creation. To add tags
    # to a task after task creation, use the
    # [TagResource](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_TagResource.html)
    # API action.
    #
    # You must set this to a value other than `NONE` when you use Cost
    # Explorer. For more information, see [Amazon ECS usage
    # reports](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/usage-reports.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # The default is `NONE`.
    member propagate_tags : (AWS::ECS::PropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateTags

    # Determines whether the execute command functionality is turned on for
    # the service. If `true`, this enables execute command functionality on
    # all containers in the service tasks.
    member enable_execute_command : ::Bool, "enableExecuteCommand"

    # The configuration for this service to discover and connect to
    # services, and be discovered by, and connected from, other services
    # within a namespace.
    #
    # Tasks that run in a namespace can use short names to connect to
    # services in the namespace. Tasks can connect to services across all of
    # the clusters in the namespace. Tasks connect through a managed proxy
    # container that collects logs and metrics for increased visibility.
    # Only the tasks that Amazon ECS services create are supported with
    # Service Connect. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member service_connect_configuration : AWS::ECS::ServiceConnectConfiguration, "serviceConnectConfiguration"

    # The configuration for a volume specified in the task definition as a
    # volume that is configured at launch time. Currently, the only
    # supported volume type is an Amazon EBS volume.
    member volume_configurations : ::Array(AWS::ECS::ServiceVolumeConfiguration), "volumeConfigurations"

    # The VPC Lattice configuration for the service being created.
    member vpc_lattice_configurations : ::Array(AWS::ECS::VpcLatticeConfiguration), "vpcLatticeConfigurations"

    # The gateway connectors that attach the service to a gateway ingress
    # path. You can specify at most one gateway connector.
    member gateway_connectors : ::Array(AWS::ECS::GatewayConnector), "gatewayConnectors"

    # The optional monitoring configuration for the service, which defines
    # the resolution for the service-level `CPUUtilization` and
    # `MemoryUtilization` Amazon CloudWatch metrics. When not specified,
    # Amazon ECS uses the default resolution of `60` seconds.
    member monitoring : AWS::ECS::MonitoringConfiguration, "monitoring"

    define_shape_methods
  end

  class CreateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your service following the create call.
    #
    # A service will return either a `capacityProviderStrategy` or
    # `launchType` parameter, but not both, depending where one was
    # specified when it was created.
    #
    # If a service is using the `ECS` deployment controller, the
    # `deploymentController` and `taskSets` parameters will not be returned.
    #
    # if the service uses the `CODE_DEPLOY` deployment controller, the
    # `deploymentController`, `taskSets` and `deployments` parameters will
    # be returned, however the `deployments` parameter will be an empty
    # list.
    #
    # The response includes a `lifecycleHookDetails` field, which is an
    # empty array when the service is created or updated. The values are
    # populated when a lifecycle hook executes and are available as part of
    # the service deployment details
    # ([DescribeServiceDeployments](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeServiceDeployments.html)).
    member service : AWS::ECS::Service, "service"

    define_shape_methods
  end

  class CreateTaskSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the service to
    # create the task set in.
    member service : ::String, "service", required: true

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the service to create the task set in.
    member cluster : ::String, "cluster", required: true

    # An optional non-unique tag that identifies this task set in external
    # systems. If the task set is associated with a service discovery
    # registry, the tasks in this task set will have the
    # `ECS_TASK_SET_EXTERNAL_ID` Cloud Map attribute set to the provided
    # value.
    member external_id : ::String, "externalId"

    # **Required.**
    # The task definition for the tasks in the task set to use. If a
    # revision isn't specified, the latest `ACTIVE` revision is used.
    member task_definition : ::String, "taskDefinition", required: true

    # An object representing the network configuration for a task set.
    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # A load balancer object representing the load balancer to use with the
    # task set. The supported load balancer types are either an Application
    # Load Balancer or a Network Load Balancer.
    member load_balancers : ::Array(AWS::ECS::LoadBalancer), "loadBalancers"

    # The details of the service discovery registries to assign to this task
    # set. For more information, see [Service
    # discovery](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-discovery.html).
    member service_registries : ::Array(AWS::ECS::ServiceRegistry), "serviceRegistries"

    # The launch type that new tasks in the task set uses. For more
    # information, see [Amazon ECS launch
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # If a `launchType` is specified, the `capacityProviderStrategy`
    # parameter must be omitted.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The capacity provider strategy to use for the task set.
    #
    # A capacity provider strategy consists of one or more capacity
    # providers along with the `base` and `weight` to assign to them. A
    # capacity provider must be associated with the cluster to be used in a
    # capacity provider strategy. The
    # [PutClusterCapacityProviders](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutClusterCapacityProviders.html)
    # API is used to associate a capacity provider with a cluster. Only
    # capacity providers with an `ACTIVE` or `UPDATING` status can be used.
    #
    # If a `capacityProviderStrategy` is specified, the `launchType`
    # parameter must be omitted. If no `capacityProviderStrategy` or
    # `launchType` is specified, the `defaultCapacityProviderStrategy` for
    # the cluster is used.
    #
    # If specifying a capacity provider that uses an Auto Scaling group, the
    # capacity provider must already be created. New capacity providers can
    # be created with the
    # [CreateCapacityProviderProvider](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateCapacityProviderProvider.html)API
    # operation.
    #
    # To use a Fargate capacity provider, specify either the `FARGATE` or
    # `FARGATE_SPOT` capacity providers. The Fargate capacity providers are
    # available to all accounts and only need to be associated with a
    # cluster to be used.
    #
    # The
    # [PutClusterCapacityProviders](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutClusterCapacityProviders.html)
    # API operation is used to update the list of available capacity
    # providers for a cluster after the cluster is created.
    member capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "capacityProviderStrategy"

    # The platform version that the tasks in the task set uses. A platform
    # version is specified only for tasks using the Fargate launch type. If
    # one isn't specified, the `LATEST` platform version is used.
    member platform_version : ::String, "platformVersion"

    # A floating-point percentage of the desired number of tasks to place
    # and keep running in the task set.
    member scale : AWS::ECS::Scale, "scale"

    # An identifier that you provide to ensure the idempotency of the
    # request. It must be unique and is case sensitive. Up to 36 ASCII
    # characters in the range of 33-126 (inclusive) are allowed.
    member client_token : ::String, "clientToken"

    # The metadata that you apply to the task set to help you categorize and
    # organize them. Each tag consists of a key and an optional value. You
    # define both. When a service is deleted, the tags are deleted.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    define_shape_methods
  end

  class CreateTaskSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a set of Amazon ECS tasks in either an CodeDeploy or
    # an `EXTERNAL` deployment. A task set includes details such as the
    # desired number of tasks, how many tasks are running, and whether the
    # task set serves production traffic.
    member task_set : AWS::ECS::TaskSet, "taskSet"

    define_shape_methods
  end

  # The optional filter to narrow the `ListServiceDeployment` results.
  #
  # If you do not specify a value, service deployments that were created
  # before the current time are included in the result.
  class CreatedAt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Include service deployments in the result that were created before
    # this time. The format is yyyy-MM-dd HH:mm:ss.SSSSSS.
    member before : ::Time, "before", converter: AWS::JSON::EpochSecondsConverter

    # Include service deployments in the result that were created after this
    # time. The format is yyyy-MM-dd HH:mm:ss.SSSSSS.
    member after : ::Time, "after", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The CloudWatch alarm configuration for a daemon. When enabled,
  # CloudWatch alarms determine whether a daemon deployment has failed.
  class DaemonAlarmConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CloudWatch alarm names to monitor during a daemon deployment.
    member alarm_names : ::Array(::String), "alarmNames"

    # Determines whether to use the CloudWatch alarm option in the daemon
    # deployment process. The default value is `false`.
    member enable : ::Bool, "enable", default: false

    define_shape_methods
  end

  # Information about a capacity provider associated with a daemon revision.
  class DaemonCapacityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the capacity provider.
    member arn : ::String, "arn"

    # The number of daemon tasks running on this capacity provider.
    member running_count : ::Int32, "runningCount", default: 0

    # The number of instances on this capacity provider that are running
    # without the daemon task. This applies to daemons that aren't critical,
    # where the instance remains available for your other tasks even if the
    # daemon task can't start or stops. These instances aren't included in
    # `runningCount`.
    member without_daemon_count : ::Int32, "withoutDaemonCount", default: 0

    define_shape_methods
  end

  # Information about the circuit breaker used to determine when a daemon
  # deployment has failed.
  class DaemonCircuitBreaker
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of times the circuit breaker detected a daemon deployment
    # failure.
    member failure_count : ::Int32, "failureCount", default: 0

    # The circuit breaker status. Amazon ECS is not using the circuit
    # breaker for daemon deployment failures when the status is `DISABLED`.
    member status : (AWS::ECS::DaemonDeploymentRollbackMonitorsStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonDeploymentRollbackMonitorsStatus

    # The threshold which determines that the daemon deployment failed.
    member threshold : ::Int32, "threshold", default: 0

    define_shape_methods
  end

  # A container definition for a daemon task. Daemon container definitions
  # describe the containers that run as part of a daemon task on container
  # instances managed by capacity providers.
  class DaemonContainerDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image used to start the container. This string is passed directly
    # to the Docker daemon. Images in the Docker Hub registry are available
    # by default. Other repositories are specified with either
    # `repository-url/image:tag` or `repository-url/image@digest`.
    member image : ::String, "image", required: true

    # The name of the container. Up to 255 letters (uppercase and
    # lowercase), numbers, underscores, and hyphens are allowed.
    member name : ::String, "name"

    # The amount (in MiB) of memory to present to the container. If the
    # container attempts to exceed the memory specified here, the container
    # is killed.
    member memory : ::Int32, "memory"

    # The soft limit (in MiB) of memory to reserve for the container.
    member memory_reservation : ::Int32, "memoryReservation"

    # The private repository authentication credentials to use.
    member repository_credentials : AWS::ECS::RepositoryCredentials, "repositoryCredentials"

    # The container health check command and associated configuration
    # parameters for the container.
    member health_check : AWS::ECS::HealthCheck, "healthCheck"

    # The number of `cpu` units reserved for the container.
    member cpu : ::Int32, "cpu", default: 0

    # If the `essential` parameter of a container is marked as `true`, and
    # that container fails or stops for any reason, all other containers
    # that are part of the task are stopped.
    member essential : ::Bool, "essential"

    # The entry point that's passed to the container.
    member entry_point : ::Array(::String), "entryPoint"

    # The command that's passed to the container.
    member command : ::Array(::String), "command"

    # The working directory to run commands inside the container in.
    member working_directory : ::String, "workingDirectory"

    # A list of files containing the environment variables to pass to a
    # container.
    member environment_files : ::Array(AWS::ECS::EnvironmentFile), "environmentFiles"

    # The environment variables to pass to a container.
    member environment : ::Array(AWS::ECS::KeyValuePair), "environment"

    # The secrets to pass to the container.
    member secrets : ::Array(AWS::ECS::Secret), "secrets"

    # When this parameter is true, the container is given read-only access
    # to its root file system.
    member readonly_root_filesystem : ::Bool, "readonlyRootFilesystem"

    # The mount points for data volumes in your container.
    member mount_points : ::Array(AWS::ECS::MountPoint), "mountPoints"

    # The log configuration specification for the container.
    member log_configuration : AWS::ECS::LogConfiguration, "logConfiguration"

    # The FireLens configuration for the container. This is used to specify
    # and configure a log router for container logs.
    member firelens_configuration : AWS::ECS::FirelensConfiguration, "firelensConfiguration"

    # When this parameter is true, the container is given elevated
    # privileges on the host container instance (similar to the `root`
    # user).
    member privileged : ::Bool, "privileged"

    # The user to use inside the container.
    member user : ::String, "user"

    # A list of `ulimits` to set in the container.
    member ulimits : ::Array(AWS::ECS::Ulimit), "ulimits"

    # Linux-specific modifications that are applied to the container
    # configuration, such as Linux kernel capabilities.
    member linux_parameters : AWS::ECS::DaemonLinuxParameters, "linuxParameters"

    # The dependencies defined for container startup and shutdown. A
    # container can contain multiple dependencies on other containers in a
    # task definition.
    member depends_on : ::Array(AWS::ECS::ContainerDependency), "dependsOn"

    # Time duration (in seconds) to wait before giving up on resolving
    # dependencies for a container.
    member start_timeout : ::Int32, "startTimeout"

    # Time duration (in seconds) to wait before the container is forcefully
    # killed if it doesn't exit normally on its own.
    member stop_timeout : ::Int32, "stopTimeout"

    # A list of namespaced kernel parameters to set in the container.
    member system_controls : ::Array(AWS::ECS::SystemControl), "systemControls"

    # When this parameter is `true`, you can deploy containerized
    # applications that require `stdin` or a `tty` to be allocated.
    member interactive : ::Bool, "interactive"

    # When this parameter is `true`, a TTY is allocated.
    member pseudo_terminal : ::Bool, "pseudoTerminal"

    # The restart policy for the container. When you set up a restart
    # policy, Amazon ECS can restart the container without needing to
    # replace the task.
    member restart_policy : AWS::ECS::ContainerRestartPolicy, "restartPolicy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " image="
      @image.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", memory_reservation="
      @memory_reservation.inspect(io)
      io << ", repository_credentials="
      io << "[REDACTED]"
      io << ", health_check="
      @health_check.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", essential="
      @essential.inspect(io)
      io << ", entry_point="
      @entry_point.inspect(io)
      io << ", command="
      @command.inspect(io)
      io << ", working_directory="
      @working_directory.inspect(io)
      io << ", environment_files="
      @environment_files.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", secrets="
      @secrets.inspect(io)
      io << ", readonly_root_filesystem="
      @readonly_root_filesystem.inspect(io)
      io << ", mount_points="
      @mount_points.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", firelens_configuration="
      @firelens_configuration.inspect(io)
      io << ", privileged="
      @privileged.inspect(io)
      io << ", user="
      @user.inspect(io)
      io << ", ulimits="
      @ulimits.inspect(io)
      io << ", linux_parameters="
      @linux_parameters.inspect(io)
      io << ", depends_on="
      @depends_on.inspect(io)
      io << ", start_timeout="
      @start_timeout.inspect(io)
      io << ", stop_timeout="
      @stop_timeout.inspect(io)
      io << ", system_controls="
      @system_controls.inspect(io)
      io << ", interactive="
      @interactive.inspect(io)
      io << ", pseudo_terminal="
      @pseudo_terminal.inspect(io)
      io << ", restart_policy="
      @restart_policy.inspect(io)
      io << ">"
    end
  end

  # The details about the container image a daemon revision uses.
  class DaemonContainerImage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container.
    member container_name : ::String, "containerName"

    # The container image digest.
    member image_digest : ::String, "imageDigest"

    # The container image.
    member image : ::String, "image"

    define_shape_methods
  end

  # Information about a daemon deployment. A daemon deployment orchestrates
  # the progressive rollout of daemon task updates across container
  # instances.
  class DaemonDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon deployment.
    member daemon_deployment_arn : ::String, "daemonDeploymentArn"

    # The Amazon Resource Name (ARN) of the cluster that hosts the daemon.
    member cluster_arn : ::String, "clusterArn"

    # The status of the daemon deployment.
    member status : (AWS::ECS::DaemonDeploymentStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonDeploymentStatus

    # Information about why the daemon deployment is in the current status.
    member status_reason : ::String, "statusReason"

    # The daemon revision being deployed.
    member target_daemon_revision : AWS::ECS::DaemonDeploymentRevisionDetail, "targetDaemonRevision"

    # The currently deployed daemon revisions that are being replaced.
    member source_daemon_revisions : ::Array(AWS::ECS::DaemonDeploymentRevisionDetail), "sourceDaemonRevisions"

    # The circuit breaker configuration that determines when a daemon
    # deployment has failed.
    member circuit_breaker : AWS::ECS::DaemonCircuitBreaker, "circuitBreaker"

    # The CloudWatch alarms that determine when a daemon deployment fails.
    member alarms : AWS::ECS::DaemonDeploymentAlarms, "alarms"

    # The rollback options for the daemon deployment.
    member rollback : AWS::ECS::DaemonRollback, "rollback"

    # The deployment configuration used for this daemon deployment.
    member deployment_configuration : AWS::ECS::DaemonDeploymentConfiguration, "deploymentConfiguration"

    # The time the daemon deployment was created. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the daemon deployment started. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the daemon deployment stopped. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member stopped_at : ::Time, "stoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the daemon deployment finished. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member finished_at : ::Time, "finishedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The CloudWatch alarms used to determine a daemon deployment failed.
  class DaemonDeploymentAlarms
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the alarms check. Amazon ECS is not using alarms for
    # daemon deployment failures when the status is `DISABLED`.
    member status : (AWS::ECS::DaemonDeploymentRollbackMonitorsStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonDeploymentRollbackMonitorsStatus

    # The name of the CloudWatch alarms that determine when a daemon
    # deployment failed.
    member alarm_names : ::Array(::String), "alarmNames"

    # One or more CloudWatch alarm names that have been triggered during the
    # daemon deployment.
    member triggered_alarm_names : ::Array(::String), "triggeredAlarmNames"

    define_shape_methods
  end

  # Information about a capacity provider during a daemon deployment.
  class DaemonDeploymentCapacityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the capacity provider.
    member arn : ::String, "arn"

    # The number of instances running daemon tasks on this capacity
    # provider.
    member running_instance_count : ::Int32, "runningInstanceCount"

    # The number of instances on this capacity provider that are running
    # without the daemon task. This applies to daemons that aren't critical,
    # where the instance remains available for your other tasks even if the
    # daemon task can't start or stops. These instances aren't included in
    # `runningInstanceCount`.
    member without_daemon_instance_count : ::Int32, "withoutDaemonInstanceCount"

    # The number of instances being drained on this capacity provider during
    # the deployment.
    member draining_instance_count : ::Int32, "drainingInstanceCount"

    define_shape_methods
  end

  # Optional deployment parameters that control how a daemon rolls out
  # updates across container instances.
  class DaemonDeploymentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percentage of container instances to drain simultaneously during a
    # daemon deployment. Valid values are between 0.0 and 100.0.
    member drain_percent : ::Float64, "drainPercent", converter: AWS::JSON::Float64Converter

    # The CloudWatch alarm configuration for the daemon deployment. When
    # alarms are triggered during a deployment, the deployment can be
    # automatically rolled back.
    member alarms : AWS::ECS::DaemonAlarmConfiguration, "alarms"

    # The amount of time (in minutes) to wait after a successful deployment
    # step before proceeding. This allows time to monitor for issues before
    # continuing. The default value is 0.
    member bake_time_in_minutes : ::Int32, "bakeTimeInMinutes", default: 0

    define_shape_methods
  end

  # Details about a daemon revision during a deployment, including running
  # and draining instance counts per capacity provider.
  class DaemonDeploymentRevisionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon revision.
    member arn : ::String, "arn"

    # The capacity providers associated with this daemon revision during the
    # deployment.
    member capacity_providers : ::Array(AWS::ECS::DaemonDeploymentCapacityProvider), "capacityProviders"

    # The total number of instances running daemon tasks for this revision.
    member total_running_instance_count : ::Int32, "totalRunningInstanceCount"

    # The total number of instances running without the daemon task for this
    # revision, across all capacity providers. These instances aren't
    # included in `totalRunningInstanceCount`.
    member total_without_daemon_instance_count : ::Int32, "totalWithoutDaemonInstanceCount"

    # The total number of instances being drained for this revision during
    # the deployment.
    member total_draining_instance_count : ::Int32, "totalDrainingInstanceCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonDeploymentRollbackMonitorsStatus, DaemonDeploymentRollbackMonitorsStatus,
    {Triggered, "TRIGGERED", ""},
    {Monitoring, "MONITORING", ""},
    {MonitoringComplete, "MONITORING_COMPLETE", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonDeploymentStatus, DaemonDeploymentStatus,
    {Pending, "PENDING", ""},
    {Successful, "SUCCESSFUL", ""},
    {Stopped, "STOPPED", ""},
    {StopRequested, "STOP_REQUESTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackSuccessful, "ROLLBACK_SUCCESSFUL", ""},
    {RollbackFailed, "ROLLBACK_FAILED", ""},
  )

  # A summary of a daemon deployment.
  class DaemonDeploymentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon deployment.
    member daemon_deployment_arn : ::String, "daemonDeploymentArn"

    # The Amazon Resource Name (ARN) of the daemon.
    member daemon_arn : ::String, "daemonArn"

    # The Amazon Resource Name (ARN) of the cluster that hosts the daemon.
    member cluster_arn : ::String, "clusterArn"

    # The status of the daemon deployment.
    member status : (AWS::ECS::DaemonDeploymentStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonDeploymentStatus

    # Information about why the daemon deployment is in the current status.
    member status_reason : ::String, "statusReason"

    # The ARN of the daemon revision being deployed.
    member target_daemon_revision_arn : ::String, "targetDaemonRevisionArn"

    # The time the daemon deployment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the daemon deployment started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the daemon deployment stopped.
    member stopped_at : ::Time, "stoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the daemon deployment finished.
    member finished_at : ::Time, "finishedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The detailed information about a daemon.
  class DaemonDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon.
    member daemon_arn : ::String, "daemonArn"

    # The Amazon Resource Name (ARN) of the cluster that the daemon is
    # running in.
    member cluster_arn : ::String, "clusterArn"

    # The status of the daemon.
    member status : (AWS::ECS::DaemonStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonStatus

    # The current daemon revision details, including the running task counts
    # per capacity provider.
    member current_revisions : ::Array(AWS::ECS::DaemonRevisionDetail), "currentRevisions"

    # The Amazon Resource Name (ARN) of the most recent daemon deployment.
    member deployment_arn : ::String, "deploymentArn"

    # The Unix timestamp for the time when the daemon was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the daemon was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonIpcMode, DaemonIpcMode,
    {None, "none", "The daemon gets its own isolated IPC namespace."},
    {Shared, "shared", "The daemon shares the IPC namespace with co-located tasks on the same\ncontainer instance."},
  )

  # The Linux-specific options that are applied to the daemon container,
  # such as Linux kernel capabilities.
  class DaemonLinuxParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Linux capabilities for the container that are added to or dropped
    # from the default configuration provided by Docker.
    member capabilities : AWS::ECS::KernelCapabilities, "capabilities"

    # Any host devices to expose to the container.
    member devices : ::Array(AWS::ECS::Device), "devices"

    # Run an `init` process inside the container that forwards signals and
    # reaps processes.
    member init_process_enabled : ::Bool, "initProcessEnabled"

    # The container path, mount options, and size (in MiB) of the tmpfs
    # mount.
    member tmpfs : ::Array(AWS::ECS::Tmpfs), "tmpfs"

    define_shape_methods
  end

  struct DaemonNotActiveExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified daemon isn't active. You can't update a daemon that's
  # inactive. If you have previously deleted a daemon, you can re-create it
  # with
  # [CreateDaemon](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateDaemon.html).
  class DaemonNotActiveException < ServiceError
    json_error DaemonNotActiveExceptionPayload, message: message, message_key: "message"
  end

  struct DaemonNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified daemon wasn't found. You can view your available daemons
  # with
  # [ListDaemons](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListDaemons.html).
  # Amazon ECS daemons are cluster specific and Region specific.
  class DaemonNotFoundException < ServiceError
    json_error DaemonNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonPidMode, DaemonPidMode,
    {None, "none", "The daemon gets its own isolated PID namespace."},
    {Shared, "shared", "The daemon shares the PID namespace with co-located tasks on the same\ncontainer instance."},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonPropagateTags, DaemonPropagateTags,
    {Daemon, "DAEMON", ""},
    {None, "NONE", ""},
  )

  # Information about a daemon revision. A daemon revision is a snapshot of
  # the daemon's configuration at the time a deployment was initiated.
  class DaemonRevision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon revision.
    member daemon_revision_arn : ::String, "daemonRevisionArn"

    # The Amazon Resource Name (ARN) of the cluster that hosts the daemon.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the daemon for this revision.
    member daemon_arn : ::String, "daemonArn"

    # The Amazon Resource Name (ARN) of the daemon task definition used by
    # this revision.
    member daemon_task_definition_arn : ::String, "daemonTaskDefinitionArn"

    # The Unix timestamp for the time when the daemon revision was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The container images used by the daemon revision.
    member container_images : ::Array(AWS::ECS::DaemonContainerImage), "containerImages"

    # Specifies whether tags are propagated from the daemon to the daemon
    # tasks.
    member propagate_tags : (AWS::ECS::DaemonPropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::DaemonPropagateTags

    # Specifies whether Amazon ECS managed tags are turned on for the daemon
    # tasks.
    member enable_ecs_managed_tags : ::Bool, "enableECSManagedTags"

    # Specifies whether the execute command functionality is turned on for
    # the daemon tasks.
    member enable_execute_command : ::Bool, "enableExecuteCommand"

    # If the `critical` parameter of this daemon revision is `true`, and the
    # daemon task fails, stops, or becomes unhealthy, Amazon ECS drains the
    # container instance and stops the other tasks running on it. If the
    # parameter is `false`, the daemon task failure doesn't affect the other
    # tasks on the instance, and doesn't block instance registration. The
    # default value is `true`.
    member critical : ::Bool, "critical"

    define_shape_methods
  end

  # Details about a daemon revision, including the running task counts per
  # capacity provider.
  class DaemonRevisionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon revision.
    member arn : ::String, "arn"

    # The capacity providers associated with this daemon revision.
    member capacity_providers : ::Array(AWS::ECS::DaemonCapacityProvider), "capacityProviders"

    # The total number of daemon tasks running for this revision.
    member total_running_count : ::Int32, "totalRunningCount", default: 0

    # The total number of instances running without the daemon task for this
    # revision, across all capacity providers. These instances aren't
    # included in `totalRunningCount`.
    member total_without_daemon_count : ::Int32, "totalWithoutDaemonCount", default: 0

    define_shape_methods
  end

  # Information about a daemon deployment rollback.
  class DaemonRollback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason the rollback happened. For example, the circuit breaker
    # initiated the rollback operation.
    member reason : ::String, "reason"

    # The time that the rollback started. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the daemon revision deployed as part of the rollback.
    member rollback_target_daemon_revision_arn : ::String, "rollbackTargetDaemonRevisionArn"

    # The capacity providers involved in the rollback.
    member rollback_capacity_providers : ::Array(::String), "rollbackCapacityProviders"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonStatus, DaemonStatus,
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
  )

  # A summary of a daemon.
  class DaemonSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon.
    member daemon_arn : ::String, "daemonArn"

    # The status of the daemon.
    member status : (AWS::ECS::DaemonStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonStatus

    # The Unix timestamp for the time when the daemon was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the daemon was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The details of a daemon task definition. A daemon task definition is a
  # template that describes the containers that form a daemon. Daemons
  # deploy cross-cutting software agents independently across your Amazon
  # ECS infrastructure.
  class DaemonTaskDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full Amazon Resource Name (ARN) of the daemon task definition.
    member daemon_task_definition_arn : ::String, "daemonTaskDefinitionArn"

    # The name of a family that this daemon task definition is registered
    # to.
    member family : ::String, "family"

    # The revision of the daemon task in a particular family. The revision
    # is a version number of a daemon task definition in a family. When you
    # register a daemon task definition for the first time, the revision is
    # `1`. Each time that you register a new revision of a daemon task
    # definition in the same family, the revision value always increases by
    # one.
    member revision : ::Int32, "revision", default: 0

    # The short name or full Amazon Resource Name (ARN) of the IAM role that
    # grants containers in the daemon task permission to call Amazon Web
    # Services APIs on your behalf.
    member task_role_arn : ::String, "taskRoleArn"

    # The Amazon Resource Name (ARN) of the task execution role that grants
    # the Amazon ECS container agent permission to make Amazon Web Services
    # API calls on your behalf.
    member execution_role_arn : ::String, "executionRoleArn"

    # A list of container definitions in JSON format that describe the
    # containers that make up the daemon task.
    member container_definitions : ::Array(AWS::ECS::DaemonContainerDefinition), "containerDefinitions"

    # The list of data volume definitions for the daemon task.
    member volumes : ::Array(AWS::ECS::DaemonVolume), "volumes"

    # The number of CPU units used by the daemon task.
    member cpu : ::String, "cpu"

    # The amount of memory (in MiB) used by the daemon task.
    member memory : ::String, "memory"

    # The status of the daemon task definition. The valid values are
    # `ACTIVE`, `DELETE_IN_PROGRESS`, and `DELETED`.
    member status : (AWS::ECS::DaemonTaskDefinitionStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonTaskDefinitionStatus

    # The Unix timestamp for the time when the daemon task definition was
    # registered.
    member registered_at : ::Time, "registeredAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the daemon task definition delete
    # was requested.
    member delete_requested_at : ::Time, "deleteRequestedAt", converter: AWS::JSON::EpochSecondsConverter

    # The principal that registered the daemon task definition.
    member registered_by : ::String, "registeredBy"

    # The PID namespace mode for the daemon. The valid values are `none` and
    # `shared`. The default is `none`.
    #
    # If `none` is specified or no value is provided, the daemon runs with
    # its own PID namespace, isolated from other tasks. If `shared` is
    # specified, the daemon joins the host PID namespace, making it
    # accessible to non-daemon tasks that use `pidMode: "host"` or other
    # daemons that use `pidMode: "shared"`.
    member pid_mode : (AWS::ECS::DaemonPidMode | ::String), "pidMode", converter: AWS::ECS::Converters::DaemonPidMode

    # The IPC namespace mode for the daemon. The valid values are `none` and
    # `shared`. The default is `none`.
    #
    # If `none` is specified or no value is provided, the daemon runs with
    # its own IPC namespace, isolated from other tasks. If `shared` is
    # specified, the daemon joins the host IPC namespace, making it
    # accessible to non-daemon tasks that use `ipcMode: "host"` or other
    # daemons that use `ipcMode: "shared"`.
    member ipc_mode : (AWS::ECS::DaemonIpcMode | ::String), "ipcMode", converter: AWS::ECS::Converters::DaemonIpcMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " daemon_task_definition_arn="
      @daemon_task_definition_arn.inspect(io)
      io << ", family="
      @family.inspect(io)
      io << ", revision="
      @revision.inspect(io)
      io << ", task_role_arn="
      @task_role_arn.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", container_definitions="
      io << "[REDACTED]"
      io << ", volumes="
      @volumes.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", registered_at="
      @registered_at.inspect(io)
      io << ", delete_requested_at="
      @delete_requested_at.inspect(io)
      io << ", registered_by="
      @registered_by.inspect(io)
      io << ", pid_mode="
      @pid_mode.inspect(io)
      io << ", ipc_mode="
      @ipc_mode.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonTaskDefinitionRevisionFilter, DaemonTaskDefinitionRevisionFilter,
    {LastRegistered, "LAST_REGISTERED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonTaskDefinitionStatus, DaemonTaskDefinitionStatus,
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::DaemonTaskDefinitionStatusFilter, DaemonTaskDefinitionStatusFilter,
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {All, "ALL", ""},
  )

  # A summary of a daemon task definition.
  class DaemonTaskDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon task definition.
    member arn : ::String, "arn"

    # The Unix timestamp for the time when the daemon task definition was
    # registered.
    member registered_at : ::Time, "registeredAt", converter: AWS::JSON::EpochSecondsConverter

    # The principal that registered the daemon task definition.
    member registered_by : ::String, "registeredBy"

    # The Unix timestamp for the time when the daemon task definition delete
    # was requested.
    member delete_requested_at : ::Time, "deleteRequestedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the daemon task definition.
    member status : (AWS::ECS::DaemonTaskDefinitionStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonTaskDefinitionStatus

    define_shape_methods
  end

  # A data volume definition for a daemon task.
  class DaemonVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the volume. Up to 255 letters (uppercase and lowercase),
    # numbers, underscores, and hyphens are allowed.
    member name : ::String, "name"

    # The contents of the `host` parameter determine whether your bind mount
    # host volume persists on the host container instance and where it's
    # stored.
    member host : AWS::ECS::HostVolumeProperties, "host"

    # The log driver volume configuration. With a log driver volume, the
    # containers in a daemon task can read the log files that a log driver
    # writes for the other tasks on the container instance. To read the log
    # files, mount the volume into a container in the daemon task with
    # `mountPoints`.
    #
    # Use `host` to bind mount a path on the container instance. Use
    # `logDriverVolumeConfiguration` to read the log output of other tasks.
    # You can't specify both for the same volume.
    member log_driver_volume_configuration : AWS::ECS::LogDriverVolumeConfiguration, "logDriverVolumeConfiguration"

    define_shape_methods
  end

  class DeleteAccountSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource name to disable the account setting for. If
    # `serviceLongArnFormat` is specified, the ARN for your Amazon ECS
    # services is affected. If `taskLongArnFormat` is specified, the ARN and
    # resource ID for your Amazon ECS tasks is affected. If
    # `containerInstanceLongArnFormat` is specified, the ARN and resource ID
    # for your Amazon ECS container instances is affected. If
    # `awsvpcTrunking` is specified, the ENI limit for your Amazon ECS
    # container instances is affected.
    member name : (AWS::ECS::SettingName | ::String), "name", converter: AWS::ECS::Converters::SettingName, required: true

    # The Amazon Resource Name (ARN) of the principal. It can be a user,
    # role, or the root user. If you specify the root user, it disables the
    # account setting for all users, roles, and the root user of the account
    # unless a user or role explicitly overrides these settings. If this
    # field is omitted, the setting is changed only for the authenticated
    # user.
    #
    # In order to use this parameter, you must be the root user, or the
    # principal.
    member principal_arn : ::String, "principalArn"

    define_shape_methods
  end

  class DeleteAccountSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account setting for the specified principal ARN.
    member setting : AWS::ECS::Setting, "setting"

    define_shape_methods
  end

  class DeleteAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # contains the resource to delete attributes. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # The attributes to delete from your resource. You can specify up to 10
    # attributes for each request. For custom attributes, specify the
    # attribute name and target ID, but don't specify the value. If you
    # specify the target ID using the short form, you must also specify the
    # target type.
    member attributes : ::Array(AWS::ECS::Attribute), "attributes", required: true

    define_shape_methods
  end

  class DeleteAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of attribute objects that were successfully deleted from your
    # resource.
    member attributes : ::Array(AWS::ECS::Attribute), "attributes"

    define_shape_methods
  end

  class DeleteCapacityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the capacity
    # provider to delete.
    member capacity_provider : ::String, "capacityProvider", required: true

    # The name of the cluster that contains the capacity provider to delete.
    # Managed instances capacity providers are cluster-scoped and can only
    # be deleted from their associated cluster.
    member cluster : ::String, "cluster"

    define_shape_methods
  end

  class DeleteCapacityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the capacity provider.
    member capacity_provider : AWS::ECS::CapacityProvider, "capacityProvider"

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster to
    # delete.
    member cluster : ::String, "cluster", required: true

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the deleted cluster.
    member cluster : AWS::ECS::Cluster, "cluster"

    define_shape_methods
  end

  class DeleteDaemonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the daemon to delete.
    member daemon_arn : ::String, "daemonArn", required: true

    define_shape_methods
  end

  class DeleteDaemonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon.
    member daemon_arn : ::String, "daemonArn"

    # The status of the daemon. After you call `DeleteDaemon`, the status
    # changes to `DELETE_IN_PROGRESS`.
    member status : (AWS::ECS::DaemonStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonStatus

    # The Unix timestamp for the time when the daemon was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the daemon was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the daemon deployment that was
    # triggered by the delete operation. This deployment drains existing
    # daemon tasks from the container instances.
    member deployment_arn : ::String, "deploymentArn"

    define_shape_methods
  end

  class DeleteDaemonTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `family` and `revision` (`family:revision`) or full Amazon
    # Resource Name (ARN) of the daemon task definition to delete.
    member daemon_task_definition : ::String, "daemonTaskDefinition", required: true

    define_shape_methods
  end

  class DeleteDaemonTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full Amazon Resource Name (ARN) of the deleted daemon task
    # definition.
    member daemon_task_definition_arn : ::String, "daemonTaskDefinitionArn"

    define_shape_methods
  end

  class DeleteExpressGatewayServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Express service to delete. The
    # ARN uniquely identifies the service within your Amazon Web Services
    # account and region.
    member service_arn : ::String, "serviceArn", required: true

    define_shape_methods
  end

  class DeleteExpressGatewayServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the deleted express service.
    member service : AWS::ECS::ECSExpressGatewayService, "service"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the gateway to delete.
    member gateway : ::String, "gateway", required: true

    define_shape_methods
  end

  class DeleteGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The name of the deleted gateway.
    member name : ::String, "name"

    # The status of the gateway. After a successful delete, the status is
    # `DELETED`.
    member status : (AWS::ECS::GatewayStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayStatus

    define_shape_methods
  end

  class DeleteServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the service to delete. If you do not specify a cluster, the
    # default cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # The name of the service to delete.
    member service : ::String, "service", required: true

    # If `true`, allows you to delete a service even if it wasn't scaled
    # down to zero tasks. It's only necessary to use this if the service
    # uses the `REPLICA` scheduling strategy.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the deleted service.
    member service : AWS::ECS::Service, "service"

    define_shape_methods
  end

  class DeleteTaskDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `family` and `revision` (`family:revision`) or full Amazon
    # Resource Name (ARN) of the task definition to delete. You must specify
    # a `revision`.
    #
    # You can specify up to 10 task definitions as a comma separated list.
    member task_definitions : ::Array(::String), "taskDefinitions", required: true

    define_shape_methods
  end

  class DeleteTaskDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of deleted task definitions.
    member task_definitions : ::Array(AWS::ECS::TaskDefinition), "taskDefinitions"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_definitions="
      io << "[REDACTED]"
      io << ", failures="
      @failures.inspect(io)
      io << ">"
    end
  end

  class DeleteTaskSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the service that the task set found in to delete.
    member cluster : ::String, "cluster", required: true

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the service that
    # hosts the task set to delete.
    member service : ::String, "service", required: true

    # **Required.**
    # The task set ID or full Amazon Resource Name (ARN) of the task set to
    # delete.
    member task_set : ::String, "taskSet", required: true

    # If `true`, you can delete a task set even if it hasn't been scaled
    # down to zero.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteTaskSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the task set.
    member task_set : AWS::ECS::TaskSet, "taskSet"

    define_shape_methods
  end

  # The details of an Amazon ECS service deployment. This is used only when
  # a service uses the `ECS` deployment controller type.
  class Deployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deployment.
    member id : ::String, "id"

    # The status of the deployment. The following describes each state.
    #
    # PRIMARY
    #
    # The most recent deployment of a service.
    #
    # ACTIVE
    #
    # A service deployment that still has running tasks, but are in the
    # process of being replaced with a new `PRIMARY` deployment.
    #
    # INACTIVE
    #
    # A deployment that has been completely replaced.
    member status : ::String, "status"

    # The most recent task definition that was specified for the tasks in
    # the service to use.
    member task_definition : ::String, "taskDefinition"

    # The most recent desired count of tasks that was specified for the
    # service to deploy or maintain.
    member desired_count : ::Int32, "desiredCount", default: 0

    # The number of tasks in the deployment that are in the `PENDING`
    # status.
    member pending_count : ::Int32, "pendingCount", default: 0

    # The number of tasks in the deployment that are in the `RUNNING`
    # status.
    member running_count : ::Int32, "runningCount", default: 0

    # The number of consecutively failed tasks in the deployment. A task is
    # considered a failure if the service scheduler can't launch the task,
    # the task doesn't transition to a `RUNNING` state, or if it fails any
    # of its defined health checks and is stopped.
    #
    # **Note:**
    #
    # Once a service deployment has one or more successfully running tasks,
    # the failed task count resets to zero and stops being evaluated.
    member failed_tasks : ::Int32, "failedTasks", default: 0

    # The Unix timestamp for the time when the service deployment was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the service deployment was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The capacity provider strategy that the deployment is using.
    member capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "capacityProviderStrategy"

    # The launch type the tasks in the service are using. For more
    # information, see [Amazon ECS Launch
    # Types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The platform version that your tasks in the service run on. A platform
    # version is only specified for tasks using the Fargate launch type. If
    # one isn't specified, the `LATEST` platform version is used. For more
    # information, see [Fargate Platform
    # Versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member platform_version : ::String, "platformVersion"

    # The operating system that your tasks in the service, or tasks are
    # running on. A platform family is specified only for tasks using the
    # Fargate launch type.
    #
    # All tasks that run as part of this service must use the same
    # `platformFamily` value as the service, for example, `LINUX.`.
    member platform_family : ::String, "platformFamily"

    # The VPC subnet and security group configuration for tasks that receive
    # their own elastic network interface by using the `awsvpc` networking
    # mode.
    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # **Note:**
    #
    # The `rolloutState` of a service is only returned for services that use
    # the rolling update (`ECS`) deployment type that aren't behind a
    # Classic Load Balancer.
    #
    # The rollout state of the deployment. When a service deployment is
    # started, it begins in an `IN_PROGRESS` state. When the service reaches
    # a steady state, the deployment transitions to a `COMPLETED` state. If
    # the service fails to reach a steady state and circuit breaker is
    # turned on, the deployment transitions to a `FAILED` state. A
    # deployment in `FAILED` state doesn't launch any new tasks. For more
    # information, see
    # [DeploymentCircuitBreaker](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DeploymentCircuitBreaker.html).
    member rollout_state : (AWS::ECS::DeploymentRolloutState | ::String), "rolloutState", converter: AWS::ECS::Converters::DeploymentRolloutState

    # A description of the rollout state of a deployment.
    member rollout_state_reason : ::String, "rolloutStateReason"

    # The details of the Service Connect configuration that's used by this
    # deployment. Compare the configuration between multiple deployments
    # when troubleshooting issues with new deployments.
    #
    # The configuration for this service to discover and connect to
    # services, and be discovered by, and connected from, other services
    # within a namespace.
    #
    # Tasks that run in a namespace can use short names to connect to
    # services in the namespace. Tasks can connect to services across all of
    # the clusters in the namespace. Tasks connect through a managed proxy
    # container that collects logs and metrics for increased visibility.
    # Only the tasks that Amazon ECS services create are supported with
    # Service Connect. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member service_connect_configuration : AWS::ECS::ServiceConnectConfiguration, "serviceConnectConfiguration"

    # The list of Service Connect resources that are associated with this
    # deployment. Each list entry maps a discovery name to a Cloud Map
    # service name.
    member service_connect_resources : ::Array(AWS::ECS::ServiceConnectServiceResource), "serviceConnectResources"

    # The details of the volume that was `configuredAtLaunch`. You can
    # configure different settings like the size, throughput, volumeType,
    # and ecryption in
    # [ServiceManagedEBSVolumeConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ServiceManagedEBSVolumeConfiguration.html).
    # The `name` of the volume must match the `name` from the task
    # definition.
    member volume_configurations : ::Array(AWS::ECS::ServiceVolumeConfiguration), "volumeConfigurations"

    # The Fargate ephemeral storage settings for the deployment.
    member fargate_ephemeral_storage : AWS::ECS::DeploymentEphemeralStorage, "fargateEphemeralStorage"

    # The VPC Lattice configuration for the service deployment.
    member vpc_lattice_configurations : ::Array(AWS::ECS::VpcLatticeConfiguration), "vpcLatticeConfigurations"

    define_shape_methods
  end

  # One of the methods which provide a way for you to quickly identify when
  # a deployment has failed, and then to optionally roll back the failure to
  # the last working deployment.
  #
  # When the alarms are generated, Amazon ECS sets the service deployment to
  # failed. Set the rollback parameter to have Amazon ECS to roll back your
  # service to the last completed deployment after a failure.
  #
  # You can only use the `DeploymentAlarms` method to detect failures when
  # the `DeploymentController` is set to `ECS`.
  #
  # For more information, see [Rolling
  # update](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-ecs.html)
  # in the *Amazon Elastic Container Service Developer Guide* .
  class DeploymentAlarms
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more CloudWatch alarm names. Use a "," to separate the alarms.
    member alarm_names : ::Array(::String), "alarmNames", required: true

    # **Required.**
    # Determines whether to configure Amazon ECS to roll back the service if
    # a service deployment fails. If rollback is used, when a service
    # deployment fails, the service is rolled back to the last deployment
    # that completed successfully.
    member rollback : ::Bool, "rollback", default: false, required: true

    # **Required.**
    # Determines whether to use the CloudWatch alarm option in the service
    # deployment process.
    member enable : ::Bool, "enable", default: false, required: true

    define_shape_methods
  end

  # **Note:**
  #
  # The deployment circuit breaker can only be used for services using the
  # rolling update (`ECS`) deployment type.
  #
  # The **deployment circuit breaker** determines whether a service
  # deployment will fail if the service can't reach a steady state. If it is
  # turned on, a service deployment will transition to a failed state and
  # stop launching new tasks. You can also configure Amazon ECS to roll back
  # your service to the last completed deployment after a failure. For more
  # information, see [Rolling
  # update](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-ecs.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # For more information about API failure reasons, see [API failure
  # reasons](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/api_failures_messages.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class DeploymentCircuitBreaker
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Determines whether to use the deployment circuit breaker logic for the
    # service.
    member enable : ::Bool, "enable", default: false, required: true

    # **Required.**
    # Determines whether to configure Amazon ECS to roll back the service if
    # a service deployment fails. If rollback is on, when a service
    # deployment fails, the service is rolled back to the last deployment
    # that completed successfully.
    member rollback : ::Bool, "rollback", default: false, required: true

    # Specifies whether the deployment circuit breaker resets its failure
    # count when a task reaches a healthy state. When set to `true`, a task
    # that reaches a healthy state resets the failure count to `0`. When set
    # to `false`, Amazon ECS does not reset the failure count. The default
    # is `true`.
    member reset_on_healthy_task : ::Bool, "resetOnHealthyTask"

    # The threshold configuration that controls when the deployment circuit
    # breaker triggers. The `type` and `value` together determine how many
    # task failures are tolerated before the circuit breaker activates.
    member threshold_configuration : AWS::ECS::ThresholdConfiguration, "thresholdConfiguration"

    define_shape_methods
  end

  # Optional deployment parameters that control how many tasks run during a
  # deployment and the ordering of stopping and starting tasks.
  class DeploymentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # The deployment circuit breaker can only be used for services using the
    # rolling update (`ECS`) deployment type.
    #
    # The **deployment circuit breaker** determines whether a service
    # deployment will fail if the service can't reach a steady state. If you
    # use the deployment circuit breaker, a service deployment will
    # transition to a failed state and stop launching new tasks. If you use
    # the rollback option, when a service deployment fails, the service is
    # rolled back to the last deployment that completed successfully. For
    # more information, see [Rolling
    # update](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-ecs.html)
    # in the *Amazon Elastic Container Service Developer Guide*
    member deployment_circuit_breaker : AWS::ECS::DeploymentCircuitBreaker, "deploymentCircuitBreaker"

    # If a service is using the rolling update (`ECS`) deployment type, the
    # `maximumPercent` parameter represents an upper limit on the number of
    # your service's tasks that are allowed in the `RUNNING` or `PENDING`
    # state during a deployment, as a percentage of the `desiredCount`
    # (rounded down to the nearest integer). This parameter enables you to
    # define the deployment batch size. For example, if your service is
    # using the `REPLICA` service scheduler and has a `desiredCount` of four
    # tasks and a `maximumPercent` value of 200%, the scheduler may start
    # four new tasks before stopping the four older tasks (provided that the
    # cluster resources required to do this are available). The default
    # `maximumPercent` value for a service using the `REPLICA` service
    # scheduler is 200%.
    #
    # The Amazon ECS scheduler uses this parameter to replace unhealthy
    # tasks by starting replacement tasks first and then stopping the
    # unhealthy tasks, as long as cluster resources for starting replacement
    # tasks are available. For more information about how the scheduler
    # replaces unhealthy tasks, see [Amazon ECS
    # services](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs_services.html).
    #
    # If a service is using either the blue/green (`CODE_DEPLOY`) or
    # `EXTERNAL` deployment types, and tasks in the service use the EC2
    # launch type, the **maximum percent** value is set to the default
    # value. The **maximum percent** value is used to define the upper limit
    # on the number of the tasks in the service that remain in the `RUNNING`
    # state while the container instances are in the `DRAINING` state.
    #
    # **Note:**
    #
    # You can't specify a custom `maximumPercent` value for a service that
    # uses either the blue/green (`CODE_DEPLOY`) or `EXTERNAL` deployment
    # types and has tasks that use the EC2 launch type.
    #
    # If the service uses either the blue/green (`CODE_DEPLOY`) or
    # `EXTERNAL` deployment types, and the tasks in the service use the
    # Fargate launch type, the maximum percent value is not used. The value
    # is still returned when describing your service.
    member maximum_percent : ::Int32, "maximumPercent"

    # If a service is using the rolling update (`ECS`) deployment type, the
    # `minimumHealthyPercent` represents a lower limit on the number of your
    # service's tasks that must remain in the `RUNNING` state during a
    # deployment, as a percentage of the `desiredCount` (rounded up to the
    # nearest integer). This parameter enables you to deploy without using
    # additional cluster capacity. For example, if your service has a
    # `desiredCount` of four tasks and a `minimumHealthyPercent` of 50%, the
    # service scheduler may stop two existing tasks to free up cluster
    # capacity before starting two new tasks.
    #
    # If any tasks are unhealthy and if `maximumPercent` doesn't allow the
    # Amazon ECS scheduler to start replacement tasks, the scheduler stops
    # the unhealthy tasks one-by-one — using the `minimumHealthyPercent`
    # as a constraint — to clear up capacity to launch replacement tasks.
    # For more information about how the scheduler replaces unhealthy tasks,
    # see [Amazon ECS
    # services](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs_services.html).
    #
    # For services that *do not* use a load balancer, the following should
    # be noted:
    #
    # - A service is considered healthy if all essential containers within
    #   the tasks in the service pass their health checks.
    # - If a task has no essential containers with a health check defined,
    #   the service scheduler will wait for 40 seconds after a task reaches
    #   a `RUNNING` state before the task is counted towards the minimum
    #   healthy percent total.
    # - If a task has one or more essential containers with a health check
    #   defined, the service scheduler will wait for the task to reach a
    #   healthy status before counting it towards the minimum healthy
    #   percent total. A task is considered healthy when all essential
    #   containers within the task have passed their health checks. The
    #   amount of time the service scheduler can wait for is determined by
    #   the container health check settings.
    #
    # For services that *do* use a load balancer, the following should be
    # noted:
    #
    # - If a task has no essential containers with a health check defined,
    #   the service scheduler will wait for the load balancer target group
    #   health check to return a healthy status before counting the task
    #   towards the minimum healthy percent total.
    # - If a task has an essential container with a health check defined,
    #   the service scheduler will wait for both the task to reach a healthy
    #   status and the load balancer target group health check to return a
    #   healthy status before counting the task towards the minimum healthy
    #   percent total.
    #
    # The default value for a replica service for `minimumHealthyPercent` is
    # 100%. The default `minimumHealthyPercent` value for a service using
    # the `DAEMON` service schedule is 0% for the CLI, the Amazon Web
    # Services SDKs, and the APIs and 50% for the Amazon Web Services
    # Management Console.
    #
    # The minimum number of healthy tasks during a deployment is the
    # `desiredCount` multiplied by the `minimumHealthyPercent`/100, rounded
    # up to the nearest integer value.
    #
    # If a service is using either the blue/green (`CODE_DEPLOY`) or
    # `EXTERNAL` deployment types and is running tasks that use the EC2
    # launch type, the **minimum healthy percent** value is set to the
    # default value. The **minimum healthy percent** value is used to define
    # the lower limit on the number of the tasks in the service that remain
    # in the `RUNNING` state while the container instances are in the
    # `DRAINING` state.
    #
    # **Note:**
    #
    # You can't specify a custom `minimumHealthyPercent` value for a service
    # that uses either the blue/green (`CODE_DEPLOY`) or `EXTERNAL`
    # deployment types and has tasks that use the EC2 launch type.
    #
    # If a service is using either the blue/green (`CODE_DEPLOY`) or
    # `EXTERNAL` deployment types and is running tasks that use the Fargate
    # launch type, the minimum healthy percent value is not used, although
    # it is returned when describing your service.
    member minimum_healthy_percent : ::Int32, "minimumHealthyPercent"

    # Information about the CloudWatch alarms.
    member alarms : AWS::ECS::DeploymentAlarms, "alarms"

    # The deployment strategy for the service. Choose from these valid
    # values:
    #
    # - `ROLLING` - When you create a service which uses the rolling update
    #   (`ROLLING`) deployment strategy, the Amazon ECS service scheduler
    #   replaces the currently running tasks with new tasks. The number of
    #   tasks that Amazon ECS adds or removes from the service during a
    #   rolling update is controlled by the service deployment
    #   configuration.
    # - `BLUE_GREEN` - A blue/green deployment strategy (`BLUE_GREEN`) is a
    #   release methodology that reduces downtime and risk by running two
    #   identical production environments called blue and green. With Amazon
    #   ECS blue/green deployments, you can validate new service revisions
    #   before directing production traffic to them. This approach provides
    #   a safer way to deploy changes with the ability to quickly roll back
    #   if needed.
    # - `LINEAR` - A *linear* deployment strategy (`LINEAR`) gradually
    #   shifts traffic from the current production environment to a new
    #   environment in equal percentages over time. With Amazon ECS linear
    #   deployments, you can control the pace of traffic shifting and
    #   validate new service revisions with increasing amounts of production
    #   traffic.
    # - `CANARY` - A *canary* deployment strategy (`CANARY`) shifts a small
    #   percentage of traffic to the new service revision first, then shifts
    #   the remaining traffic all at once after a specified time period.
    #   This allows you to test the new version with a subset of users
    #   before full deployment.
    member strategy : (AWS::ECS::DeploymentStrategy | ::String), "strategy", converter: AWS::ECS::Converters::DeploymentStrategy

    # The time period when both blue and green service revisions are running
    # simultaneously after the production traffic has shifted.
    #
    # You must provide this parameter when you use the `BLUE_GREEN`
    # deployment strategy.
    member bake_time_in_minutes : ::Int32, "bakeTimeInMinutes"

    # An array of deployment lifecycle hook objects to run custom logic or
    # pause the deployment at specific stages of the deployment lifecycle.
    member lifecycle_hooks : ::Array(AWS::ECS::DeploymentLifecycleHook), "lifecycleHooks"

    # Configuration for linear deployment strategy. Only valid when the
    # deployment strategy is `LINEAR`. This configuration enables
    # progressive traffic shifting in equal percentage increments with
    # configurable bake times between each step.
    member linear_configuration : AWS::ECS::LinearConfiguration, "linearConfiguration"

    # Configuration for canary deployment strategy. Only valid when the
    # deployment strategy is `CANARY`. This configuration enables shifting a
    # fixed percentage of traffic for testing, followed by shifting the
    # remaining traffic after a bake period.
    member canary_configuration : AWS::ECS::CanaryConfiguration, "canaryConfiguration"

    # The early success criteria configuration for a rolling deployment.
    # With early success criteria, you can configure an Amazon ECS
    # deployment to complete faster. Amazon ECS declares a deployment
    # successful once a target percentage of tasks are healthy, instead of
    # waiting for the service to fully stabilize.
    member early_success_criteria : AWS::ECS::DeploymentEarlySuccessCriteria, "earlySuccessCriteria"

    define_shape_methods
  end

  # The deployment controller to use for the service.
  class DeploymentController
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The deployment controller type to use.
    #
    # The deployment controller is the mechanism that determines how tasks
    # are deployed for your service. The valid options are:
    #
    # - ECS When you create a service which uses the `ECS` deployment
    #   controller, you can choose between the following deployment
    #   strategies: `ROLLING`: When you create a service which uses the
    #   *rolling update* (`ROLLING`) deployment strategy, the Amazon ECS
    #   service scheduler replaces the currently running tasks with new
    #   tasks. The number of tasks that Amazon ECS adds or removes from the
    #   service during a rolling update is controlled by the service
    #   deployment configuration. Rolling update deployments are best suited
    #   for the following scenarios: Gradual service updates: You need to
    #   update your service incrementally without taking the entire service
    #   offline at once.
    # - Limited resource requirements: You want to avoid the additional
    #   resource costs of running two complete environments simultaneously
    #   (as required by blue/green deployments).
    # - Acceptable deployment time: Your application can tolerate a longer
    #   deployment process, as rolling updates replace tasks one by one.
    # - No need for instant roll back: Your service can tolerate a rollback
    #   process that takes minutes rather than seconds.
    # - Simple deployment process: You prefer a straightforward deployment
    #   approach without the complexity of managing multiple environments,
    #   target groups, and listeners.
    # - No load balancer requirement: Your service doesn't use or require a
    #   load balancer, Application Load Balancer, Network Load Balancer, or
    #   Service Connect (which are required for blue/green deployments).
    # - Stateful applications: Your application maintains state that makes
    #   it difficult to run two parallel environments.
    # - Cost sensitivity: You want to minimize deployment costs by not
    #   running duplicate environments during deployment.
    #
    # Rolling updates are the default deployment strategy for services and
    # provide a balance between deployment safety and resource efficiency
    # for many common application scenarios.
    #
    # `BLUE_GREEN`: A *blue/green* deployment strategy (`BLUE_GREEN`) is a
    # release methodology that reduces downtime and risk by running two
    # identical production environments called blue and green. With Amazon
    # ECS blue/green deployments, you can validate new service revisions
    # before directing production traffic to them. This approach provides a
    # safer way to deploy changes with the ability to quickly roll back if
    # needed.
    #
    # Amazon ECS blue/green deployments are best suited for the following
    # scenarios:
    #
    # - Service validation: When you need to validate new service revisions
    #   before directing production traffic to them
    # - Zero downtime: When your service requires zero-downtime deployments
    # - Instant roll back: When you need the ability to quickly roll back if
    #   issues are detected
    # - Load balancer requirement: When your service uses Application Load
    #   Balancer, Network Load Balancer, or Service Connect
    #
    # External
    #
    # Use a third-party deployment controller.
    #
    # Blue/green deployment (powered by CodeDeploy)
    #
    # CodeDeploy installs an updated version of the application as a new
    # replacement task set and reroutes production traffic from the original
    # application task set to the replacement task set. The original task
    # set is terminated after a successful deployment. Use this deployment
    # controller to verify a new deployment of a service before sending
    # production traffic to it.
    member type_ : (AWS::ECS::DeploymentControllerType | ::String), "type", converter: AWS::ECS::Converters::DeploymentControllerType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DeploymentControllerType, DeploymentControllerType,
    {Ecs, "ECS", ""},
    {CodeDeploy, "CODE_DEPLOY", ""},
    {External, "EXTERNAL", ""},
  )

  # **Note:**
  #
  # You can use early success criteria only with rolling deployment
  # strategy.
  #
  # The configuration that determines when a rolling update deployment is
  # considered successful. Early success criteria defines the percentage of
  # tasks that must be healthy before a deployment completes. It also
  # controls whether Amazon ECS must remove the previous tasks before a
  # deployment completes.
  class DeploymentEarlySuccessCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether to use the early success criteria for the service
    # deployment. When set to `false`, the deployment uses the default
    # behavior, where Amazon ECS considers the deployment successful when
    # the target service revision fully stabilizes and the previous tasks
    # are removed. The default value is `false`.
    #
    # When set to `true`, Amazon ECS monitors the deployment to meet early
    # success criteria. You must also specify `healthyPercent` and
    # `sourceServiceRevisionCleanup`.
    member enable : ::Bool, "enable", default: false, required: true

    # The percentage of healthy tasks that the target service revision must
    # reach before Amazon ECS considers the deployment successful. This
    # percentage is relative to the service's `desiredCount` and must be an
    # integer between `0` and `100`. This value must be greater than or
    # equal to the `minimumHealthyPercent` value.
    #
    # After this percentage of tasks is healthy and the bake time elapses,
    # Amazon ECS completes the deployment. Amazon ECS continues to scale the
    # target service revision to 100 percent in the background.
    member healthy_percent : ::Int32, "healthyPercent"

    # The time when Amazon ECS removes the source revisions' tasks relative
    # to deployment completion. The valid values are:
    #
    # - `BLOCKING`—Amazon ECS removes the previous tasks before it marks
    #   the deployment as successful.
    # - `DEFERRED`—Amazon ECS marks the deployment successful, and then
    #   removes the previous tasks in the background.
    member source_service_revision_cleanup : (AWS::ECS::ServiceRevisionCleanup | ::String), "sourceServiceRevisionCleanup", converter: AWS::ECS::Converters::ServiceRevisionCleanup

    define_shape_methods
  end

  # The amount of ephemeral storage to allocate for the deployment.
  class DeploymentEphemeralStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify an Key Management Service key ID to encrypt the ephemeral
    # storage for deployment.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # A deployment lifecycle hook runs custom logic or pauses the deployment
  # at specific stages of the deployment process. You can use Lambda
  # functions or pause hooks as hook targets.
  #
  # For more information, see [Lifecycle hooks for Amazon ECS service
  # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-lifecycle-hooks.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class DeploymentLifecycleHook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of action the lifecycle hook performs. Valid values are:
    #
    # - `AWS_LAMBDA` - Invokes a Lambda function at the specified lifecycle
    #   stage. This is the default value.
    # - `PAUSE` - Pauses the deployment at the specified lifecycle stage
    #   until you call `ContinueServiceDeployment` to continue or roll back.
    #
    # This field is optional. If not specified, the default value is
    # `AWS_LAMBDA`.
    member target_type : (AWS::ECS::DeploymentLifecycleHookTargetType | ::String), "targetType", converter: AWS::ECS::Converters::DeploymentLifecycleHookTargetType

    # The Amazon Resource Name (ARN) of the hook target. For `AWS_LAMBDA`
    # hooks, this is the Lambda function ARN. This field is not applicable
    # for `PAUSE` hooks.
    #
    # You must provide this parameter when configuring an `AWS_LAMBDA`
    # lifecycle hook.
    member hook_target_arn : ::String, "hookTargetArn"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon ECS
    # permission to call Lambda functions on your behalf.
    #
    # For more information, see [Permissions required for Lambda functions
    # in Amazon ECS blue/green
    # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/blue-green-permissions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member role_arn : ::String, "roleArn"

    # The lifecycle stages at which to run the hook. Choose from these valid
    # values:
    #
    # - RECONCILE_SERVICE The reconciliation stage that only happens when
    #   you start a new service deployment with more than 1 service revision
    #   in an ACTIVE state. You can use a lifecycle hook for this stage.
    # - PRE_SCALE_UP The green service revision has not started. The blue
    #   service revision is handling 100% of the production traffic. There
    #   is no test traffic. You can use a lifecycle hook for this stage.
    # - POST_SCALE_UP The green service revision has started. The blue
    #   service revision is handling 100% of the production traffic. There
    #   is no test traffic. You can use a lifecycle hook for this stage.
    # - TEST_TRAFFIC_SHIFT The blue and green service revisions are running.
    #   The blue service revision handles 100% of the production traffic.
    #   The green service revision is migrating from 0% to 100% of test
    #   traffic. You can use a lifecycle hook for this stage.
    # - POST_TEST_TRAFFIC_SHIFT The test traffic shift is complete. The
    #   green service revision handles 100% of the test traffic. You can use
    #   a lifecycle hook for this stage.
    # - PRE_PRODUCTION_TRAFFIC_SHIFT Occurs before production traffic shift.
    #   For linear and canary deployments, this stage is invoked before
    #   every traffic shift step. You can use a lifecycle hook for this
    #   stage.
    # - PRODUCTION_TRAFFIC_SHIFT Production traffic is shifting to the green
    #   service revision. The green service revision is migrating from 0% to
    #   100% of production traffic. For linear and canary deployments, this
    #   stage is invoked at every traffic shift step. You can use a
    #   lifecycle hook for this stage.
    # - POST_PRODUCTION_TRAFFIC_SHIFT The production traffic shift is
    #   complete. You can use a lifecycle hook for this stage.
    #
    # **Note:**
    #
    # `PAUSE` hooks cannot be configured at `TEST_TRAFFIC_SHIFT` or
    # `PRODUCTION_TRAFFIC_SHIFT` stages. These stages are only valid for
    # `AWS_LAMBDA` hooks.
    #
    # You must provide this parameter when configuring a deployment
    # lifecycle hook.
    member lifecycle_stages : ::Array((AWS::ECS::DeploymentLifecycleHookStage | ::String)), "lifecycleStages", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::DeploymentLifecycleHookStage)

    # Use this field to specify custom parameters that Amazon ECS passes to
    # your Lambda function on each invocation. This field is not used for
    # `PAUSE` hooks.
    member hook_details : ::AWS::Document, "hookDetails"

    # The timeout configuration for the lifecycle hook. This specifies how
    # long Amazon ECS waits before taking the timeout action if the hook is
    # not resolved.
    member timeout_configuration : AWS::ECS::DeploymentLifecycleHookTimeoutConfiguration, "timeoutConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DeploymentLifecycleHookAction, DeploymentLifecycleHookAction,
    {Rollback, "ROLLBACK", ""},
    {Continue, "CONTINUE", ""},
  )

  # The details of a deployment lifecycle hook that is active during a
  # service deployment.
  #
  # You can view lifecycle hook details by calling
  # [DescribeServiceDeployments](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeServiceDeployments.html).
  class DeploymentLifecycleHookDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the lifecycle hook. Use this value when calling
    # `ContinueServiceDeployment` to continue or roll back a paused
    # deployment.
    member hook_id : ::String, "hookId"

    # The type of action the lifecycle hook performs, such as `AWS_LAMBDA`
    # or `PAUSE`.
    member target_type : (AWS::ECS::DeploymentLifecycleHookTargetType | ::String), "targetType", converter: AWS::ECS::Converters::DeploymentLifecycleHookTargetType

    # The Amazon Resource Name (ARN) of the hook target. For `AWS_LAMBDA`
    # hooks, this is the Lambda function ARN. For `PAUSE` hooks, this field
    # is not set.
    member target_arn : ::String, "targetArn"

    # The status of the lifecycle hook. Valid values include
    # `AWAITING_ACTION`, `IN_PROGRESS`, `SUCCEEDED`, `FAILED`, and
    # `TIMED_OUT`.
    member status : (AWS::ECS::DeploymentLifecycleHookStatus | ::String), "status", converter: AWS::ECS::Converters::DeploymentLifecycleHookStatus

    # The time when the lifecycle hook times out. If the hook has not been
    # completed by this time, Amazon ECS takes the timeout action.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The action Amazon ECS takes when the lifecycle hook times out. Valid
    # values are `CONTINUE` and `ROLLBACK`.
    member timeout_action : (AWS::ECS::DeploymentLifecycleHookAction | ::String), "timeoutAction", converter: AWS::ECS::Converters::DeploymentLifecycleHookAction

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DeploymentLifecycleHookStage, DeploymentLifecycleHookStage,
    {ReconcileService, "RECONCILE_SERVICE", ""},
    {PreScaleUp, "PRE_SCALE_UP", ""},
    {PostScaleUp, "POST_SCALE_UP", ""},
    {TestTrafficShift, "TEST_TRAFFIC_SHIFT", ""},
    {PostTestTrafficShift, "POST_TEST_TRAFFIC_SHIFT", ""},
    {PreProductionTrafficShift, "PRE_PRODUCTION_TRAFFIC_SHIFT", ""},
    {ProductionTrafficShift, "PRODUCTION_TRAFFIC_SHIFT", ""},
    {PostProductionTrafficShift, "POST_PRODUCTION_TRAFFIC_SHIFT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::DeploymentLifecycleHookStatus, DeploymentLifecycleHookStatus,
    {AwaitingAction, "AWAITING_ACTION", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::DeploymentLifecycleHookTargetType, DeploymentLifecycleHookTargetType,
    {AwsLambda, "AWS_LAMBDA", ""},
    {Pause, "PAUSE", ""},
  )

  # The timeout configuration for a deployment lifecycle hook. This
  # determines how long Amazon ECS waits for the hook to complete before
  # taking the specified timeout action.
  class DeploymentLifecycleHookTimeoutConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of minutes Amazon ECS waits for the lifecycle hook to
    # complete before taking the timeout action.
    #
    # Default: 1440 (24 hours)
    member timeout_in_minutes : ::Int32, "timeoutInMinutes"

    # The action Amazon ECS takes when the lifecycle hook times out. Valid
    # values are:
    #
    # - `CONTINUE` - Proceeds the deployment to the next lifecycle stage.
    # - `ROLLBACK` - Rolls back the deployment to the previous service
    #   revision.
    #
    # Default: `ROLLBACK`
    member action : (AWS::ECS::DeploymentLifecycleHookAction | ::String), "action", converter: AWS::ECS::Converters::DeploymentLifecycleHookAction

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DeploymentRolloutState, DeploymentRolloutState,
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::DeploymentStrategy, DeploymentStrategy,
    {Rolling, "ROLLING", ""},
    {BlueGreen, "BLUE_GREEN", ""},
    {Linear, "LINEAR", ""},
    {Canary, "CANARY", ""},
  )

  class DeregisterContainerInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the container instance to deregister. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # The container instance ID or full ARN of the container instance to
    # deregister. For more information about the ARN format, see [Amazon
    # Resource Name
    # (ARN)](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-account-settings.html#ecs-resource-ids)
    # in the *Amazon ECS Developer Guide*.
    member container_instance : ::String, "containerInstance", required: true

    # Forces the container instance to be deregistered. If you have tasks
    # running on the container instance when you deregister it with the
    # `force` option, these tasks remain running until you terminate the
    # instance or the tasks stop through some other means, but they're
    # orphaned (no longer monitored or accounted for by Amazon ECS). If an
    # orphaned task on your container instance is part of an Amazon ECS
    # service, then the service scheduler starts another copy of that task,
    # on a different container instance if possible.
    #
    # Any containers in orphaned service tasks that are registered with a
    # Classic Load Balancer or an Application Load Balancer target group are
    # deregistered. They begin connection draining according to the settings
    # on the load balancer or target group.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeregisterContainerInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The container instance that was deregistered.
    member container_instance : AWS::ECS::ContainerInstance, "containerInstance"

    define_shape_methods
  end

  class DeregisterTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `family` and `revision` (`family:revision`) or full Amazon
    # Resource Name (ARN) of the task definition to deregister. You must
    # specify a `revision`.
    member task_definition : ::String, "taskDefinition", required: true

    define_shape_methods
  end

  class DeregisterTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the deregistered task.
    member task_definition : AWS::ECS::TaskDefinition, "taskDefinition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeCapacityProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of one or more
    # capacity providers. Up to `100` capacity providers can be described in
    # an action.
    member capacity_providers : ::Array(::String), "capacityProviders"

    # The name of the cluster to describe capacity providers for. When
    # specified, only capacity providers associated with this cluster are
    # returned, including Amazon ECS Managed Instances capacity providers.
    member cluster : ::String, "cluster"

    # Specifies whether or not you want to see the resource tags for the
    # capacity provider. If `TAGS` is specified, the tags are included in
    # the response. If this field is omitted, tags aren't included in the
    # response.
    member include_ : ::Array((AWS::ECS::CapacityProviderField | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::CapacityProviderField)

    # The maximum number of account setting results returned by
    # `DescribeCapacityProviders` in paginated output. When this parameter
    # is used, `DescribeCapacityProviders` only returns `maxResults` results
    # in a single page along with a `nextToken` response element. The
    # remaining results of the initial request can be seen by sending
    # another `DescribeCapacityProviders` request with the returned
    # `nextToken` value. This value can be between 1 and 10. If this
    # parameter is not used, then `DescribeCapacityProviders` returns up to
    # 10 results and a `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated
    # `DescribeCapacityProviders` request where `maxResults` was used and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeCapacityProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of capacity providers.
    member capacity_providers : ::Array(AWS::ECS::CapacityProvider), "capacityProviders"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    # The `nextToken` value to include in a future
    # `DescribeCapacityProviders` request. When the results of a
    # `DescribeCapacityProviders` request exceed `maxResults`, this value
    # can be used to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of up to 100 cluster names or full cluster Amazon Resource Name
    # (ARN) entries. If you do not specify a cluster, the default cluster is
    # assumed.
    member clusters : ::Array(::String), "clusters"

    # Determines whether to include additional information about the
    # clusters in the response. If this field is omitted, this information
    # isn't included.
    #
    # If `ATTACHMENTS` is specified, the attachments for the container
    # instances or tasks within the cluster are included, for example the
    # capacity providers.
    #
    # If `SETTINGS` is specified, the settings for the cluster are included.
    #
    # If `CONFIGURATIONS` is specified, the configuration for the cluster is
    # included.
    #
    # If `STATISTICS` is specified, the task and service count is included,
    # separated by launch type.
    #
    # If `TAGS` is specified, the metadata tags associated with the cluster
    # are included.
    member include_ : ::Array((AWS::ECS::ClusterField | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::ClusterField)

    define_shape_methods
  end

  class DescribeClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of clusters.
    member clusters : ::Array(AWS::ECS::Cluster), "clusters"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class DescribeContainerInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the container instances to describe. If you do not specify a
    # cluster, the default cluster is assumed. This parameter is required if
    # the container instance or container instances you are describing were
    # launched in any cluster other than the default cluster.
    member cluster : ::String, "cluster"

    # **Required.**
    # A list of up to 100 container instance IDs or full Amazon Resource
    # Name (ARN) entries.
    member container_instances : ::Array(::String), "containerInstances", required: true

    # Specifies whether you want to see the resource tags for the container
    # instance. If `TAGS` is specified, the tags are included in the
    # response. If `CONTAINER_INSTANCE_HEALTH` is specified, the container
    # instance health is included in the response. If this field is omitted,
    # tags and container instance health status aren't included in the
    # response.
    member include_ : ::Array((AWS::ECS::ContainerInstanceField | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::ContainerInstanceField)

    define_shape_methods
  end

  class DescribeContainerInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of container instances.
    member container_instances : ::Array(AWS::ECS::ContainerInstance), "containerInstances"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class DescribeDaemonDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the daemon deployments to describe. You can specify up to
    # 20 ARNs.
    member daemon_deployment_arns : ::Array(::String), "daemonDeploymentArns", required: true

    define_shape_methods
  end

  class DescribeDaemonDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    # The list of daemon deployments.
    member daemon_deployments : ::Array(AWS::ECS::DaemonDeployment), "daemonDeployments"

    define_shape_methods
  end

  class DescribeDaemonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the daemon to describe.
    member daemon_arn : ::String, "daemonArn", required: true

    define_shape_methods
  end

  class DescribeDaemonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the daemon, including the current revisions,
    # deployment ARN, cluster, and status information.
    member daemon : AWS::ECS::DaemonDetail, "daemon"

    define_shape_methods
  end

  class DescribeDaemonRevisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the daemon revisions to describe. You can specify up to 20
    # ARNs.
    member daemon_revision_arns : ::Array(::String), "daemonRevisionArns", required: true

    define_shape_methods
  end

  class DescribeDaemonRevisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of daemon revisions.
    member daemon_revisions : ::Array(AWS::ECS::DaemonRevision), "daemonRevisions"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class DescribeDaemonTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `family` for the latest `ACTIVE` revision, `family` and `revision`
    # (`family:revision`) for a specific revision in the family, or full
    # Amazon Resource Name (ARN) of the daemon task definition to describe.
    member daemon_task_definition : ::String, "daemonTaskDefinition", required: true

    define_shape_methods
  end

  class DescribeDaemonTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full daemon task definition description.
    member daemon_task_definition : AWS::ECS::DaemonTaskDefinition, "daemonTaskDefinition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " daemon_task_definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeExpressGatewayServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Express service to describe. The
    # ARN uniquely identifies the service within your Amazon Web Services
    # account and region.
    member service_arn : ::String, "serviceArn", required: true

    # Specifies additional information to include in the response. Valid
    # values are `TAGS` to include resource tags associated with the Express
    # service.
    member include_ : ::Array((AWS::ECS::ExpressGatewayServiceInclude | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::ExpressGatewayServiceInclude)

    define_shape_methods
  end

  class DescribeExpressGatewayServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the described express service.
    member service : AWS::ECS::ECSExpressGatewayService, "service"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for a gateway that uses shared Application Load
  # Balancers, as returned by `DescribeGateway`. This includes the current
  # number of load balancers in addition to the configured settings.
  class DescribeGatewayAlbConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network configuration for the load balancers that the gateway
    # manages.
    member network_configuration : AWS::ECS::GatewayElbNetworkConfiguration, "networkConfiguration"

    # Specifies whether the load balancers the gateway manages are
    # `internet-facing` or `internal`.
    member scheme : (AWS::ECS::GatewayElbScheme | ::String), "scheme", converter: AWS::ECS::Converters::GatewayElbScheme

    # The access log configuration for the load balancers that the gateway
    # manages.
    member access_logs : AWS::ECS::GatewayElbAccessLogConfiguration, "accessLogs"

    # The Amazon Resource Name (ARN) of the WAF web ACL associated with the
    # load balancers that the gateway manages.
    member web_acl_arn : ::String, "webACLArn"

    # The port that the load balancer listener uses is 443. The gateway
    # supports only HTTPS at port 443.
    member port : ::Int32, "port"

    # The protocol for the load balancer listener is `HTTPS`. No other
    # protocol is supported.
    member protocol : (AWS::ECS::GatewayAlbProtocol | ::String), "protocol", converter: AWS::ECS::Converters::GatewayAlbProtocol

    # The maximum number of Application Load Balancers that the gateway
    # manages.
    member max_alb_count : ::Int32, "maxAlbCount"

    # The current number of Application Load Balancers that the gateway has
    # allocated.
    member current_alb_count : ::Int32, "currentAlbCount"

    # The desync mitigation mode for the load balancers that the gateway
    # manages.
    member http_desync : (AWS::ECS::GatewayAlbDesyncMitigationMode | ::String), "httpDesync", converter: AWS::ECS::Converters::GatewayAlbDesyncMitigationMode

    # The rules that route test traffic for progressive deployments.
    member test_traffic_rules : AWS::ECS::GatewayAlbTestTrafficRules, "testTrafficRules"

    define_shape_methods
  end

  # The type-specific configuration for a gateway that is returned by
  # `DescribeGateway`.
  module DescribeGatewayConfiguration
    module Readers
      define_variant_readers(
        {as_host_shared_alb, Variants::HostSharedAlb, AWS::ECS::DescribeGatewayAlbConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a host-based, shared Application Load Balancer
      # gateway.
      class HostSharedAlb
        getter value : AWS::ECS::DescribeGatewayAlbConfiguration

        def initialize(@value : AWS::ECS::DescribeGatewayAlbConfiguration)
        end

        include Readers
        override_variant_reader(as_host_shared_alb, AWS::ECS::DescribeGatewayAlbConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ECS::DescribeGatewayAlbConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::HostSharedAlb | Unknown

    define_variant_factories(
      {host_shared_alb, HostSharedAlb, AWS::ECS::DescribeGatewayAlbConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "hostSharedAlb" then Variants::HostSharedAlb.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DescribeGatewayConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DescribeGatewayConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::HostSharedAlb then "hostSharedAlb"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::DescribeGatewayConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::DescribeGatewayConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::DescribeGatewayConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::DescribeGatewayConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::DescribeGatewayConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class DescribeGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the gateway to describe.
    member gateway : ::String, "gateway", required: true

    define_shape_methods
  end

  class DescribeGatewayResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the gateway.
    member gateway : ::String, "gateway", required: true

    # The maximum number of results that the operation returns in a single
    # page. The maximum value is 20 and the default is 10.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeGatewayResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The infrastructure resources that the gateway manages, grouped by
    # gateway type.
    member gateway_resources : AWS::ECS::GatewayResources, "gatewayResources"

    # The `nextToken` value to include in a future request to retrieve the
    # next page of results. This value is `null` when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the gateway.
    member gateway : AWS::ECS::Gateway, "gateway"

    define_shape_methods
  end

  class DescribeGatewayRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway route to describe.
    member gateway_route_arn : ::String, "gatewayRouteArn", required: true

    define_shape_methods
  end

  class DescribeGatewayRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the gateway route.
    member gateway_route : AWS::ECS::GatewayRoute, "gatewayRoute"

    define_shape_methods
  end

  class DescribeServiceDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the service deployment.
    #
    # You can specify a maximum of 20 ARNs.
    member service_deployment_arns : ::Array(::String), "serviceDeploymentArns", required: true

    define_shape_methods
  end

  class DescribeServiceDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of service deployments described.
    member service_deployments : ::Array(AWS::ECS::ServiceDeployment), "serviceDeployments"

    # Any failures associated with the call.
    #
    # If you decsribe a deployment with a service revision created before
    # October 25, 2024, the call fails. The failure includes the service
    # revision ARN and the reason set to `MISSING`.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class DescribeServiceRevisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the service revision.
    #
    # You can specify a maximum of 20 ARNs.
    #
    # You can call
    # [ListServiceDeployments](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListServiceDeployments.html)
    # to get the ARNs.
    member service_revision_arns : ::Array(::String), "serviceRevisionArns", required: true

    define_shape_methods
  end

  class DescribeServiceRevisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of service revisions described.
    member service_revisions : ::Array(AWS::ECS::ServiceRevision), "serviceRevisions"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class DescribeServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN)the cluster that
    # hosts the service to describe. If you do not specify a cluster, the
    # default cluster is assumed. This parameter is required if the service
    # or services you are describing were launched in any cluster other than
    # the default cluster.
    member cluster : ::String, "cluster"

    # **Required.**
    # A list of services to describe. You may specify up to 10 services to
    # describe in a single operation.
    member services : ::Array(::String), "services", required: true

    # Determines whether you want to see the resource tags for the service.
    # If `TAGS` is specified, the tags are included in the response. If this
    # field is omitted, tags aren't included in the response.
    member include_ : ::Array((AWS::ECS::ServiceField | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::ServiceField)

    define_shape_methods
  end

  class DescribeServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of services described.
    member services : ::Array(AWS::ECS::Service), "services"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class DescribeTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `family` for the latest `ACTIVE` revision, `family` and `revision`
    # (`family:revision`) for a specific revision in the family, or full
    # Amazon Resource Name (ARN) of the task definition to describe.
    member task_definition : ::String, "taskDefinition", required: true

    # Determines whether to see the resource tags for the task definition.
    # If `TAGS` is specified, the tags are included in the response. If this
    # field is omitted, tags aren't included in the response.
    member include_ : ::Array((AWS::ECS::TaskDefinitionField | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::TaskDefinitionField)

    define_shape_methods
  end

  class DescribeTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full task definition description.
    member task_definition : AWS::ECS::TaskDefinition, "taskDefinition"

    # The metadata that's applied to the task definition to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value. You define both.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_definition="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class DescribeTaskSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the service that the task sets exist in.
    member cluster : ::String, "cluster", required: true

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the service that
    # the task sets exist in.
    member service : ::String, "service", required: true

    # The ID or full Amazon Resource Name (ARN) of task sets to describe.
    member task_sets : ::Array(::String), "taskSets"

    # Specifies whether to see the resource tags for the task set. If `TAGS`
    # is specified, the tags are included in the response. If this field is
    # omitted, tags aren't included in the response.
    member include_ : ::Array((AWS::ECS::TaskSetField | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::TaskSetField)

    define_shape_methods
  end

  class DescribeTaskSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of task sets described.
    member task_sets : ::Array(AWS::ECS::TaskSet), "taskSets"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class DescribeTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the task or tasks to describe. If you do not specify a cluster,
    # the default cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # A list of up to 100 task IDs or full ARN entries.
    member tasks : ::Array(::String), "tasks", required: true

    # Specifies whether you want to see the resource tags for the task. If
    # `TAGS` is specified, the tags are included in the response. If this
    # field is omitted, tags aren't included in the response.
    member include_ : ::Array((AWS::ECS::TaskField | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::TaskField)

    define_shape_methods
  end

  class DescribeTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tasks.
    member tasks : ::Array(AWS::ECS::Task), "tasks"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", failures="
      @failures.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DesiredStatus, DesiredStatus,
    {Running, "RUNNING", ""},
    {Pending, "PENDING", ""},
    {Stopped, "STOPPED", ""},
  )

  # An object representing a container instance host device.
  class Device
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path for the device on the host container instance.
    member host_path : ::String, "hostPath", required: true

    # The path inside the container at which to expose the host device.
    member container_path : ::String, "containerPath"

    # The explicit permissions to provide to the container for the device.
    # By default, the container has permissions for `read`, `write`, and
    # `mknod` for the device.
    member permissions : ::Array((AWS::ECS::DeviceCgroupPermission | ::String)), "permissions", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::DeviceCgroupPermission)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::DeviceCgroupPermission, DeviceCgroupPermission,
    {Read, "read", ""},
    {Write, "write", ""},
    {Mknod, "mknod", ""},
  )

  class DisassociateGatewayFromClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the gateway to disassociate.
    member gateway : ::String, "gateway", required: true

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the cluster to disassociate
    # the gateway from.
    member cluster : ::String, "cluster", required: true

    define_shape_methods
  end

  class DisassociateGatewayFromClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The status of the association. After a successful request, the status
    # is `DISASSOCIATING` until all routes are removed, after which the
    # association is deleted.
    member status : (AWS::ECS::GatewayClusterAssociationStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayClusterAssociationStatus

    define_shape_methods
  end

  class DiscoverPollEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The container instance ID or full ARN of the container instance. For
    # more information about the ARN format, see [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-account-settings.html#ecs-resource-ids)
    # in the *Amazon ECS Developer Guide*.
    member container_instance : ::String, "containerInstance"

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # the container instance belongs to.
    member cluster : ::String, "cluster"

    define_shape_methods
  end

  class DiscoverPollEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint for the Amazon ECS agent to poll.
    member endpoint : ::String, "endpoint"

    # The telemetry endpoint for the Amazon ECS agent.
    member telemetry_endpoint : ::String, "telemetryEndpoint"

    # The endpoint for the Amazon ECS agent to poll for Service Connect
    # configuration. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member service_connect_endpoint : ::String, "serviceConnectEndpoint"

    define_shape_methods
  end

  # This parameter is specified when you're using Docker volumes. Docker
  # volumes are only supported when you're using the EC2 launch type.
  # Windows containers only support the use of the `local` driver. To use
  # bind mounts, specify a `host` instead.
  class DockerVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scope for the Docker volume that determines its lifecycle. Docker
    # volumes that are scoped to a `task` are automatically provisioned when
    # the task starts and destroyed when the task stops. Docker volumes that
    # are scoped as `shared` persist after the task stops.
    member scope : (AWS::ECS::Scope | ::String), "scope", converter: AWS::ECS::Converters::Scope

    # If this value is `true`, the Docker volume is created if it doesn't
    # already exist.
    #
    # **Note:**
    #
    # This field is only used if the `scope` is `shared`.
    member autoprovision : ::Bool, "autoprovision"

    # The Docker volume driver to use. The driver value must match the
    # driver name provided by Docker because it is used for task placement.
    # If the driver was installed using the Docker plugin CLI, use `docker
    # plugin ls` to retrieve the driver name from your container instance.
    # If the driver was installed using another method, use Docker plugin
    # discovery to retrieve the driver name. This parameter maps to `Driver`
    # in the docker container create command and the `xxdriver` option to
    # docker volume create.
    member driver : ::String, "driver"

    # A map of Docker driver-specific options passed through. This parameter
    # maps to `DriverOpts` in the docker create-volume command and the
    # `xxopt` option to docker volume create.
    member driver_opts : ::Hash(::String, ::String), "driverOpts"

    # Custom metadata to add to your Docker volume. This parameter maps to
    # `Labels` in the docker container create command and the `xxlabel`
    # option to docker volume create.
    member labels : ::Hash(::String, ::String), "labels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::EBSResourceType, EBSResourceType,
    {Volume, "volume", ""},
  )

  # The tag specifications of an Amazon EBS volume.
  class EBSTagSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of volume resource.
    member resource_type : (AWS::ECS::EBSResourceType | ::String), "resourceType", converter: AWS::ECS::Converters::EBSResourceType, required: true

    # The tags applied to this Amazon EBS volume. `AmazonECSCreated` and
    # `AmazonECSManaged` are reserved tags that can't be used.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # Determines whether to propagate the tags from the task definition to
    # the Amazon EBS volume. Tags can only propagate to a `SERVICE`
    # specified in `ServiceVolumeConfiguration`. If no value is specified,
    # the tags aren't propagated.
    member propagate_tags : (AWS::ECS::PropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateTags

    define_shape_methods
  end

  # Represents an Express service, which provides a simplified way to deploy
  # containerized web applications on Amazon ECS with managed Amazon Web
  # Services infrastructure. An Express service automatically provisions and
  # manages Application Load Balancers, target groups, security groups, and
  # auto-scaling policies.
  #
  # Express services use a service revision architecture where each service
  # can have multiple active configurations, enabling blue-green deployments
  # and gradual rollouts. The service maintains a list of active
  # configurations and manages the lifecycle of the underlying Amazon Web
  # Services resources.
  class ECSExpressGatewayService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full ARN of the cluster that hosts the Express
    # service.
    member cluster : ::String, "cluster"

    # The name of the Express service.
    member service_name : ::String, "serviceName"

    # The ARN that identifies the Express service.
    member service_arn : ::String, "serviceArn"

    # The ARN of the infrastructure role that manages Amazon Web Services
    # resources for the Express service.
    member infrastructure_role_arn : ::String, "infrastructureRoleArn"

    # The current status of the Express service.
    member status : AWS::ECS::ExpressGatewayServiceStatus, "status"

    # The current deployment configuration for the Express service.
    member current_deployment : ::String, "currentDeployment"

    # The list of active service configurations for the Express service.
    member active_configurations : ::Array(AWS::ECS::ExpressGatewayServiceConfiguration), "activeConfigurations"

    # The metadata applied to the Express service.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The Unix timestamp for when the Express service was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for when the Express service was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      @cluster.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", service_arn="
      @service_arn.inspect(io)
      io << ", infrastructure_role_arn="
      @infrastructure_role_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", current_deployment="
      @current_deployment.inspect(io)
      io << ", active_configurations="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Represents the Amazon Web Services resources managed by Amazon ECS for
  # an Express service, including ingress paths, auto-scaling policies,
  # metric alarms, and security groups.
  class ECSManagedResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ingress paths and endpoints for the Express service.
    member ingress_paths : ::Array(AWS::ECS::ManagedIngressPath), "ingressPaths"

    # The auto-scaling configuration and policies for the Express service.
    member auto_scaling : AWS::ECS::ManagedAutoScaling, "autoScaling"

    # The CloudWatch metric alarms associated with the Express service.
    member metric_alarms : ::Array(AWS::ECS::ManagedMetricAlarm), "metricAlarms"

    # The security groups managed by the Express service.
    member service_security_groups : ::Array(AWS::ECS::ManagedSecurityGroup), "serviceSecurityGroups"

    # The log groups managed by the Express service.
    member log_groups : ::Array(AWS::ECS::ManagedLogGroup), "logGroups"

    # The gateway-managed connections for the service revision, including
    # the gateway routes and infrastructure that a gateway created for the
    # service's connector.
    member gateway_connections : ::Array(AWS::ECS::GatewayConnection), "gatewayConnections"

    define_shape_methods
  end

  # The authorization configuration details for the Amazon EFS file system.
  class EFSAuthorizationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EFS access point ID to use. If an access point is
    # specified, the root directory value specified in the
    # `EFSVolumeConfiguration` must either be omitted or set to `/` which
    # will enforce the path set on the EFS access point. If an access point
    # is used, transit encryption must be on in the
    # `EFSVolumeConfiguration`. For more information, see [Working with
    # Amazon EFS access
    # points](https://docs.aws.amazon.com/efs/latest/ug/efs-access-points.html)
    # in the *Amazon Elastic File System User Guide*.
    member access_point_id : ::String, "accessPointId"

    # Determines whether to use the Amazon ECS task role defined in a task
    # definition when mounting the Amazon EFS file system. If it is turned
    # on, transit encryption must be turned on in the
    # `EFSVolumeConfiguration`. If this parameter is omitted, the default
    # value of `DISABLED` is used. For more information, see [Using Amazon
    # EFS access
    # points](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/efs-volumes.html#efs-volume-accesspoints)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member iam : (AWS::ECS::EFSAuthorizationConfigIAM | ::String), "iam", converter: AWS::ECS::Converters::EFSAuthorizationConfigIAM

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::EFSAuthorizationConfigIAM, EFSAuthorizationConfigIAM,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::EFSTransitEncryption, EFSTransitEncryption,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # This parameter is specified when you're using an Amazon Elastic File
  # System file system for task storage. For more information, see [Amazon
  # EFS
  # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/efs-volumes.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class EFSVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon EFS file system ID to use.
    member file_system_id : ::String, "fileSystemId", required: true

    # The directory within the Amazon EFS file system to mount as the root
    # directory inside the host. If this parameter is omitted, the root of
    # the Amazon EFS volume will be used. Specifying `/` will have the same
    # effect as omitting this parameter.
    #
    # **Important:**
    #
    # If an EFS access point is specified in the `authorizationConfig`, the
    # root directory parameter must either be omitted or set to `/` which
    # will enforce the path set on the EFS access point.
    member root_directory : ::String, "rootDirectory"

    # Determines whether to use encryption for Amazon EFS data in transit
    # between the Amazon ECS host and the Amazon EFS server. Transit
    # encryption must be turned on if Amazon EFS IAM authorization is used.
    # If this parameter is omitted, the default value of `DISABLED` is used.
    # For more information, see [Encrypting data in
    # transit](https://docs.aws.amazon.com/efs/latest/ug/encryption-in-transit.html)
    # in the *Amazon Elastic File System User Guide*.
    member transit_encryption : (AWS::ECS::EFSTransitEncryption | ::String), "transitEncryption", converter: AWS::ECS::Converters::EFSTransitEncryption

    # The port to use when sending encrypted data between the Amazon ECS
    # host and the Amazon EFS server. If you do not specify a transit
    # encryption port, it will use the port selection strategy that the
    # Amazon EFS mount helper uses. For more information, see [EFS mount
    # helper](https://docs.aws.amazon.com/efs/latest/ug/efs-mount-helper.html)
    # in the *Amazon Elastic File System User Guide*.
    member transit_encryption_port : ::Int32, "transitEncryptionPort"

    # The authorization configuration details for the Amazon EFS file
    # system.
    member authorization_config : AWS::ECS::EFSAuthorizationConfig, "authorizationConfig"

    define_shape_methods
  end

  # An Application Load Balancer and its associated resources that a gateway
  # manages.
  class ElbGatewayResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "loadBalancerArn"

    # The Amazon Resource Name (ARN) of the listener on the load balancer.
    member listener_arn : ::String, "listenerArn"

    # The ID of the security group attached to the load balancer.
    member security_group : ::String, "securityGroup"

    # The Amazon Resource Names (ARNs) of the gateway routes that use this
    # load balancer for ingress.
    member gateway_route_arns : ::Array(::String), "gatewayRouteArns"

    define_shape_methods
  end

  # A list of files containing the environment variables to pass to a
  # container. You can specify up to ten environment files. The file must
  # have a `.env` file extension. Each line in an environment file should
  # contain an environment variable in `VARIABLE=VALUE` format. Lines
  # beginning with `#` are treated as comments and are ignored.
  #
  # If there are environment variables specified using the `environment`
  # parameter in a container definition, they take precedence over the
  # variables contained within an environment file. If multiple environment
  # files are specified that contain the same variable, they're processed
  # from the top down. We recommend that you use unique variable names. For
  # more information, see [Use a file to pass environment variables to a
  # container](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/use-environment-file.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # Environment variable files are objects in Amazon S3 and all Amazon S3
  # security considerations apply.
  #
  # You must use the following platforms for the Fargate launch type:
  #
  # - Linux platform version `1.4.0` or later.
  #
  # Consider the following when using the Fargate launch type:
  #
  # - The file is handled like a native Docker env-file.
  # - There is no support for shell escape handling.
  # - The container entry point interperts the `VARIABLE` values.
  class EnvironmentFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 object containing the
    # environment variable file.
    member value : ::String, "value", required: true

    # **Required.**
    # The file type to use. Environment files are objects in Amazon S3. The
    # only supported value is `s3`.
    member type_ : (AWS::ECS::EnvironmentFileType | ::String), "type", converter: AWS::ECS::Converters::EnvironmentFileType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::EnvironmentFileType, EnvironmentFileType,
    {S3, "s3", ""},
  )

  # The amount of ephemeral storage to allocate for the task. This parameter
  # is used to expand the total amount of ephemeral storage available,
  # beyond the default amount, for tasks hosted on Fargate. For more
  # information, see [Using data volumes in
  # tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_data_volumes.html)
  # in the *Amazon ECS Developer Guide;*.
  #
  # **Note:**
  #
  # For tasks using the Fargate launch type, the task requires the following
  # platforms:
  #
  # - Linux platform version `1.4.0` or later.
  class EphemeralStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total amount, in GiB, of ephemeral storage to set for the task.
    # The minimum supported value is `21` GiB and the maximum supported
    # value is `200` GiB.
    member size_in_gi_b : ::Int32, "sizeInGiB", default: 0, required: true

    define_shape_methods
  end

  # The details of the execute command configuration.
  class ExecuteCommandConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify an Key Management Service key ID to encrypt the data between
    # the local client and the container.
    member kms_key_id : ::String, "kmsKeyId"

    # The log setting to use for redirecting logs for your execute command
    # results. The following log settings are available.
    #
    # - `NONE`: The execute command session is not logged.
    # - `DEFAULT`: The `awslogs` configuration in the task definition is
    #   used. If no logging parameter is specified, it defaults to this
    #   value. If no `awslogs` log driver is configured in the task
    #   definition, the output won't be logged.
    # - `OVERRIDE`: Specify the logging details as a part of
    #   `logConfiguration`. If the `OVERRIDE` logging option is specified,
    #   the `logConfiguration` is required.
    member logging : (AWS::ECS::ExecuteCommandLogging | ::String), "logging", converter: AWS::ECS::Converters::ExecuteCommandLogging

    # The log configuration for the results of the execute command actions.
    # The logs can be sent to CloudWatch Logs or an Amazon S3 bucket. When
    # `logging=OVERRIDE` is specified, a `logConfiguration` must be
    # provided.
    member log_configuration : AWS::ECS::ExecuteCommandLogConfiguration, "logConfiguration"

    define_shape_methods
  end

  # The log configuration for the results of the execute command actions.
  # The logs can be sent to CloudWatch Logs or an Amazon S3 bucket.
  class ExecuteCommandLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudWatch log group to send logs to.
    #
    # **Note:**
    #
    # The CloudWatch log group must already be created.
    member cloud_watch_log_group_name : ::String, "cloudWatchLogGroupName"

    # Determines whether to use encryption on the CloudWatch logs. If not
    # specified, encryption will be off.
    member cloud_watch_encryption_enabled : ::Bool, "cloudWatchEncryptionEnabled", default: false

    # The name of the S3 bucket to send logs to.
    #
    # **Note:**
    #
    # The S3 bucket must already be created.
    member s3_bucket_name : ::String, "s3BucketName"

    # Determines whether to use encryption on the S3 logs. If not specified,
    # encryption is not used.
    member s3_encryption_enabled : ::Bool, "s3EncryptionEnabled", default: false

    # An optional folder in the S3 bucket to place logs in.
    member s3_key_prefix : ::String, "s3KeyPrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ExecuteCommandLogging, ExecuteCommandLogging,
    {None, "NONE", ""},
    {Default, "DEFAULT", ""},
    {Override, "OVERRIDE", ""},
  )

  class ExecuteCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) or short name of the cluster the task
    # is running in. If you do not specify a cluster, the default cluster is
    # assumed.
    member cluster : ::String, "cluster"

    # The name of the container to execute the command on. A container name
    # only needs to be specified for tasks containing multiple containers.
    member container : ::String, "container"

    # **Required.**
    # The command to run on the container.
    member command : ::String, "command", required: true

    # **Required.**
    # Use this flag to run your command in interactive mode.
    member interactive : ::Bool, "interactive", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) or ID of the task the container is part
    # of.
    member task : ::String, "task", required: true

    define_shape_methods
  end

  class ExecuteCommandResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the container.
    member container_arn : ::String, "containerArn"

    # The name of the container.
    member container_name : ::String, "containerName"

    # Determines whether the execute command session is running in
    # interactive mode. Amazon ECS only supports initiating interactive
    # sessions, so you must specify `true` for this value.
    member interactive : ::Bool, "interactive", default: false

    # The details of the SSM session that was created for this instance of
    # execute-command.
    member session : AWS::ECS::Session, "session"

    # The Amazon Resource Name (ARN) of the task.
    member task_arn : ::String, "taskArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster_arn="
      @cluster_arn.inspect(io)
      io << ", container_arn="
      @container_arn.inspect(io)
      io << ", container_name="
      @container_name.inspect(io)
      io << ", interactive="
      @interactive.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ExpressCpuArchitecture, ExpressCpuArchitecture,
    {X8664, "X86_64", ""},
    {Arm64, "ARM64", ""},
  )

  # Defines the configuration for the primary container in an Express
  # service. This container receives traffic from the Application Load
  # Balancer and runs your application code.
  #
  # The container configuration includes the container image, port mapping,
  # logging settings, environment variables, and secrets. The container
  # image is the only required parameter, with sensible defaults provided
  # for other settings.
  class ExpressGatewayContainer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image used to start a container. This string is passed directly to
    # the Docker daemon. Images in the Docker Hub registry are available by
    # default. Other repositories are specified with either
    # `repository-url/image:tag` or `repository-url/image@digest`.
    #
    # For Express services, the image typically contains a web application
    # that listens on the specified container port. The image can be stored
    # in Amazon ECR, Docker Hub, or any other container registry accessible
    # to your execution role.
    member image : ::String, "image", required: true

    # The port number on the container that receives traffic from the load
    # balancer. Default is 80.
    member container_port : ::Int32, "containerPort"

    # The log configuration for the container.
    member aws_logs_configuration : AWS::ECS::ExpressGatewayServiceAwsLogsConfiguration, "awsLogsConfiguration"

    # The configuration for repository credentials for private registry
    # authentication.
    member repository_credentials : AWS::ECS::ExpressGatewayRepositoryCredentials, "repositoryCredentials"

    # The command that is passed to the container.
    member command : ::Array(::String), "command"

    # The environment variables to pass to the container.
    member environment : ::Array(AWS::ECS::KeyValuePair), "environment"

    # The secrets to pass to the container.
    member secrets : ::Array(AWS::ECS::Secret), "secrets"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " image="
      @image.inspect(io)
      io << ", container_port="
      @container_port.inspect(io)
      io << ", aws_logs_configuration="
      @aws_logs_configuration.inspect(io)
      io << ", repository_credentials="
      @repository_credentials.inspect(io)
      io << ", command="
      @command.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", secrets="
      @secrets.inspect(io)
      io << ">"
    end
  end

  # The repository credentials for private registry authentication to pass
  # to the container.
  class ExpressGatewayRepositoryCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the secret containing the private
    # repository credentials.
    member credentials_parameter : ::String, "credentialsParameter"

    define_shape_methods
  end

  # Defines the auto-scaling configuration for an Express service. This
  # determines how the service automatically adjusts the number of running
  # tasks based on demand metrics such as CPU utilization, memory
  # utilization, or request count per target.
  #
  # Auto-scaling helps ensure your application can handle varying levels of
  # traffic while optimizing costs by scaling down during low-demand
  # periods. You can specify the minimum and maximum number of tasks, the
  # scaling metric, and the target value for that metric.
  class ExpressGatewayScalingTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum number of tasks to run in the Express service.
    member min_task_count : ::Int32, "minTaskCount"

    # The maximum number of tasks to run in the Express service.
    member max_task_count : ::Int32, "maxTaskCount"

    # The metric used for auto-scaling decisions. The default metric used
    # for an Express service is `CPUUtilization`.
    member auto_scaling_metric : (AWS::ECS::ExpressGatewayServiceScalingMetric | ::String), "autoScalingMetric", converter: AWS::ECS::Converters::ExpressGatewayServiceScalingMetric

    # The target value for the auto-scaling metric. The default value for an
    # Express service is 60.
    member auto_scaling_target_value : ::Int32, "autoScalingTargetValue"

    define_shape_methods
  end

  # Specifies the Amazon CloudWatch Logs configuration for the Express
  # service container.
  class ExpressGatewayServiceAwsLogsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the CloudWatch Logs log group to send container logs to.
    member log_group : ::String, "logGroup", required: true

    # **Required.**
    # The prefix for the CloudWatch Logs log stream names. The default for
    # an Express service is `ecs`.
    member log_stream_prefix : ::String, "logStreamPrefix", required: true

    define_shape_methods
  end

  # Represents a specific configuration revision of an Express service,
  # containing all the settings and parameters for that revision.
  class ExpressGatewayServiceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the service revision.
    member service_revision_arn : ::String, "serviceRevisionArn"

    # The ARN of the task execution role for the service revision.
    member execution_role_arn : ::String, "executionRoleArn"

    # The ARN of the task role for the service revision.
    member task_role_arn : ::String, "taskRoleArn"

    # The ARN of the task definition used by this service revision. This is
    # present for all Express services and reflects the task definition in
    # use, whether managed by Amazon ECS or provided by the customer.
    member task_definition_arn : ::String, "taskDefinitionArn"

    # The CPU allocation for tasks in this service revision.
    member cpu : ::String, "cpu"

    # The memory allocation for tasks in this service revision.
    member memory : ::String, "memory"

    # The CPU architecture that the task runs on.
    #
    # Valid values:
    #
    # - `X86_64` - The x86 64-bit architecture.
    # - `ARM64` - The 64-bit ARM architecture.
    #
    # Different service revisions can report different architectures. This
    # value isn't returned when the service uses a customer-provided task
    # definition that doesn't specify a CPU architecture.
    member cpu_architecture : (AWS::ECS::ExpressCpuArchitecture | ::String), "cpuArchitecture", converter: AWS::ECS::Converters::ExpressCpuArchitecture

    # The network configuration for tasks in this service revision.
    member network_configuration : AWS::ECS::ExpressGatewayServiceNetworkConfiguration, "networkConfiguration"

    # The health check path for this service revision.
    member health_check_path : ::String, "healthCheckPath"

    # The primary container configuration for this service revision.
    member primary_container : AWS::ECS::ExpressGatewayContainer, "primaryContainer"

    # The auto-scaling configuration for this service revision.
    member scaling_target : AWS::ECS::ExpressGatewayScalingTarget, "scalingTarget"

    # The entry point into this service revision.
    member ingress_paths : ::Array(AWS::ECS::IngressPathSummary), "ingressPaths"

    # The Unix timestamp for when this service revision was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_revision_arn="
      @service_revision_arn.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", task_role_arn="
      @task_role_arn.inspect(io)
      io << ", task_definition_arn="
      @task_definition_arn.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", cpu_architecture="
      @cpu_architecture.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", health_check_path="
      @health_check_path.inspect(io)
      io << ", primary_container="
      io << "[REDACTED]"
      io << ", scaling_target="
      @scaling_target.inspect(io)
      io << ", ingress_paths="
      @ingress_paths.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ExpressGatewayServiceInclude, ExpressGatewayServiceInclude,
    {Tags, "TAGS", ""},
  )

  # The network configuration for an Express service. By default, an Express
  # service utilizes subnets and security groups associated with the default
  # VPC.
  class ExpressGatewayServiceNetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the security groups associated with the Express service.
    member security_groups : ::Array(::String), "securityGroups"

    # The IDs of the subnets associated with the Express service.
    member subnets : ::Array(::String), "subnets"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ExpressGatewayServiceScalingMetric, ExpressGatewayServiceScalingMetric,
    {AverageCpuUtilization, "AVERAGE_CPU", ""},
    {AverageMemoryUtilization, "AVERAGE_MEMORY", ""},
    {RequestCountPerTarget, "REQUEST_COUNT_PER_TARGET", ""},
  )

  # An object that defines the status of Express service creation and
  # information about the status of the service.
  class ExpressGatewayServiceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the Express service.
    member status_code : (AWS::ECS::ExpressGatewayServiceStatusCode | ::String), "statusCode", converter: AWS::ECS::Converters::ExpressGatewayServiceStatusCode

    # Information about why the Express service is in the current status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ExpressGatewayServiceStatusCode, ExpressGatewayServiceStatusCode,
    {Active, "ACTIVE", ""},
    {Draining, "DRAINING", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The authorization configuration details for Amazon FSx for Windows File
  # Server file system. See
  # [FSxWindowsFileServerVolumeConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_FSxWindowsFileServerVolumeConfiguration.html)
  # in the *Amazon ECS API Reference*.
  #
  # For more information and the input format, see [Amazon FSx for Windows
  # File Server
  # Volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/wfsx-volumes.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class FSxWindowsFileServerAuthorizationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The authorization credential option to use. The authorization
    # credential options can be provided using either the Amazon Resource
    # Name (ARN) of an Secrets Manager secret or SSM Parameter Store
    # parameter. The ARN refers to the stored credentials.
    member credentials_parameter : ::String, "credentialsParameter", required: true

    # **Required.**
    # A fully qualified domain name hosted by an [Directory
    # Service](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/directory_microsoft_ad.html)
    # Managed Microsoft AD (Active Directory) or self-hosted AD on Amazon
    # EC2.
    member domain : ::String, "domain", required: true

    define_shape_methods
  end

  # This parameter is specified when you're using [Amazon FSx for Windows
  # File
  # Server](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/what-is.html)
  # file system for task storage.
  #
  # For more information and the input format, see [Amazon FSx for Windows
  # File Server
  # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/wfsx-volumes.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class FSxWindowsFileServerVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon FSx for Windows File Server file system ID to use.
    member file_system_id : ::String, "fileSystemId", required: true

    # **Required.**
    # The directory within the Amazon FSx for Windows File Server file
    # system to mount as the root directory inside the host.
    member root_directory : ::String, "rootDirectory", required: true

    # **Required.**
    # The authorization configuration details for the Amazon FSx for Windows
    # File Server file system.
    member authorization_config : AWS::ECS::FSxWindowsFileServerAuthorizationConfig, "authorizationConfig", required: true

    define_shape_methods
  end

  # A failed resource. For a list of common causes, see [API failure
  # reasons](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/api_failures_messages.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class Failure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the failed resource.
    member arn : ::String, "arn"

    # The reason for the failure.
    member reason : ::String, "reason"

    # The details of the failure.
    member detail : ::String, "detail"

    define_shape_methods
  end

  # The FireLens configuration for the container. This is used to specify
  # and configure a log router for container logs. For more information, see
  # [Custom log
  # routing](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_firelens.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class FirelensConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The log router to use. The valid values are `fluentd` or `fluentbit`.
    member type_ : (AWS::ECS::FirelensConfigurationType | ::String), "type", converter: AWS::ECS::Converters::FirelensConfigurationType, required: true

    # The options to use when configuring the log router. This field is
    # optional and can be used to specify a custom configuration file or to
    # add additional metadata, such as the task, task definition, cluster,
    # and container instance details to the log event. If specified, the
    # syntax to use is
    # `"options":{"enable-ecs-log-metadata":"true|false","config-file-type:"s3|file","config-file-value":"arn:aws:s3:::mybucket/fluent.conf|filepath"}`.
    # For more information, see [Creating a task definition that uses a
    # FireLens
    # configuration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_firelens.html#firelens-taskdef)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # Tasks hosted on Fargate only support the `file` configuration file
    # type.
    member options : ::Hash(::String, ::String), "options"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::FirelensConfigurationType, FirelensConfigurationType,
    {Fluentd, "fluentd", ""},
    {Fluentbit, "fluentbit", ""},
  )

  # The details of a gateway, including its configuration, status, and the
  # infrastructure settings for its type.
  class Gateway
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The name of the gateway.
    member name : ::String, "name"

    # The status of the gateway.
    member status : (AWS::ECS::GatewayStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayStatus

    # A human-readable explanation of the current status. This value is
    # populated when the gateway is in a failure state, such as
    # `UPDATE_FAILED`.
    member status_reason : ::String, "statusReason"

    # The per-resource failure details for asynchronous gateway processes,
    # such as an `UpdateGateway` operation that couldn't update every load
    # balancer.
    member failures : ::Array(AWS::ECS::GatewayResourceFailure), "failures"

    # The Amazon Resource Name (ARN) of the IAM role that the gateway uses
    # to manage infrastructure on your behalf.
    member infrastructure_role_arn : ::String, "infrastructureRoleArn"

    # Specifies whether deletion protection is enabled for the gateway.
    member deletion_protection : ::Bool, "deletionProtection"

    # The type-specific configuration for the gateway.
    member configuration : AWS::ECS::DescribeGatewayConfiguration::Type, "configuration", converter: AWS::ECS::DescribeGatewayConfiguration

    # Specifies whether the gateway is publicly accessible (`PUBLIC`) or
    # private (`PRIVATE`). The gateway derives this value from its scheme
    # when you create the gateway, and the value is immutable.
    member access_type : (AWS::ECS::AccessType | ::String), "accessType", converter: AWS::ECS::Converters::AccessType

    # Specifies whether the gateway propagates its tags to the
    # infrastructure it manages.
    member propagate_tags : (AWS::ECS::PropagateGatewayTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateGatewayTags

    # The metadata applied to the gateway. Each tag consists of a key and an
    # optional value.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The Unix timestamp for the time when the gateway was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the gateway was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The desync mitigation mode for a gateway's load balancers, which
  # determines how the load balancers handle requests that might pose a
  # security risk.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GatewayAlbDesyncMitigationMode, GatewayAlbDesyncMitigationMode,
    {Monitor, "monitor", "The load balancers forward requests that are considered ambiguous but\nallow them to be monitored."},
    {Defensive, "defensive", "The load balancers allow through most requests but drop those that pose a\nsignificant security risk."},
    {Strictest, "strictest", "The load balancers allow through only requests that comply with HTTP/1.1."},
  )

  # The protocol for a gateway's load balancer listener.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GatewayAlbProtocol, GatewayAlbProtocol,
    {Http, "HTTP", "The listener uses HTTP."},
    {Https, "HTTPS", "The listener uses HTTPS."},
  )

  # The rules that route test traffic to services behind a gateway during
  # progressive deployments.
  class GatewayAlbTestTrafficRules
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The header-based rule that identifies test traffic.
    member header : AWS::ECS::GatewayTestTrafficHeader, "header"

    define_shape_methods
  end

  # The status of an association between a gateway and a cluster.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GatewayClusterAssociationStatus, GatewayClusterAssociationStatus,
    {Active, "ACTIVE", "The association is active."},
    {Disassociating, "DISASSOCIATING", "The association is being removed and remains in this state until all\ngateway routes for the cluster are removed."},
    {Inactive, "INACTIVE", ""},
  )

  # A summary of an association between a gateway and a cluster.
  class GatewayClusterAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The status of the association.
    member status : (AWS::ECS::GatewayClusterAssociationStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayClusterAssociationStatus

    define_shape_methods
  end

  # The type-specific configuration for a gateway that you provide when you
  # create it. Exactly one variant is set, and it determines the gateway type.
  module GatewayConfiguration
    module Readers
      define_variant_readers(
        {as_host_shared_alb, Variants::HostSharedAlb, AWS::ECS::HostSharedAlbConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a host-based, shared Application Load Balancer
      # gateway. Each service that uses the gateway is assigned a unique DNS
      # host name.
      class HostSharedAlb
        getter value : AWS::ECS::HostSharedAlbConfiguration

        def initialize(@value : AWS::ECS::HostSharedAlbConfiguration)
        end

        include Readers
        override_variant_reader(as_host_shared_alb, AWS::ECS::HostSharedAlbConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ECS::HostSharedAlbConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::HostSharedAlb | Unknown

    define_variant_factories(
      {host_shared_alb, HostSharedAlb, AWS::ECS::HostSharedAlbConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "hostSharedAlb" then Variants::HostSharedAlb.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GatewayConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GatewayConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::HostSharedAlb then "hostSharedAlb"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::GatewayConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::GatewayConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::GatewayConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::GatewayConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::GatewayConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # A gateway-managed connection for a service revision. A connection
  # represents the association between the service's gateway connector and a
  # specific gateway, along with the infrastructure that the gateway created
  # for it.
  class GatewayConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The Amazon Resource Name (ARN) of the gateway route for the
    # connection.
    member gateway_route_arn : ::String, "gatewayRouteArn"

    # The name of the service port that receives gateway-managed ingress
    # traffic.
    member port_name : ::String, "portName"

    # The URL that the gateway uses to route ingress traffic to the service.
    member service_url : ::String, "serviceUrl"

    # The access type of the gateway ingress path.
    #
    # Valid values:
    #
    # - `PUBLIC` - The ingress path is publicly accessible.
    # - `PRIVATE` - The ingress path is only accessible privately.
    member access_type : (AWS::ECS::AccessType | ::String), "accessType", converter: AWS::ECS::Converters::AccessType

    # The status of the gateway route for the connection.
    member status : (AWS::ECS::GatewayRouteStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayRouteStatus

    # The gateway-managed infrastructure resources for the connection.
    member resources : AWS::ECS::GatewayConnectionResources::Type, "resources", converter: AWS::ECS::GatewayConnectionResources

    define_shape_methods
  end

  # The Application Load Balancer resources that a gateway created and
  # manages for a connection.
  class GatewayConnectionAlbResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services Certificate
    # Manager certificate that is attached to the load balancer listener.
    member acm_certificate_arn : ::String, "acmCertificateArn"

    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "loadBalancerArn"

    # The Amazon Resource Names (ARNs) of the security groups that the
    # gateway attaches to the load balancer.
    member load_balancer_security_group_arns : ::Array(::String), "loadBalancerSecurityGroupArns"

    # The Amazon Resource Name (ARN) of the listener on the load balancer.
    member listener_arn : ::String, "listenerArn"

    # The Amazon Resource Name (ARN) of the listener rule that routes
    # production traffic to the service.
    member listener_rule_arn : ::String, "listenerRuleArn"

    # The Amazon Resource Name (ARN) of the listener rule that routes test
    # traffic to the service during progressive deployments.
    member test_listener_rule_arn : ::String, "testListenerRuleArn"

    # The Amazon Resource Name (ARN) of the target group that receives
    # production traffic.
    member target_group_arn : ::String, "targetGroupArn"

    # The Amazon Resource Name (ARN) of the alternate target group that the
    # gateway uses during progressive deployments.
    member alternate_target_group_arn : ::String, "alternateTargetGroupArn"

    define_shape_methods
  end

  # The gateway-managed infrastructure resources for a connection, as a union
  # keyed by gateway type.
  module GatewayConnectionResources
    module Readers
      define_variant_readers(
        {as_host_shared_alb, Variants::HostSharedAlb, ::Array(AWS::ECS::GatewayConnectionAlbResources)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Application Load Balancer resources for a host-based, shared ALB
      # gateway.
      class HostSharedAlb
        getter value : ::Array(AWS::ECS::GatewayConnectionAlbResources)

        def initialize(@value : ::Array(AWS::ECS::GatewayConnectionAlbResources))
        end

        include Readers
        override_variant_reader(as_host_shared_alb, ::Array(AWS::ECS::GatewayConnectionAlbResources))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ECS::GatewayConnectionAlbResources
          pull.read_array { arr << AWS::ECS::GatewayConnectionAlbResources.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::HostSharedAlb | Unknown

    define_variant_factories(
      {host_shared_alb, HostSharedAlb, ::Array(AWS::ECS::GatewayConnectionAlbResources)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "hostSharedAlb" then Variants::HostSharedAlb.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GatewayConnectionResources",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GatewayConnectionResources",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::HostSharedAlb then "hostSharedAlb"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::GatewayConnectionResources::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::GatewayConnectionResources.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::GatewayConnectionResources.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::GatewayConnectionResources.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::GatewayConnectionResources.to_json(__v, json) } }
        end
      end
    end
  end

  # A gateway connector that attaches an Amazon ECS service to a gateway
  # ingress path. The connector specifies the service port that receives
  # gateway-managed ingress traffic, along with the health check and traffic
  # filters that the gateway applies. A service can have at most one gateway
  # connector.
  class GatewayConnector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service port that the gateway routes ingress traffic
    # to.
    member port_name : ::String, "portName", required: true

    # The health check that the gateway uses to determine whether the
    # targets for this connector are healthy.
    member health_check : AWS::ECS::GatewayConnectorHealthCheck, "healthCheck"

    # The filters that control which gateway ingress paths the connector
    # applies to.
    member filters : AWS::ECS::GatewayConnectorFilters, "filters"

    # The deregistration delay settings for the targets of this connector.
    member deregistration_delay : AWS::ECS::GatewayConnectorDeregistrationDelay, "deregistrationDelay"

    define_shape_methods
  end

  # The amount of time to allow in-flight requests to complete before a
  # deregistering target is removed.
  class GatewayConnectorDeregistrationDelay
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of time, in seconds, to wait before a deregistering target
    # is removed. A value of `0` removes the target immediately. The valid
    # range is 0-3600 seconds. The default value is 300 seconds.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    define_shape_methods
  end

  # The filters that determine which gateway ingress paths a connector
  # applies to.
  class GatewayConnectorFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access types of the gateway ingress paths that the connector
    # applies to.
    #
    # The access type can be one of the following values:
    #
    # - `PUBLIC` - The ingress path is publicly accessible.
    # - `PRIVATE` - The ingress path is only accessible privately.
    member access_types : ::Array((AWS::ECS::AccessType | ::String)), "accessTypes", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::AccessType)

    define_shape_methods
  end

  # The health check configuration that a gateway uses to evaluate the
  # targets associated with a gateway connector.
  class GatewayConnectorHealthCheck
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The protocol that the gateway uses to perform health checks.
    #
    # Valid values:
    #
    # - `HTTP` - Health checks are performed over HTTP.
    # - `HTTPS` - Health checks are performed over HTTPS.
    member health_check_protocol : (AWS::ECS::GatewayConnectorHealthCheckProtocol | ::String), "healthCheckProtocol", converter: AWS::ECS::Converters::GatewayConnectorHealthCheckProtocol

    # The port that the gateway uses to perform health checks on the
    # targets.
    member health_check_port : ::Int32, "healthCheckPort"

    # The destination path for health check requests.
    member health_check_path : ::String, "healthCheckPath"

    # The amount of time, in seconds, during which no response from a target
    # means a failed health check.
    member health_check_timeout_seconds : ::Int32, "healthCheckTimeoutSeconds"

    # The approximate amount of time, in seconds, between health checks of
    # an individual target.
    member health_check_interval_seconds : ::Int32, "healthCheckIntervalSeconds"

    # The number of consecutive successful health checks that a target must
    # pass before the gateway considers it healthy.
    member healthy_threshold_count : ::Int32, "healthyThresholdCount"

    # The number of consecutive failed health checks that a target must fail
    # before the gateway considers it unhealthy.
    member unhealthy_threshold_count : ::Int32, "unhealthyThresholdCount"

    # The HTTP or gRPC codes that indicate a successful health check
    # response from a target.
    member matcher : AWS::ECS::GatewayConnectorHealthCheckMatcher, "matcher"

    define_shape_methods
  end

  # The codes that indicate a successful health check response from a
  # target.
  class GatewayConnectorHealthCheckMatcher
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP codes that indicate a successful response from a target.
    member http_code : ::String, "httpCode"

    # The gRPC codes that indicate a successful response from a target.
    member grpc_code : ::String, "grpcCode"

    define_shape_methods
  end

  # The protocol that a gateway uses to perform health checks on connector
  # targets.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GatewayConnectorHealthCheckProtocol, GatewayConnectorHealthCheckProtocol,
    {Http, "HTTP", "The gateway performs health checks over HTTP."},
    {Https, "HTTPS", "The gateway performs health checks over HTTPS."},
  )

  # The access log configuration for the load balancers that a gateway
  # manages.
  class GatewayElbAccessLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The destination where access logs are delivered.
    member destination : AWS::ECS::GatewayElbAccessLogDestination::Type, "destination", converter: AWS::ECS::GatewayElbAccessLogDestination

    define_shape_methods
  end

  # The destination where the access logs for a gateway's load balancers are
  # delivered.
  module GatewayElbAccessLogDestination
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::ECS::GatewayElbAccessLogS3Destination},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 destination for access logs.
      class S3
        getter value : AWS::ECS::GatewayElbAccessLogS3Destination

        def initialize(@value : AWS::ECS::GatewayElbAccessLogS3Destination)
        end

        include Readers
        override_variant_reader(as_s3, AWS::ECS::GatewayElbAccessLogS3Destination)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ECS::GatewayElbAccessLogS3Destination.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::ECS::GatewayElbAccessLogS3Destination},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "s3" then Variants::S3.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GatewayElbAccessLogDestination",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GatewayElbAccessLogDestination",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::S3 then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::GatewayElbAccessLogDestination::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::GatewayElbAccessLogDestination.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::GatewayElbAccessLogDestination.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::GatewayElbAccessLogDestination.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::GatewayElbAccessLogDestination.to_json(__v, json) } }
        end
      end
    end
  end

  # The Amazon S3 destination for the access logs of a gateway's load
  # balancers.
  class GatewayElbAccessLogS3Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Amazon S3 bucket where access logs are delivered.
    member bucket : ::String, "bucket", required: true

    # The object key prefix for the access logs in the Amazon S3 bucket.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # The IP address type for the load balancers that a gateway manages.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GatewayElbIpAddressType, GatewayElbIpAddressType,
    {Ipv4, "ipv4", "The load balancers use IPv4 addresses only."},
    {Dualstack, "dualstack", "The load balancers use both IPv4 and IPv6 addresses."},
    {DualstackWithoutPublicIpv4, "dualstack-without-public-ipv4", "The load balancers use IPv6 addresses and private IPv4 addresses, without\npublic IPv4 addresses."},
  )

  # The network configuration for the load balancers that a gateway manages.
  class GatewayElbNetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a security group that you provide to control inbound traffic
    # to the load balancers that the gateway manages. When you specify a
    # security group, the gateway doesn't create inbound rules on the
    # security group it manages.
    member inbound_security_group : ::String, "inboundSecurityGroup"

    # The subnets for the load balancers that the gateway manages. The
    # default is the subnets in the default VPC.
    member subnets : ::Array(::String), "subnets"

    # The IP address type for the load balancers that the gateway manages.
    # The default is `dualstack`.
    member ip_address_type : (AWS::ECS::GatewayElbIpAddressType | ::String), "ipAddressType", converter: AWS::ECS::Converters::GatewayElbIpAddressType

    define_shape_methods
  end

  # Specifies whether the load balancers that a gateway manages are
  # internet-facing or internal.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GatewayElbScheme, GatewayElbScheme,
    {InternetFacing, "internet-facing", "The load balancers are internet-facing."},
    {Internal, "internal", "The load balancers are internal."},
  )

  # The gateway-managed infrastructure in a `DescribeGatewayResources`
  # response, as a union keyed by gateway type.
  module GatewayInfrastructureResources
    module Readers
      define_variant_readers(
        {as_host_shared_alb, Variants::HostSharedAlb, ::Array(AWS::ECS::ElbGatewayResources)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Application Load Balancer resource groups for a host-based, shared
      # ALB gateway.
      class HostSharedAlb
        getter value : ::Array(AWS::ECS::ElbGatewayResources)

        def initialize(@value : ::Array(AWS::ECS::ElbGatewayResources))
        end

        include Readers
        override_variant_reader(as_host_shared_alb, ::Array(AWS::ECS::ElbGatewayResources))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ECS::ElbGatewayResources
          pull.read_array { arr << AWS::ECS::ElbGatewayResources.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::HostSharedAlb | Unknown

    define_variant_factories(
      {host_shared_alb, HostSharedAlb, ::Array(AWS::ECS::ElbGatewayResources)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "hostSharedAlb" then Variants::HostSharedAlb.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GatewayInfrastructureResources",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GatewayInfrastructureResources",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::HostSharedAlb then "hostSharedAlb"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::GatewayInfrastructureResources::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::GatewayInfrastructureResources.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::GatewayInfrastructureResources.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::GatewayInfrastructureResources.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::GatewayInfrastructureResources.to_json(__v, json) } }
        end
      end
    end
  end

  struct GatewayNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified gateway wasn't found. Check that the gateway name or ARN
  # is correct and that the gateway exists in your account and Region.
  class GatewayNotFoundException < ServiceError
    json_error GatewayNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A single failed operation against a resource that a gateway manages.
  class GatewayOperationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM-style action identifier of the operation that failed, such as
    # `elasticloadbalancing:ModifyLoadBalancerAttributes`.
    member operation : ::String, "operation"

    # The error code returned by the failed operation, passed through from
    # the downstream service, such as `AccessDenied`.
    member code : ::String, "code"

    # The detailed error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The failures for a single resource that was touched by an asynchronous
  # gateway process.
  class GatewayResourceFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource that failed to update,
    # such as a load balancer ARN.
    member arn : ::String, "arn"

    # The errors that were encountered while operating on the resource.
    member errors : ::Array(AWS::ECS::GatewayOperationError), "errors"

    define_shape_methods
  end

  # `DescribeGatewayResources` returns the gateway-managed infrastructure,
  # grouped by gateway type.
  class GatewayResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The infrastructure resources that the gateway manages.
    member resources : AWS::ECS::GatewayInfrastructureResources::Type, "resources", converter: AWS::ECS::GatewayInfrastructureResources

    define_shape_methods
  end

  # A gateway route, which represents the association between a service and
  # a gateway and the service-specific infrastructure that the gateway
  # manages for the service's revisions.
  class GatewayRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway route.
    member gateway_route_arn : ::String, "gatewayRouteArn"

    # The Amazon Resource Name (ARN) of the service associated with the
    # route.
    member service_arn : ::String, "serviceArn"

    # The task definition container port name that the route targets on the
    # service.
    member service_container_port_name : ::String, "serviceContainerPortName"

    # The status of the gateway route.
    member status : (AWS::ECS::GatewayRouteStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayRouteStatus

    # The URL for accessing the service, including the `https://` scheme.
    member service_url : ::String, "serviceUrl"

    # The service-specific infrastructure that the gateway manages for the
    # route, keyed by gateway type.
    member resources : AWS::ECS::GatewayRouteResources::Type, "resources", converter: AWS::ECS::GatewayRouteResources

    define_shape_methods
  end

  # The Application Load Balancer resources that a gateway manages for a
  # route.
  class GatewayRouteAlbResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services Certificate
    # Manager certificate.
    member acm_certificate_arn : ::String, "acmCertificateArn"

    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "loadBalancerArn"

    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "listenerArn"

    # The Amazon Resource Name (ARN) of the listener rule for production
    # traffic.
    member listener_rule_arn : ::String, "listenerRuleArn"

    # The Amazon Resource Names (ARNs) of the listener rules for test
    # traffic. There is one rule except when a test header configuration is
    # being changed to another.
    member test_listener_rule_arns : ::Array(::String), "testListenerRuleArns"

    # The security groups attached to the load balancer.
    member load_balancer_security_groups : ::Array(AWS::ECS::GatewayRouteLoadBalancerSecurityGroup), "loadBalancerSecurityGroups"

    # The Amazon Resource Name (ARN) of the service security group in which
    # the gateway manages the ingress rule for this route.
    member service_security_group_arn : ::String, "serviceSecurityGroupArn"

    define_shape_methods
  end

  # A security group attached to the load balancer for a gateway route.
  class GatewayRouteLoadBalancerSecurityGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the security group.
    member arn : ::String, "arn"

    # The Amazon Resource Names (ARNs) of the security group rules.
    member rule_arns : ::Array(::String), "ruleArns"

    define_shape_methods
  end

  # The service-specific infrastructure that a gateway manages for a route,
  # keyed by gateway type.
  module GatewayRouteResources
    module Readers
      define_variant_readers(
        {as_host_shared_alb, Variants::HostSharedAlb, ::Array(AWS::ECS::GatewayRouteAlbResources)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Application Load Balancer resources for a host-based, shared ALB
      # gateway.
      class HostSharedAlb
        getter value : ::Array(AWS::ECS::GatewayRouteAlbResources)

        def initialize(@value : ::Array(AWS::ECS::GatewayRouteAlbResources))
        end

        include Readers
        override_variant_reader(as_host_shared_alb, ::Array(AWS::ECS::GatewayRouteAlbResources))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ECS::GatewayRouteAlbResources
          pull.read_array { arr << AWS::ECS::GatewayRouteAlbResources.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::HostSharedAlb | Unknown

    define_variant_factories(
      {host_shared_alb, HostSharedAlb, ::Array(AWS::ECS::GatewayRouteAlbResources)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "hostSharedAlb" then Variants::HostSharedAlb.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GatewayRouteResources",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GatewayRouteResources",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::HostSharedAlb then "hostSharedAlb"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::GatewayRouteResources::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::GatewayRouteResources.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::GatewayRouteResources.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::GatewayRouteResources.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::GatewayRouteResources.to_json(__v, json) } }
        end
      end
    end
  end

  # The status of a gateway route.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GatewayRouteStatus, GatewayRouteStatus,
    {Active, "ACTIVE", "The gateway route is active and routing traffic."},
    {CreateInProgress, "CREATE_IN_PROGRESS", "The gateway route is being created."},
    {CreateFailed, "CREATE_FAILED", "The gateway route couldn't be created."},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", "The gateway route is being updated."},
    {UpdateFailed, "UPDATE_FAILED", "The gateway route couldn't be updated."},
    {DeleteInProgress, "DELETE_IN_PROGRESS", "The gateway route is being deleted."},
    {DeleteFailed, "DELETE_FAILED", "The gateway route couldn't be deleted."},
  )

  # A summary of a gateway route that is returned by the `ListGatewayRoutes`
  # operation.
  class GatewayRouteSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway route.
    member gateway_route_arn : ::String, "gatewayRouteArn"

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the service.
    member service_arn : ::String, "serviceArn"

    # The task definition container port name that the route targets on the
    # service.
    member service_container_port_name : ::String, "serviceContainerPortName"

    # The status of the gateway route.
    member status : (AWS::ECS::GatewayRouteStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayRouteStatus

    define_shape_methods
  end

  # The status of a gateway.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GatewayStatus, GatewayStatus,
    {Active, "ACTIVE", "The gateway is active and available for use."},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", "An update to the gateway is in progress."},
    {UpdateComplete, "UPDATE_COMPLETE", "The update to the gateway completed successfully."},
    {UpdateFailed, "UPDATE_FAILED", "The update to the gateway failed. See `statusReason` for details."},
    {Deleted, "DELETED", "The gateway is deleted."},
  )

  # A summary of a gateway that is returned by the `ListGateways` operation.
  class GatewaySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The name of the gateway.
    member name : ::String, "name"

    # The status of the gateway.
    member status : (AWS::ECS::GatewayStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayStatus

    # The Unix timestamp for the time when the gateway was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A header-based rule that identifies test traffic for progressive
  # deployments.
  class GatewayTestTrafficHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the header to match for test traffic routing.
    member name : ::String, "name", required: true

    # **Required.**
    # The header values to match for test traffic routing.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class GetTaskProtectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the service that the task sets exist in.
    member cluster : ::String, "cluster", required: true

    # A list of up to 100 task IDs or full ARN entries.
    member tasks : ::Array(::String), "tasks"

    define_shape_methods
  end

  class GetTaskProtectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tasks with the following information.
    #
    # - `taskArn`: The task ARN.
    # - `protectionEnabled`: The protection status of the task. If scale-in
    #   protection is turned on for a task, the value is `true`. Otherwise,
    #   it is `false`.
    # - `expirationDate`: The epoch time when protection for the task will
    #   expire.
    member protected_tasks : ::Array(AWS::ECS::ProtectedTask), "protectedTasks"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  # The state of a GPU on a container instance, including its sharing mode
  # and the memory that's available for new containers.
  class GpuDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the GPU. This ID matches the GPU IDs in the `gpuIds` of the
    # containers that Amazon ECS assigned to the GPU.
    member gpu_id : ::String, "gpuId"

    # How the GPU is shared between containers.
    #
    # Valid values:
    #
    # - `IDLE` - No containers are assigned to the GPU, and all of its
    #   memory is available.
    # - `NVIDIA_MPS` - One or more containers share the GPU by using NVIDIA
    #   Multi-Process Service (MPS).
    # - `DEDICATED` - One container has exclusive use of the GPU.
    member sharing_mode : (AWS::ECS::GpuSharingMode | ::String), "sharingMode", converter: AWS::ECS::Converters::GpuSharingMode

    # The total amount of GPU memory, in MiB, that the Amazon ECS container
    # agent reported for the GPU. This is the memory that's available to
    # containers, and it can be less than the nominal memory of the GPU.
    member total_memory_in_mi_b : ::Int32, "totalMemoryInMiB"

    # The amount of GPU memory, in MiB, that's available to allocate to new
    # containers that use the `nvidiaMps` sharing strategy. Amazon ECS
    # calculates this value from the memory that it allocated to containers
    # on the GPU, not from the memory that the containers use.
    member remaining_memory_in_mi_b : ::Int32, "remainingMemoryInMiB"

    # The number of containers that Amazon ECS assigned to the GPU. This
    # value is `0` when the sharing mode is `IDLE` and `1` when the sharing
    # mode is `DEDICATED`. Amazon ECS counts the containers that it assigned
    # to the GPU, not the processes that are running on it.
    member container_count : ::Int32, "containerCount"

    define_shape_methods
  end

  # Describes how a GPU on a container instance is shared between
  # containers.
  ::AWS::Core.define_aws_enum(::AWS::ECS::GpuSharingMode, GpuSharingMode,
    {Idle, "IDLE", "No containers are assigned to the GPU, and all of its memory is available."},
    {NvidiaMps, "NVIDIA_MPS", "One or more containers share the GPU by using NVIDIA Multi-Process Service\n(MPS). While the GPU is in this mode, Amazon ECS assigns it only to\ncontainers that use the `nvidiaMps` sharing strategy."},
    {Dedicated, "DEDICATED", "One container has exclusive use of the GPU. Amazon ECS assigns GPUs this\nway to containers that specify `value` instead of `sharingStrategy` for\nthe `GPU` resource type."},
  )

  # An object representing a container health check. Health check parameters
  # that are specified in a container definition override any Docker health
  # checks that exist in the container image (such as those specified in a
  # parent image or from the image's Dockerfile). This configuration maps to
  # the `HEALTHCHECK` parameter of docker run.
  #
  # **Note:**
  #
  # The Amazon ECS container agent only monitors and reports on the health
  # checks specified in the task definition. Amazon ECS does not monitor
  # Docker health checks that are embedded in a container image and not
  # specified in the container definition. Health check parameters that are
  # specified in a container definition override any Docker health checks
  # that exist in the container image.
  #
  # You can view the health status of both individual containers and a task
  # with the DescribeTasks API operation or when viewing the task details in
  # the console.
  #
  # The health check is designed to make sure that your containers survive
  # agent restarts, upgrades, or temporary unavailability.
  #
  # Amazon ECS performs health checks on containers with the default that
  # launched the container instance or the task.
  #
  # The following describes the possible `healthStatus` values for a
  # container:
  #
  # - `HEALTHY`-The container health check has passed successfully.
  # - `UNHEALTHY`-The container health check has failed.
  # - `UNKNOWN`-The container health check is being evaluated, there's no
  #   container health check defined, or Amazon ECS doesn't have the health
  #   status of the container.
  #
  # The following describes the possible `healthStatus` values based on the
  # container health checker status of essential containers in the task with
  # the following priority order (high to low):
  #
  # - `UNHEALTHY`-One or more essential containers have failed their health
  #   check.
  # - `UNKNOWN`-Any essential container running within the task is in an
  #   `UNKNOWN` state and no other essential containers have an `UNHEALTHY`
  #   state.
  # - `HEALTHY`-All essential containers within the task have passed their
  #   health checks.
  #
  # Consider the following task health example with 2 containers.
  #
  # - If Container1 is `UNHEALTHY` and Container2 is `UNKNOWN`, the task
  #   health is `UNHEALTHY`.
  # - If Container1 is `UNHEALTHY` and Container2 is `HEALTHY`, the task
  #   health is `UNHEALTHY`.
  # - If Container1 is `HEALTHY` and Container2 is `UNKNOWN`, the task
  #   health is `UNKNOWN`.
  # - If Container1 is `HEALTHY` and Container2 is `HEALTHY`, the task
  #   health is `HEALTHY`.
  #
  # Consider the following task health example with 3 containers.
  #
  # - If Container1 is `UNHEALTHY` and Container2 is `UNKNOWN`, and
  #   Container3 is `UNKNOWN`, the task health is `UNHEALTHY`.
  # - If Container1 is `UNHEALTHY` and Container2 is `UNKNOWN`, and
  #   Container3 is `HEALTHY`, the task health is `UNHEALTHY`.
  # - If Container1 is `UNHEALTHY` and Container2 is `HEALTHY`, and
  #   Container3 is `HEALTHY`, the task health is `UNHEALTHY`.
  # - If Container1 is `HEALTHY` and Container2 is `UNKNOWN`, and Container3
  #   is `HEALTHY`, the task health is `UNKNOWN`.
  # - If Container1 is `HEALTHY` and Container2 is `UNKNOWN`, and Container3
  #   is `UNKNOWN`, the task health is `UNKNOWN`.
  # - If Container1 is `HEALTHY` and Container2 is `HEALTHY`, and Container3
  #   is `HEALTHY`, the task health is `HEALTHY`.
  #
  # If a task is run manually, and not as part of a service, the task will
  # continue its lifecycle regardless of its health status. For tasks that
  # are part of a service, if the task reports as unhealthy then the task
  # will be stopped and the service scheduler will replace it.
  #
  # When a container health check fails for a task that is part of a
  # service, the following process occurs:
  #
  # - The task is marked as `UNHEALTHY`.
  # - The unhealthy task will be stopped, and during the stopping process,
  #   it will go through the following states: - `DEACTIVATING` - In this
  #   state, Amazon ECS performs additional steps before stopping the task.
  #   For example, for tasks that are part of services configured to use
  #   Elastic Load Balancing target groups, target groups will be
  #   deregistered in this state. - `STOPPING` - The task is in the process
  #   of being stopped. - `DEPROVISIONING` - Resources associated with the
  #   task are being cleaned up. - `STOPPED` - The task has been completely
  #   stopped.
  # - After the old task stops, a new task will be launched to ensure
  #   service operation, and the new task will go through the following
  #   lifecycle: - `PROVISIONING` - Resources required for the task are
  #   being provisioned. - `PENDING` - The task is waiting to be placed on a
  #   container instance. - `ACTIVATING` - In this state, Amazon ECS pulls
  #   container images, creates containers, configures task networking,
  #   registers load balancer target groups, and configures service
  #   discovery status. - `RUNNING` - The task is running and performing its
  #   work.
  #
  # For more detailed information about task lifecycle states, see [Task
  # lifecycle](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-lifecycle-explanation.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # The following are notes about container health check support:
  #
  # - If the Amazon ECS container agent becomes disconnected from the Amazon
  #   ECS service, this won't cause a container to transition to an
  #   `UNHEALTHY` status. This is by design, to ensure that containers
  #   remain running during agent restarts or temporary unavailability. The
  #   health check status is the "last heard from" response from the Amazon
  #   ECS agent, so if the container was considered `HEALTHY` prior to the
  #   disconnect, that status will remain until the agent reconnects and
  #   another health check occurs. There are no assumptions made about the
  #   status of the container health checks.
  # - Container health checks require version `1.17.0` or greater of the
  #   Amazon ECS container agent. For more information, see [Updating the
  #   Amazon ECS container
  #   agent](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-update.html).
  # - Container health checks are supported for Fargate tasks if you're
  #   using platform version `1.1.0` or greater. For more information, see
  #   [Fargate platform
  #   versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html).
  # - Container health checks aren't supported for tasks that are part of a
  #   service that's configured to use a Classic Load Balancer.
  #
  # For an example of how to specify a task definition with multiple
  # containers where container dependency is specified, see [Container
  # dependency](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/example_task_definitions.html#example_task_definition-containerdependency)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class HealthCheck
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string array representing the command that the container runs to
    # determine if it is healthy. The string array must start with `CMD` to
    # run the command arguments directly, or `CMD-SHELL` to run the command
    # with the container's default shell.
    #
    # When you use the Amazon Web Services Management Console JSON panel,
    # the Command Line Interface, or the APIs, enclose the list of commands
    # in double quotes and brackets.
    #
    # `[ "CMD-SHELL", "curl -f http://localhost/ || exit 1" ]`
    #
    # You don't include the double quotes and brackets when you use the
    # Amazon Web Services Management Console.
    #
    # `CMD-SHELL, curl -f http://localhost/ || exit 1`
    #
    # An exit code of 0 indicates success, and non-zero exit code indicates
    # failure. For more information, see `HealthCheck` in the docker
    # container create command.
    member command : ::Array(::String), "command", required: true

    # The time period in seconds between each health check execution. You
    # may specify between 5 and 300 seconds. The default value is 30
    # seconds. This value applies only when you specify a `command`.
    member interval : ::Int32, "interval"

    # The time period in seconds to wait for a health check to succeed
    # before it is considered a failure. You may specify between 2 and 60
    # seconds. The default value is 5. This value applies only when you
    # specify a `command`.
    member timeout : ::Int32, "timeout"

    # The number of times to retry a failed health check before the
    # container is considered unhealthy. You may specify between 1 and 10
    # retries. The default value is 3. This value applies only when you
    # specify a `command`.
    member retries : ::Int32, "retries"

    # The optional grace period to provide containers time to bootstrap
    # before failed health checks count towards the maximum number of
    # retries. You can specify between 0 and 300 seconds. By default, the
    # `startPeriod` is off. This value applies only when you specify a
    # `command`.
    #
    # **Note:**
    #
    # If a health check succeeds within the `startPeriod`, then the
    # container is considered healthy and any subsequent failures count
    # toward the maximum number of retries.
    member start_period : ::Int32, "startPeriod"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::HealthStatus, HealthStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Hostnames and IP address entries that are added to the `/etc/hosts` file
  # of a container via the `extraHosts` parameter of its
  # [ContainerDefinition](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html).
  class HostEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The hostname to use in the `/etc/hosts` entry.
    member hostname : ::String, "hostname", required: true

    # **Required.**
    # The IP address to use in the `/etc/hosts` entry.
    member ip_address : ::String, "ipAddress", required: true

    define_shape_methods
  end

  # The configuration for a gateway that uses shared Application Load
  # Balancers with host-based routing. Where they apply, the field names and
  # values are kept consistent with the Elastic Load Balancing API.
  class HostSharedAlbConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network configuration for the load balancers that the gateway
    # manages.
    member network_configuration : AWS::ECS::GatewayElbNetworkConfiguration, "networkConfiguration"

    # Specifies whether the load balancers the gateway manages are
    # `internet-facing` or `internal`. The default is `internet-facing`.
    member scheme : (AWS::ECS::GatewayElbScheme | ::String), "scheme", converter: AWS::ECS::Converters::GatewayElbScheme

    # The Amazon Resource Name (ARN) of the WAF web ACL to associate with
    # the load balancers that the gateway manages.
    member web_acl_arn : ::String, "webACLArn"

    # The access log configuration for the load balancers that the gateway
    # manages.
    member access_logs : AWS::ECS::GatewayElbAccessLogConfiguration, "accessLogs"

    # The port that the load balancer listener uses is 443. The gateway
    # supports only HTTPS at port 443.
    member port : ::Int32, "port"

    # The protocol for the load balancer listener is `HTTPS`. No other
    # protocol is supported.
    member protocol : (AWS::ECS::GatewayAlbProtocol | ::String), "protocol", converter: AWS::ECS::Converters::GatewayAlbProtocol

    # The maximum number of Application Load Balancers that the gateway
    # manages. The default is 10.
    member max_alb_count : ::Int32, "maxAlbCount"

    # The desync mitigation mode for the load balancers that the gateway
    # manages, which determines how the load balancers handle requests that
    # might pose a security risk. The default is `defensive`.
    member http_desync : (AWS::ECS::GatewayAlbDesyncMitigationMode | ::String), "httpDesync", converter: AWS::ECS::Converters::GatewayAlbDesyncMitigationMode

    # The rules that route test traffic for progressive deployments. During
    # a progressive deployment, requests whose headers match these rules are
    # routed to the new service revision so that it can be validated before
    # production traffic shifts to it.
    member test_traffic_rules : AWS::ECS::GatewayAlbTestTrafficRules, "testTrafficRules"

    define_shape_methods
  end

  # Details on a container instance bind mount host volume.
  class HostVolumeProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When the `host` parameter is used, specify a `sourcePath` to declare
    # the path on the host container instance that's presented to the
    # container. If this parameter is empty, then the Docker daemon has
    # assigned a host path for you. If the `host` parameter contains a
    # `sourcePath` file location, then the data volume persists at the
    # specified location on the host container instance until you delete it
    # manually. If the `sourcePath` value doesn't exist on the host
    # container instance, the Docker daemon creates it. If the location does
    # exist, the contents of the source path folder are exported.
    #
    # If you're using the Fargate launch type, the `sourcePath` parameter is
    # not supported.
    member source_path : ::String, "sourcePath"

    define_shape_methods
  end

  # **Deprecated since 2023-04-15.** This feature is no longer available.
  #
  # Details on an Elastic Inference accelerator. For more information, see
  # [Working with Amazon Elastic Inference on Amazon
  # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-inference.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class InferenceAccelerator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Elastic Inference accelerator device name. The `deviceName` must
    # also be referenced in a container definition as a
    # [ResourceRequirement](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ResourceRequirement.html).
    member device_name : ::String, "deviceName", required: true

    # **Required.**
    # The Elastic Inference accelerator type to use.
    member device_type : ::String, "deviceType", required: true

    define_shape_methods
  end

  # **Deprecated since 2023-04-15.** This feature is no longer available.
  #
  # Details on an Elastic Inference accelerator task override. This
  # parameter is used to override the Elastic Inference accelerator
  # specified in the task definition. For more information, see [Working
  # with Amazon Elastic Inference on Amazon
  # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-inference.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class InferenceAcceleratorOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Elastic Inference accelerator device name to override for the
    # task. This parameter must match a `deviceName` specified in the task
    # definition.
    member device_name : ::String, "deviceName"

    # The Elastic Inference accelerator type to use.
    member device_type : ::String, "deviceType"

    define_shape_methods
  end

  # The configuration that controls how Amazon ECS optimizes your
  # infrastructure.
  class InfrastructureOptimization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This parameter defines the number of seconds Amazon ECS Managed
    # Instances waits before optimizing EC2 instances that have become idle
    # or underutilized. A longer delay increases the likelihood of placing
    # new tasks on idle or underutilized instances instances, reducing
    # startup time. A shorter delay helps reduce infrastructure costs by
    # optimizing idle or underutilized instances,instances more quickly.
    #
    # Valid values are:
    #
    # - `null` - Uses the default optimization behavior.
    # - `-1` - Disables automatic infrastructure optimization.
    # - A value between `0` and `3600` (inclusive) - Specifies the number of
    #   seconds to wait before optimizing instances.
    member scale_in_after : ::Int32, "scaleInAfter"

    define_shape_methods
  end

  # The entry point into an Express service.
  class IngressPathSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of access to the endpoint for the Express service.
    member access_type : (AWS::ECS::AccessType | ::String), "accessType", converter: AWS::ECS::Converters::AccessType, required: true

    # **Required.**
    # The endpoint for access to the service.
    member endpoint : ::String, "endpoint", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::InstanceGeneration, InstanceGeneration,
    {Current, "current", ""},
    {Previous, "previous", ""},
  )

  # An object representing the result of a container instance health status
  # check.
  class InstanceHealthCheckResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of container instance health status that was verified.
    member type_ : (AWS::ECS::InstanceHealthCheckType | ::String), "type", converter: AWS::ECS::Converters::InstanceHealthCheckType

    # The container instance health status.
    member status : (AWS::ECS::InstanceHealthCheckState | ::String), "status", converter: AWS::ECS::Converters::InstanceHealthCheckState

    # The reason for the container instance health status.
    member status_reason : ::String, "statusReason"

    # The Unix timestamp for when the container instance health status was
    # last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for when the container instance health status last
    # changed.
    member last_status_change : ::Time, "lastStatusChange", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::InstanceHealthCheckState, InstanceHealthCheckState,
    {Ok, "OK", ""},
    {Impaired, "IMPAIRED", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
    {Initializing, "INITIALIZING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::InstanceHealthCheckType, InstanceHealthCheckType,
    {ContainerRuntime, "CONTAINER_RUNTIME", ""},
    {AcceleratedCompute, "ACCELERATED_COMPUTE", ""},
    {Daemon, "DAEMON", ""},
    {AgentConnectivity, "AGENT_CONNECTIVITY", ""},
  )

  # The launch template configuration for Amazon ECS Managed Instances. This
  # defines how Amazon ECS launches Amazon EC2 instances, including the
  # instance profile for your tasks, network and storage configuration,
  # capacity options, and instance requirements for flexible instance type
  # selection.
  class InstanceLaunchTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the instance profile that Amazon ECS
    # applies to Amazon ECS Managed Instances. This instance profile must
    # include the necessary permissions for your tasks to access Amazon Web
    # Services services and resources.
    #
    # For more information, see [Amazon ECS instance profile for Managed
    # Instances](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/managed-instances-instance-profile.html)
    # in the *Amazon ECS Developer Guide*.
    member ec2_instance_profile_arn : ::String, "ec2InstanceProfileArn", required: true

    # **Required.**
    # The network configuration for Amazon ECS Managed Instances. This
    # specifies the subnets and security groups that instances use for
    # network connectivity.
    member network_configuration : AWS::ECS::ManagedInstancesNetworkConfiguration, "networkConfiguration", required: true

    # The storage configuration for Amazon ECS Managed Instances. This
    # defines the data volume properties for the instances.
    member storage_configuration : AWS::ECS::ManagedInstancesStorageConfiguration, "storageConfiguration"

    # The local storage configuration for Amazon ECS Managed Instances. This
    # defines how ECS uses instance store volumes available on the container
    # instance.
    member local_storage_configuration : AWS::ECS::ManagedInstancesLocalStorageConfiguration, "localStorageConfiguration"

    # CloudWatch provides two categories of monitoring: basic monitoring and
    # detailed monitoring. By default, your managed instance is configured
    # for basic monitoring. You can optionally enable detailed monitoring to
    # help you more quickly identify and act on operational issues. You can
    # enable or turn off detailed monitoring at launch or when the managed
    # instance is running or stopped. For more information, see [Detailed
    # monitoring for Amazon ECS Managed
    # Instances](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/detailed-monitoring-managed-instances.html)
    # in the Amazon ECS Developer Guide.
    member monitoring : (AWS::ECS::ManagedInstancesMonitoringOptions | ::String), "monitoring", converter: AWS::ECS::Converters::ManagedInstancesMonitoringOptions

    # The capacity option type. This determines whether Amazon ECS launches
    # On-Demand, Spot or Capacity Reservation Instances for your managed
    # instance capacity provider.
    #
    # Valid values are:
    #
    # - `ON_DEMAND` - Launches standard On-Demand Instances. On-Demand
    #   Instances provide predictable pricing and availability.
    # - `SPOT` - Launches Spot Instances that use spare Amazon EC2 capacity
    #   at reduced cost. Spot Instances can be interrupted by Amazon EC2
    #   with a two-minute notification when the capacity is needed back.
    # - `RESERVED` - Launches Instances using Amazon EC2 Capacity
    #   Reservations. Capacity Reservations allow you to reserve compute
    #   capacity for Amazon EC2 instances in a specific Availability Zone.
    #
    # The default is On-Demand
    #
    # For more information about Amazon EC2 capacity options, see [Instance
    # purchasing
    # options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-purchasing-options.html)
    # in the *Amazon EC2 User Guide*.
    member capacity_option_type : (AWS::ECS::CapacityOptionType | ::String), "capacityOptionType", converter: AWS::ECS::Converters::CapacityOptionType

    # Determines whether tags are propagated to the instance metadata
    # service (IMDS) for Amazon EC2 instances launched by the Managed
    # Instances capacity provider. When enabled, all tags associated with
    # the instance are available through the instance metadata service. When
    # disabled, tags are not propagated to IMDS.
    #
    # Disable this setting if your tags contain characters that are not
    # compatible with IMDS, such as `/`. IMDS requires tag keys to match the
    # pattern `[0-9a-zA-Z\-_+=,.@:]{1,255}`.
    #
    # The default value is `true`.
    #
    # For more information, see [Work with instance tags in instance
    # metadata](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html#work-with-tags-in-IMDS)
    # in the *Amazon EC2 User Guide*.
    member instance_metadata_tags_propagation : ::Bool, "instanceMetadataTagsPropagation"

    # The instance requirements. You can specify:
    #
    # - The instance types
    # - Instance requirements such as vCPU count, memory, network
    #   performance, and accelerator specifications
    #
    # Amazon ECS automatically selects the instances that match the
    # specified criteria.
    member instance_requirements : AWS::ECS::InstanceRequirementsRequest, "instanceRequirements"

    # Determines whether to enable FIPS 140-2 validated cryptographic
    # modules on EC2 instances launched by the capacity provider. If `true`,
    # instances use FIPS-compliant cryptographic algorithms and modules for
    # enhanced security compliance. If `false`, instances use standard
    # cryptographic implementations.
    #
    # If not specified, instances are launched with FIPS enabled in Amazon
    # Web Services GovCloud (US) regions and FIPS disabled in other regions.
    member fips_enabled : ::Bool, "fipsEnabled"

    # Capacity reservation specifications. You can specify:
    #
    # - Capacity reservation preference
    # - Reservation resource group to be used for targeted capacity
    #   reservations
    #
    # Amazon ECS will launch instances according to the specified criteria.
    member capacity_reservations : AWS::ECS::CapacityReservationRequest, "capacityReservations"

    # Specifies whether instances that this capacity provider launches have
    # [Nitro
    # Sandbox](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html)
    # enabled. Enable this setting to run tasks that use the
    # `ISOLATED_SANDBOX` or `CONFIDENTIAL_SANDBOX` isolation mode.
    #
    # When you enable this setting, the capacity provider must include at
    # least one instance type that supports Nitro Sandbox. You can't enable
    # this setting together with local storage (the `useLocalStorage`
    # setting in `localStorageConfiguration`).
    #
    # The default value is `false`.
    #
    # For more information, see [Isolated and confidential
    # tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/isolated-confidential-tasks.html)
    # in *Amazon Elastic Container Service Developer Guide*.
    member nitro_enclaves_enabled : ::Bool, "nitroEnclavesEnabled"

    define_shape_methods
  end

  # The updated launch template configuration for Amazon ECS Managed
  # Instances. You can modify the instance profile, network configuration,
  # storage settings, and instance requirements. Changes apply to new
  # instances launched after the update.
  #
  # For more information, see [Store instance launch parameters in Amazon
  # EC2 launch
  # templates](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-templates.html)
  # in the *Amazon EC2 User Guide*.
  class InstanceLaunchTemplateUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated Amazon Resource Name (ARN) of the instance profile. The
    # new instance profile must have the necessary permissions for your
    # tasks.
    #
    # For more information, see [Amazon ECS instance profile for Managed
    # Instances](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/managed-instances-instance-profile.html)
    # in the *Amazon ECS Developer Guide*.
    member ec2_instance_profile_arn : ::String, "ec2InstanceProfileArn"

    # The updated network configuration for Amazon ECS Managed Instances.
    # Changes to subnets and security groups affect new instances launched
    # after the update.
    member network_configuration : AWS::ECS::ManagedInstancesNetworkConfiguration, "networkConfiguration"

    # The updated storage configuration for Amazon ECS Managed Instances.
    # Changes to storage settings apply to new instances launched after the
    # update.
    member storage_configuration : AWS::ECS::ManagedInstancesStorageConfiguration, "storageConfiguration"

    # Determines whether tags are propagated to the instance metadata
    # service (IMDS) for Amazon EC2 instances launched by the Managed
    # Instances capacity provider. When enabled, all tags associated with
    # the instance are available through the instance metadata service. When
    # disabled, tags are not propagated to IMDS.
    #
    # Disable this setting if your tags contain characters that are not
    # compatible with IMDS, such as `/`. IMDS requires tag keys to match the
    # pattern `[0-9a-zA-Z\-_+=,.@:]{1,255}`.
    #
    # The default value is `true`.
    #
    # For more information, see [Work with instance tags in instance
    # metadata](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html#work-with-tags-in-IMDS)
    # in the *Amazon EC2 User Guide*.
    member instance_metadata_tags_propagation : ::Bool, "instanceMetadataTagsPropagation"

    # The updated local storage configuration for Amazon ECS Managed
    # Instances. Changes to local storage settings apply to new instances
    # launched after the update.
    member local_storage_configuration : AWS::ECS::ManagedInstancesLocalStorageConfiguration, "localStorageConfiguration"

    # CloudWatch provides two categories of monitoring: basic monitoring and
    # detailed monitoring. By default, your managed instance is configured
    # for basic monitoring. You can optionally enable detailed monitoring to
    # help you more quickly identify and act on operational issues. You can
    # enable or turn off detailed monitoring at launch or when the managed
    # instance is running or stopped. For more information, see [Detailed
    # monitoring for Amazon ECS Managed
    # Instances](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/detailed-monitoring-managed-instances.html)
    # in the Amazon ECS Developer Guide.
    member monitoring : (AWS::ECS::ManagedInstancesMonitoringOptions | ::String), "monitoring", converter: AWS::ECS::Converters::ManagedInstancesMonitoringOptions

    # The updated instance requirements for attribute-based instance type
    # selection. Changes to instance requirements affect which instance
    # types Amazon ECS selects for new instances.
    member instance_requirements : AWS::ECS::InstanceRequirementsRequest, "instanceRequirements"

    # The updated capacity reservations specifications for Amazon ECS
    # Managed Instances. Changes to capacity reservations settings apply to
    # new instances launched after the update.
    member capacity_reservations : AWS::ECS::CapacityReservationRequest, "capacityReservations"

    define_shape_methods
  end

  # The instance requirements for attribute-based instance type selection.
  # Instead of specifying exact instance types, you define requirements such
  # as vCPU count, memory size, network performance, and accelerator
  # specifications. Amazon ECS automatically selects Amazon EC2 instance
  # types that match these requirements, providing flexibility and helping
  # to mitigate capacity constraints.
  class InstanceRequirementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum and maximum number of vCPUs for the instance types. Amazon
    # ECS selects instance types that have vCPU counts within this range.
    member v_cpu_count : AWS::ECS::VCpuCountRangeRequest, "vCpuCount", required: true

    # **Required.**
    # The minimum and maximum amount of memory in mebibytes (MiB) for the
    # instance types. Amazon ECS selects instance types that have memory
    # within this range.
    member memory_mi_b : AWS::ECS::MemoryMiBRequest, "memoryMiB", required: true

    # The CPU manufacturers to include or exclude. You can specify `intel`,
    # `amd`, or `amazon-web-services` to control which CPU types are used
    # for your workloads.
    member cpu_manufacturers : ::Array((AWS::ECS::CpuManufacturer | ::String)), "cpuManufacturers", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::CpuManufacturer)

    # The minimum and maximum amount of memory per vCPU in gibibytes (GiB).
    # This helps ensure that instance types have the appropriate
    # memory-to-CPU ratio for your workloads.
    member memory_gi_b_per_v_cpu : AWS::ECS::MemoryGiBPerVCpuRequest, "memoryGiBPerVCpu"

    # The instance types to exclude from selection. Use this to prevent
    # Amazon ECS from selecting specific instance types that may not be
    # suitable for your workloads.
    member excluded_instance_types : ::Array(::String), "excludedInstanceTypes"

    # The instance generations to include. You can specify `current` to use
    # the latest generation instances, or `previous` to include previous
    # generation instances for cost optimization.
    member instance_generations : ::Array((AWS::ECS::InstanceGeneration | ::String)), "instanceGenerations", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::InstanceGeneration)

    # The maximum price for Spot instances as a percentage over the lowest
    # priced On-Demand instance. This helps control Spot instance costs
    # while maintaining access to capacity.
    member spot_max_price_percentage_over_lowest_price : ::Int32, "spotMaxPricePercentageOverLowestPrice"

    # The price protection threshold for On-Demand Instances, as a
    # percentage higher than an identified On-Demand price. The identified
    # On-Demand price is the price of the lowest priced current generation
    # C, M, or R instance type with your specified attributes. If no current
    # generation C, M, or R instance type matches your attributes, then the
    # identified price is from either the lowest priced current generation
    # instance types or, failing that, the lowest priced previous generation
    # instance types that match your attributes. When Amazon ECS selects
    # instance types with your attributes, we will exclude instance types
    # whose price exceeds your specified threshold.
    member on_demand_max_price_percentage_over_lowest_price : ::Int32, "onDemandMaxPricePercentageOverLowestPrice"

    # Indicates whether to include bare metal instance types. Set to
    # `included` to allow bare metal instances, `excluded` to exclude them,
    # or `required` to use only bare metal instances.
    member bare_metal : (AWS::ECS::BareMetal | ::String), "bareMetal", converter: AWS::ECS::Converters::BareMetal

    # Indicates whether to include burstable performance instance types (T2,
    # T3, T3a, T4g). Set to `included` to allow burstable instances,
    # `excluded` to exclude them, or `required` to use only burstable
    # instances.
    member burstable_performance : (AWS::ECS::BurstablePerformance | ::String), "burstablePerformance", converter: AWS::ECS::Converters::BurstablePerformance

    # Indicates whether the instance types must support hibernation. When
    # set to `true`, only instance types that support hibernation are
    # selected.
    member require_hibernate_support : ::Bool, "requireHibernateSupport"

    # The minimum and maximum number of network interfaces for the instance
    # types. This is useful for workloads that require multiple network
    # interfaces.
    member network_interface_count : AWS::ECS::NetworkInterfaceCountRequest, "networkInterfaceCount"

    # Indicates whether to include instance types with local storage. Set to
    # `included` to allow local storage, `excluded` to exclude it, or
    # `required` to use only instances with local storage.
    member local_storage : (AWS::ECS::LocalStorage | ::String), "localStorage", converter: AWS::ECS::Converters::LocalStorage

    # The local storage types to include. You can specify `hdd` for hard
    # disk drives, `ssd` for solid state drives, or both.
    member local_storage_types : ::Array((AWS::ECS::LocalStorageType | ::String)), "localStorageTypes", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::LocalStorageType)

    # The minimum and maximum total local storage in gigabytes (GB) for
    # instance types with local storage.
    member total_local_storage_gb : AWS::ECS::TotalLocalStorageGBRequest, "totalLocalStorageGB"

    # The minimum and maximum baseline Amazon EBS bandwidth in megabits per
    # second (Mbps). This is important for workloads with high storage I/O
    # requirements.
    member baseline_ebs_bandwidth_mbps : AWS::ECS::BaselineEbsBandwidthMbpsRequest, "baselineEbsBandwidthMbps"

    # The accelerator types to include. You can specify `gpu` for graphics
    # processing units, `fpga` for field programmable gate arrays, or
    # `inference` for machine learning inference accelerators.
    member accelerator_types : ::Array((AWS::ECS::AcceleratorType | ::String)), "acceleratorTypes", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::AcceleratorType)

    # The minimum and maximum number of accelerators for the instance types.
    # This is used when you need instances with specific numbers of GPUs or
    # other accelerators.
    member accelerator_count : AWS::ECS::AcceleratorCountRequest, "acceleratorCount"

    # The accelerator manufacturers to include. You can specify `nvidia`,
    # `amd`, `amazon-web-services`, or `xilinx` depending on your
    # accelerator requirements.
    member accelerator_manufacturers : ::Array((AWS::ECS::AcceleratorManufacturer | ::String)), "acceleratorManufacturers", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::AcceleratorManufacturer)

    # The specific accelerator names to include. For example, you can
    # specify `a100`, `v100`, `k80`, or other specific accelerator models.
    member accelerator_names : ::Array((AWS::ECS::AcceleratorName | ::String)), "acceleratorNames", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::AcceleratorName)

    # The minimum and maximum total accelerator memory in mebibytes (MiB).
    # This is important for GPU workloads that require specific amounts of
    # video memory.
    member accelerator_total_memory_mi_b : AWS::ECS::AcceleratorTotalMemoryMiBRequest, "acceleratorTotalMemoryMiB"

    # The minimum and maximum network bandwidth in gigabits per second
    # (Gbps). This is crucial for network-intensive workloads that require
    # high throughput.
    member network_bandwidth_gbps : AWS::ECS::NetworkBandwidthGbpsRequest, "networkBandwidthGbps"

    # The instance types to include in the selection. When specified, Amazon
    # ECS only considers these instance types, subject to the other
    # requirements specified.
    member allowed_instance_types : ::Array(::String), "allowedInstanceTypes"

    # The maximum price for Spot instances as a percentage of the optimal
    # On-Demand price. This provides more precise cost control for Spot
    # instance selection.
    member max_spot_price_as_percentage_of_optimal_on_demand_price : ::Int32, "maxSpotPriceAsPercentageOfOptimalOnDemandPrice"

    define_shape_methods
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter isn't valid. Review the available parameters for
  # the API request.
  #
  # For more information about service event errors, see [Amazon ECS service
  # event
  # messages](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-event-messages-list.html).
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::IpcMode, IpcMode,
    {Host, "host", ""},
    {Task, "task", ""},
    {None, "none", ""},
  )

  # The isolation mode determines how a task is isolated from other tasks on
  # the same Amazon EC2 instance.
  ::AWS::Core.define_aws_enum(::AWS::ECS::IsolationMode, IsolationMode,
    {Shared, "SHARED", "The task shares the underlying Amazon EC2 instance with other tasks. This\nis the default isolation mode."},
    {IsolatedSandbox, "ISOLATED_SANDBOX", "The task runs in its own [Nitro\nSandbox](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html),\nwhich is a lightweight virtual machine that is isolated by the Amazon Web\nServices Nitro System. Each task's sandbox is isolated from every other\ntask's sandbox on the same Amazon EC2 instance. For more information, see\n[Isolated and confidential\ntasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/isolated-confidential-tasks.html)\nin *Amazon Elastic Container Service Developer Guide*."},
    {ConfidentialSandbox, "CONFIDENTIAL_SANDBOX", "The task runs in its own [Nitro\nSandbox](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html),\nwhich is a lightweight virtual machine that is isolated by the Amazon Web\nServices Nitro System, with cryptographic attestation. The host can't\naccess the sandbox's memory or storage. For more information, see\n[Isolated and confidential\ntasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/isolated-confidential-tasks.html)\nin *Amazon Elastic Container Service Developer Guide*."},
  )

  # The Linux capabilities to add or remove from the default Docker
  # configuration for a container defined in the task definition. For more
  # detailed information about these Linux capabilities, see the
  # [capabilities(7)](http://man7.org/linux/man-pages/man7/capabilities.7.html)
  # Linux manual page.
  #
  # The following describes how Docker processes the Linux capabilities
  # specified in the `add` and `drop` request parameters. For information
  # about the latest behavior, see [Docker Compose: order of cap_drop and
  # cap_add](https://forums.docker.com/t/docker-compose-order-of-cap-drop-and-cap-add/97136/1)
  # in the Docker Community Forum.
  #
  # - When the container is a privleged container, the container
  #   capabilities are all of the default Docker capabilities. The
  #   capabilities specified in the `add` request parameter, and the `drop`
  #   request parameter are ignored.
  # - When the `add` request parameter is set to ALL, the container
  #   capabilities are all of the default Docker capabilities, excluding
  #   those specified in the `drop` request parameter.
  # - When the `drop` request parameter is set to ALL, the container
  #   capabilities are the capabilities specified in the `add` request
  #   parameter.
  # - When the `add` request parameter and the `drop` request parameter are
  #   both empty, the capabilities the container capabilities are all of the
  #   default Docker capabilities.
  # - The default is to first drop the capabilities specified in the `drop`
  #   request parameter, and then add the capabilities specified in the
  #   `add` request parameter.
  class KernelCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Linux capabilities for the container that have been added to the
    # default configuration provided by Docker. This parameter maps to
    # `CapAdd` in the docker container create command and the `--cap-add`
    # option to docker run.
    #
    # **Note:**
    #
    # Tasks launched on Fargate only support adding the `SYS_PTRACE` kernel
    # capability.
    #
    # Valid values: `"ALL" | "AUDIT_CONTROL" | "AUDIT_WRITE" |
    # "BLOCK_SUSPEND" | "CHOWN" | "DAC_OVERRIDE" | "DAC_READ_SEARCH" |
    # "FOWNER" | "FSETID" | "IPC_LOCK" | "IPC_OWNER" | "KILL" | "LEASE" |
    # "LINUX_IMMUTABLE" | "MAC_ADMIN" | "MAC_OVERRIDE" | "MKNOD" |
    # "NET_ADMIN" | "NET_BIND_SERVICE" | "NET_BROADCAST" | "NET_RAW" |
    # "SETFCAP" | "SETGID" | "SETPCAP" | "SETUID" | "SYS_ADMIN" | "SYS_BOOT"
    # | "SYS_CHROOT" | "SYS_MODULE" | "SYS_NICE" | "SYS_PACCT" |
    # "SYS_PTRACE" | "SYS_RAWIO" | "SYS_RESOURCE" | "SYS_TIME" |
    # "SYS_TTY_CONFIG" | "SYSLOG" | "WAKE_ALARM"`
    member add : ::Array(::String), "add"

    # The Linux capabilities for the container that have been removed from
    # the default configuration provided by Docker. This parameter maps to
    # `CapDrop` in the docker container create command and the `--cap-drop`
    # option to docker run.
    #
    # Valid values: `"ALL" | "AUDIT_CONTROL" | "AUDIT_WRITE" |
    # "BLOCK_SUSPEND" | "CHOWN" | "DAC_OVERRIDE" | "DAC_READ_SEARCH" |
    # "FOWNER" | "FSETID" | "IPC_LOCK" | "IPC_OWNER" | "KILL" | "LEASE" |
    # "LINUX_IMMUTABLE" | "MAC_ADMIN" | "MAC_OVERRIDE" | "MKNOD" |
    # "NET_ADMIN" | "NET_BIND_SERVICE" | "NET_BROADCAST" | "NET_RAW" |
    # "SETFCAP" | "SETGID" | "SETPCAP" | "SETUID" | "SYS_ADMIN" | "SYS_BOOT"
    # | "SYS_CHROOT" | "SYS_MODULE" | "SYS_NICE" | "SYS_PACCT" |
    # "SYS_PTRACE" | "SYS_RAWIO" | "SYS_RESOURCE" | "SYS_TIME" |
    # "SYS_TTY_CONFIG" | "SYSLOG" | "WAKE_ALARM"`
    member drop : ::Array(::String), "drop"

    define_shape_methods
  end

  # A key-value pair object.
  class KeyValuePair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the key-value pair. For environment variables, this is the
    # name of the environment variable.
    member name : ::String, "name"

    # The value of the key-value pair. For environment variables, this is
    # the value of the environment variable.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::LaunchType, LaunchType,
    {Ec2, "EC2", ""},
    {Fargate, "FARGATE", ""},
    {External, "EXTERNAL", ""},
    {ManagedInstances, "MANAGED_INSTANCES", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The limit for the resource was exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for linear deployment strategy that shifts production
  # traffic in equal percentage increments with configurable wait times
  # between each step until 100% of traffic is shifted to the new service
  # revision. This is only valid when you run `CreateService` or
  # `UpdateService` with `deploymentController` set to `ECS` and a
  # `deploymentConfiguration` with a strategy set to `LINEAR`.
  class LinearConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percentage of production traffic to shift in each step during a
    # linear deployment. Valid values are multiples of 0.1 from 3.0 to
    # 100.0. The default value is 10.0.
    member step_percent : ::Float64, "stepPercent", converter: AWS::JSON::Float64Converter

    # The amount of time in minutes to wait between each traffic shifting
    # step during a linear deployment. Valid values are 0 to 1440 minutes
    # (24 hours). The default value is 6. This bake time is not applied
    # after reaching 100 percent traffic.
    member step_bake_time_in_minutes : ::Int32, "stepBakeTimeInMinutes"

    define_shape_methods
  end

  # The Linux-specific options that are applied to the container, such as
  # Linux
  # [KernelCapabilities](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_KernelCapabilities.html).
  class LinuxParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Linux capabilities for the container that are added to or dropped
    # from the default configuration provided by Docker.
    #
    # **Note:**
    #
    # For tasks that use the Fargate launch type, `capabilities` is
    # supported for all platform versions but the `add` parameter is only
    # supported if using platform version 1.4.0 or later.
    member capabilities : AWS::ECS::KernelCapabilities, "capabilities"

    # Any host devices to expose to the container. This parameter maps to
    # `Devices` in the docker container create command and the `--device`
    # option to docker run.
    #
    # **Note:**
    #
    # If you're using tasks that use the Fargate launch type, the `devices`
    # parameter isn't supported.
    member devices : ::Array(AWS::ECS::Device), "devices"

    # Run an `init` process inside the container that forwards signals and
    # reaps processes. This parameter maps to the `--init` option to docker
    # run. This parameter requires version 1.25 of the Docker Remote API or
    # greater on your container instance. To check the Docker Remote API
    # version on your container instance, log in to your container instance
    # and run the following command: `sudo docker version --format
    # '{{.Server.APIVersion}}'`
    member init_process_enabled : ::Bool, "initProcessEnabled"

    # The value for the size (in MiB) of the `/dev/shm` volume. This
    # parameter maps to the `--shm-size` option to docker run.
    #
    # **Note:**
    #
    # If you are using tasks that use the Fargate launch type, the
    # `sharedMemorySize` parameter is not supported.
    member shared_memory_size : ::Int32, "sharedMemorySize"

    # The container path, mount options, and size (in MiB) of the tmpfs
    # mount. This parameter maps to the `--tmpfs` option to docker run.
    member tmpfs : ::Array(AWS::ECS::Tmpfs), "tmpfs"

    # The total amount of swap memory (in MiB) a container can use. This
    # parameter will be translated to the `--memory-swap` option to docker
    # run where the value would be the sum of the container memory plus the
    # `maxSwap` value.
    #
    # If a `maxSwap` value of `0` is specified, the container will not use
    # swap. Accepted values are `0` or any positive integer. If the
    # `maxSwap` parameter is omitted, the container will use the swap
    # configuration for the container instance it is running on. A `maxSwap`
    # value must be set for the `swappiness` parameter to be used.
    #
    # **Note:**
    #
    # If you're using tasks that use the Fargate launch type, the `maxSwap`
    # parameter isn't supported.
    #
    # If you're using tasks on Amazon Linux 2023 the `swappiness` parameter
    # isn't supported.
    member max_swap : ::Int32, "maxSwap"

    # This allows you to tune a container's memory swappiness behavior. A
    # `swappiness` value of `0` will cause swapping to not happen unless
    # absolutely necessary. A `swappiness` value of `100` will cause pages
    # to be swapped very aggressively. Accepted values are whole numbers
    # between `0` and `100`. If the `swappiness` parameter is not specified,
    # a default value of `60` is used. If a value is not specified for
    # `maxSwap` then this parameter is ignored. This parameter maps to the
    # `--memory-swappiness` option to docker run.
    #
    # **Note:**
    #
    # If you're using tasks that use the Fargate launch type, the
    # `swappiness` parameter isn't supported.
    #
    # If you're using tasks on Amazon Linux 2023 the `swappiness` parameter
    # isn't supported.
    member swappiness : ::Int32, "swappiness"

    define_shape_methods
  end

  class ListAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the account setting you want to list the settings for.
    member name : (AWS::ECS::SettingName | ::String), "name", converter: AWS::ECS::Converters::SettingName

    # The value of the account settings to filter results with. You must
    # also specify an account setting name to use this parameter.
    member value : ::String, "value"

    # The ARN of the principal, which can be a user, role, or the root user.
    # If this field is omitted, the account settings are listed only for the
    # authenticated user.
    #
    # In order to use this parameter, you must be the root user, or the
    # principal.
    #
    # **Note:**
    #
    # Federated users assume the account setting of the root user and can't
    # have explicit account settings set for them.
    member principal_arn : ::String, "principalArn"

    # Determines whether to return the effective settings. If `true`, the
    # account settings for the root user or the default setting for the
    # `principalArn` are returned. If `false`, the account settings for the
    # `principalArn` are returned if they're set. Otherwise, no account
    # settings are returned.
    member effective_settings : ::Bool, "effectiveSettings"

    # The `nextToken` value returned from a `ListAccountSettings` request
    # indicating that more results are available to fulfill the request and
    # further calls will be needed. If `maxResults` was provided, it's
    # possible the number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of account setting results returned by
    # `ListAccountSettings` in paginated output. When this parameter is
    # used, `ListAccountSettings` only returns `maxResults` results in a
    # single page along with a `nextToken` response element. The remaining
    # results of the initial request can be seen by sending another
    # `ListAccountSettings` request with the returned `nextToken` value.
    # This value can be between 1 and 10. If this parameter isn't used, then
    # `ListAccountSettings` returns up to 10 results and a `nextToken` value
    # if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account settings for the resource.
    member settings : ::Array(AWS::ECS::Setting), "settings"

    # The `nextToken` value to include in a future `ListAccountSettings`
    # request. When the results of a `ListAccountSettings` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster to
    # list attributes. If you do not specify a cluster, the default cluster
    # is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # The type of the target to list attributes with.
    member target_type : (AWS::ECS::TargetType | ::String), "targetType", converter: AWS::ECS::Converters::TargetType, required: true

    # The name of the attribute to filter the results with.
    member attribute_name : ::String, "attributeName"

    # The value of the attribute to filter results with. You must also
    # specify an attribute name to use this parameter.
    member attribute_value : ::String, "attributeValue"

    # The `nextToken` value returned from a `ListAttributes` request
    # indicating that more results are available to fulfill the request and
    # further calls are needed. If `maxResults` was provided, it's possible
    # the number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of cluster results that `ListAttributes` returned
    # in paginated output. When this parameter is used, `ListAttributes`
    # only returns `maxResults` results in a single page along with a
    # `nextToken` response element. The remaining results of the initial
    # request can be seen by sending another `ListAttributes` request with
    # the returned `nextToken` value. This value can be between 1 and 100.
    # If this parameter isn't used, then `ListAttributes` returns up to 100
    # results and a `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of attribute objects that meet the criteria of the request.
    member attributes : ::Array(AWS::ECS::Attribute), "attributes"

    # The `nextToken` value to include in a future `ListAttributes` request.
    # When the results of a `ListAttributes` request exceed `maxResults`,
    # this value can be used to retrieve the next page of results. This
    # value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `nextToken` value returned from a `ListClusters` request
    # indicating that more results are available to fulfill the request and
    # further calls are needed. If `maxResults` was provided, it's possible
    # the number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of cluster results that `ListClusters` returned in
    # paginated output. When this parameter is used, `ListClusters` only
    # returns `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `ListClusters` request with the returned
    # `nextToken` value. This value can be between 1 and 100. If this
    # parameter isn't used, then `ListClusters` returns up to 100 results
    # and a `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of full Amazon Resource Name (ARN) entries for each cluster
    # that's associated with your account.
    member cluster_arns : ::Array(::String), "clusterArns"

    # The `nextToken` value to include in a future `ListClusters` request.
    # When the results of a `ListClusters` request exceed `maxResults`, this
    # value can be used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContainerInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the container instances to list. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # You can filter the results of a `ListContainerInstances` operation
    # with cluster query language statements. For more information, see
    # [Cluster Query
    # Language](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cluster-query-language.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member filter : ::String, "filter"

    # The `nextToken` value returned from a `ListContainerInstances` request
    # indicating that more results are available to fulfill the request and
    # further calls are needed. If `maxResults` was provided, it's possible
    # the number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of container instance results that
    # `ListContainerInstances` returned in paginated output. When this
    # parameter is used, `ListContainerInstances` only returns `maxResults`
    # results in a single page along with a `nextToken` response element.
    # The remaining results of the initial request can be seen by sending
    # another `ListContainerInstances` request with the returned `nextToken`
    # value. This value can be between 1 and 100. If this parameter isn't
    # used, then `ListContainerInstances` returns up to 100 results and a
    # `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    # Filters the container instances by status. For example, if you specify
    # the `DRAINING` status, the results include only container instances
    # that have been set to `DRAINING` using
    # [UpdateContainerInstancesState](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateContainerInstancesState.html).
    # If you don't specify this parameter, the The default is to include
    # container instances set to all states other than `INACTIVE`.
    member status : (AWS::ECS::ContainerInstanceStatus | ::String), "status", converter: AWS::ECS::Converters::ContainerInstanceStatus

    define_shape_methods
  end

  class ListContainerInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of container instances with full ARN entries for each
    # container instance associated with the specified cluster.
    member container_instance_arns : ::Array(::String), "containerInstanceArns"

    # The `nextToken` value to include in a future `ListContainerInstances`
    # request. When the results of a `ListContainerInstances` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDaemonDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the daemon to list deployments for.
    member daemon_arn : ::String, "daemonArn", required: true

    # An optional filter to narrow the `ListDaemonDeployments` results by
    # deployment status. If you don't specify a status, all deployments are
    # returned.
    member status : ::Array((AWS::ECS::DaemonDeploymentStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::DaemonDeploymentStatus)

    # An optional filter to narrow the `ListDaemonDeployments` results by
    # creation time. If you don't specify a time range, all deployments are
    # returned.
    member created_at : AWS::ECS::CreatedAt, "createdAt"

    # The maximum number of daemon deployment results that
    # `ListDaemonDeployments` returned in paginated output. When this
    # parameter is used, `ListDaemonDeployments` only returns `maxResults`
    # results in a single page along with a `nextToken` response element.
    # The remaining results of the initial request can be seen by sending
    # another `ListDaemonDeployments` request with the returned `nextToken`
    # value. This value can be between 1 and 100. If this parameter isn't
    # used, then `ListDaemonDeployments` returns up to 20 results and a
    # `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a `ListDaemonDeployments` request
    # indicating that more results are available to fulfill the request and
    # further calls will be needed. If `maxResults` was provided, it's
    # possible for the number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDaemonDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `nextToken` value to include in a future `ListDaemonDeployments`
    # request. When the results of a `ListDaemonDeployments` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results.
    member next_token : ::String, "nextToken"

    # The list of daemon deployment summaries.
    member daemon_deployments : ::Array(AWS::ECS::DaemonDeploymentSummary), "daemonDeployments"

    define_shape_methods
  end

  class ListDaemonTaskDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full family name to filter the `ListDaemonTaskDefinitions` results
    # with. Specifying a `familyPrefix` limits the listed daemon task
    # definitions to daemon task definition families that start with the
    # `familyPrefix` string.
    member family_prefix : ::String, "familyPrefix"

    # The exact name of the daemon task definition family to filter results
    # with.
    member family : ::String, "family"

    # The revision filter to apply. Specify `LAST_REGISTERED` to return only
    # the last registered revision for each daemon task definition family.
    member revision : (AWS::ECS::DaemonTaskDefinitionRevisionFilter | ::String), "revision", converter: AWS::ECS::Converters::DaemonTaskDefinitionRevisionFilter

    # The daemon task definition status to filter the
    # `ListDaemonTaskDefinitions` results with. By default, only `ACTIVE`
    # daemon task definitions are listed. If you set this parameter to
    # `DELETE_IN_PROGRESS`, only daemon task definitions that are in the
    # process of being deleted are listed. If you set this parameter to
    # `ALL`, all daemon task definitions are listed regardless of status.
    member status : (AWS::ECS::DaemonTaskDefinitionStatusFilter | ::String), "status", converter: AWS::ECS::Converters::DaemonTaskDefinitionStatusFilter

    # The order to sort the results. Valid values are `ASC` and `DESC`. By
    # default (`ASC`), daemon task definitions are listed in ascending order
    # by family name and revision number.
    member sort : (AWS::ECS::SortOrder | ::String), "sort", converter: AWS::ECS::Converters::SortOrder

    # The `nextToken` value returned from a `ListDaemonTaskDefinitions`
    # request indicating that more results are available to fulfill the
    # request and further calls will be needed. If `maxResults` was
    # provided, it's possible for the number of results to be fewer than
    # `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of daemon task definition results that
    # `ListDaemonTaskDefinitions` returned in paginated output. When this
    # parameter is used, `ListDaemonTaskDefinitions` only returns
    # `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `ListDaemonTaskDefinitions` request with the
    # returned `nextToken` value. This value can be between 1 and 100. If
    # this parameter isn't used, then `ListDaemonTaskDefinitions` returns up
    # to 100 results and a `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDaemonTaskDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of daemon task definition summaries.
    member daemon_task_definitions : ::Array(AWS::ECS::DaemonTaskDefinitionSummary), "daemonTaskDefinitions"

    # The `nextToken` value to include in a future
    # `ListDaemonTaskDefinitions` request. When the results of a
    # `ListDaemonTaskDefinitions` request exceed `maxResults`, this value
    # can be used to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDaemonsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster to filter daemons by. If
    # you do not specify a cluster, the default cluster is assumed.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Names (ARNs) of the capacity providers to filter
    # daemons by. Only daemons associated with the specified capacity
    # providers are returned.
    member capacity_provider_arns : ::Array(::String), "capacityProviderArns"

    # The maximum number of daemon results that `ListDaemons` returned in
    # paginated output. When this parameter is used, `ListDaemons` only
    # returns `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `ListDaemons` request with the returned
    # `nextToken` value. This value can be between 1 and 100. If this
    # parameter isn't used, then `ListDaemons` returns up to 100 results and
    # a `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a `ListDaemons` request indicating
    # that more results are available to fulfill the request and further
    # calls will be needed. If `maxResults` was provided, it's possible for
    # the number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDaemonsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of daemon summaries.
    member daemon_summaries_list : ::Array(AWS::ECS::DaemonSummary), "daemonSummariesList"

    # The `nextToken` value to include in a future `ListDaemons` request.
    # When the results of a `ListDaemons` request exceed `maxResults`, this
    # value can be used to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewayClusterAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or Amazon Resource Name (ARN) of a gateway to filter the
    # results by.
    member gateway : ::String, "gateway"

    # The name or Amazon Resource Name (ARN) of a cluster to filter the
    # results by.
    member cluster : ::String, "cluster"

    # The association status to filter the results by.
    member status : ::Array((AWS::ECS::GatewayClusterAssociationStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::GatewayClusterAssociationStatus)

    # The maximum number of results that the operation returns in a single
    # page. The default is 100.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewayClusterAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The gateway-cluster associations that match the request.
    member gateway_cluster_associations : ::Array(AWS::ECS::GatewayClusterAssociationSummary), "gatewayClusterAssociations"

    # The `nextToken` value to include in a future request to retrieve the
    # next page of results. This value is `null` when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewayRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or Amazon Resource Name (ARN) of a gateway to filter the
    # results by.
    member gateway : ::String, "gateway"

    # The name or Amazon Resource Name (ARN) of a cluster to filter the
    # results by.
    member cluster : ::String, "cluster"

    # The name or Amazon Resource Name (ARN) of a service to filter the
    # results by. Because services can span clusters, a service name isn't
    # necessarily unique and can match multiple services.
    member service : ::String, "service"

    # The name of a task definition container port to filter the results by.
    member service_container_port_name : ::String, "serviceContainerPortName"

    # The gateway route status to filter the results by.
    member status : ::Array((AWS::ECS::GatewayRouteStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::GatewayRouteStatus)

    # The maximum number of results that the operation returns in a single
    # page. The default is 100.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewayRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The gateway routes that match the request.
    member gateway_routes : ::Array(AWS::ECS::GatewayRouteSummary), "gatewayRoutes"

    # The `nextToken` value to include in a future request to retrieve the
    # next page of results. This value is `null` when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The gateway names to filter the results by. You can specify up to 10
    # names.
    member names : ::Array(::String), "names"

    # The gateway statuses to filter the results by.
    member status : ::Array((AWS::ECS::GatewayStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::GatewayStatus)

    # The maximum number of gateway results that `ListGateways` returns in a
    # single page. The default is 100.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated
    # `ListGateways` request where `maxResults` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of gateways that match the request.
    member gateways : ::Array(AWS::ECS::GatewaySummary), "gateways"

    # The `nextToken` value to include in a future `ListGateways` request.
    # When the results of a `ListGateways` request exceed `maxResults`, this
    # value can be used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the service
    member service : ::String, "service", required: true

    # The cluster that hosts the service. This can either be the cluster
    # name or ARN. Starting April 15, 2023, Amazon Web Services will not
    # onboard new customers to Amazon Elastic Inference (EI), and will help
    # current customers migrate their workloads to options that offer better
    # price and performance. If you don't specify a cluster, `default` is
    # used.
    member cluster : ::String, "cluster"

    # An optional filter you can use to narrow the results. If you do not
    # specify a status, then all status values are included in the result.
    member status : ::Array((AWS::ECS::ServiceDeploymentStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::ServiceDeploymentStatus)

    # An optional filter you can use to narrow the results by the service
    # creation date. If you do not specify a value, the result includes all
    # services created before the current time. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member created_at : AWS::ECS::CreatedAt, "createdAt"

    # The `nextToken` value returned from a `ListServiceDeployments` request
    # indicating that more results are available to fulfill the request and
    # further calls are needed. If you provided `maxResults`, it's possible
    # the number of results is fewer than `maxResults`.
    member next_token : ::String, "nextToken"

    # The maximum number of service deployment results that
    # `ListServiceDeployments` returned in paginated output. When this
    # parameter is used, `ListServiceDeployments` only returns `maxResults`
    # results in a single page along with a `nextToken` response element.
    # The remaining results of the initial request can be seen by sending
    # another `ListServiceDeployments` request with the returned `nextToken`
    # value. This value can be between 1 and 100. If this parameter isn't
    # used, then `ListServiceDeployments` returns up to 20 results and a
    # `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListServiceDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An overview of the service deployment, including the following
    # properties:
    #
    # - The ARN of the service deployment.
    # - The ARN of the service being deployed.
    # - The ARN of the cluster that hosts the service in the service
    #   deployment.
    # - The time that the service deployment started.
    # - The time that the service deployment completed.
    # - The service deployment status.
    # - Information about why the service deployment is in the current
    #   state.
    # - The ARN of the service revision that is being deployed.
    member service_deployments : ::Array(AWS::ECS::ServiceDeploymentBrief), "serviceDeployments"

    # The `nextToken` value to include in a future `ListServiceDeployments`
    # request. When the results of a `ListServiceDeployments` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServicesByNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace name or full Amazon Resource Name (ARN) of the Cloud Map
    # namespace to list the services in.
    #
    # Tasks that run in a namespace can use short names to connect to
    # services in the namespace. Tasks can connect to services across all of
    # the clusters in the namespace. Tasks connect through a managed proxy
    # container that collects logs and metrics for increased visibility.
    # Only the tasks that Amazon ECS services create are supported with
    # Service Connect. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member namespace : ::String, "namespace", required: true

    # The `nextToken` value that's returned from a `ListServicesByNamespace`
    # request. It indicates that more results are available to fulfill the
    # request and further calls are needed. If `maxResults` is returned, it
    # is possible the number of results is less than `maxResults`.
    member next_token : ::String, "nextToken"

    # The maximum number of service results that `ListServicesByNamespace`
    # returns in paginated output. When this parameter is used,
    # `ListServicesByNamespace` only returns `maxResults` results in a
    # single page along with a `nextToken` response element. The remaining
    # results of the initial request can be seen by sending another
    # `ListServicesByNamespace` request with the returned `nextToken` value.
    # This value can be between 1 and 100. If this parameter isn't used,
    # then `ListServicesByNamespace` returns up to 10 results and a
    # `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListServicesByNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of full ARN entries for each service that's associated with
    # the specified namespace.
    member service_arns : ::Array(::String), "serviceArns"

    # The `nextToken` value to include in a future `ListServicesByNamespace`
    # request. When the results of a `ListServicesByNamespace` request
    # exceed `maxResults`, this value can be used to retrieve the next page
    # of results. When there are no more results to return, this value is
    # `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster to
    # use when filtering the `ListServices` results. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # The `nextToken` value returned from a `ListServices` request
    # indicating that more results are available to fulfill the request and
    # further calls will be needed. If `maxResults` was provided, it is
    # possible the number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of service results that `ListServices` returned in
    # paginated output. When this parameter is used, `ListServices` only
    # returns `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `ListServices` request with the returned
    # `nextToken` value. This value can be between 1 and 100. If this
    # parameter isn't used, then `ListServices` returns up to 10 results and
    # a `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    # The launch type to use when filtering the `ListServices` results.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The scheduling strategy to use when filtering the `ListServices`
    # results.
    member scheduling_strategy : (AWS::ECS::SchedulingStrategy | ::String), "schedulingStrategy", converter: AWS::ECS::Converters::SchedulingStrategy

    # The resourceManagementType type to use when filtering the
    # `ListServices` results.
    member resource_management_type : (AWS::ECS::ResourceManagementType | ::String), "resourceManagementType", converter: AWS::ECS::Converters::ResourceManagementType

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of full ARN entries for each service that's associated with
    # the specified cluster.
    member service_arns : ::Array(::String), "serviceArns"

    # The `nextToken` value to include in a future `ListServices` request.
    # When the results of a `ListServices` request exceed `maxResults`, this
    # value can be used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # the tags for. Currently, the supported resources are Amazon ECS tasks,
    # services, task definitions, clusters, and container instances.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    define_shape_methods
  end

  class ListTaskDefinitionFamiliesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `familyPrefix` is a string that's used to filter the results of
    # `ListTaskDefinitionFamilies`. If you specify a `familyPrefix`, only
    # task definition family names that begin with the `familyPrefix` string
    # are returned.
    member family_prefix : ::String, "familyPrefix"

    # The task definition family status to filter the
    # `ListTaskDefinitionFamilies` results with. By default, both `ACTIVE`
    # and `INACTIVE` task definition families are listed. If this parameter
    # is set to `ACTIVE`, only task definition families that have an
    # `ACTIVE` task definition revision are returned. If this parameter is
    # set to `INACTIVE`, only task definition families that do not have any
    # `ACTIVE` task definition revisions are returned. If you paginate the
    # resulting output, be sure to keep the `status` value constant in each
    # subsequent request.
    member status : (AWS::ECS::TaskDefinitionFamilyStatus | ::String), "status", converter: AWS::ECS::Converters::TaskDefinitionFamilyStatus

    # The `nextToken` value returned from a `ListTaskDefinitionFamilies`
    # request indicating that more results are available to fulfill the
    # request and further calls will be needed. If `maxResults` was
    # provided, it is possible the number of results to be fewer than
    # `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of task definition family results that
    # `ListTaskDefinitionFamilies` returned in paginated output. When this
    # parameter is used, `ListTaskDefinitions` only returns `maxResults`
    # results in a single page along with a `nextToken` response element.
    # The remaining results of the initial request can be seen by sending
    # another `ListTaskDefinitionFamilies` request with the returned
    # `nextToken` value. This value can be between 1 and 100. If this
    # parameter isn't used, then `ListTaskDefinitionFamilies` returns up to
    # 100 results and a `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTaskDefinitionFamiliesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of task definition family names that match the
    # `ListTaskDefinitionFamilies` request.
    member families : ::Array(::String), "families"

    # The `nextToken` value to include in a future
    # `ListTaskDefinitionFamilies` request. When the results of a
    # `ListTaskDefinitionFamilies` request exceed `maxResults`, this value
    # can be used to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTaskDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full family name to filter the `ListTaskDefinitions` results with.
    # Specifying a `familyPrefix` limits the listed task definitions to task
    # definition revisions that belong to that family.
    member family_prefix : ::String, "familyPrefix"

    # The task definition status to filter the `ListTaskDefinitions` results
    # with. By default, only `ACTIVE` task definitions are listed. By
    # setting this parameter to `INACTIVE`, you can view task definitions
    # that are `INACTIVE` as long as an active task or service still
    # references them. If you paginate the resulting output, be sure to keep
    # the `status` value constant in each subsequent request.
    member status : (AWS::ECS::TaskDefinitionStatus | ::String), "status", converter: AWS::ECS::Converters::TaskDefinitionStatus

    # The order to sort the results in. Valid values are `ASC` and `DESC`.
    # By default, (`ASC`) task definitions are listed lexicographically by
    # family name and in ascending numerical order by revision so that the
    # newest task definitions in a family are listed last. Setting this
    # parameter to `DESC` reverses the sort order on family name and
    # revision. This is so that the newest task definitions in a family are
    # listed first.
    member sort : (AWS::ECS::SortOrder | ::String), "sort", converter: AWS::ECS::Converters::SortOrder

    # The `nextToken` value returned from a `ListTaskDefinitions` request
    # indicating that more results are available to fulfill the request and
    # further calls will be needed. If `maxResults` was provided, it is
    # possible the number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of task definition results that
    # `ListTaskDefinitions` returned in paginated output. When this
    # parameter is used, `ListTaskDefinitions` only returns `maxResults`
    # results in a single page along with a `nextToken` response element.
    # The remaining results of the initial request can be seen by sending
    # another `ListTaskDefinitions` request with the returned `nextToken`
    # value. This value can be between 1 and 100. If this parameter isn't
    # used, then `ListTaskDefinitions` returns up to 100 results and a
    # `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTaskDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of task definition Amazon Resource Name (ARN) entries for the
    # `ListTaskDefinitions` request.
    member task_definition_arns : ::Array(::String), "taskDefinitionArns"

    # The `nextToken` value to include in a future `ListTaskDefinitions`
    # request. When the results of a `ListTaskDefinitions` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster to
    # use when filtering the `ListTasks` results. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # The container instance ID or full ARN of the container instance to use
    # when filtering the `ListTasks` results. Specifying a
    # `containerInstance` limits the results to tasks that belong to that
    # container instance.
    member container_instance : ::String, "containerInstance"

    # The name of the task definition family to use when filtering the
    # `ListTasks` results. Specifying a `family` limits the results to tasks
    # that belong to that family.
    member family : ::String, "family"

    # The `nextToken` value returned from a `ListTasks` request indicating
    # that more results are available to fulfill the request and further
    # calls will be needed. If `maxResults` was provided, it's possible the
    # number of results to be fewer than `maxResults`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of task results that `ListTasks` returned in
    # paginated output. When this parameter is used, `ListTasks` only
    # returns `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `ListTasks` request with the returned
    # `nextToken` value. This value can be between 1 and 100. If this
    # parameter isn't used, then `ListTasks` returns up to 100 results and a
    # `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults"

    # The `startedBy` value to filter the task results with. Specifying a
    # `startedBy` value limits the results to tasks that were started with
    # that value.
    #
    # When you specify `startedBy` as the filter, it must be the only filter
    # that you use.
    member started_by : ::String, "startedBy"

    # The name of the service to use when filtering the `ListTasks` results.
    # Specifying a `serviceName` limits the results to tasks that belong to
    # that service.
    member service_name : ::String, "serviceName"

    # The task desired status to use when filtering the `ListTasks` results.
    # Specifying a `desiredStatus` of `STOPPED` limits the results to tasks
    # that Amazon ECS has set the desired status to `STOPPED`. This can be
    # useful for debugging tasks that aren't starting properly or have died
    # or finished. The default status filter is `RUNNING`, which shows tasks
    # that Amazon ECS has set the desired status to `RUNNING`.
    #
    # **Note:**
    #
    # Although you can filter results based on a desired status of
    # `PENDING`, this doesn't return any results. Amazon ECS never sets the
    # desired status of a task to that value (only a task's `lastStatus` may
    # have a value of `PENDING`).
    member desired_status : (AWS::ECS::DesiredStatus | ::String), "desiredStatus", converter: AWS::ECS::Converters::DesiredStatus

    # The launch type to use when filtering the `ListTasks` results.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The name of the daemon to use when filtering the `ListTasks` results.
    # Specifying a `daemonName` limits the results to tasks that belong to
    # that daemon.
    member daemon_name : ::String, "daemonName"

    define_shape_methods
  end

  class ListTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of task ARN entries for the `ListTasks` request.
    member task_arns : ::Array(::String), "taskArns"

    # The `nextToken` value to include in a future `ListTasks` request. When
    # the results of a `ListTasks` request exceed `maxResults`, this value
    # can be used to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The load balancer configuration to use with a service or task set.
  #
  # When you add, update, or remove a load balancer configuration, Amazon
  # ECS starts a new deployment with the updated Elastic Load Balancing
  # configuration. This causes tasks to register to and deregister from load
  # balancers.
  #
  # We recommend that you verify this on a test environment before you
  # update the Elastic Load Balancing configuration.
  #
  # A service-linked role is required for services that use multiple target
  # groups. For more information, see [Using service-linked
  # roles](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using-service-linked-roles.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class LoadBalancer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full Amazon Resource Name (ARN) of the Elastic Load Balancing
    # target group or groups associated with a service or task set.
    #
    # A target group ARN is only specified when using an Application Load
    # Balancer or Network Load Balancer.
    #
    # For services using the `ECS` deployment controller, you can specify
    # one or multiple target groups. For more information, see [Registering
    # multiple target groups with a
    # service](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/register-multiple-targetgroups.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # For services using the `CODE_DEPLOY` deployment controller, you're
    # required to define two target groups for the load balancer. For more
    # information, see [Blue/green deployment with
    # CodeDeploy](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-bluegreen.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Important:**
    #
    # If your service's task definition uses the `awsvpc` network mode, you
    # must choose `ip` as the target type, not `instance`. Do this when
    # creating your target groups because tasks that use the `awsvpc`
    # network mode are associated with an elastic network interface, not an
    # Amazon EC2 instance. This network mode is required for the Fargate
    # launch type.
    member target_group_arn : ::String, "targetGroupArn"

    # The name of the load balancer to associate with the Amazon ECS service
    # or task set.
    #
    # If you are using an Application Load Balancer or a Network Load
    # Balancer the load balancer name parameter should be omitted.
    member load_balancer_name : ::String, "loadBalancerName"

    # The name of the container (as it appears in a container definition) to
    # associate with the load balancer.
    #
    # You need to specify the container name when configuring the target
    # group for an Amazon ECS load balancer.
    member container_name : ::String, "containerName"

    # The port on the container to associate with the load balancer. This
    # port must correspond to a `containerPort` in the task definition the
    # tasks in the service are using. For tasks that use the EC2 launch
    # type, the container instance they're launched on must allow ingress
    # traffic on the `hostPort` of the port mapping.
    member container_port : ::Int32, "containerPort"

    # The advanced settings for the load balancer used in blue/green
    # deployments. Specify the alternate target group, listener rules, and
    # IAM role required for traffic shifting during blue/green deployments.
    member advanced_configuration : AWS::ECS::AdvancedConfiguration, "advancedConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::LocalStorage, LocalStorage,
    {Included, "included", ""},
    {Required, "required", ""},
    {Excluded, "excluded", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::LocalStorageType, LocalStorageType,
    {Hdd, "hdd", ""},
    {Ssd, "ssd", ""},
  )

  # The log configuration for the container. This parameter maps to
  # `LogConfig` in the docker container create command and the
  # `--log-driver` option to docker run.
  #
  # By default, containers use the same logging driver that the Docker
  # daemon uses. However, the container might use a different logging driver
  # than the Docker daemon by specifying a log driver configuration in the
  # container definition.
  #
  # Understand the following when specifying a log configuration for your
  # containers.
  #
  # - Amazon ECS currently supports a subset of the logging drivers
  #   available to the Docker daemon. Additional log drivers may be
  #   available in future releases of the Amazon ECS container agent. For
  #   tasks on Fargate, the supported log drivers are `awslogs`, `splunk`,
  #   and `awsfirelens`. For tasks hosted on Amazon EC2 instances, the
  #   supported log drivers are `awslogs`, `fluentd`, `gelf`, `json-file`,
  #   `journald`,`syslog`, `splunk`, and `awsfirelens`. For tasks on Amazon
  #   ECS Managed Instances, the supported log drivers are `awslogs`,
  #   `splunk`, `awsfirelens`, and `json-file`.
  # - This parameter requires version 1.18 of the Docker Remote API or
  #   greater on your container instance.
  # - For tasks that are hosted on Amazon EC2 instances, the Amazon ECS
  #   container agent must register the available logging drivers with the
  #   `ECS_AVAILABLE_LOGGING_DRIVERS` environment variable before containers
  #   placed on that instance can use these log configuration options. For
  #   more information, see [Amazon ECS container agent
  #   configuration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-config.html)
  #   in the *Amazon Elastic Container Service Developer Guide*.
  # - For tasks that are on Fargate, because you don't have access to the
  #   underlying infrastructure your tasks are hosted on, any additional
  #   software needed must be installed outside of the task. For example,
  #   the Fluentd output aggregators or a remote host running Logstash to
  #   send Gelf logs to.
  class LogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The log driver to use for the container.
    #
    # For tasks on Fargate, the supported log drivers are `awslogs`,
    # `splunk`, and `awsfirelens`.
    #
    # For tasks hosted on Amazon EC2 instances, the supported log drivers
    # are `awslogs`, `fluentd`, `gelf`, `json-file`, `journald`, `syslog`,
    # `splunk`, and `awsfirelens`.
    #
    # For tasks on Amazon ECS Managed Instances, the supported log drivers
    # are `awslogs`, `splunk`, `awsfirelens`, and `json-file`.
    #
    # For more information about using the `awslogs` log driver, see [Send
    # Amazon ECS logs to
    # CloudWatch](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_awslogs.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # For more information about using the `awsfirelens` log driver, see
    # [Send Amazon ECS logs to an Amazon Web Services service or Amazon Web
    # Services
    # Partner](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_firelens.html).
    #
    # **Note:**
    #
    # If you have a custom driver that isn't listed, you can fork the Amazon
    # ECS container agent project that's [available on
    # GitHub](https://github.com/aws/amazon-ecs-agent) and customize it to
    # work with that driver. We encourage you to submit pull requests for
    # changes that you would like to have included. However, we don't
    # currently provide support for running modified copies of this
    # software.
    member log_driver : (AWS::ECS::LogDriver | ::String), "logDriver", converter: AWS::ECS::Converters::LogDriver, required: true

    # The configuration options to send to the log driver.
    #
    # The options you can specify depend on the log driver. Some of the
    # options you can specify when you use the `awslogs` log driver to route
    # logs to Amazon CloudWatch include the following:
    #
    # awslogs-create-group
    #
    # Required: No
    #
    # Specify whether you want the log group to be created automatically. If
    # this option isn't specified, it defaults to `false`.
    #
    # **Note:**
    #
    # Your IAM policy must include the `logs:CreateLogGroup` permission
    # before you attempt to use `awslogs-create-group`.
    #
    # awslogs-region
    #
    # Required: Yes
    #
    # Specify the Amazon Web Services Region that the `awslogs` log driver
    # is to send your Docker logs to. You can choose to send all of your
    # logs from clusters in different Regions to a single region in
    # CloudWatch Logs. This is so that they're all visible in one location.
    # Otherwise, you can separate them by Region for more granularity. Make
    # sure that the specified log group exists in the Region that you
    # specify with this option.
    #
    # awslogs-group
    #
    # Required: Yes
    #
    # Make sure to specify a log group that the `awslogs` log driver sends
    # its log streams to.
    #
    # awslogs-stream-prefix
    #
    # Required: Yes, when using Fargate.Optional when using EC2.
    #
    # Use the `awslogs-stream-prefix` option to associate a log stream with
    # the specified prefix, the container name, and the ID of the Amazon ECS
    # task that the container belongs to. If you specify a prefix with this
    # option, then the log stream takes the format
    # `prefix-name/container-name/ecs-task-id`.
    #
    # If you don't specify a prefix with this option, then the log stream is
    # named after the container ID that's assigned by the Docker daemon on
    # the container instance. Because it's difficult to trace logs back to
    # the container that sent them with just the Docker container ID (which
    # is only available on the container instance), we recommend that you
    # specify a prefix with this option.
    #
    # For Amazon ECS services, you can use the service name as the prefix.
    # Doing so, you can trace log streams to the service that the container
    # belongs to, the name of the container that sent them, and the ID of
    # the task that the container belongs to.
    #
    # You must specify a stream-prefix for your logs to have your logs
    # appear in the Log pane when using the Amazon ECS console.
    #
    # awslogs-datetime-format
    #
    # Required: No
    #
    # This option defines a multiline start pattern in Python `strftime`
    # format. A log message consists of a line that matches the pattern and
    # any following lines that don’t match the pattern. The matched line
    # is the delimiter between log messages.
    #
    # One example of a use case for using this format is for parsing output
    # such as a stack dump, which might otherwise be logged in multiple
    # entries. The correct pattern allows it to be captured in a single
    # entry.
    #
    # For more information, see
    # [awslogs-datetime-format](https://docs.docker.com/config/containers/logging/awslogs/#awslogs-datetime-format).
    #
    # You cannot configure both the `awslogs-datetime-format` and
    # `awslogs-multiline-pattern` options.
    #
    # **Note:**
    #
    # Multiline logging performs regular expression parsing and matching of
    # all log messages. This might have a negative impact on logging
    # performance.
    #
    # awslogs-multiline-pattern
    #
    # Required: No
    #
    # This option defines a multiline start pattern that uses a regular
    # expression. A log message consists of a line that matches the pattern
    # and any following lines that don’t match the pattern. The matched
    # line is the delimiter between log messages.
    #
    # For more information, see
    # [awslogs-multiline-pattern](https://docs.docker.com/config/containers/logging/awslogs/#awslogs-multiline-pattern).
    #
    # This option is ignored if `awslogs-datetime-format` is also
    # configured.
    #
    # You cannot configure both the `awslogs-datetime-format` and
    # `awslogs-multiline-pattern` options.
    #
    # **Note:**
    #
    # Multiline logging performs regular expression parsing and matching of
    # all log messages. This might have a negative impact on logging
    # performance.
    #
    # The following options apply to all supported log drivers.
    #
    # mode
    #
    # Required: No
    #
    # Valid values: `non-blocking` | `blocking`
    #
    # This option defines the delivery mode of log messages from the
    # container to the log driver specified using `logDriver`. The delivery
    # mode you choose affects application availability when the flow of logs
    # from container is interrupted.
    #
    # If you use the `blocking` mode and the flow of logs is interrupted,
    # calls from container code to write to the `stdout` and `stderr`
    # streams will block. The logging thread of the application will block
    # as a result. This may cause the application to become unresponsive and
    # lead to container healthcheck failure.
    #
    # If you use the `non-blocking` mode, the container's logs are instead
    # stored in an in-memory intermediate buffer configured with the
    # `max-buffer-size` option. This prevents the application from becoming
    # unresponsive when logs cannot be sent. We recommend using this mode if
    # you want to ensure service availability and are okay with some log
    # loss. For more information, see [Preventing log loss with non-blocking
    # mode in the `awslogs` container log
    # driver](http://aws.amazon.com/blogs/containers/preventing-log-loss-with-non-blocking-mode-in-the-awslogs-container-log-driver/).
    #
    # You can set a default `mode` for all containers in a specific Amazon
    # Web Services Region by using the `defaultLogDriverMode` account
    # setting. If you don't specify the `mode` option or configure the
    # account setting, Amazon ECS will default to the `non-blocking` mode.
    # For more information about the account setting, see [Default log
    # driver
    # mode](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-account-settings.html#default-log-driver-mode)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # On June 25, 2025, Amazon ECS changed the default log driver mode from
    # `blocking` to `non-blocking` to prioritize task availability over
    # logging. To continue using the `blocking` mode after this change, do
    # one of the following:
    #
    # - Set the `mode` option in your container definition's
    #   `logConfiguration` as `blocking`.
    # - Set the `defaultLogDriverMode` account setting to `blocking`.
    #
    # max-buffer-size
    #
    # Required: No
    #
    # Default value: `10m`
    #
    # When `non-blocking` mode is used, the `max-buffer-size` log option
    # controls the size of the buffer that's used for intermediate message
    # storage. Make sure to specify an adequate buffer size based on your
    # application. When the buffer fills up, further logs cannot be stored.
    # Logs that cannot be stored are lost.
    #
    # To route logs using the `splunk` log router, you need to specify a
    # `splunk-token` and a `splunk-url`.
    #
    # When you use the `awsfirelens` log router to route logs to an Amazon
    # Web Services Service or Amazon Web Services Partner Network
    # destination for log storage and analytics, you can set the
    # `log-driver-buffer-limit` option to limit the number of events that
    # are buffered in memory, before being sent to the log router container.
    # It can help to resolve potential log loss issue because high
    # throughput might result in memory running out for the buffer inside of
    # Docker.
    #
    # Other options you can specify when using `awsfirelens` to route logs
    # depend on the destination. When you export logs to Amazon Data
    # Firehose, you can specify the Amazon Web Services Region with `region`
    # and a name for the log stream with `delivery_stream`.
    #
    # When you export logs to Amazon Kinesis Data Streams, you can specify
    # an Amazon Web Services Region with `region` and a data stream name
    # with `stream`.
    #
    # When you export logs to Amazon OpenSearch Service, you can specify
    # options like `Name`, `Host` (OpenSearch Service endpoint without
    # protocol), `Port`, `Index`, `Type`, `Aws_auth`, `Aws_region`,
    # `Suppress_Type_Name`, and `tls`. For more information, see [Under the
    # hood: FireLens for Amazon ECS
    # Tasks](http://aws.amazon.com/blogs/containers/under-the-hood-firelens-for-amazon-ecs-tasks/).
    #
    # When you export logs to Amazon S3, you can specify the bucket using
    # the `bucket` option. You can also specify `region`, `total_file_size`,
    # `upload_timeout`, and `use_put_object` as options.
    #
    # This parameter requires version 1.19 of the Docker Remote API or
    # greater on your container instance. To check the Docker Remote API
    # version on your container instance, log in to your container instance
    # and run the following command: `sudo docker version --format
    # '{{.Server.APIVersion}}'`
    member options : ::Hash(::String, ::String), "options"

    # The secrets to pass to the log configuration. For more information,
    # see [Specifying sensitive
    # data](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/specifying-sensitive-data.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member secret_options : ::Array(AWS::ECS::Secret), "secretOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::LogDriver, LogDriver,
    {JsonFile, "json-file", ""},
    {Syslog, "syslog", ""},
    {Journald, "journald", ""},
    {Gelf, "gelf", ""},
    {Fluentd, "fluentd", ""},
    {Awslogs, "awslogs", ""},
    {Splunk, "splunk", ""},
    {Awsfirelens, "awsfirelens", ""},
  )

  # The configuration for a log driver volume in a daemon task definition.
  # The volume contains the log files for each container on the container
  # instance that uses the specified log driver in its `logConfiguration`.
  # Containers that use a different log driver don't write log files to the
  # volume.
  #
  # For the `json-file` log driver, the volume has one directory for each
  # container, named with the container ID. Each directory contains the
  # container's log file, `-json.log`, and any rotated log files. After a
  # container stops and Amazon ECS removes it, Amazon ECS deletes the
  # container's directory. Read the log files before the container is
  # removed.
  class LogDriverVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The log driver whose log files the volume contains. The only supported
    # value is `json-file`.
    member driver : (AWS::ECS::LogDriver | ::String), "driver", converter: AWS::ECS::Converters::LogDriver, required: true

    define_shape_methods
  end

  # Details about the managed agent status for the container.
  class ManagedAgent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unix timestamp for the time when the managed agent was last
    # started.
    member last_started_at : ::Time, "lastStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the managed agent. When the execute command feature is
    # turned on, the managed agent name is `ExecuteCommandAgent`.
    member name : (AWS::ECS::ManagedAgentName | ::String), "name", converter: AWS::ECS::Converters::ManagedAgentName

    # The reason for why the managed agent is in the state it is in.
    member reason : ::String, "reason"

    # The last known status of the managed agent.
    member last_status : ::String, "lastStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ManagedAgentName, ManagedAgentName,
    {ExecuteCommandAgent, "ExecuteCommandAgent", ""},
  )

  # An object representing a change in state for a managed agent.
  class ManagedAgentStateChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that's associated with the managed agent.
    member container_name : ::String, "containerName", required: true

    # **Required.**
    # The name of the managed agent.
    member managed_agent_name : (AWS::ECS::ManagedAgentName | ::String), "managedAgentName", converter: AWS::ECS::Converters::ManagedAgentName, required: true

    # **Required.**
    # The status of the managed agent.
    member status : ::String, "status", required: true

    # The reason for the status of the managed agent.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # The Application Auto Scaling policy created by Amazon ECS when you
  # create an Express service.
  class ManagedApplicationAutoScalingPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of Application Auto Scaling policy creation.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when the Application Auto Scaling policy was
    # last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of Application Auto Scaling policy associated with the
    # Express service. Valid values are `TargetTrackingScaling`,
    # `StepScaling`, and `PredictiveScaling`.
    member policy_type : ::String, "policyType", required: true

    # **Required.**
    # The target value for the auto scaling metric.
    member target_value : ::Float64, "targetValue", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The metric used for auto scaling decisions. The available metrics are
    # `ECSServiceAverageCPUUtilization`,
    # `ECSServiceAverageMemoryUtilization`, and `ALBRequestCOuntPerTarget`.
    member metric : ::String, "metric", required: true

    # The Amazon Resource Name (ARN) of the Application Auto Scaling policy
    # associated with the Express service.
    member arn : ::String, "arn"

    # Information about why the Application Auto Scaling policy is in the
    # current status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # The auto scaling configuration created by Amazon ECS for an Express
  # service.
  class ManagedAutoScaling
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents a scalable target.
    member scalable_target : AWS::ECS::ManagedScalableTarget, "scalableTarget"

    # The policy used for auto scaling.
    member application_auto_scaling_policies : ::Array(AWS::ECS::ManagedApplicationAutoScalingPolicy), "applicationAutoScalingPolicies"

    define_shape_methods
  end

  # The ACM certificate associated with the HTTPS domain created for the
  # Express service.
  class ManagedCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the ACM; certificate.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when the ACM certificate was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The fully qualified domain name (FQDN) that is secured with this ACM
    # certificate.
    member domain_name : ::String, "domainName", required: true

    # The Amazon Resource Name (ARN) of the ACM certificate.
    member arn : ::String, "arn"

    # Information about why the ACM certificate is in the current status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ManagedDraining, ManagedDraining,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The entry point into the Express service.
  class ManagedIngressPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of access to the endpoint for the Express service.
    member access_type : (AWS::ECS::AccessType | ::String), "accessType", converter: AWS::ECS::Converters::AccessType, required: true

    # **Required.**
    # The endpoint for access to the Express service.
    member endpoint : ::String, "endpoint", required: true

    # The Application Load Balancer associated with the Express service.
    member load_balancer : AWS::ECS::ManagedLoadBalancer, "loadBalancer"

    # The security groups associated with the Application Load Balancer.
    member load_balancer_security_groups : ::Array(AWS::ECS::ManagedSecurityGroup), "loadBalancerSecurityGroups"

    # The ACM certificate for the Express service's domain.
    member certificate : AWS::ECS::ManagedCertificate, "certificate"

    # The listeners associated with the Application Load Balancer.
    member listener : AWS::ECS::ManagedListener, "listener"

    # The listener rules for the Application Load Balancer.
    member rule : AWS::ECS::ManagedListenerRule, "rule"

    # The target groups associated with the Application Load Balancer.
    member target_groups : ::Array(AWS::ECS::ManagedTargetGroup), "targetGroups"

    define_shape_methods
  end

  # The local storage configuration for Amazon ECS Managed Instances. This
  # defines how ECS uses and configures instance store volumes available on
  # container instance.
  class ManagedInstancesLocalStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use instance store volumes for data storage when available. EBS
    # volumes are not provisioned for data storage. If the container
    # instance has multiple instance store volumes, a single data volume is
    # created. Consider defining instance store requirements using the
    # `localStorage`, `localStorageTypes` and `totalLocalStorageGB`
    # properties.
    member use_local_storage : ::Bool, "useLocalStorage", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ManagedInstancesMonitoringOptions, ManagedInstancesMonitoringOptions,
    {Basic, "BASIC", ""},
    {Detailed, "DETAILED", ""},
  )

  # The network configuration for Amazon ECS Managed Instances. This
  # specifies the VPC subnets and security groups that instances use for
  # network connectivity. Amazon ECS Managed Instances support multiple
  # network modes including `awsvpc` (instances receive ENIs for task
  # isolation), `host` (instances share network namespace with tasks), and
  # `none` (no external network connectivity), ensuring backward
  # compatibility for migrating workloads from Fargate or Amazon EC2.
  class ManagedInstancesNetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of subnet IDs where Amazon ECS can launch Amazon ECS Managed
    # Instances. Instances are distributed across the specified subnets for
    # high availability. All subnets must be in the same VPC.
    member subnets : ::Array(::String), "subnets"

    # The list of security group IDs to apply to Amazon ECS Managed
    # Instances. These security groups control the network traffic allowed
    # to and from the instances.
    member security_groups : ::Array(::String), "securityGroups"

    define_shape_methods
  end

  # The configuration for a Amazon ECS Managed Instances provider. Amazon
  # ECS uses this configuration to automatically launch, manage, and
  # terminate Amazon EC2 instances on your behalf. Managed instances provide
  # access to the full range of Amazon EC2 instance types and features while
  # offloading infrastructure management to Amazon Web Services.
  class ManagedInstancesProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the infrastructure role that Amazon
    # ECS assumes to manage instances. This role must include permissions
    # for Amazon EC2 instance lifecycle management, networking, and any
    # additional Amazon Web Services services required for your workloads.
    #
    # For more information, see [Amazon ECS infrastructure IAM
    # role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/infrastructure_IAM_role.html)
    # in the *Amazon ECS Developer Guide*.
    member infrastructure_role_arn : ::String, "infrastructureRoleArn"

    # The launch template that defines how Amazon ECS launches Amazon ECS
    # Managed Instances. This includes the instance profile for your tasks,
    # network and storage configuration, and instance requirements that
    # determine which Amazon EC2 instance types can be used.
    #
    # For more information, see [Store instance launch parameters in Amazon
    # EC2 launch
    # templates](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-templates.html)
    # in the *Amazon EC2 User Guide*.
    member instance_launch_template : AWS::ECS::InstanceLaunchTemplate, "instanceLaunchTemplate"

    # Determines whether tags from the capacity provider are automatically
    # applied to Amazon ECS Managed Instances. This helps with cost
    # allocation and resource management by ensuring consistent tagging
    # across your infrastructure.
    member propagate_tags : (AWS::ECS::PropagateMITags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateMITags

    # Defines how Amazon ECS Managed Instances optimizes the
    # infrastastructure in your capacity provider. Configure it to turn on
    # or off the infrastructure optimization in your capacity provider, and
    # to control the idle or underutilized EC2 instances optimization delay.
    member infrastructure_optimization : AWS::ECS::InfrastructureOptimization, "infrastructureOptimization"

    # The auto repair configuration for the Amazon ECS Managed Instances
    # capacity provider. Indicates whether Amazon ECS automatically replaces
    # container instances that are detected as unhealthy.
    member auto_repair_configuration : AWS::ECS::AutoRepairConfiguration, "autoRepairConfiguration"

    define_shape_methods
  end

  # The storage configuration for Amazon ECS Managed Instances. This defines
  # the data volume configuration for the instances.
  class ManagedInstancesStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The size of the data volume, in GiB. If you don't specify a size,
    # Amazon ECS uses 80 GiB.
    member storage_size_gi_b : ::Int32, "storageSizeGiB"

    # The EBS volume type of the data volume. This parameter maps 1:1 with
    # the `VolumeType` parameter of the CreateVolume API. For more
    # information, see
    # [CreateVolume](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference* and [Amazon EBS volume
    # types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-volume-types.html)
    # in the *Amazon EC2 User Guide*.
    #
    # If you don't specify a volume type, Amazon ECS uses `gp3`.
    member volume_type : ::String, "volumeType"

    # The number of I/O operations per second (IOPS) to provision for the
    # data volume. This parameter maps 1:1 with the `Iops` parameter of the
    # CreateVolume API. The supported range depends on the volume type and
    # size. For more information, see
    # [CreateVolume](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    #
    # If you don't specify IOPS, Amazon EC2 uses the default for the volume
    # type.
    member iops : ::Int32, "iops"

    # The throughput to provision for the data volume, in MiB/s. This
    # parameter maps 1:1 with the `Throughput` parameter of the CreateVolume
    # API. The supported range depends on the volume type. For more
    # information, see
    # [CreateVolume](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    #
    # If you don't specify throughput, Amazon EC2 uses the default for the
    # volume type.
    member throughput_mi_bps : ::Int32, "throughputMiBps"

    define_shape_methods
  end

  # The listeners associated with the Express service's Application Load
  # Balancer.
  class ManagedListener
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the load balancer listener.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when this listener was most recently updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of the load balancer listener.
    member arn : ::String, "arn"

    # Informaion about why the load balancer listener is in the current
    # status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # The listener rule associated with the Express service's Application Load
  # Balancer.
  class ManagedListenerRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the load balancer listener rule.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when this listener rule was most recently
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of the load balancer listener rule.
    member arn : ::String, "arn"

    # Information about why the load balancer listener rule is in the
    # current status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # The Application Load Balancer associated with the Express service.
  class ManagedLoadBalancer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the load balancer.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when this load balancer was most recently
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The scheme of the load balancer. By default, the scheme of the load
    # balancer is `internet-facing`.
    member scheme : ::String, "scheme", required: true

    # The Amazon Resource Name (ARN) of the load balancer.
    member arn : ::String, "arn"

    # Information about why the load balancer is in the current status.
    member status_reason : ::String, "statusReason"

    # The IDs of the subnets associated with the load balancer.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The IDs of the security groups associated with the load balancer.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    define_shape_methods
  end

  # The Cloudwatch Log Group created by Amazon ECS for an Express service.
  class ManagedLogGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the Cloudwatch LogGroup.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when the Cloudwatch LogGroup was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the Cloudwatch Log Group associated with the Express
    # service.
    member log_group_name : ::String, "logGroupName", required: true

    # The Amazon Resource Name (ARN) of the Cloudwatch Log Group associated
    # with the Express service.
    member arn : ::String, "arn"

    # Information about why the Cloudwatch LogGroup is in the current
    # status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # The CloudWatch metric alarm associated with the Express service's
  # scaling policy.
  class ManagedMetricAlarm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the CloudWatch metric alarm.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when the CloudWatch metric alarm was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of the CloudWatch metric alarm.
    member arn : ::String, "arn"

    # Information about why the CloudWatch metric alarm is in the current
    # status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ManagedResourceStatus, ManagedResourceStatus,
    {Provisioning, "PROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Deprovisioning, "DEPROVISIONING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
  )

  # Represents a scalable target.
  class ManagedScalableTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the scalable target.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when the target was most recently updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The minimum value to scale to in response to a scale-in activity.
    member min_capacity : ::Int32, "minCapacity", default: 0, required: true

    # **Required.**
    # The maximum value to scale to in response to a scale-out activity.
    member max_capacity : ::Int32, "maxCapacity", default: 0, required: true

    # The ARN of the scalable target.
    member arn : ::String, "arn"

    # Information about why the scalable target is in the current status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # The managed scaling settings for the Auto Scaling group capacity
  # provider.
  #
  # When managed scaling is turned on, Amazon ECS manages the scale-in and
  # scale-out actions of the Auto Scaling group. Amazon ECS manages a target
  # tracking scaling policy using an Amazon ECS managed CloudWatch metric
  # with the specified `targetCapacity` value as the target value for the
  # metric. For more information, see [Using managed
  # scaling](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/asg-capacity-providers.html#asg-capacity-providers-managed-scaling)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # If managed scaling is off, the user must manage the scaling of the Auto
  # Scaling group.
  class ManagedScaling
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Determines whether to use managed scaling for the capacity provider.
    member status : (AWS::ECS::ManagedScalingStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedScalingStatus

    # The target capacity utilization as a percentage for the capacity
    # provider. The specified value must be greater than `0` and less than
    # or equal to `100`. For example, if you want the capacity provider to
    # maintain 10% spare capacity, then that means the utilization is 90%,
    # so use a `targetCapacity` of `90`. The default value of `100` percent
    # results in the Amazon EC2 instances in your Auto Scaling group being
    # completely used.
    member target_capacity : ::Int32, "targetCapacity"

    # The minimum number of Amazon EC2 instances that Amazon ECS will scale
    # out at one time. The scale in process is not affected by this
    # parameter If this parameter is omitted, the default value of `1` is
    # used.
    #
    # When additional capacity is required, Amazon ECS will scale up the
    # minimum scaling step size even if the actual demand is less than the
    # minimum scaling step size.
    member minimum_scaling_step_size : ::Int32, "minimumScalingStepSize"

    # The maximum number of Amazon EC2 instances that Amazon ECS will scale
    # out at one time. If this parameter is omitted, the default value of
    # `10000` is used.
    member maximum_scaling_step_size : ::Int32, "maximumScalingStepSize"

    # The period of time, in seconds, after a newly launched Amazon EC2
    # instance can contribute to CloudWatch metrics for Auto Scaling group.
    # If this parameter is omitted, the default value of `300` seconds is
    # used.
    member instance_warmup_period : ::Int32, "instanceWarmupPeriod"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ManagedScalingStatus, ManagedScalingStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A security group associated with the Express service.
  class ManagedSecurityGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the security group.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when the security group was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ARN of the security group.
    member arn : ::String, "arn"

    # Information about why the security group is in the current status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # The managed storage configuration for the cluster.
  class ManagedStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify a Key Management Service key ID to encrypt Amazon ECS managed
    # storage.
    #
    # When you specify a `kmsKeyId`, Amazon ECS uses the key to encrypt data
    # volumes managed by Amazon ECS that are attached to tasks in the
    # cluster. The following data volumes are managed by Amazon ECS: Amazon
    # EBS. For more information about encryption of Amazon EBS volumes
    # attached to Amazon ECS tasks, see [Encrypt data stored in Amazon EBS
    # volumes for Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-kms-encryption.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # The key must be a single Region key.
    member kms_key_id : ::String, "kmsKeyId"

    # Specify the Key Management Service key ID for Fargate ephemeral
    # storage.
    #
    # When you specify a `fargateEphemeralStorageKmsKeyId`, Amazon Web
    # Services Fargate uses the key to encrypt data at rest in ephemeral
    # storage. For more information about Fargate ephemeral storage
    # encryption, see [Customer managed keys for Amazon Web Services Fargate
    # ephemeral storage for Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/fargate-storage-encryption.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # The key must be a single Region key.
    member fargate_ephemeral_storage_kms_key_id : ::String, "fargateEphemeralStorageKmsKeyId"

    define_shape_methods
  end

  # The target group associated with the Express service's Application Load
  # Balancer. For more information about load balancer target groups, see
  # [CreateTargetGroup](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_CreateTargetGroup.html)
  # in the *Elastic Load Balancing API Reference*
  class ManagedTargetGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the target group.
    member status : (AWS::ECS::ManagedResourceStatus | ::String), "status", converter: AWS::ECS::Converters::ManagedResourceStatus, required: true

    # **Required.**
    # The Unix timestamp for when the target group was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The destination for health checks on the targets.
    member health_check_path : ::String, "healthCheckPath", required: true

    # **Required.**
    # The port the load balancer uses when performing health checks on
    # targets.
    member health_check_port : ::Int32, "healthCheckPort", default: 0, required: true

    # **Required.**
    # The port on which the targets receive traffic.
    member port : ::Int32, "port", default: 0, required: true

    # The Amazon Resource Name (ARN) of the target group.
    member arn : ::String, "arn"

    # Information about why the target group is in the current status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ManagedTerminationProtection, ManagedTerminationProtection,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The minimum and maximum amount of memory per vCPU in gibibytes (GiB).
  # This helps ensure that instance types have the appropriate memory-to-CPU
  # ratio for your workloads.
  class MemoryGiBPerVCpuRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum amount of memory per vCPU in GiB. Instance types with a
    # lower memory-to-vCPU ratio are excluded from selection.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The maximum amount of memory per vCPU in GiB. Instance types with a
    # higher memory-to-vCPU ratio are excluded from selection.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The minimum and maximum amount of memory in mebibytes (MiB) for instance
  # type selection. This ensures that selected instance types have adequate
  # memory for your workloads.
  class MemoryMiBRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum amount of memory in MiB. Instance types with less memory
    # than this value are excluded from selection.
    member min : ::Int32, "min", required: true

    # The maximum amount of memory in MiB. Instance types with more memory
    # than this value are excluded from selection.
    member max : ::Int32, "max"

    define_shape_methods
  end

  # The configuration for a specific set of metrics to collect for a
  # service.
  class MetricConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of metric names to configure. The supported metric names are
    # `CPUUtilization` and `MemoryUtilization`.
    member metric_names : ::Array(::String), "metricNames", required: true

    # **Required.**
    # The resolution, in seconds, at which to collect the metrics. The valid
    # values are `20` and `60`.
    member resolution_seconds : ::Int32, "resolutionSeconds", required: true

    define_shape_methods
  end

  struct MissingVersionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Amazon ECS can't determine the current version of the Amazon ECS
  # container agent on the container instance and doesn't have enough
  # information to proceed with an update. This could be because the agent
  # running on the container instance is a previous or custom version that
  # doesn't use our version information.
  class MissingVersionException < ServiceError
    json_error MissingVersionExceptionPayload, message: message, message_key: "message"
  end

  # The optional monitoring configuration for a service, which defines the
  # resolution for the service-level `CPUUtilization` and
  # `MemoryUtilization` Amazon CloudWatch metrics. When not specified,
  # Amazon ECS uses the default resolution of `60` seconds.
  class MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of metric configurations for the service monitoring.
    member metric_configurations : ::Array(AWS::ECS::MetricConfiguration), "metricConfigurations"

    define_shape_methods
  end

  # The details for a volume mount point that's used in a container
  # definition.
  class MountPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the volume to mount. Must be a volume name referenced in
    # the `name` parameter of task definition `volume`.
    member source_volume : ::String, "sourceVolume"

    # The path on the container to mount the host volume at.
    member container_path : ::String, "containerPath"

    # If this value is `true`, the container has read-only access to the
    # volume. If this value is `false`, then the container can write to the
    # volume. The default value is `false`.
    member read_only : ::Bool, "readOnly"

    define_shape_methods
  end

  struct NamespaceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified namespace wasn't found.
  class NamespaceNotFoundException < ServiceError
    json_error NamespaceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The minimum and maximum network bandwidth in gigabits per second (Gbps)
  # for instance type selection. This is important for network-intensive
  # workloads.
  class NetworkBandwidthGbpsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum network bandwidth in Gbps. Instance types with lower
    # network bandwidth are excluded from selection.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The maximum network bandwidth in Gbps. Instance types with higher
    # network bandwidth are excluded from selection.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Details on the network bindings between a container and its host
  # container instance. After a task reaches the `RUNNING` status, manual
  # and automatic host and container port assignments are visible in the
  # `networkBindings` section of
  # [DescribeTasks](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeTasks.html)
  # API responses.
  class NetworkBinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address that the container is bound to on the container
    # instance.
    member bind_ip : ::String, "bindIP"

    # The port number on the container that's used with the network binding.
    member container_port : ::Int32, "containerPort"

    # The port number on the host that's used with the network binding.
    member host_port : ::Int32, "hostPort"

    # The protocol used for the network binding.
    member protocol : (AWS::ECS::TransportProtocol | ::String), "protocol", converter: AWS::ECS::Converters::TransportProtocol

    # The port number range on the container that's bound to the dynamically
    # mapped host port range.
    #
    # The following rules apply when you specify a `containerPortRange`:
    #
    # - You must use either the `bridge` network mode or the `awsvpc`
    #   network mode.
    # - This parameter is available for both the EC2 and Fargate launch
    #   types.
    # - This parameter is available for both the Linux and Windows operating
    #   systems.
    # - The container instance must have at least version 1.67.0 of the
    #   container agent and at least version 1.67.0-1 of the `ecs-init`
    #   package
    # - You can specify a maximum of 100 port ranges per container.
    # - You do not specify a `hostPortRange`. The value of the
    #   `hostPortRange` is set as follows: For containers in a task with the
    #   `awsvpc` network mode, the `hostPortRange` is set to the same value
    #   as the `containerPortRange`. This is a static mapping strategy.
    # - For containers in a task with the `bridge` network mode, the Amazon
    #   ECS agent finds open host ports from the default ephemeral range and
    #   passes it to docker to bind them to the container ports.
    #
    # The `containerPortRange` valid values are between 1 and 65535.
    #
    # A port can only be included in one port mapping per container.
    #
    # You cannot specify overlapping port ranges.
    #
    # The first port in the range must be less than last port in the range.
    #
    # Docker recommends that you turn off the docker-proxy in the Docker
    # daemon config file when you have a large number of ports.
    #
    # For more information, see [Issue
    # #11185](https://github.com/moby/moby/issues/11185) on the Github
    # website.
    #
    # For information about how to turn off the docker-proxy in the Docker
    # daemon config file, see [Docker
    # daemon](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/bootstrap_container_instance.html#bootstrap_docker_daemon)
    # in the *Amazon ECS Developer Guide*.
    #
    # You can call
    # [`DescribeTasks`](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeTasks.html)
    # to view the `hostPortRange` which are the host ports that are bound to
    # the container ports.
    member container_port_range : ::String, "containerPortRange"

    # The port number range on the host that's used with the network
    # binding. This is assigned is assigned by Docker and delivered by the
    # Amazon ECS agent.
    member host_port_range : ::String, "hostPortRange"

    define_shape_methods
  end

  # The network configuration for a task or service.
  class NetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The VPC subnets and security groups that are associated with a task.
    #
    # **Note:**
    #
    # All specified subnets and security groups must be from the same VPC.
    member awsvpc_configuration : AWS::ECS::AwsVpcConfiguration, "awsvpcConfiguration"

    define_shape_methods
  end

  # An object representing the elastic network interface for tasks that use
  # the `awsvpc` network mode.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attachment ID for the network interface.
    member attachment_id : ::String, "attachmentId"

    # The private IPv4 address for the network interface.
    member private_ipv4_address : ::String, "privateIpv4Address"

    # The private IPv6 address for the network interface.
    member ipv6_address : ::String, "ipv6Address"

    define_shape_methods
  end

  # The minimum and maximum number of network interfaces for instance type
  # selection. This is useful for workloads that require multiple network
  # interfaces.
  class NetworkInterfaceCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum number of network interfaces. Instance types that support
    # fewer network interfaces are excluded from selection.
    member min : ::Int32, "min"

    # The maximum number of network interfaces. Instance types that support
    # more network interfaces are excluded from selection.
    member max : ::Int32, "max"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::NetworkMode, NetworkMode,
    {Bridge, "bridge", ""},
    {Host, "host", ""},
    {Awsvpc, "awsvpc", ""},
    {None, "none", ""},
  )

  struct NoUpdateAvailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # There's no update available for this Amazon ECS container agent. This
  # might be because the agent is already running the latest version or
  # because it's so old that there's no update path to the current version.
  class NoUpdateAvailableException < ServiceError
    json_error NoUpdateAvailableExceptionPayload, message: message, message_key: "message"
  end

  # The GPU memory and compute limits for a container that shares a GPU by
  # using NVIDIA Multi-Process Service (MPS). Amazon ECS assigns the
  # container a single GPU that has enough memory available. Other
  # containers that use MPS can share the same GPU.
  class NvidiaMpsAllocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of GPU memory, in MiB, to allocate to the container. Amazon
    # ECS assigns the container a GPU that has at least the specified amount
    # of memory available, and sets the `CUDA_MPS_PINNED_DEVICE_MEM_LIMIT`
    # environment variable in the container to limit its memory to this
    # amount. The memory must be available on a single GPU. If more than one
    # container in a task uses `nvidiaMps`, Amazon ECS assigns them the same
    # GPU, which must have enough memory available for all of them.
    member memory : ::Int32, "memory", required: true

    # The maximum percentage of the GPU's compute capacity that the
    # container can use. Amazon ECS sets the
    # `CUDA_MPS_ACTIVE_THREAD_PERCENTAGE` environment variable in the
    # container to this value. This value is a limit, not a reservation.
    #
    # If you don't specify this parameter, Amazon ECS doesn't set
    # `CUDA_MPS_ACTIVE_THREAD_PERCENTAGE`, and the active thread percentage
    # of the MPS server on the container instance applies. By default, this
    # is 100 percent.
    member max_compute_percent : ::Int32, "maxComputePercent"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::OSFamily, OSFamily,
    {WindowsServer2019Full, "WINDOWS_SERVER_2019_FULL", ""},
    {WindowsServer2019Core, "WINDOWS_SERVER_2019_CORE", ""},
    {WindowsServer2016Full, "WINDOWS_SERVER_2016_FULL", ""},
    {WindowsServer2004Core, "WINDOWS_SERVER_2004_CORE", ""},
    {WindowsServer2022Core, "WINDOWS_SERVER_2022_CORE", ""},
    {WindowsServer2022Full, "WINDOWS_SERVER_2022_FULL", ""},
    {WindowsServer2025Core, "WINDOWS_SERVER_2025_CORE", ""},
    {WindowsServer2025Full, "WINDOWS_SERVER_2025_FULL", ""},
    {WindowsServer20H2Core, "WINDOWS_SERVER_20H2_CORE", ""},
    {Linux, "LINUX", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::PidMode, PidMode,
    {Host, "host", ""},
    {Task, "task", ""},
  )

  # An object representing a constraint on task placement. For more
  # information, see [Task placement
  # constraints](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-constraints.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # **Note:**
  #
  # If you're using the Fargate launch type, task placement constraints
  # aren't supported.
  class PlacementConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of constraint. Use `distinctInstance` to ensure that each
    # task in a particular group is running on a different container
    # instance. Use `memberOf` to restrict the selection to a group of valid
    # candidates.
    member type_ : (AWS::ECS::PlacementConstraintType | ::String), "type", converter: AWS::ECS::Converters::PlacementConstraintType

    # A cluster query language expression to apply to the constraint. The
    # expression can have a maximum length of 2000 characters. You can't
    # specify an expression if the constraint type is `distinctInstance`.
    # For more information, see [Cluster query
    # language](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cluster-query-language.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member expression : ::String, "expression"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::PlacementConstraintType, PlacementConstraintType,
    {DistinctInstance, "distinctInstance", ""},
    {MemberOf, "memberOf", ""},
  )

  # The task placement strategy for a task or service. For more information,
  # see [Task placement
  # strategies](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-strategies.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class PlacementStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of placement strategy. The `random` placement strategy
    # randomly places tasks on available candidates. The `spread` placement
    # strategy spreads placement across available candidates evenly based on
    # the `field` parameter. The `binpack` strategy places tasks on
    # available candidates that have the least available amount of the
    # resource that's specified with the `field` parameter. For example, if
    # you binpack on memory, a task is placed on the instance with the least
    # amount of remaining memory but still enough to run the task.
    member type_ : (AWS::ECS::PlacementStrategyType | ::String), "type", converter: AWS::ECS::Converters::PlacementStrategyType

    # The field to apply the placement strategy against. For the `spread`
    # placement strategy, valid values are `instanceId` (or `host`, which
    # has the same effect), or any platform or custom attribute that's
    # applied to a container instance, such as
    # `attribute:ecs.availability-zone`. For the `binpack` placement
    # strategy, valid values are `cpu` and `memory`. For the `random`
    # placement strategy, this field is not used.
    member field : ::String, "field"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::PlacementStrategyType, PlacementStrategyType,
    {Random, "random", ""},
    {Spread, "spread", ""},
    {Binpack, "binpack", ""},
  )

  # The devices that are available on the container instance. The supported
  # device types are GPUs and Neuron devices.
  class PlatformDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID for the GPU or Neuron device on the container instance. For
    # GPUs, the available GPU IDs can also be obtained on the container
    # instance in the `/var/lib/ecs/gpu/nvidia_gpu_info.json` file. For
    # Neuron devices, the ID corresponds to the device index (for example,
    # `0` for `/dev/neuron0`).
    member id : ::String, "id", required: true

    # **Required.**
    # The type of device that's available on the container instance. The
    # supported values are `GPU` and `NEURON_DEVICE`.
    member type_ : (AWS::ECS::PlatformDeviceType | ::String), "type", converter: AWS::ECS::Converters::PlatformDeviceType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::PlatformDeviceType, PlatformDeviceType,
    {Gpu, "GPU", ""},
    {NeuronDevice, "NEURON_DEVICE", ""},
  )

  struct PlatformTaskDefinitionIncompatibilityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified platform version doesn't satisfy the required capabilities
  # of the task definition.
  class PlatformTaskDefinitionIncompatibilityException < ServiceError
    json_error PlatformTaskDefinitionIncompatibilityExceptionPayload, message: message, message_key: "message"
  end

  struct PlatformUnknownExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified platform version doesn't exist.
  class PlatformUnknownException < ServiceError
    json_error PlatformUnknownExceptionPayload, message: message, message_key: "message"
  end

  # Port mappings allow containers to access ports on the host container
  # instance to send or receive traffic. Port mappings are specified as part
  # of the container definition.
  #
  # If you use containers in a task with the `awsvpc` or `host` network
  # mode, specify the exposed ports using `containerPort`. The `hostPort`
  # can be left blank or it must be the same value as the `containerPort`.
  #
  # Most fields of this parameter (`containerPort`, `hostPort`, `protocol`)
  # maps to `PortBindings` in the docker container create command and the
  # `--publish` option to `docker run`. If the network mode of a task
  # definition is set to `host`, host ports must either be undefined or
  # match the container port in the port mapping.
  #
  # **Note:**
  #
  # You can't expose the same container port for multiple protocols. If you
  # attempt this, an error is returned.
  #
  # After a task reaches the `RUNNING` status, manual and automatic host and
  # container port assignments are visible in the `networkBindings` section
  # of
  # [DescribeTasks](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeTasks.html)
  # API responses.
  class PortMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The port number on the container that's bound to the user-specified or
    # automatically assigned host port.
    #
    # If you use containers in a task with the `awsvpc` or `host` network
    # mode, specify the exposed ports using `containerPort`.
    #
    # If you use containers in a task with the `bridge` network mode and you
    # specify a container port and not a host port, your container
    # automatically receives a host port in the ephemeral port range. For
    # more information, see `hostPort`. Port mappings that are automatically
    # assigned in this way do not count toward the 100 reserved ports limit
    # of a container instance.
    member container_port : ::Int32, "containerPort"

    # The port number on the container instance to reserve for your
    # container.
    #
    # If you specify a `containerPortRange`, leave this field empty and the
    # value of the `hostPort` is set as follows:
    #
    # - For containers in a task with the `awsvpc` network mode, the
    #   `hostPort` is set to the same value as the `containerPort`. This is
    #   a static mapping strategy.
    # - For containers in a task with the `bridge` network mode, the Amazon
    #   ECS agent finds open ports on the host and automatically binds them
    #   to the container ports. This is a dynamic mapping strategy.
    #
    # If you use containers in a task with the `awsvpc` or `host` network
    # mode, the `hostPort` can either be left blank or set to the same value
    # as the `containerPort`.
    #
    # If you use containers in a task with the `bridge` network mode, you
    # can specify a non-reserved host port for your container port mapping,
    # or you can omit the `hostPort` (or set it to `0`) while specifying a
    # `containerPort` and your container automatically receives a port in
    # the ephemeral port range for your container instance operating system
    # and Docker version.
    #
    # The default ephemeral port range for Docker version 1.6.0 and later is
    # listed on the instance under `/proc/sys/net/ipv4/ip_local_port_range`.
    # If this kernel parameter is unavailable, the default ephemeral port
    # range from 49153 through 65535 (Linux) or 49152 through 65535
    # (Windows) is used. Do not attempt to specify a host port in the
    # ephemeral port range as these are reserved for automatic assignment.
    # In general, ports below 32768 are outside of the ephemeral port range.
    #
    # The default reserved ports are 22 for SSH, the Docker ports 2375 and
    # 2376, and the Amazon ECS container agent ports 51678-51680. Any host
    # port that was previously specified in a running task is also reserved
    # while the task is running. That is, after a task stops, the host port
    # is released. The current reserved ports are displayed in the
    # `remainingResources` of
    # [DescribeContainerInstances](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeContainerInstances.html)
    # output. A container instance can have up to 100 reserved ports at a
    # time. This number includes the default reserved ports. Automatically
    # assigned ports aren't included in the 100 reserved ports quota.
    member host_port : ::Int32, "hostPort"

    # The protocol that's used for the port mapping. Valid values are `tcp`
    # and `udp` (case-sensitive). The default is `tcp`. Amazon ECS treats
    # any other specified value as `tcp`. `protocol` is immutable in a
    # Service Connect service. To update this field, you must delete and
    # redeploy the service.
    member protocol : (AWS::ECS::TransportProtocol | ::String), "protocol", converter: AWS::ECS::Converters::TransportProtocol

    # The name that's used for the port mapping. This parameter is the name
    # that you use in the `serviceConnectConfiguration` and the
    # `vpcLatticeConfigurations` of a service. The name can include up to 64
    # characters. The characters can include lowercase letters, numbers,
    # underscores (_), and hyphens (-). The name can't start with a hyphen.
    member name : ::String, "name"

    # The application protocol that's used for the port mapping. This
    # parameter only applies to Service Connect. We recommend that you set
    # this parameter to be consistent with the protocol that your
    # application uses. If you set this parameter, Amazon ECS adds
    # protocol-specific connection handling to the Service Connect proxy. If
    # you set this parameter, Amazon ECS adds protocol-specific telemetry in
    # the Amazon ECS console and CloudWatch.
    #
    # If you don't set a value for this parameter, then TCP is used.
    # However, Amazon ECS doesn't add protocol-specific telemetry for TCP.
    #
    # `appProtocol` is immutable in a Service Connect service. Updating this
    # field requires a service deletion and redeployment.
    #
    # Tasks that run in a namespace can use short names to connect to
    # services in the namespace. Tasks can connect to services across all of
    # the clusters in the namespace. Tasks connect through a managed proxy
    # container that collects logs and metrics for increased visibility.
    # Only the tasks that Amazon ECS services create are supported with
    # Service Connect. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member app_protocol : (AWS::ECS::ApplicationProtocol | ::String), "appProtocol", converter: AWS::ECS::Converters::ApplicationProtocol

    # The port number range on the container that's bound to the dynamically
    # mapped host port range.
    #
    # The following rules apply when you specify a `containerPortRange`:
    #
    # - You must use either the `bridge` network mode or the `awsvpc`
    #   network mode.
    # - This parameter is available for both the EC2 and Fargate launch
    #   types.
    # - This parameter is available for both the Linux and Windows operating
    #   systems.
    # - The container instance must have at least version 1.67.0 of the
    #   container agent and at least version 1.67.0-1 of the `ecs-init`
    #   package
    # - You can specify a maximum of 100 port ranges per container.
    # - You do not specify a `hostPortRange`. The value of the
    #   `hostPortRange` is set as follows: For containers in a task with the
    #   `awsvpc` network mode, the `hostPortRange` is set to the same value
    #   as the `containerPortRange`. This is a static mapping strategy.
    # - For containers in a task with the `bridge` network mode, the Amazon
    #   ECS agent finds open host ports from the default ephemeral range and
    #   passes it to docker to bind them to the container ports.
    #
    # The `containerPortRange` valid values are between 1 and 65535.
    #
    # A port can only be included in one port mapping per container.
    #
    # You cannot specify overlapping port ranges.
    #
    # The first port in the range must be less than last port in the range.
    #
    # Docker recommends that you turn off the docker-proxy in the Docker
    # daemon config file when you have a large number of ports.
    #
    # For more information, see [Issue
    # #11185](https://github.com/moby/moby/issues/11185) on the Github
    # website.
    #
    # For information about how to turn off the docker-proxy in the Docker
    # daemon config file, see [Docker
    # daemon](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/bootstrap_container_instance.html#bootstrap_docker_daemon)
    # in the *Amazon ECS Developer Guide*.
    #
    # You can call
    # [`DescribeTasks`](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeTasks.html)
    # to view the `hostPortRange` which are the host ports that are bound to
    # the container ports.
    member container_port_range : ::String, "containerPortRange"

    define_shape_methods
  end

  # Specifies whether the tags on a gateway are propagated to the
  # infrastructure that the gateway manages.
  ::AWS::Core.define_aws_enum(::AWS::ECS::PropagateGatewayTags, PropagateGatewayTags,
    {None, "NONE", "Tags aren't propagated to managed infrastructure."},
    {Gateway, "GATEWAY", "Tags on the gateway are propagated to the infrastructure that the gateway\nmanages."},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::PropagateMITags, PropagateMITags,
    {CapacityProvider, "CAPACITY_PROVIDER", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::PropagateTags, PropagateTags,
    {TaskDefinition, "TASK_DEFINITION", ""},
    {Service, "SERVICE", ""},
    {None, "NONE", ""},
  )

  # An object representing the protection status details for a task. You can
  # set the protection status with the
  # [UpdateTaskProtection](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateTaskProtection.html)
  # API and get the status of tasks with the
  # [GetTaskProtection](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_GetTaskProtection.html)
  # API.
  class ProtectedTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The task ARN.
    member task_arn : ::String, "taskArn"

    # The protection status of the task. If scale-in protection is on for a
    # task, the value is `true`. Otherwise, it is `false`.
    member protection_enabled : ::Bool, "protectionEnabled", default: false

    # The epoch time when protection for the task will expire.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The configuration details for the App Mesh proxy.
  #
  # For tasks that use the EC2 launch type, the container instances require
  # at least version 1.26.0 of the container agent and at least version
  # 1.26.0-1 of the `ecs-init` package to use a proxy configuration. If your
  # container instances are launched from the Amazon ECS optimized AMI
  # version `20190301` or later, then they contain the required versions of
  # the container agent and `ecs-init`. For more information, see [Amazon
  # ECS-optimized Linux
  # AMI](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-optimized_AMI.html)
  class ProxyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that will serve as the App Mesh proxy.
    member container_name : ::String, "containerName", required: true

    # The proxy type. The only supported value is `APPMESH`.
    member type_ : (AWS::ECS::ProxyConfigurationType | ::String), "type", converter: AWS::ECS::Converters::ProxyConfigurationType

    # The set of network configuration parameters to provide the Container
    # Network Interface (CNI) plugin, specified as key-value pairs.
    #
    # - `IgnoredUID` - (Required) The user ID (UID) of the proxy container
    #   as defined by the `user` parameter in a container definition. This
    #   is used to ensure the proxy ignores its own traffic. If `IgnoredGID`
    #   is specified, this field can be empty.
    # - `IgnoredGID` - (Required) The group ID (GID) of the proxy container
    #   as defined by the `user` parameter in a container definition. This
    #   is used to ensure the proxy ignores its own traffic. If `IgnoredUID`
    #   is specified, this field can be empty.
    # - `AppPorts` - (Required) The list of ports that the application uses.
    #   Network traffic to these ports is forwarded to the
    #   `ProxyIngressPort` and `ProxyEgressPort`.
    # - `ProxyIngressPort` - (Required) Specifies the port that incoming
    #   traffic to the `AppPorts` is directed to.
    # - `ProxyEgressPort` - (Required) Specifies the port that outgoing
    #   traffic from the `AppPorts` is directed to.
    # - `EgressIgnoredPorts` - (Required) The egress traffic going to the
    #   specified ports is ignored and not redirected to the
    #   `ProxyEgressPort`. It can be an empty list.
    # - `EgressIgnoredIPs` - (Required) The egress traffic going to the
    #   specified IP addresses is ignored and not redirected to the
    #   `ProxyEgressPort`. It can be an empty list.
    member properties : ::Array(AWS::ECS::KeyValuePair), "properties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ProxyConfigurationType, ProxyConfigurationType,
    {Appmesh, "APPMESH", ""},
  )

  class PutAccountSettingDefaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource name for which to modify the account setting.
    #
    # The following are the valid values for the account setting name.
    #
    # - `serviceLongArnFormat` - When modified, the Amazon Resource Name
    #   (ARN) and resource ID format of the resource type for a specified
    #   user, role, or the root user for an account is affected. The opt-in
    #   and opt-out account setting must be set for each Amazon ECS resource
    #   separately. The ARN and resource ID format of a resource is defined
    #   by the opt-in status of the user or role that created the resource.
    #   You must turn on this setting to use Amazon ECS features such as
    #   resource tagging.
    # - `taskLongArnFormat` - When modified, the Amazon Resource Name (ARN)
    #   and resource ID format of the resource type for a specified user,
    #   role, or the root user for an account is affected. The opt-in and
    #   opt-out account setting must be set for each Amazon ECS resource
    #   separately. The ARN and resource ID format of a resource is defined
    #   by the opt-in status of the user or role that created the resource.
    #   You must turn on this setting to use Amazon ECS features such as
    #   resource tagging.
    # - `containerInstanceLongArnFormat` - When modified, the Amazon
    #   Resource Name (ARN) and resource ID format of the resource type for
    #   a specified user, role, or the root user for an account is affected.
    #   The opt-in and opt-out account setting must be set for each Amazon
    #   ECS resource separately. The ARN and resource ID format of a
    #   resource is defined by the opt-in status of the user or role that
    #   created the resource. You must turn on this setting to use Amazon
    #   ECS features such as resource tagging.
    # - `awsvpcTrunking` - When modified, the elastic network interface
    #   (ENI) limit for any new container instances that support the feature
    #   is changed. If `awsvpcTrunking` is turned on, any new container
    #   instances that support the feature are launched have the increased
    #   ENI limits available to them. For more information, see [Elastic
    #   Network Interface
    #   Trunking](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/container-instance-eni.html)
    #   in the *Amazon Elastic Container Service Developer Guide*.
    # - `containerInsights` - Container Insights with enhanced observability
    #   provides all the Container Insights metrics, plus additional task
    #   and container metrics. This version supports enhanced observability
    #   for Amazon ECS clusters using the Amazon EC2 and Fargate launch
    #   types. After you configure Container Insights with enhanced
    #   observability on Amazon ECS, Container Insights auto-collects
    #   detailed infrastructure telemetry from the cluster level down to the
    #   container level in your environment and displays these critical
    #   performance data in curated dashboards removing the heavy lifting in
    #   observability set-up. To use Container Insights with enhanced
    #   observability, set the `containerInsights` account setting to
    #   `enhanced`. To use Container Insights, set the `containerInsights`
    #   account setting to `enabled`. For more information, see [Monitor
    #   Amazon ECS containers using Container Insights with enhanced
    #   observability](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cloudwatch-container-insights.html)
    #   in the *Amazon Elastic Container Service Developer Guide*.
    # - `dualStackIPv6` - When turned on, when using a VPC in dual stack
    #   mode, your tasks using the `awsvpc` network mode can have an IPv6
    #   address assigned. For more information on using IPv6 with tasks
    #   launched on Amazon EC2 instances, see [Using a VPC in dual-stack
    #   mode](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-networking-awsvpc.html#task-networking-vpc-dual-stack).
    #   For more information on using IPv6 with tasks launched on Fargate,
    #   see [Using a VPC in dual-stack
    #   mode](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/fargate-task-networking.html#fargate-task-networking-vpc-dual-stack).
    # - `fargateFIPSMode` - If you specify `fargateFIPSMode`, Fargate FIPS
    #   140 compliance is affected.
    # - `fargateTaskRetirementWaitPeriod` - When Amazon Web Services
    #   determines that a security or infrastructure update is needed for an
    #   Amazon ECS task hosted on Fargate, the tasks need to be stopped and
    #   new tasks launched to replace them. Use
    #   `fargateTaskRetirementWaitPeriod` to configure the wait time to
    #   retire a Fargate task. For information about the Fargate tasks
    #   maintenance, see [Amazon Web Services Fargate task
    #   maintenance](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-maintenance.html)
    #   in the *Amazon ECS Developer Guide*.
    # - `fargateEventWindows` - When Amazon Web Services determines that a
    #   security or infrastructure update is needed for an Amazon ECS task
    #   hosted on Fargate, the tasks need to be stopped and new tasks
    #   launched to replace them. Use `fargateEventWindows` to use EC2 Event
    #   Windows associated with Fargate tasks to configure time windows for
    #   task retirement.
    # - `tagResourceAuthorization` - Amazon ECS is introducing tagging
    #   authorization for resource creation. Users must have permissions for
    #   actions that create the resource, such as `ecsCreateCluster`. If
    #   tags are specified when you create a resource, Amazon Web Services
    #   performs additional authorization to verify if users or roles have
    #   permissions to create tags. Therefore, you must grant explicit
    #   permissions to use the `ecs:TagResource` action. For more
    #   information, see [Grant permission to tag resources on
    #   creation](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/supported-iam-actions-tagging.html)
    #   in the *Amazon ECS Developer Guide*.
    # - `defaultLogDriverMode` -Amazon ECS supports setting a default
    #   delivery mode of log messages from a container to the `logDriver`
    #   that you specify in the container's `logConfiguration`. The delivery
    #   mode affects application stability when the flow of logs from the
    #   container to the log driver is interrupted. The
    #   `defaultLogDriverMode` setting supports two values: `blocking` and
    #   `non-blocking`. If you don't specify a delivery mode in your
    #   container definition's `logConfiguration`, the mode you specify
    #   using this account setting will be used as the default. For more
    #   information about log delivery modes, see
    #   [LogConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_LogConfiguration.html).
    #   On June 25, 2025, Amazon ECS changed the default log driver mode
    #   from `blocking` to `non-blocking` to prioritize task availability
    #   over logging. To continue using the `blocking` mode after this
    #   change, do one of the following: Set the `mode` option in your
    #   container definition's `logConfiguration` as `blocking`.
    # - Set the `defaultLogDriverMode` account setting to `blocking`.
    #
    # `guardDutyActivate` - The `guardDutyActivate` parameter is read-only
    # in Amazon ECS and indicates whether Amazon ECS Runtime Monitoring is
    # enabled or disabled by your security administrator in your Amazon ECS
    # account. Amazon GuardDuty controls this account setting on your
    # behalf. For more information, see [Protecting Amazon ECS workloads
    # with Amazon ECS Runtime
    # Monitoring](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-guard-duty-integration.html).
    member name : (AWS::ECS::SettingName | ::String), "name", converter: AWS::ECS::Converters::SettingName, required: true

    # **Required.**
    # The account setting value for the specified principal ARN. Accepted
    # values are `enabled`, `disabled`, `on`, `enhanced`, and `off`.
    #
    # When you specify `fargateTaskRetirementWaitPeriod` for the `name`, the
    # following are the valid values:
    #
    # - `0` - Amazon Web Services sends the notification, and immediately
    #   retires the affected tasks.
    # - `7` - Amazon Web Services sends the notification, and waits 7
    #   calendar days to retire the tasks.
    # - `14` - Amazon Web Services sends the notification, and waits 14
    #   calendar days to retire the tasks.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class PutAccountSettingDefaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current setting for a resource.
    member setting : AWS::ECS::Setting, "setting"

    define_shape_methods
  end

  class PutAccountSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon ECS account setting name to modify.
    #
    # The following are the valid values for the account setting name.
    #
    # - `serviceLongArnFormat` - When modified, the Amazon Resource Name
    #   (ARN) and resource ID format of the resource type for a specified
    #   user, role, or the root user for an account is affected. The opt-in
    #   and opt-out account setting must be set for each Amazon ECS resource
    #   separately. The ARN and resource ID format of a resource is defined
    #   by the opt-in status of the user or role that created the resource.
    #   You must turn on this setting to use Amazon ECS features such as
    #   resource tagging.
    # - `taskLongArnFormat` - When modified, the Amazon Resource Name (ARN)
    #   and resource ID format of the resource type for a specified user,
    #   role, or the root user for an account is affected. The opt-in and
    #   opt-out account setting must be set for each Amazon ECS resource
    #   separately. The ARN and resource ID format of a resource is defined
    #   by the opt-in status of the user or role that created the resource.
    #   You must turn on this setting to use Amazon ECS features such as
    #   resource tagging.
    # - `containerInstanceLongArnFormat` - When modified, the Amazon
    #   Resource Name (ARN) and resource ID format of the resource type for
    #   a specified user, role, or the root user for an account is affected.
    #   The opt-in and opt-out account setting must be set for each Amazon
    #   ECS resource separately. The ARN and resource ID format of a
    #   resource is defined by the opt-in status of the user or role that
    #   created the resource. You must turn on this setting to use Amazon
    #   ECS features such as resource tagging.
    # - `awsvpcTrunking` - When modified, the elastic network interface
    #   (ENI) limit for any new container instances that support the feature
    #   is changed. If `awsvpcTrunking` is turned on, any new container
    #   instances that support the feature are launched have the increased
    #   ENI limits available to them. For more information, see [Elastic
    #   Network Interface
    #   Trunking](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/container-instance-eni.html)
    #   in the *Amazon Elastic Container Service Developer Guide*.
    # - `containerInsights` - Container Insights with enhanced observability
    #   provides all the Container Insights metrics, plus additional task
    #   and container metrics. This version supports enhanced observability
    #   for Amazon ECS clusters using the Amazon EC2 and Fargate launch
    #   types. After you configure Container Insights with enhanced
    #   observability on Amazon ECS, Container Insights auto-collects
    #   detailed infrastructure telemetry from the cluster level down to the
    #   container level in your environment and displays these critical
    #   performance data in curated dashboards removing the heavy lifting in
    #   observability set-up. To use Container Insights with enhanced
    #   observability, set the `containerInsights` account setting to
    #   `enhanced`. To use Container Insights, set the `containerInsights`
    #   account setting to `enabled`. For more information, see [Monitor
    #   Amazon ECS containers using Container Insights with enhanced
    #   observability](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cloudwatch-container-insights.html)
    #   in the *Amazon Elastic Container Service Developer Guide*.
    # - `dualStackIPv6` - When turned on, when using a VPC in dual stack
    #   mode, your tasks using the `awsvpc` network mode can have an IPv6
    #   address assigned. For more information on using IPv6 with tasks
    #   launched on Amazon EC2 instances, see [Using a VPC in dual-stack
    #   mode](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-networking-awsvpc.html#task-networking-vpc-dual-stack).
    #   For more information on using IPv6 with tasks launched on Fargate,
    #   see [Using a VPC in dual-stack
    #   mode](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/fargate-task-networking.html#fargate-task-networking-vpc-dual-stack).
    # - `fargateTaskRetirementWaitPeriod` - When Amazon Web Services
    #   determines that a security or infrastructure update is needed for an
    #   Amazon ECS task hosted on Fargate, the tasks need to be stopped and
    #   new tasks launched to replace them. Use
    #   `fargateTaskRetirementWaitPeriod` to configure the wait time to
    #   retire a Fargate task. For information about the Fargate tasks
    #   maintenance, see [Amazon Web Services Fargate task
    #   maintenance](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-maintenance.html)
    #   in the *Amazon ECS Developer Guide*.
    # - `fargateEventWindows` - When Amazon Web Services determines that a
    #   security or infrastructure update is needed for an Amazon ECS task
    #   hosted on Fargate, the tasks need to be stopped and new tasks
    #   launched to replace them. Use `fargateEventWindows` to use EC2 Event
    #   Windows associated with Fargate tasks to configure time windows for
    #   task retirement.
    # - `tagResourceAuthorization` - Amazon ECS is introducing tagging
    #   authorization for resource creation. Users must have permissions for
    #   actions that create the resource, such as `ecsCreateCluster`. If
    #   tags are specified when you create a resource, Amazon Web Services
    #   performs additional authorization to verify if users or roles have
    #   permissions to create tags. Therefore, you must grant explicit
    #   permissions to use the `ecs:TagResource` action. For more
    #   information, see [Grant permission to tag resources on
    #   creation](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/supported-iam-actions-tagging.html)
    #   in the *Amazon ECS Developer Guide*.
    # - `defaultLogDriverMode` - Amazon ECS supports setting a default
    #   delivery mode of log messages from a container to the `logDriver`
    #   that you specify in the container's `logConfiguration`. The delivery
    #   mode affects application stability when the flow of logs from the
    #   container to the log driver is interrupted. The
    #   `defaultLogDriverMode` setting supports two values: `blocking` and
    #   `non-blocking`. If you don't specify a delivery mode in your
    #   container definition's `logConfiguration`, the mode you specify
    #   using this account setting will be used as the default. For more
    #   information about log delivery modes, see
    #   [LogConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_LogConfiguration.html).
    #   On June 25, 2025, Amazon ECS changed the default log driver mode
    #   from `blocking` to `non-blocking` to prioritize task availability
    #   over logging. To continue using the `blocking` mode after this
    #   change, do one of the following: Set the `mode` option in your
    #   container definition's `logConfiguration` as `blocking`.
    # - Set the `defaultLogDriverMode` account setting to `blocking`.
    #
    # `guardDutyActivate` - The `guardDutyActivate` parameter is read-only
    # in Amazon ECS and indicates whether Amazon ECS Runtime Monitoring is
    # enabled or disabled by your security administrator in your Amazon ECS
    # account. Amazon GuardDuty controls this account setting on your
    # behalf. For more information, see [Protecting Amazon ECS workloads
    # with Amazon ECS Runtime
    # Monitoring](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-guard-duty-integration.html).
    member name : (AWS::ECS::SettingName | ::String), "name", converter: AWS::ECS::Converters::SettingName, required: true

    # **Required.**
    # The account setting value for the specified principal ARN. Accepted
    # values are `enabled`, `disabled`, `enhanced`, `on`, and `off`.
    #
    # When you specify `fargateTaskRetirementWaitPeriod` for the `name`, the
    # following are the valid values:
    #
    # - `0` - Amazon Web Services sends the notification, and immediately
    #   retires the affected tasks.
    # - `7` - Amazon Web Services sends the notification, and waits 7
    #   calendar days to retire the tasks.
    # - `14` - Amazon Web Services sends the notification, and waits 14
    #   calendar days to retire the tasks.
    member value : ::String, "value", required: true

    # The ARN of the principal, which can be a user, role, or the root user.
    # If you specify the root user, it modifies the account setting for all
    # users, roles, and the root user of the account unless a user or role
    # explicitly overrides these settings. If this field is omitted, the
    # setting is changed only for the authenticated user.
    #
    # In order to use this parameter, you must be the root user, or the
    # principal.
    #
    # **Note:**
    #
    # You must use the root user when you set the Fargate wait time
    # (`fargateTaskRetirementWaitPeriod`).
    #
    # Federated users assume the account setting of the root user and can't
    # have explicit account settings set for them.
    member principal_arn : ::String, "principalArn"

    define_shape_methods
  end

  class PutAccountSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current account setting for a resource.
    member setting : AWS::ECS::Setting, "setting"

    define_shape_methods
  end

  class PutAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # contains the resource to apply attributes. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # The attributes to apply to your resource. You can specify up to 10
    # custom attributes for each resource. You can specify up to 10
    # attributes in a single call.
    member attributes : ::Array(AWS::ECS::Attribute), "attributes", required: true

    define_shape_methods
  end

  class PutAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes applied to your resource.
    member attributes : ::Array(AWS::ECS::Attribute), "attributes"

    define_shape_methods
  end

  class PutClusterCapacityProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster to
    # modify the capacity provider settings for. If you don't specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster", required: true

    # **Required.**
    # The name of one or more capacity providers to associate with the
    # cluster.
    #
    # If specifying a capacity provider that uses an Auto Scaling group, the
    # capacity provider must already be created. New capacity providers can
    # be created with the
    # [CreateCapacityProvider](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateCapacityProvider.html)
    # API operation.
    #
    # To use a Fargate capacity provider, specify either the `FARGATE` or
    # `FARGATE_SPOT` capacity providers. The Fargate capacity providers are
    # available to all accounts and only need to be associated with a
    # cluster to be used.
    member capacity_providers : ::Array(::String), "capacityProviders", required: true

    # **Required.**
    # The capacity provider strategy to use by default for the cluster.
    #
    # When creating a service or running a task on a cluster, if no capacity
    # provider or launch type is specified then the default capacity
    # provider strategy for the cluster is used.
    #
    # A capacity provider strategy consists of one or more capacity
    # providers along with the `base` and `weight` to assign to them. A
    # capacity provider must be associated with the cluster to be used in a
    # capacity provider strategy. The
    # [PutClusterCapacityProviders](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutClusterCapacityProviders.html)
    # API is used to associate a capacity provider with a cluster. Only
    # capacity providers with an `ACTIVE` or `UPDATING` status can be used.
    #
    # If specifying a capacity provider that uses an Auto Scaling group, the
    # capacity provider must already be created. New capacity providers can
    # be created with the
    # [CreateCapacityProvider](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateCapacityProvider.html)
    # API operation.
    #
    # To use a Fargate capacity provider, specify either the `FARGATE` or
    # `FARGATE_SPOT` capacity providers. The Fargate capacity providers are
    # available to all accounts and only need to be associated with a
    # cluster to be used.
    member default_capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "defaultCapacityProviderStrategy", required: true

    define_shape_methods
  end

  class PutClusterCapacityProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the cluster.
    member cluster : AWS::ECS::Cluster, "cluster"

    define_shape_methods
  end

  class RegisterContainerInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster to
    # register your container instance with. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # The instance identity document for the EC2 instance to register. This
    # document can be found by running the following command from the
    # instance: `curl
    # http://169.254.169.254/latest/dynamic/instance-identity/document/`
    member instance_identity_document : ::String, "instanceIdentityDocument"

    # The instance identity document signature for the EC2 instance to
    # register. This signature can be found by running the following command
    # from the instance: `curl
    # http://169.254.169.254/latest/dynamic/instance-identity/signature/`
    member instance_identity_document_signature : ::String, "instanceIdentityDocumentSignature"

    # The resources available on the instance.
    member total_resources : ::Array(AWS::ECS::Resource), "totalResources"

    # The version information for the Amazon ECS container agent and Docker
    # daemon that runs on the container instance.
    member version_info : AWS::ECS::VersionInfo, "versionInfo"

    # The ARN of the container instance (if it was previously registered).
    member container_instance_arn : ::String, "containerInstanceArn"

    # The container instance attributes that this container instance
    # supports.
    member attributes : ::Array(AWS::ECS::Attribute), "attributes"

    # The devices that are available on the container instance. The
    # supported device types are GPUs and Neuron devices.
    member platform_devices : ::Array(AWS::ECS::PlatformDevice), "platformDevices"

    # The metadata that you apply to the container instance to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value. You define both.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    define_shape_methods
  end

  class RegisterContainerInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The container instance that was registered.
    member container_instance : AWS::ECS::ContainerInstance, "containerInstance"

    define_shape_methods
  end

  class RegisterDaemonTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # You must specify a `family` for a daemon task definition. This family
    # is used as a name for your daemon task definition. Up to 255 letters
    # (uppercase and lowercase), numbers, underscores, and hyphens are
    # allowed.
    member family : ::String, "family", required: true

    # The short name or full Amazon Resource Name (ARN) of the IAM role that
    # containers in this daemon task can assume. All containers in this
    # daemon task are granted the permissions that are specified in this
    # role.
    member task_role_arn : ::String, "taskRoleArn"

    # The Amazon Resource Name (ARN) of the task execution role that grants
    # the Amazon ECS container agent permission to make Amazon Web Services
    # API calls on your behalf. The task execution role is required for
    # daemon tasks that pull container images from Amazon ECR or send
    # container logs to CloudWatch.
    member execution_role_arn : ::String, "executionRoleArn"

    # **Required.**
    # A list of container definitions in JSON format that describe the
    # containers that make up your daemon task.
    member container_definitions : ::Array(AWS::ECS::DaemonContainerDefinition), "containerDefinitions", required: true

    # The number of CPU units used by the daemon task. It can be expressed
    # as an integer using CPU units (for example, `1024`).
    member cpu : ::String, "cpu"

    # The amount of memory (in MiB) used by the daemon task. It can be
    # expressed as an integer using MiB (for example, `1024`).
    member memory : ::String, "memory"

    # A list of volume definitions in JSON format that containers in your
    # daemon task can use.
    member volumes : ::Array(AWS::ECS::DaemonVolume), "volumes"

    # The metadata that you apply to the daemon task definition to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value. You define both of them.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The PID namespace mode for the daemon. The valid values are `none` and
    # `shared`. The default is `none`.
    #
    # If `none` is specified or no value is provided, the daemon runs with
    # its own PID namespace, isolated from other tasks. If `shared` is
    # specified, the daemon joins the host PID namespace, making it
    # accessible to non-daemon tasks that use `pidMode: "host"` or other
    # daemons that use `pidMode: "shared"`.
    member pid_mode : (AWS::ECS::DaemonPidMode | ::String), "pidMode", converter: AWS::ECS::Converters::DaemonPidMode

    # The IPC namespace mode for the daemon. The valid values are `none` and
    # `shared`. The default is `none`.
    #
    # If `none` is specified or no value is provided, the daemon runs with
    # its own IPC namespace, isolated from other tasks. If `shared` is
    # specified, the daemon joins the host IPC namespace, making it
    # accessible to non-daemon tasks that use `ipcMode: "host"` or other
    # daemons that use `ipcMode: "shared"`.
    member ipc_mode : (AWS::ECS::DaemonIpcMode | ::String), "ipcMode", converter: AWS::ECS::Converters::DaemonIpcMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " family="
      @family.inspect(io)
      io << ", task_role_arn="
      @task_role_arn.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", container_definitions="
      io << "[REDACTED]"
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", volumes="
      @volumes.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", pid_mode="
      @pid_mode.inspect(io)
      io << ", ipc_mode="
      @ipc_mode.inspect(io)
      io << ">"
    end
  end

  class RegisterDaemonTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full Amazon Resource Name (ARN) of the registered daemon task
    # definition.
    member daemon_task_definition_arn : ::String, "daemonTaskDefinitionArn"

    define_shape_methods
  end

  class RegisterTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # You must specify a `family` for a task definition. You can use it
    # track multiple versions of the same task definition. The `family` is
    # used as a name for your task definition. Up to 255 letters (uppercase
    # and lowercase), numbers, underscores, and hyphens are allowed.
    member family : ::String, "family", required: true

    # The short name or full Amazon Resource Name (ARN) of the IAM role that
    # containers in this task can assume. All containers in this task are
    # granted the permissions that are specified in this role. For more
    # information, see [IAM Roles for
    # Tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-iam-roles.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member task_role_arn : ::String, "taskRoleArn"

    # The Amazon Resource Name (ARN) of the task execution role that grants
    # the Amazon ECS container agent permission to make Amazon Web Services
    # API calls on your behalf. For informationabout the required IAM roles
    # for Amazon ECS, see [IAM roles for Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/security-ecs-iam-role-overview.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member execution_role_arn : ::String, "executionRoleArn"

    # The Docker networking mode to use for the containers in the task. The
    # valid values are `none`, `bridge`, `awsvpc`, and `host`. If no network
    # mode is specified, the default is `bridge`.
    #
    # For Amazon ECS tasks on Fargate, the `awsvpc` network mode is
    # required. For Amazon ECS tasks on Amazon EC2 Linux instances, any
    # network mode can be used. For Amazon ECS tasks on Amazon EC2 Windows
    # instances, `` or `awsvpc` can be used. If the network mode is set to
    # `none`, you cannot specify port mappings in your container
    # definitions, and the tasks containers do not have external
    # connectivity. The `host` and `awsvpc` network modes offer the highest
    # networking performance for containers because they use the EC2 network
    # stack instead of the virtualized network stack provided by the
    # `bridge` mode.
    #
    # With the `host` and `awsvpc` network modes, exposed container ports
    # are mapped directly to the corresponding host port (for the `host`
    # network mode) or the attached elastic network interface port (for the
    # `awsvpc` network mode), so you cannot take advantage of dynamic host
    # port mappings.
    #
    # **Important:**
    #
    # When using the `host` network mode, you should not run containers
    # using the root user (UID 0). It is considered best practice to use a
    # non-root user.
    #
    # If the network mode is `awsvpc`, the task is allocated an elastic
    # network interface, and you must specify a
    # [NetworkConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_NetworkConfiguration.html)
    # value when you create a service or run a task with the task
    # definition. For more information, see [Task
    # Networking](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-networking.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # If the network mode is `host`, you cannot run multiple instantiations
    # of the same task on a single container instance when port mappings are
    # used.
    member network_mode : (AWS::ECS::NetworkMode | ::String), "networkMode", converter: AWS::ECS::Converters::NetworkMode

    # **Required.**
    # A list of container definitions in JSON format that describe the
    # different containers that make up your task.
    member container_definitions : ::Array(AWS::ECS::ContainerDefinition), "containerDefinitions", required: true

    # A list of volume definitions in JSON format that containers in your
    # task might use.
    member volumes : ::Array(AWS::ECS::Volume), "volumes"

    # An array of placement constraint objects to use for the task. You can
    # specify a maximum of 10 constraints for each task. This limit includes
    # constraints in the task definition and those specified at runtime.
    member placement_constraints : ::Array(AWS::ECS::TaskDefinitionPlacementConstraint), "placementConstraints"

    # The task launch type that Amazon ECS validates the task definition
    # against. A client exception is returned if the task definition doesn't
    # validate against the compatibilities specified. If no value is
    # specified, the parameter is omitted from the response.
    member requires_compatibilities : ::Array((AWS::ECS::Compatibility | ::String)), "requiresCompatibilities", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::Compatibility)

    # The number of CPU units used by the task. It can be expressed as an
    # integer using CPU units (for example, `1024`) or as a string using
    # vCPUs (for example, `1 vCPU` or `1 vcpu`) in a task definition. String
    # values are converted to an integer indicating the CPU units when the
    # task definition is registered.
    #
    # **Note:**
    #
    # Task-level CPU and memory parameters are ignored for Windows
    # containers. We recommend specifying container-level resources for
    # Windows containers.
    #
    # If you're using the EC2 launch type or external launch type, this
    # field is optional. Supported values are between `128` CPU units
    # (`0.125` vCPUs) and `196608` CPU units (`192` vCPUs). If you do not
    # specify a value, the parameter is ignored.
    #
    # This field is required for Fargate. For information about the valid
    # values, see [Task
    # size](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html#task_size)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member cpu : ::String, "cpu"

    # The amount of memory (in MiB) used by the task. It can be expressed as
    # an integer using MiB (for example ,`1024`) or as a string using GB
    # (for example, `1GB` or `1 GB`) in a task definition. String values are
    # converted to an integer indicating the MiB when the task definition is
    # registered.
    #
    # **Note:**
    #
    # Task-level CPU and memory parameters are ignored for Windows
    # containers. We recommend specifying container-level resources for
    # Windows containers.
    #
    # If using the EC2 launch type, this field is optional.
    #
    # If using the Fargate launch type, this field is required and you must
    # use one of the following values. This determines your range of
    # supported values for the `cpu` parameter.
    #
    # The CPU units cannot be less than 1 vCPU when you use Windows
    # containers on Fargate.
    #
    # - 512 (0.5 GB), 1024 (1 GB), 2048 (2 GB) - Available `cpu` values: 256
    #   (.25 vCPU)
    # - 1024 (1 GB), 2048 (2 GB), 3072 (3 GB), 4096 (4 GB) - Available `cpu`
    #   values: 512 (.5 vCPU)
    # - 2048 (2 GB), 3072 (3 GB), 4096 (4 GB), 5120 (5 GB), 6144 (6 GB),
    #   7168 (7 GB), 8192 (8 GB) - Available `cpu` values: 1024 (1 vCPU)
    # - Between 4096 (4 GB) and 16384 (16 GB) in increments of 1024 (1 GB) -
    #   Available `cpu` values: 2048 (2 vCPU)
    # - Between 8192 (8 GB) and 30720 (30 GB) in increments of 1024 (1 GB) -
    #   Available `cpu` values: 4096 (4 vCPU)
    # - Between 16 GB and 60 GB in 4 GB increments - Available `cpu` values:
    #   8192 (8 vCPU) This option requires Linux platform `1.4.0` or later.
    # - Between 32GB and 120 GB in 8 GB increments - Available `cpu` values:
    #   16384 (16 vCPU) This option requires Linux platform `1.4.0` or
    #   later.
    member memory : ::String, "memory"

    # The metadata that you apply to the task definition to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value. You define both of them.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The process namespace to use for the containers in the task. The valid
    # values are `host` or `task`. On Fargate for Linux containers, the only
    # valid value is `task`. For example, monitoring sidecars might need
    # `pidMode` to access information about other containers running in the
    # same task.
    #
    # If `host` is specified, all containers within the tasks that specified
    # the `host` PID mode on the same container instance share the same
    # process namespace with the host Amazon EC2 instance.
    #
    # If `task` is specified, all containers within the specified task share
    # the same process namespace.
    #
    # If no value is specified, the The default is a private namespace for
    # each container.
    #
    # If the `host` PID mode is used, there's a heightened risk of undesired
    # process namespace exposure.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    #
    # **Note:**
    #
    # This parameter is only supported for tasks that are hosted on Fargate
    # if the tasks are using platform version `1.4.0` or later (Linux). This
    # isn't supported for Windows containers on Fargate.
    member pid_mode : (AWS::ECS::PidMode | ::String), "pidMode", converter: AWS::ECS::Converters::PidMode

    # The IPC resource namespace to use for the containers in the task. The
    # valid values are `host`, `task`, or `none`. If `host` is specified,
    # then all containers within the tasks that specified the `host` IPC
    # mode on the same container instance share the same IPC resources with
    # the host Amazon EC2 instance. If `task` is specified, all containers
    # within the specified task share the same IPC resources. If `none` is
    # specified, then IPC resources within the containers of a task are
    # private and not shared with other containers in a task or on the
    # container instance. If no value is specified, then the IPC resource
    # namespace sharing depends on the Docker daemon setting on the
    # container instance.
    #
    # If the `host` IPC mode is used, be aware that there is a heightened
    # risk of undesired IPC namespace expose.
    #
    # If you are setting namespaced kernel parameters using `systemControls`
    # for the containers in the task, the following will apply to your IPC
    # resource namespace. For more information, see [System
    # Controls](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # - For tasks that use the `host` IPC mode, IPC namespace related
    #   `systemControls` are not supported.
    # - For tasks that use the `task` IPC mode, IPC namespace related
    #   `systemControls` will apply to all containers within a task.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers or tasks run on
    # Fargate.
    member ipc_mode : (AWS::ECS::IpcMode | ::String), "ipcMode", converter: AWS::ECS::Converters::IpcMode

    # The configuration details for the App Mesh proxy.
    #
    # For tasks hosted on Amazon EC2 instances, the container instances
    # require at least version `1.26.0` of the container agent and at least
    # version `1.26.0-1` of the `ecs-init` package to use a proxy
    # configuration. If your container instances are launched from the
    # Amazon ECS-optimized AMI version `20190301` or later, then they
    # contain the required versions of the container agent and `ecs-init`.
    # For more information, see [Amazon ECS-optimized AMI
    # versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-ami-versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member proxy_configuration : AWS::ECS::ProxyConfiguration, "proxyConfiguration"

    # **Deprecated since 2023-04-15.** This feature is no longer available.
    #
    # The Elastic Inference accelerators to use for the containers in the
    # task.
    member inference_accelerators : ::Array(AWS::ECS::InferenceAccelerator), "inferenceAccelerators"

    # The amount of ephemeral storage to allocate for the task. This
    # parameter is used to expand the total amount of ephemeral storage
    # available, beyond the default amount, for tasks hosted on Fargate. For
    # more information, see [Using data volumes in
    # tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_data_volumes.html)
    # in the *Amazon ECS Developer Guide*.
    #
    # **Note:**
    #
    # For tasks using the Fargate launch type, the task requires the
    # following platforms:
    #
    # - Linux platform version `1.4.0` or later.
    member ephemeral_storage : AWS::ECS::EphemeralStorage, "ephemeralStorage"

    # The operating system that your tasks definitions run on.
    member runtime_platform : AWS::ECS::RuntimePlatform, "runtimePlatform"

    # Enables fault injection when you register your task definition and
    # allows for fault injection requests to be accepted from the task's
    # containers. The default value is `false`.
    member enable_fault_injection : ::Bool, "enableFaultInjection"

    # The trusted execution configuration for tasks that use this task
    # definition, including the isolation mode and, if configured, an
    # attestation policy.
    #
    # **Note:**
    #
    # Trusted execution is supported only for Amazon ECS Managed Instances.
    member trusted_execution_configuration : AWS::ECS::TrustedExecutionConfiguration, "trustedExecutionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " family="
      @family.inspect(io)
      io << ", task_role_arn="
      @task_role_arn.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", network_mode="
      @network_mode.inspect(io)
      io << ", container_definitions="
      io << "[REDACTED]"
      io << ", volumes="
      @volumes.inspect(io)
      io << ", placement_constraints="
      @placement_constraints.inspect(io)
      io << ", requires_compatibilities="
      @requires_compatibilities.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", pid_mode="
      @pid_mode.inspect(io)
      io << ", ipc_mode="
      @ipc_mode.inspect(io)
      io << ", proxy_configuration="
      @proxy_configuration.inspect(io)
      io << ", inference_accelerators="
      @inference_accelerators.inspect(io)
      io << ", ephemeral_storage="
      @ephemeral_storage.inspect(io)
      io << ", runtime_platform="
      @runtime_platform.inspect(io)
      io << ", enable_fault_injection="
      @enable_fault_injection.inspect(io)
      io << ", trusted_execution_configuration="
      @trusted_execution_configuration.inspect(io)
      io << ">"
    end
  end

  class RegisterTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the registered task definition.
    member task_definition : AWS::ECS::TaskDefinition, "taskDefinition"

    # The list of tags associated with the task definition.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_definition="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The repository credentials for private registry authentication.
  class RepositoryCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the secret containing the private
    # repository credentials.
    #
    # **Note:**
    #
    # When you use the Amazon ECS API, CLI, or Amazon Web Services SDK, if
    # the secret exists in the same Region as the task that you're launching
    # then you can use either the full ARN or the name of the secret. When
    # you use the Amazon Web Services Management Console, you must specify
    # the full ARN of the secret.
    member credentials_parameter : ::String, "credentialsParameter", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials_parameter="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The resolved configuration for a service revision, which contains the
  # actual resources your service revision uses, such as which target groups
  # serve traffic.
  class ResolvedConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resolved load balancer configuration for the service revision.
    # This includes information about which target groups serve traffic and
    # which listener rules direct traffic to them.
    member load_balancers : ::Array(AWS::ECS::ServiceRevisionLoadBalancer), "loadBalancers"

    # The resolved VPC Lattice configuration for the service revision. This
    # includes information about which target groups serve traffic and which
    # listener rules direct traffic to them.
    member vpc_lattice_configurations : ::Array(AWS::ECS::ServiceRevisionVpcLatticeConfiguration), "vpcLatticeConfigurations"

    define_shape_methods
  end

  # Describes the resources available for a container instance.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource, such as `CPU`, `MEMORY`, `PORTS`,
    # `PORTS_UDP`, or a user-defined resource.
    member name : ::String, "name"

    # The type of the resource. Valid values: `INTEGER`, `DOUBLE`, `LONG`,
    # or `STRINGSET`.
    member type_ : ::String, "type"

    # When the `doubleValue` type is set, the value of the resource must be
    # a double precision floating-point type.
    member double_value : ::Float64, "doubleValue", default: 0.0, converter: AWS::JSON::Float64Converter

    # When the `longValue` type is set, the value of the resource must be an
    # extended precision floating-point type.
    member long_value : ::Int64, "longValue", default: 0_i64

    # When the `integerValue` type is set, the value of the resource must be
    # an integer.
    member integer_value : ::Int32, "integerValue", default: 0

    # When the `stringSetValue` type is set, the value of the resource must
    # be a string type.
    member string_set_value : ::Array(::String), "stringSetValue"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource is in-use and can't be removed.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ResourceManagementType, ResourceManagementType,
    {Customer, "CUSTOMER", ""},
    {Ecs, "ECS", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource wasn't found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The type and amount of a resource to assign to a container. The
  # supported resource types are GPUs, Neuron devices, and Elastic Inference
  # accelerators. For more information, see [Working with GPUs on Amazon
  # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-gpu.html)
  # or [Working with Amazon Elastic Inference on Amazon
  # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-inference.html)
  # in the *Amazon Elastic Container Service Developer Guide*
  class ResourceRequirement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of resource to assign to a container.
    member type_ : (AWS::ECS::ResourceType | ::String), "type", converter: AWS::ECS::Converters::ResourceType, required: true

    # The value for the specified resource type.
    #
    # You must specify this parameter unless the type is `GPU` and you
    # specify `sharingStrategy`.
    #
    # When the type is `GPU`, the value is the number of physical `GPUs` the
    # Amazon ECS container agent reserves for the container. The number of
    # GPUs that's reserved for all containers in a task can't exceed the
    # number of available GPUs on the container instance that the task is
    # launched on. You can also specify `ALL` to allocate all available GPUs
    # on the instance to the container.
    #
    # When the type is `NeuronDevice`, the value must be `ALL`. This
    # allocates all available Neuron devices on the instance to the
    # container. Only one container in a task can specify `NeuronDevice`
    # resources. This resource type is only supported on Managed Instances.
    #
    # When the type is `InferenceAccelerator`, the `value` matches the
    # `deviceName` for an
    # [InferenceAccelerator](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_InferenceAccelerator.html)
    # specified in a task definition.
    member value : ::String, "value", default: ""

    # The strategy that the container uses to share a GPU with other
    # containers. Specify a sharing strategy only when the type is `GPU`.
    # For a GPU resource requirement, specify either `value` or
    # `sharingStrategy`, but not both. If you don't specify a sharing
    # strategy, the container has exclusive use of each GPU that Amazon ECS
    # assigns to it. The containers in a task that request GPUs must all use
    # the same option.
    #
    # You can use GPU sharing with tasks that run on Amazon EC2 instances or
    # Amazon ECS Managed Instances. Task definitions that require `EXTERNAL`
    # compatibility don't support GPU sharing.
    member sharing_strategy : AWS::ECS::SharingStrategy::Type, "sharingStrategy", converter: AWS::ECS::SharingStrategy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ResourceType, ResourceType,
    {Gpu, "GPU", ""},
    {InferenceAccelerator, "InferenceAccelerator", ""},
    {NeuronDevice, "NeuronDevice", ""},
  )

  # Information about the service deployment rollback.
  class Rollback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason the rollback happened. For example, the circuit breaker
    # initiated the rollback operation.
    member reason : ::String, "reason"

    # Time time that the rollback started. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the service revision deployed as part of the rollback.
    member service_revision_arn : ::String, "serviceRevisionArn"

    define_shape_methods
  end

  class RunTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The capacity provider strategy to use for the task.
    #
    # **Note:**
    #
    # If you want to use Amazon ECS Managed Instances, you must use the
    # `capacityProviderStrategy` request parameter and omit the `launchType`
    # request parameter.
    #
    # If a `capacityProviderStrategy` is specified, the `launchType`
    # parameter must be omitted. If no `capacityProviderStrategy` or
    # `launchType` is specified, the `defaultCapacityProviderStrategy` for
    # the cluster is used.
    #
    # When you use cluster auto scaling, you must specify
    # `capacityProviderStrategy` and not `launchType`.
    #
    # A capacity provider strategy can contain a maximum of 20 capacity
    # providers.
    member capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "capacityProviderStrategy"

    # The short name or full Amazon Resource Name (ARN) of the cluster to
    # run your task on. If you do not specify a cluster, the default cluster
    # is assumed.
    #
    # Each account receives a default cluster the first time you use the
    # service, but you may also create other clusters.
    member cluster : ::String, "cluster"

    # The number of instantiations of the specified task to place on your
    # cluster. You can specify up to 10 tasks for each call.
    member count : ::Int32, "count"

    # Specifies whether to use Amazon ECS managed tags for the task. For
    # more information, see [Tagging Your Amazon ECS
    # Resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member enable_ecs_managed_tags : ::Bool, "enableECSManagedTags"

    # Determines whether to use the execute command functionality for the
    # containers in this task. If `true`, this enables execute command
    # functionality on all containers in the task.
    #
    # If `true`, then the task definition must have a task role, or you must
    # provide one as an override.
    member enable_execute_command : ::Bool, "enableExecuteCommand"

    # The name of the task group to associate with the task. The default
    # value is the family name of the task definition (for example,
    # `family:my-family-name`).
    member group : ::String, "group"

    # The infrastructure to run your standalone task on. For more
    # information, see [Amazon ECS launch
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # If you want to use Amazon ECS Managed Instances, you must use the
    # `capacityProviderStrategy` request parameter and omit the `launchType`
    # request parameter.
    #
    # The `FARGATE` launch type runs your tasks on Fargate On-Demand
    # infrastructure.
    #
    # **Note:**
    #
    # Fargate Spot infrastructure is available for use but a capacity
    # provider strategy must be used. For more information, see [Fargate
    # capacity
    # providers](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/fargate-capacity-providers.html)
    # in the *Amazon ECS Developer Guide*.
    #
    # The `EC2` launch type runs your tasks on Amazon EC2 instances
    # registered to your cluster.
    #
    # The `EXTERNAL` launch type runs your tasks on your on-premises server
    # or virtual machine (VM) capacity registered to your cluster.
    #
    # A task can use either a launch type or a capacity provider strategy.
    # If a `launchType` is specified, the `capacityProviderStrategy`
    # parameter must be omitted.
    #
    # When you use cluster auto scaling, you must specify
    # `capacityProviderStrategy` and not `launchType`.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The network configuration for the task. This parameter is required for
    # task definitions that use the `awsvpc` network mode to receive their
    # own elastic network interface, and it isn't supported for other
    # network modes. For more information, see [Task
    # networking](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-networking.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # A list of container overrides in JSON format that specify the name of
    # a container in the specified task definition and the overrides it
    # should receive. You can override the default command for a container
    # (that's specified in the task definition or Docker image) with a
    # `command` override. You can also override existing environment
    # variables (that are specified in the task definition or Docker image)
    # on a container or add new environment variables to it with an
    # `environment` override.
    #
    # A total of 8192 characters are allowed for overrides. This limit
    # includes the JSON formatting characters of the override structure.
    member overrides : AWS::ECS::TaskOverride, "overrides"

    # An array of placement constraint objects to use for the task. You can
    # specify up to 10 constraints for each task (including constraints in
    # the task definition and those specified at runtime).
    member placement_constraints : ::Array(AWS::ECS::PlacementConstraint), "placementConstraints"

    # The placement strategy objects to use for the task. You can specify a
    # maximum of 5 strategy rules for each task.
    member placement_strategy : ::Array(AWS::ECS::PlacementStrategy), "placementStrategy"

    # The platform version the task uses. A platform version is only
    # specified for tasks hosted on Fargate. If one isn't specified, the
    # `LATEST` platform version is used. For more information, see [Fargate
    # platform
    # versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member platform_version : ::String, "platformVersion"

    # Specifies whether to propagate the tags from the task definition to
    # the task. If no value is specified, the tags aren't propagated. Tags
    # can only be propagated to the task during task creation. To add tags
    # to a task after task creation, use
    # the[TagResource](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_TagResource.html)
    # API action.
    #
    # **Note:**
    #
    # An error will be received if you specify the `SERVICE` option when
    # running a task.
    member propagate_tags : (AWS::ECS::PropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateTags

    # This parameter is only used by Amazon ECS. It is not intended for use
    # by customers.
    member reference_id : ::String, "referenceId"

    # An optional tag specified when a task is started. For example, if you
    # automatically trigger a task to run a batch process job, you could
    # apply a unique identifier for that job to your task with the
    # `startedBy` parameter. You can then identify which tasks belong to
    # that job by filtering the results of a
    # [ListTasks](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListTasks.html)
    # call with the `startedBy` value. Up to 128 letters (uppercase and
    # lowercase), numbers, hyphens (-), forward slash (/), and underscores
    # (_) are allowed.
    #
    # If a task is started by an Amazon ECS service, then the `startedBy`
    # parameter contains the deployment ID of the service that starts it.
    member started_by : ::String, "startedBy"

    # The metadata that you apply to the task to help you categorize and
    # organize them. Each tag consists of a key and an optional value, both
    # of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # **Required.**
    # The `family` and `revision` (`family:revision`) or full ARN of the
    # task definition to run. If a `revision` isn't specified, the latest
    # `ACTIVE` revision is used.
    #
    # The full ARN value must match the value that you specified as the
    # `Resource` of the principal's permissions policy.
    #
    # When you specify a task definition, you must either specify a specific
    # revision, or all revisions in the ARN.
    #
    # To specify a specific revision, include the revision number in the
    # ARN. For example, to specify revision 2, use
    # `arn:aws:ecs:us-east-1:111122223333:task-definition/TaskFamilyName:2`.
    #
    # To specify all revisions, use the wildcard (*) in the ARN. For
    # example, to specify all revisions, use
    # `arn:aws:ecs:us-east-1:111122223333:task-definition/TaskFamilyName:*`.
    #
    # For more information, see [Policy Resources for Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/security_iam_service-with-iam.html#security_iam_service-with-iam-id-based-policies-resources)
    # in the Amazon Elastic Container Service Developer Guide.
    member task_definition : ::String, "taskDefinition", required: true

    # An identifier that you provide to ensure the idempotency of the
    # request. It must be unique and is case sensitive. Up to 64 characters
    # are allowed. The valid characters are characters in the range of
    # 33-126, inclusive. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/ECS_Idempotency.html).
    member client_token : ::String, "clientToken"

    # The details of the volume that was `configuredAtLaunch`. You can
    # configure the size, volumeType, IOPS, throughput, snapshot and
    # encryption in
    # [TaskManagedEBSVolumeConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_TaskManagedEBSVolumeConfiguration.html).
    # The `name` of the volume must match the `name` from the task
    # definition.
    member volume_configurations : ::Array(AWS::ECS::TaskVolumeConfiguration), "volumeConfigurations"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capacity_provider_strategy="
      @capacity_provider_strategy.inspect(io)
      io << ", cluster="
      @cluster.inspect(io)
      io << ", count="
      @count.inspect(io)
      io << ", enable_ecs_managed_tags="
      @enable_ecs_managed_tags.inspect(io)
      io << ", enable_execute_command="
      @enable_execute_command.inspect(io)
      io << ", group="
      @group.inspect(io)
      io << ", launch_type="
      @launch_type.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", overrides="
      io << "[REDACTED]"
      io << ", placement_constraints="
      @placement_constraints.inspect(io)
      io << ", placement_strategy="
      @placement_strategy.inspect(io)
      io << ", platform_version="
      @platform_version.inspect(io)
      io << ", propagate_tags="
      @propagate_tags.inspect(io)
      io << ", reference_id="
      @reference_id.inspect(io)
      io << ", started_by="
      @started_by.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", task_definition="
      @task_definition.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", volume_configurations="
      @volume_configurations.inspect(io)
      io << ">"
    end
  end

  class RunTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A full description of the tasks that were run. The tasks that were
    # successfully placed on your cluster are described here.
    member tasks : ::Array(AWS::ECS::Task), "tasks"

    # Any failures associated with the call.
    #
    # For information about how to address failures, see [Service event
    # messages](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-event-messages.html#service-event-messages-list)
    # and [API failure
    # reasons](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/api_failures_messages.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", failures="
      @failures.inspect(io)
      io << ">"
    end
  end

  # Information about the platform for the Amazon ECS service or task.
  #
  # For more information about `RuntimePlatform`, see
  # [RuntimePlatform](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html#runtime-platform)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class RuntimePlatform
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CPU architecture.
    #
    # You can run your Linux tasks on an ARM-based platform by setting the
    # value to `ARM64`. This option is available for tasks that run on Linux
    # Amazon EC2 instance, Amazon ECS Managed Instances, or Linux containers
    # on Fargate.
    member cpu_architecture : (AWS::ECS::CPUArchitecture | ::String), "cpuArchitecture", converter: AWS::ECS::Converters::CPUArchitecture

    # The operating system.
    member operating_system_family : (AWS::ECS::OSFamily | ::String), "operatingSystemFamily", converter: AWS::ECS::Converters::OSFamily

    define_shape_methods
  end

  # The runtime platform that Amazon ECS applies to a service revision. This
  # value overrides the runtime platform specified in the task definition.
  # You can't set this value.
  class RuntimePlatformOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CPU architecture that tasks in this service revision run on. This
    # value might differ from the architecture declared in the task
    # definition—for example, when Amazon ECS detects an architecture
    # mismatch during an Amazon ECS Express deployment and runs tasks on a
    # different architecture. You can't set this value.
    #
    # Valid values:
    #
    # - `X86_64` - The x86 64-bit architecture.
    # - `ARM64` - The 64-bit ARM architecture.
    member cpu_architecture : ::String, "cpuArchitecture"

    define_shape_methods
  end

  # This parameter is specified when you're using an Amazon S3 Files file
  # system for task storage. For more information, see [Amazon S3 Files
  # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/s3files-volumes.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # **Important:**
  #
  # Your task definition must include a Task IAM Role. See [IAM role for
  # attaching your file system to Amazon Web Services compute
  # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-files-prereq-policies.html#s3-files-prereq-iam-compute-role)
  # for required permissions.
  class S3FilesVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full ARN of the S3 Files file system to mount.
    member file_system_arn : ::String, "fileSystemArn", required: true

    # The directory within the Amazon S3 Files file system to mount as the
    # root directory. If this parameter is omitted, the root of the Amazon
    # S3 Files file system will be used. Specifying `/` will have the same
    # effect as omitting this parameter.
    #
    # **Important:**
    #
    # If a S3 Files access point is specified in the `accessPointArn`, the
    # root directory parameter must either be omitted or set to `/` which
    # will enforce the path set on the S3 Files access point.
    member root_directory : ::String, "rootDirectory"

    # The port to use for sending encrypted data between the ECS host and
    # the S3 Files file system. If you do not specify a transit encryption
    # port, it will use the port selection strategy that the Amazon S3 Files
    # mount helper uses. For more information, see [S3 Files mount
    # helper](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-files-mounting.html).
    member transit_encryption_port : ::Int32, "transitEncryptionPort"

    # The full ARN of the S3 Files access point to use. If an access point
    # is specified, the root directory value specified in the
    # `S3FilesVolumeConfiguration` must either be omitted or set to `/`
    # which will enforce the path set on the S3 Files access point. For more
    # information, see [Creating S3 Files access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-files-access-points-creating.html).
    member access_point_arn : ::String, "accessPointArn"

    define_shape_methods
  end

  # A floating-point percentage of the desired number of tasks to place and
  # keep running in the task set.
  class Scale
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value, specified as a percent total of a service's `desiredCount`,
    # to scale the task set. Accepted values are numbers between 0 and 100.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    # The unit of measure for the scale value.
    member unit : (AWS::ECS::ScaleUnit | ::String), "unit", converter: AWS::ECS::Converters::ScaleUnit

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ScaleUnit, ScaleUnit,
    {Percent, "PERCENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::SchedulingStrategy, SchedulingStrategy,
    {Replica, "REPLICA", ""},
    {Daemon, "DAEMON", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::Scope, Scope,
    {Task, "task", ""},
    {Shared, "shared", ""},
  )

  # An object representing the secret to expose to your container. Secrets
  # can be exposed to a container in the following ways:
  #
  # - To inject sensitive data into your containers as environment
  #   variables, use the `secrets` container definition parameter.
  # - To reference sensitive information in the log configuration of a
  #   container, use the `secretOptions` container definition parameter.
  #
  # For more information, see [Specifying sensitive
  # data](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/specifying-sensitive-data.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class Secret
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the secret.
    member name : ::String, "name", required: true

    # **Required.**
    # The secret to expose to the container. The supported values are either
    # the full ARN of the Secrets Manager secret or the full ARN of the
    # parameter in the SSM Parameter Store.
    #
    # For information about the require Identity and Access Management
    # permissions, see [Required IAM permissions for Amazon ECS
    # secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/specifying-sensitive-data-secrets.html#secrets-iam)
    # (for Secrets Manager) or [Required IAM permissions for Amazon ECS
    # secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/specifying-sensitive-data-parameters.html)
    # (for Systems Manager Parameter store) in the *Amazon Elastic Container
    # Service Developer Guide*.
    #
    # **Note:**
    #
    # If the SSM Parameter Store parameter exists in the same Region as the
    # task you're launching, then you can use either the full ARN or name of
    # the parameter. If the parameter exists in a different Region, then the
    # full ARN must be specified.
    member value_from : ::String, "valueFrom", required: true

    define_shape_methods
  end

  struct ServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # These errors are usually caused by a server issue.
  class ServerException < ServiceError
    json_error ServerExceptionPayload, message: message, message_key: "message"
  end

  # Details on a service within a cluster.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN that identifies the service. For more information about the
    # ARN format, see [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-account-settings.html#ecs-resource-ids)
    # in the *Amazon ECS Developer Guide*.
    member service_arn : ::String, "serviceArn"

    # The name of your service. Up to 255 letters (uppercase and lowercase),
    # numbers, underscores, and hyphens are allowed. Service names must be
    # unique within a cluster. However, you can have similarly named
    # services in multiple clusters within a Region or across multiple
    # Regions.
    member service_name : ::String, "serviceName"

    # The Amazon Resource Name (ARN) of the cluster that hosts the service.
    member cluster_arn : ::String, "clusterArn"

    # A list of Elastic Load Balancing load balancer objects. It contains
    # the load balancer name, the container name, and the container port to
    # access from the load balancer. The container name is as it appears in
    # a container definition.
    member load_balancers : ::Array(AWS::ECS::LoadBalancer), "loadBalancers"

    # The details for the service discovery registries to assign to this
    # service. For more information, see [Service
    # Discovery](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-discovery.html).
    member service_registries : ::Array(AWS::ECS::ServiceRegistry), "serviceRegistries"

    # The status of the service. The valid values are `ACTIVE`, `DRAINING`,
    # or `INACTIVE`.
    member status : ::String, "status"

    # The desired number of instantiations of the task definition to keep
    # running on the service. This value is specified when the service is
    # created with
    # [CreateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateService.html)
    # , and it can be modified with
    # [UpdateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateService.html).
    member desired_count : ::Int32, "desiredCount", default: 0

    # The number of tasks in the cluster that are in the `RUNNING` state.
    member running_count : ::Int32, "runningCount", default: 0

    # The number of tasks in the cluster that are in the `PENDING` state.
    member pending_count : ::Int32, "pendingCount", default: 0

    # The launch type the service is using. When using the DescribeServices
    # API, this field is omitted if the service was created using a capacity
    # provider strategy.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The capacity provider strategy the service uses. When using the
    # DescribeServices API, this field is omitted if the service was created
    # using a launch type.
    member capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "capacityProviderStrategy"

    # The platform version to run your service on. A platform version is
    # only specified for tasks that are hosted on Fargate. If one isn't
    # specified, the `LATEST` platform version is used. For more
    # information, see [Fargate Platform
    # Versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member platform_version : ::String, "platformVersion"

    # The operating system that your tasks in the service run on. A platform
    # family is specified only for tasks using the Fargate launch type.
    #
    # All tasks that run as part of this service must use the same
    # `platformFamily` value as the service (for example, `LINUX`).
    member platform_family : ::String, "platformFamily"

    # The task definition to use for tasks in the service. This value is
    # specified when the service is created with
    # [CreateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateService.html),
    # and it can be modified with
    # [UpdateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateService.html).
    member task_definition : ::String, "taskDefinition"

    # Optional deployment parameters that control how many tasks run during
    # the deployment and the ordering of stopping and starting tasks.
    member deployment_configuration : AWS::ECS::DeploymentConfiguration, "deploymentConfiguration"

    # Information about a set of Amazon ECS tasks in either an CodeDeploy or
    # an `EXTERNAL` deployment. An Amazon ECS task set includes details such
    # as the desired number of tasks, how many tasks are running, and
    # whether the task set serves production traffic.
    member task_sets : ::Array(AWS::ECS::TaskSet), "taskSets"

    # The current state of deployments for the service.
    member deployments : ::Array(AWS::ECS::Deployment), "deployments"

    # The ARN of the IAM role that's associated with the service. It allows
    # the Amazon ECS container agent to register container instances with an
    # Elastic Load Balancing load balancer.
    member role_arn : ::String, "roleArn"

    # The event stream for your service. A maximum of 100 of the latest
    # events are displayed.
    member events : ::Array(AWS::ECS::ServiceEvent), "events"

    # The Unix timestamp for the time when the service was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the current service deployment.
    member current_service_deployment : ::String, "currentServiceDeployment"

    # The list of the service revisions.
    member current_service_revisions : ::Array(AWS::ECS::ServiceCurrentRevisionSummary), "currentServiceRevisions"

    # The placement constraints for the tasks in the service.
    member placement_constraints : ::Array(AWS::ECS::PlacementConstraint), "placementConstraints"

    # The placement strategy that determines how tasks for the service are
    # placed.
    member placement_strategy : ::Array(AWS::ECS::PlacementStrategy), "placementStrategy"

    # The VPC subnet and security group configuration for tasks that receive
    # their own elastic network interface by using the `awsvpc` networking
    # mode.
    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # The period of time, in seconds, that the Amazon ECS service scheduler
    # ignores unhealthy Elastic Load Balancing, VPC Lattice, and container
    # health checks after a task has first started.
    #
    # If your service has more running tasks than desired, unhealthy tasks
    # in the grace period might be stopped to reach the desired count.
    member health_check_grace_period_seconds : ::Int32, "healthCheckGracePeriodSeconds"

    # The scheduling strategy to use for the service. For more information,
    # see
    # [Services](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs_services.html).
    #
    # There are two service scheduler strategies available.
    #
    # - `REPLICA`-The replica scheduling strategy places and maintains the
    #   desired number of tasks across your cluster. By default, the service
    #   scheduler spreads tasks across Availability Zones. You can use task
    #   placement strategies and constraints to customize task placement
    #   decisions.
    # - `DAEMON`-The daemon scheduling strategy deploys exactly one task on
    #   each active container instance. This task meets all of the task
    #   placement constraints that you specify in your cluster. The service
    #   scheduler also evaluates the task placement constraints for running
    #   tasks. It stop tasks that don't meet the placement constraints.
    #   Fargate tasks don't support the `DAEMON` scheduling strategy.
    member scheduling_strategy : (AWS::ECS::SchedulingStrategy | ::String), "schedulingStrategy", converter: AWS::ECS::Converters::SchedulingStrategy

    # The deployment controller type the service is using.
    member deployment_controller : AWS::ECS::DeploymentController, "deploymentController"

    # The metadata that you apply to the service to help you categorize and
    # organize them. Each tag consists of a key and an optional value. You
    # define bot the key and value.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The principal that created the service.
    member created_by : ::String, "createdBy"

    # Determines whether to use Amazon ECS managed tags for the tasks in the
    # service. For more information, see [Tagging Your Amazon ECS
    # Resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member enable_ecs_managed_tags : ::Bool, "enableECSManagedTags", default: false

    # Determines whether to propagate the tags from the task definition or
    # the service to the task. If no value is specified, the tags aren't
    # propagated.
    member propagate_tags : (AWS::ECS::PropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateTags

    # Determines whether the execute command functionality is turned on for
    # the service. If `true`, the execute command functionality is turned on
    # for all containers in tasks as part of the service.
    member enable_execute_command : ::Bool, "enableExecuteCommand", default: false

    # Indicates whether to use Availability Zone rebalancing for the
    # service.
    #
    # For more information, see [Balancing an Amazon ECS service across
    # Availability
    # Zones](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-rebalancing.html)
    # in the *Amazon Elastic Container Service Developer Guide* .
    #
    # The default behavior of `AvailabilityZoneRebalancing` differs between
    # create and update requests:
    #
    # - For create service requests, when no value is specified for
    #   `AvailabilityZoneRebalancing`, Amazon ECS defaults the value to
    #   `ENABLED`.
    # - For update service requests, when no value is specified for
    #   `AvailabilityZoneRebalancing`, Amazon ECS defaults to the existing
    #   service’s `AvailabilityZoneRebalancing` value. If the service
    #   never had an `AvailabilityZoneRebalancing` value set, Amazon ECS
    #   treats this as `DISABLED`.
    member availability_zone_rebalancing : (AWS::ECS::AvailabilityZoneRebalancing | ::String), "availabilityZoneRebalancing", converter: AWS::ECS::Converters::AvailabilityZoneRebalancing

    # Identifies whether an ECS Service is an Express Service managed by
    # ECS, or managed by the customer. The valid values are `ECS` and
    # `CUSTOMER`
    member resource_management_type : (AWS::ECS::ResourceManagementType | ::String), "resourceManagementType", converter: AWS::ECS::Converters::ResourceManagementType

    define_shape_methods
  end

  # Configuration for Service Connect access logging. Access logs provide
  # detailed information about requests made to your service, including
  # request patterns, response codes, and timing data for debugging and
  # monitoring purposes.
  #
  # **Note:**
  #
  # To enable access logs, you must also specify a `logConfiguration` in the
  # `serviceConnectConfiguration`.
  class ServiceConnectAccessLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format for Service Connect access log output. Choose TEXT for
    # human-readable logs or JSON for structured data that integrates well
    # with log analysis tools.
    member format : (AWS::ECS::ServiceConnectAccessLoggingFormat | ::String), "format", converter: AWS::ECS::Converters::ServiceConnectAccessLoggingFormat, required: true

    # Specifies whether to include query parameters in Service Connect
    # access logs.
    #
    # When enabled, query parameters from HTTP requests are included in the
    # access logs. Consider security and privacy implications when enabling
    # this feature, as query parameters may contain sensitive information
    # such as request IDs and tokens. By default, this parameter is
    # `DISABLED`.
    member include_query_parameters : (AWS::ECS::ServiceConnectIncludeQueryParameters | ::String), "includeQueryParameters", converter: AWS::ECS::Converters::ServiceConnectIncludeQueryParameters

    define_shape_methods
  end

  # The format for Service Connect access log output. Choose TEXT for
  # human-readable logs or JSON for structured data that integrates well
  # with log analysis tools.
  ::AWS::Core.define_aws_enum(::AWS::ECS::ServiceConnectAccessLoggingFormat, ServiceConnectAccessLoggingFormat,
    {Text, "TEXT", ""},
    {Json, "JSON", ""},
  )

  # Each alias ("endpoint") is a fully-qualified name and port number that
  # other tasks ("clients") can use to connect to this service.
  #
  # Each name and port mapping must be unique within the namespace.
  #
  # Tasks that run in a namespace can use short names to connect to services
  # in the namespace. Tasks can connect to services across all of the
  # clusters in the namespace. Tasks connect through a managed proxy
  # container that collects logs and metrics for increased visibility. Only
  # the tasks that Amazon ECS services create are supported with Service
  # Connect. For more information, see [Service
  # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ServiceConnectClientAlias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The listening port number for the Service Connect proxy. This port is
    # available inside of all of the tasks within the same namespace.
    #
    # To avoid changing your applications in client Amazon ECS services, set
    # this to the same port that the client application uses by default. For
    # more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member port : ::Int32, "port", required: true

    # The `dnsName` is the name that you use in the applications of client
    # tasks to connect to this service. The name must be a valid DNS name
    # but doesn't need to be fully-qualified. The name can include up to 127
    # characters. The name can include lowercase letters, numbers,
    # underscores (_), hyphens (-), and periods (.). The name can't start
    # with a hyphen.
    #
    # If this parameter isn't specified, the default value of
    # `discoveryName.namespace` is used. If the `discoveryName` isn't
    # specified, the port mapping name from the task definition is used in
    # `portName.namespace`.
    #
    # To avoid changing your applications in client Amazon ECS services, set
    # this to the same name that the client application uses by default. For
    # example, a few common names are `database`, `db`, or the lowercase
    # name of a database, such as `mysql` or `redis`. For more information,
    # see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member dns_name : ::String, "dnsName"

    # The configuration for test traffic routing rules used during
    # blue/green deployments with Amazon ECS Service Connect. This allows
    # you to route a portion of traffic to the new service revision of your
    # service for testing before shifting all production traffic.
    member test_traffic_rules : AWS::ECS::ServiceConnectTestTrafficRules, "testTrafficRules"

    define_shape_methods
  end

  # The Service Connect configuration of your Amazon ECS service. The
  # configuration for this service to discover and connect to services, and
  # be discovered by, and connected from, other services within a namespace.
  #
  # Tasks that run in a namespace can use short names to connect to services
  # in the namespace. Tasks can connect to services across all of the
  # clusters in the namespace. Tasks connect through a managed proxy
  # container that collects logs and metrics for increased visibility. Only
  # the tasks that Amazon ECS services create are supported with Service
  # Connect. For more information, see [Service
  # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ServiceConnectConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether to use Service Connect with this service.
    member enabled : ::Bool, "enabled", default: false, required: true

    # The namespace name or full Amazon Resource Name (ARN) of the Cloud Map
    # namespace for use with Service Connect. The namespace must be in the
    # same Amazon Web Services Region as the Amazon ECS service and cluster.
    # The type of namespace doesn't affect Service Connect. For more
    # information about Cloud Map, see [Working with
    # Services](https://docs.aws.amazon.com/cloud-map/latest/dg/working-with-services.html)
    # in the *Cloud Map Developer Guide*.
    member namespace : ::String, "namespace"

    # The list of Service Connect service objects. These are names and
    # aliases (also known as endpoints) that are used by other Amazon ECS
    # services to connect to this service.
    #
    # This field is not required for a "client" Amazon ECS service that's a
    # member of a namespace only to connect to other services within the
    # namespace. An example of this would be a frontend application that
    # accepts incoming requests from either a load balancer that's attached
    # to the service or by other means.
    #
    # An object selects a port from the task definition, assigns a name for
    # the Cloud Map service, and a list of aliases (endpoints) and ports for
    # client applications to refer to this service.
    member services : ::Array(AWS::ECS::ServiceConnectService), "services"

    member log_configuration : AWS::ECS::LogConfiguration, "logConfiguration"

    # The configuration for Service Connect access logging. Access logs
    # capture detailed information about requests made to your service,
    # including request patterns, response codes, and timing data. They can
    # be useful for debugging connectivity issues, monitoring service
    # performance, and auditing service-to-service communication for
    # security and compliance purposes.
    #
    # **Note:**
    #
    # To enable access logs, you must also specify a `logConfiguration` in
    # the `serviceConnectConfiguration`.
    member access_log_configuration : AWS::ECS::ServiceConnectAccessLogConfiguration, "accessLogConfiguration"

    # The settings for the Service Connect proxy container that Amazon ECS
    # adds to each task in this service. Each object in the list sets
    # exactly one setting, and each setting can appear only once in the
    # list.
    #
    # Your changes to these settings apply only to tasks that Amazon ECS
    # launches after you update the service. Your running tasks keep their
    # existing settings until Amazon ECS replaces them. If you update the
    # `serviceConnectConfiguration` of your service and don't include
    # `containerConfigurations`, the proxy container settings return to
    # their defaults.
    member container_configurations : ::Array(AWS::ECS::ServiceConnectContainerConfiguration::Type), "containerConfigurations", converter: AWS::ECS::ServiceConnectContainerConfiguration::JSONArrayConverter

    define_shape_methods
  end

  # Contains a configuration setting for the Service Connect proxy container,
  # such as the log level. Specify exactly one member in each object.
  module ServiceConnectContainerConfiguration
    module Readers
      define_variant_readers(
        {as_log_level, Variants::LogLevel, (AWS::ECS::ServiceConnectContainerLogLevel | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The log level of the Service Connect proxy container. Set the log
      # level to `debug` to collect more detailed proxy logs when you
      # troubleshoot connectivity issues between services, and set it back to
      # `info` when you finish. Debug logging increases the volume of logs
      # that the proxy container writes. If you don't specify a log level, the
      # default is `info`.
      class LogLevel
        getter value : (AWS::ECS::ServiceConnectContainerLogLevel | ::String)

        def initialize(@value : (AWS::ECS::ServiceConnectContainerLogLevel | ::String))
        end

        include Readers
        override_variant_reader(as_log_level, (AWS::ECS::ServiceConnectContainerLogLevel | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ECS::Converters::ServiceConnectContainerLogLevel.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ECS::Converters::ServiceConnectContainerLogLevel.to_json(value, json)
        end
      end
    end

    alias Type = Variants::LogLevel | Unknown

    define_variant_factories(
      {log_level, LogLevel, (AWS::ECS::ServiceConnectContainerLogLevel | ::String)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "logLevel" then Variants::LogLevel.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServiceConnectContainerConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServiceConnectContainerConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::LogLevel then "logLevel"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::ServiceConnectContainerConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::ServiceConnectContainerConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::ServiceConnectContainerConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::ServiceConnectContainerConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::ServiceConnectContainerConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The log level of the Service Connect proxy container.
  #
  # Valid values:
  #
  # - `debug` - Collects more detailed proxy logs for troubleshooting
  #   connectivity issues between services.
  # - `info` - The default log level.
  ::AWS::Core.define_aws_enum(::AWS::ECS::ServiceConnectContainerLogLevel, ServiceConnectContainerLogLevel,
    {Debug, "debug", ""},
    {Info, "info", ""},
  )

  # Controls whether query parameters are included in Service Connect access
  # logs. Consider security and privacy implications when enabling this
  # feature. By default, this parameter is `DISABLED`.
  ::AWS::Core.define_aws_enum(::AWS::ECS::ServiceConnectIncludeQueryParameters, ServiceConnectIncludeQueryParameters,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # The Service Connect service object configuration. For more information,
  # see [Service
  # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ServiceConnectService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `portName` must match the name of one of the `portMappings` from
    # all the containers in the task definition of this Amazon ECS service.
    member port_name : ::String, "portName", required: true

    # The `discoveryName` is the name of the new Cloud Map service that
    # Amazon ECS creates for this Amazon ECS service. This must be unique
    # within the Cloud Map namespace. The name can contain up to 64
    # characters. The name can include lowercase letters, numbers,
    # underscores (_), and hyphens (-). The name can't start with a hyphen.
    #
    # If the `discoveryName` isn't specified, the port mapping name from the
    # task definition is used in `portName.namespace`.
    member discovery_name : ::String, "discoveryName"

    # The list of client aliases for this Service Connect service. You use
    # these to assign names that can be used by client applications. The
    # maximum number of client aliases that you can have in this list is 1.
    #
    # Each alias ("endpoint") is a fully-qualified name and port number that
    # other Amazon ECS tasks ("clients") can use to connect to this service.
    #
    # Each name and port mapping must be unique within the namespace.
    #
    # For each `ServiceConnectService`, you must provide at least one
    # `clientAlias` with one `port`.
    member client_aliases : ::Array(AWS::ECS::ServiceConnectClientAlias), "clientAliases"

    # The port number for the Service Connect proxy to listen on.
    #
    # Use the value of this field to bypass the proxy for traffic on the
    # port number specified in the named `portMapping` in the task
    # definition of this application, and then use it in your VPC security
    # groups to allow traffic into the proxy for this Amazon ECS service.
    #
    # In `awsvpc` mode and Fargate, the default value is the container port
    # number. The container port number is in the `portMapping` in the task
    # definition. In bridge mode, the default value is the ephemeral port of
    # the Service Connect proxy.
    member ingress_port_override : ::Int32, "ingressPortOverride"

    # A reference to an object that represents the configured timeouts for
    # Service Connect.
    member timeout : AWS::ECS::TimeoutConfiguration, "timeout"

    # A reference to an object that represents a Transport Layer Security
    # (TLS) configuration.
    member tls : AWS::ECS::ServiceConnectTlsConfiguration, "tls"

    define_shape_methods
  end

  # The Service Connect resource. Each configuration maps a discovery name
  # to a Cloud Map service name. The data is stored in Cloud Map as part of
  # the Service Connect configuration for each discovery name of this Amazon
  # ECS service.
  #
  # A task can resolve the `dnsName` for each of the `clientAliases` of a
  # service. However a task can't resolve the discovery names. If you want
  # to connect to a service, refer to the `ServiceConnectConfiguration` of
  # that service for the list of `clientAliases` that you can use.
  class ServiceConnectServiceResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The discovery name of this Service Connect resource.
    #
    # The `discoveryName` is the name of the new Cloud Map service that
    # Amazon ECS creates for this Amazon ECS service. This must be unique
    # within the Cloud Map namespace. The name can contain up to 64
    # characters. The name can include lowercase letters, numbers,
    # underscores (_), and hyphens (-). The name can't start with a hyphen.
    #
    # If the `discoveryName` isn't specified, the port mapping name from the
    # task definition is used in `portName.namespace`.
    member discovery_name : ::String, "discoveryName"

    # The Amazon Resource Name (ARN) for the service in Cloud Map that
    # matches the discovery name for this Service Connect resource. You can
    # use this ARN in other integrations with Cloud Map. However, Service
    # Connect can't ensure connectivity outside of Amazon ECS.
    member discovery_arn : ::String, "discoveryArn"

    define_shape_methods
  end

  # The header matching rules for test traffic routing in Amazon ECS
  # blue/green deployments. These rules determine how incoming requests are
  # matched based on HTTP headers to route test traffic to the new service
  # revision.
  class ServiceConnectTestTrafficHeaderMatchRules
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exact value that the HTTP header must match for the test traffic
    # routing rule to apply. This provides precise control over which
    # requests are routed to the new service revision during blue/green
    # deployments.
    member exact : ::String, "exact", required: true

    define_shape_methods
  end

  # The HTTP header rules used to identify and route test traffic during
  # Amazon ECS blue/green deployments. These rules specify which HTTP
  # headers to examine and what values to match for routing decisions.
  #
  # For more information, see [Service Connect for Amazon ECS blue/green
  # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect-blue-green.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ServiceConnectTestTrafficHeaderRules
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the HTTP header to examine for test traffic routing.
    # Common examples include custom headers like `X-Test-Version` or
    # `X-Canary-Request` that can be used to identify test traffic.
    member name : ::String, "name", required: true

    # The header value matching configuration that determines how the HTTP
    # header value is evaluated for test traffic routing decisions.
    member value : AWS::ECS::ServiceConnectTestTrafficHeaderMatchRules, "value"

    define_shape_methods
  end

  # The test traffic routing configuration for Amazon ECS blue/green
  # deployments. This configuration allows you to define rules for routing
  # specific traffic to the new service revision during the deployment
  # process, allowing for safe testing before full production traffic shift.
  #
  # For more information, see [Service Connect for Amazon ECS blue/green
  # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect-blue-green.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class ServiceConnectTestTrafficRules
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP header-based routing rules that determine which requests
    # should be routed to the new service version during blue/green
    # deployment testing. These rules provide fine-grained control over test
    # traffic routing based on request headers.
    member header : AWS::ECS::ServiceConnectTestTrafficHeaderRules, "header", required: true

    define_shape_methods
  end

  # The certificate root authority that secures your service.
  class ServiceConnectTlsCertificateAuthority
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Amazon Web Services Private Certificate Authority
    # certificate.
    member aws_pca_authority_arn : ::String, "awsPcaAuthorityArn"

    define_shape_methods
  end

  # The key that encrypts and decrypts your resources for Service Connect
  # TLS.
  class ServiceConnectTlsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The signer certificate authority.
    member issuer_certificate_authority : AWS::ECS::ServiceConnectTlsCertificateAuthority, "issuerCertificateAuthority", required: true

    # The Amazon Web Services Key Management Service key.
    member kms_key : ::String, "kmsKey"

    # The Amazon Resource Name (ARN) of the IAM role that's associated with
    # the Service Connect TLS.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # The summary of the current service revision configuration
  class ServiceCurrentRevisionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the current service revision.
    member arn : ::String, "arn"

    # The number of requested tasks in the current service revision
    member requested_task_count : ::Int32, "requestedTaskCount", default: 0

    # The number of running tasks of the current service revision
    member running_task_count : ::Int32, "runningTaskCount", default: 0

    # The number of pending tasks in the current service revision
    member pending_task_count : ::Int32, "pendingTaskCount", default: 0

    define_shape_methods
  end

  # Information about the service deployment.
  #
  # Service deployments provide a comprehensive view of your deployments.
  # For information about service deployments, see [View service history
  # using Amazon ECS service
  # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-deployment.html)
  # in the *Amazon Elastic Container Service Developer Guide* .
  class ServiceDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the service deployment.
    member service_deployment_arn : ::String, "serviceDeploymentArn"

    # The ARN of the service for this service deployment.
    member service_arn : ::String, "serviceArn"

    # The ARN of the cluster that hosts the service.
    member cluster_arn : ::String, "clusterArn"

    # The time the service deployment was created. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the service deployment statred. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the service deployment finished. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member finished_at : ::Time, "finishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the service deployment stopped. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    #
    # The service deployment stops when any of the following actions happen:
    #
    # - A user manually stops the deployment
    # - The rollback option is not in use for the failure detection
    #   mechanism (the circuit breaker or alarm-based) and the service
    #   fails.
    member stopped_at : ::Time, "stoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time that the service deployment was last updated. The format is
    # yyyy-MM-dd HH:mm:ss.SSSSSS.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The currently deployed workload configuration.
    member source_service_revisions : ::Array(AWS::ECS::ServiceRevisionSummary), "sourceServiceRevisions"

    # The workload configuration being deployed.
    member target_service_revision : AWS::ECS::ServiceRevisionSummary, "targetServiceRevision"

    # The service deployment state.
    member status : (AWS::ECS::ServiceDeploymentStatus | ::String), "status", converter: AWS::ECS::Converters::ServiceDeploymentStatus

    # Information about why the service deployment is in the current status.
    # For example, the circuit breaker detected a failure.
    member status_reason : ::String, "statusReason"

    # The current lifecycle stage of the deployment. Possible values
    # include:
    #
    # - RECONCILE_SERVICE The reconciliation stage that only happens when
    #   you start a new service deployment with more than 1 service revision
    #   in an ACTIVE state.
    # - PRE_SCALE_UP The green service revision has not started. The blue
    #   service revision is handling 100% of the production traffic. There
    #   is no test traffic.
    # - SCALE_UP The stage when the green service revision scales up to 100%
    #   and launches new tasks. The green service revision is not serving
    #   any traffic at this point.
    # - POST_SCALE_UP The green service revision has started. The blue
    #   service revision is handling 100% of the production traffic. There
    #   is no test traffic.
    # - TEST_TRAFFIC_SHIFT The blue and green service revisions are running.
    #   The blue service revision handles 100% of the production traffic.
    #   The green service revision is migrating from 0% to 100% of test
    #   traffic.
    # - POST_TEST_TRAFFIC_SHIFT The test traffic shift is complete. The
    #   green service revision handles 100% of the test traffic.
    # - PRE_PRODUCTION_TRAFFIC_SHIFT Occurs before production traffic shift.
    #   For linear and canary deployments, this stage is invoked before
    #   every traffic shift step.
    # - PRODUCTION_TRAFFIC_SHIFT Production traffic is shifting to the green
    #   service revision. The green service revision is migrating from 0% to
    #   100% of production traffic. For linear and canary deployments, this
    #   stage is invoked at every traffic shift step.
    # - POST_PRODUCTION_TRAFFIC_SHIFT The production traffic shift is
    #   complete.
    # - BAKE_TIME The stage when both blue and green service revisions are
    #   running simultaneously after the production traffic has shifted.
    # - CLEAN_UP The stage when the blue service revision has completely
    #   scaled down to 0 running tasks. The green service revision is now
    #   the production service revision after this stage.
    member lifecycle_stage : (AWS::ECS::ServiceDeploymentLifecycleStage | ::String), "lifecycleStage", converter: AWS::ECS::Converters::ServiceDeploymentLifecycleStage

    # The details of the lifecycle hooks for the current service deployment.
    member lifecycle_hook_details : ::Array(AWS::ECS::DeploymentLifecycleHookDetail), "lifecycleHookDetails"

    member deployment_configuration : AWS::ECS::DeploymentConfiguration, "deploymentConfiguration"

    # The rollback options the service deployment uses when the deployment
    # fails.
    member rollback : AWS::ECS::Rollback, "rollback"

    # The circuit breaker configuration that determines a service deployment
    # failed.
    member deployment_circuit_breaker : AWS::ECS::ServiceDeploymentCircuitBreaker, "deploymentCircuitBreaker"

    # The CloudWatch alarms that determine when a service deployment fails.
    member alarms : AWS::ECS::ServiceDeploymentAlarms, "alarms"

    define_shape_methods
  end

  # The CloudWatch alarms used to determine a service deployment failed.
  #
  # Amazon ECS considers the service deployment as failed when any of the
  # alarms move to the `ALARM` state. For more information, see [How
  # CloudWatch alarms detect Amazon ECS deployment
  # failures](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-alarm-failure.html)
  # in the Amazon ECS Developer Guide.
  class ServiceDeploymentAlarms
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the alarms check. Amazon ECS is not using alarms for
    # service deployment failures when the status is `DISABLED`.
    member status : (AWS::ECS::ServiceDeploymentRollbackMonitorsStatus | ::String), "status", converter: AWS::ECS::Converters::ServiceDeploymentRollbackMonitorsStatus

    # The name of the CloudWatch alarms that determine when a service
    # deployment failed. A "," separates the alarms.
    member alarm_names : ::Array(::String), "alarmNames"

    # One or more CloudWatch alarm names that have been triggered during the
    # service deployment. A "," separates the alarm names.
    member triggered_alarm_names : ::Array(::String), "triggeredAlarmNames"

    define_shape_methods
  end

  # The service deployment properties that are retured when you call
  # `ListServiceDeployments`.
  #
  # This provides a high-level overview of the service deployment.
  class ServiceDeploymentBrief
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the service deployment.
    member service_deployment_arn : ::String, "serviceDeploymentArn"

    # The ARN of the service for this service deployment.
    member service_arn : ::String, "serviceArn"

    # The ARN of the cluster that hosts the service.
    member cluster_arn : ::String, "clusterArn"

    # The time that the service deployment statred. The format is yyyy-MM-dd
    # HH:mm:ss.SSSSSS.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time that the service deployment was created. The format is
    # yyyy-MM-dd HH:mm:ss.SSSSSS.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time that the service deployment completed. The format is
    # yyyy-MM-dd HH:mm:ss.SSSSSS.
    member finished_at : ::Time, "finishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the service revision being deplyed.
    member target_service_revision_arn : ::String, "targetServiceRevisionArn"

    # The status of the service deployment
    member status : (AWS::ECS::ServiceDeploymentStatus | ::String), "status", converter: AWS::ECS::Converters::ServiceDeploymentStatus

    # Information about why the service deployment is in the current status.
    # For example, the circuit breaker detected a deployment failure.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # Information about the circuit breaker used to determine when a service
  # deployment has failed.
  #
  # The deployment circuit breaker is the rolling update mechanism that
  # determines if the tasks reach a steady state. The deployment circuit
  # breaker has an option that will automatically roll back a failed
  # deployment to the last cpompleted service revision. For more
  # information, see [How the Amazon ECS deployment circuit breaker detects
  # failures](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-circuit-breaker.html)
  # in the*Amazon ECS Developer Guide*.
  class ServiceDeploymentCircuitBreaker
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The circuit breaker status. Amazon ECS is not using the circuit
    # breaker for service deployment failures when the status is `DISABLED`.
    member status : (AWS::ECS::ServiceDeploymentRollbackMonitorsStatus | ::String), "status", converter: AWS::ECS::Converters::ServiceDeploymentRollbackMonitorsStatus

    # The number of times the circuit breaker detected a service deploymeny
    # failure.
    member failure_count : ::Int32, "failureCount", default: 0

    # The threshhold which determines that the service deployment failed.
    #
    # The deployment circuit breaker calculates the threshold value, and
    # then uses the value to determine when to move the deployment to a
    # FAILED state. The deployment circuit breaker has a minimum threshold
    # of 3 and a maximum threshold of 200. and uses the values in the
    # following formula to determine the deployment failure.
    #
    # `0.5 * desired task count`
    member threshold : ::Int32, "threshold", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ServiceDeploymentLifecycleStage, ServiceDeploymentLifecycleStage,
    {ReconcileService, "RECONCILE_SERVICE", ""},
    {PreScaleUp, "PRE_SCALE_UP", ""},
    {ScaleUp, "SCALE_UP", ""},
    {PostScaleUp, "POST_SCALE_UP", ""},
    {TestTrafficShift, "TEST_TRAFFIC_SHIFT", ""},
    {PostTestTrafficShift, "POST_TEST_TRAFFIC_SHIFT", ""},
    {ProductionTrafficShift, "PRODUCTION_TRAFFIC_SHIFT", ""},
    {PostProductionTrafficShift, "POST_PRODUCTION_TRAFFIC_SHIFT", ""},
    {BakeTime, "BAKE_TIME", ""},
    {CleanUp, "CLEAN_UP", ""},
  )

  struct ServiceDeploymentNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service deploy ARN that you specified in the
  # `ContinueServiceDeployment` doesn't exist. You can use
  # `ListServiceDeployments` to retrieve the service deployment ARNs.
  class ServiceDeploymentNotFoundException < ServiceError
    json_error ServiceDeploymentNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ServiceDeploymentRollbackMonitorsStatus, ServiceDeploymentRollbackMonitorsStatus,
    {Triggered, "TRIGGERED", ""},
    {Monitoring, "MONITORING", ""},
    {MonitoringComplete, "MONITORING_COMPLETE", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::ServiceDeploymentStatus, ServiceDeploymentStatus,
    {Pending, "PENDING", ""},
    {Successful, "SUCCESSFUL", ""},
    {Stopped, "STOPPED", ""},
    {StopRequested, "STOP_REQUESTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {RollbackRequested, "ROLLBACK_REQUESTED", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackSuccessful, "ROLLBACK_SUCCESSFUL", ""},
    {RollbackFailed, "ROLLBACK_FAILED", ""},
  )

  # The details for an event that's associated with a service.
  class ServiceEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID string for the event.
    member id : ::String, "id"

    # The Unix timestamp for the time when the event was triggered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The event message.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::ServiceField, ServiceField,
    {Tags, "TAGS", ""},
  )

  # The configuration for the Amazon EBS volume that Amazon ECS creates and
  # manages on your behalf. These settings are used to create each Amazon
  # EBS volume, with one volume created for each task in the service. For
  # information about the supported launch types and operating systems, see
  # [Supported operating systems and launch
  # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-volumes.html#ebs-volumes-configuration)
  # in the*Amazon Elastic Container Service Developer Guide*.
  #
  # Many of these parameters map 1:1 with the Amazon EBS `CreateVolume` API
  # request parameters.
  class ServiceManagedEBSVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM role to associate with this volume. This is the
    # Amazon ECS infrastructure IAM role that is used to manage your Amazon
    # Web Services infrastructure. We recommend using the Amazon ECS-managed
    # `AmazonECSInfrastructureRolePolicyForVolumes` IAM policy with this
    # role. For more information, see [Amazon ECS infrastructure IAM
    # role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/infrastructure_IAM_role.html)
    # in the *Amazon ECS Developer Guide*.
    member role_arn : ::String, "roleArn", required: true

    # Indicates whether the volume should be encrypted. If you turn on
    # Region-level Amazon EBS encryption by default but set this value as
    # `false`, the setting is overridden and the volume is encrypted with
    # the KMS key specified for Amazon EBS encryption by default. This
    # parameter maps 1:1 with the `Encrypted` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    member encrypted : ::Bool, "encrypted"

    # The Amazon Resource Name (ARN) identifier of the Amazon Web Services
    # Key Management Service key to use for Amazon EBS encryption. When a
    # key is specified using this parameter, it overrides Amazon EBS default
    # encryption or any KMS key that you specified for cluster-level managed
    # storage encryption. This parameter maps 1:1 with the `KmsKeyId`
    # parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*. For more information about
    # encrypting Amazon EBS volumes attached to tasks, see [Encrypt data
    # stored in Amazon EBS volumes attached to Amazon ECS
    # tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-kms-encryption.html).
    #
    # **Important:**
    #
    # Amazon Web Services authenticates the Amazon Web Services Key
    # Management Service key asynchronously. Therefore, if you specify an
    # ID, alias, or ARN that is invalid, the action can appear to complete,
    # but eventually fails.
    member kms_key_id : ::String, "kmsKeyId"

    # The volume type. This parameter maps 1:1 with the `VolumeType`
    # parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*. For more information, see [Amazon
    # EBS volume
    # types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-volume-types.html)
    # in the *Amazon EC2 User Guide*.
    #
    # The following are the supported volume types.
    #
    # - General Purpose SSD: `gp2`|`gp3`
    # - Provisioned IOPS SSD: `io1`|`io2`
    # - Throughput Optimized HDD: `st1`
    # - Cold HDD: `sc1`
    # - Magnetic: `standard` The magnetic volume type is not supported on
    #   Fargate.
    member volume_type : ::String, "volumeType"

    # The size of the volume in GiB. You must specify either a volume size
    # or a snapshot ID. If you specify a snapshot ID, the snapshot size is
    # used for the volume size by default. You can optionally specify a
    # volume size greater than or equal to the snapshot size. This parameter
    # maps 1:1 with the `Size` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    #
    # The following are the supported volume size values for each volume
    # type.
    #
    # - `gp2` and `gp3`: 1-16,384
    # - `io1` and `io2`: 4-16,384
    # - `st1` and `sc1`: 125-16,384
    # - `standard`: 1-1,024
    member size_in_gi_b : ::Int32, "sizeInGiB"

    # The snapshot that Amazon ECS uses to create volumes for attachment to
    # tasks maintained by the service. You must specify either `snapshotId`
    # or `sizeInGiB` in your volume configuration. This parameter maps 1:1
    # with the `SnapshotId` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    member snapshot_id : ::String, "snapshotId"

    # The rate, in MiB/s, at which data is fetched from a snapshot of an
    # existing EBS volume to create new volumes for attachment to the tasks
    # maintained by the service. This property can be specified only if you
    # specify a `snapshotId`. For more information, see [Initialize Amazon
    # EBS
    # volumes](https://docs.aws.amazon.com/ebs/latest/userguide/initalize-volume.html)
    # in the *Amazon EBS User Guide*.
    member volume_initialization_rate : ::Int32, "volumeInitializationRate"

    # The number of I/O operations per second (IOPS). For `gp3`, `io1`, and
    # `io2` volumes, this represents the number of IOPS that are provisioned
    # for the volume. For `gp2` volumes, this represents the baseline
    # performance of the volume and the rate at which the volume accumulates
    # I/O credits for bursting.
    #
    # The following are the supported values for each volume type.
    #
    # - `gp3`: 3,000 - 16,000 IOPS
    # - `io1`: 100 - 64,000 IOPS
    # - `io2`: 100 - 256,000 IOPS
    #
    # This parameter is required for `io1` and `io2` volume types. The
    # default for `gp3` volumes is `3,000 IOPS`. This parameter is not
    # supported for `st1`, `sc1`, or `standard` volume types.
    #
    # This parameter maps 1:1 with the `Iops` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    member iops : ::Int32, "iops"

    # The throughput to provision for a volume, in MiB/s, with a maximum of
    # 1,000 MiB/s. This parameter maps 1:1 with the `Throughput` parameter
    # of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    #
    # **Important:**
    #
    # This parameter is only supported for the `gp3` volume type.
    member throughput : ::Int32, "throughput"

    # The tags to apply to the volume. Amazon ECS applies service-managed
    # tags by default. This parameter maps 1:1 with the
    # `TagSpecifications.N` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    member tag_specifications : ::Array(AWS::ECS::EBSTagSpecification), "tagSpecifications"

    # The filesystem type for the volume. For volumes created from a
    # snapshot, you must specify the same filesystem type that the volume
    # was using when the snapshot was created. If there is a filesystem type
    # mismatch, the tasks will fail to start.
    #
    # The available Linux filesystem types are `ext3`, `ext4`, and `xfs`. If
    # no value is specified, the `xfs` filesystem type is used by default.
    #
    # The available Windows filesystem types are `NTFS`.
    member filesystem_type : (AWS::ECS::TaskFilesystemType | ::String), "filesystemType", converter: AWS::ECS::Converters::TaskFilesystemType

    define_shape_methods
  end

  struct ServiceNotActiveExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified service isn't active. You can't update a service that's
  # inactive. If you have previously deleted a service, you can re-create it
  # with
  # [CreateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateService.html).
  class ServiceNotActiveException < ServiceError
    json_error ServiceNotActiveExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified service wasn't found. You can view your available services
  # with
  # [ListServices](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListServices.html).
  # Amazon ECS services are cluster specific and Region specific.
  class ServiceNotFoundException < ServiceError
    json_error ServiceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The details for the service registry.
  #
  # Each service may be associated with one service registry. Multiple
  # service registries for each service are not supported.
  #
  # When you add, update, or remove the service registries configuration,
  # Amazon ECS starts a new deployment. New tasks are registered and
  # deregistered to the updated service registry configuration.
  class ServiceRegistry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the service registry. The currently
    # supported service registry is Cloud Map. For more information, see
    # [CreateService](https://docs.aws.amazon.com/cloud-map/latest/api/API_CreateService.html).
    member registry_arn : ::String, "registryArn"

    # The port value used if your service discovery service specified an SRV
    # record. This field might be used if both the `awsvpc` network mode and
    # SRV records are used.
    member port : ::Int32, "port"

    # The container name value to be used for your service discovery
    # service. It's already specified in the task definition. If the task
    # definition that your service task specifies uses the `bridge` or
    # `host` network mode, you must specify a `containerName` and
    # `containerPort` combination from the task definition. If the task
    # definition that your service task specifies uses the `awsvpc` network
    # mode and a type SRV DNS record is used, you must specify either a
    # `containerName` and `containerPort` combination or a `port` value.
    # However, you can't specify both.
    member container_name : ::String, "containerName"

    # The port value to be used for your service discovery service. It's
    # already specified in the task definition. If the task definition your
    # service task specifies uses the `bridge` or `host` network mode, you
    # must specify a `containerName` and `containerPort` combination from
    # the task definition. If the task definition your service task
    # specifies uses the `awsvpc` network mode and a type SRV DNS record is
    # used, you must specify either a `containerName` and `containerPort`
    # combination or a `port` value. However, you can't specify both.
    member container_port : ::Int32, "containerPort"

    define_shape_methods
  end

  # Information about the service revision.
  #
  # A service revision contains a record of the workload configuration
  # Amazon ECS is attempting to deploy. Whenever you create or deploy a
  # service, Amazon ECS automatically creates and captures the configuration
  # that you're trying to deploy in the service revision. For information
  # about service revisions, see [Amazon ECS service
  # revisions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-revision.html)
  # in the *Amazon Elastic Container Service Developer Guide* .
  class ServiceRevision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the service revision.
    member service_revision_arn : ::String, "serviceRevisionArn"

    # The ARN of the service for the service revision.
    member service_arn : ::String, "serviceArn"

    # The ARN of the cluster that hosts the service.
    member cluster_arn : ::String, "clusterArn"

    # The task definition the service revision uses.
    member task_definition : ::String, "taskDefinition"

    # The capacity provider strategy the service revision uses.
    member capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "capacityProviderStrategy"

    # The launch type the service revision uses.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # For the Fargate launch type, the platform version the service revision
    # uses.
    member platform_version : ::String, "platformVersion"

    # The platform family the service revision uses.
    member platform_family : ::String, "platformFamily"

    # The load balancers the service revision uses.
    member load_balancers : ::Array(AWS::ECS::LoadBalancer), "loadBalancers"

    # The service registries (for Service Discovery) the service revision
    # uses.
    member service_registries : ::Array(AWS::ECS::ServiceRegistry), "serviceRegistries"

    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # The container images the service revision uses.
    member container_images : ::Array(AWS::ECS::ContainerImage), "containerImages"

    # Indicates whether Runtime Monitoring is turned on.
    member guard_duty_enabled : ::Bool, "guardDutyEnabled", default: false

    member service_connect_configuration : AWS::ECS::ServiceConnectConfiguration, "serviceConnectConfiguration"

    # The volumes that are configured at deployment that the service
    # revision uses.
    member volume_configurations : ::Array(AWS::ECS::ServiceVolumeConfiguration), "volumeConfigurations"

    member fargate_ephemeral_storage : AWS::ECS::DeploymentEphemeralStorage, "fargateEphemeralStorage"

    # The time that the service revision was created. The format is
    # yyyy-mm-dd HH:mm:ss.SSSSS.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The VPC Lattice configuration for the service revision.
    member vpc_lattice_configurations : ::Array(AWS::ECS::VpcLatticeConfiguration), "vpcLatticeConfigurations"

    # The resolved configuration for the service revision which contains the
    # actual resources your service revision uses, such as which target
    # groups serve traffic.
    member resolved_configuration : AWS::ECS::ResolvedConfiguration, "resolvedConfiguration"

    # The resources created and managed by Amazon ECS when you create an
    # Express service for Amazon ECS.
    member ecs_managed_resources : AWS::ECS::ECSManagedResources, "ecsManagedResources"

    # The effective runtime overrides that Amazon ECS applies to this
    # service revision. This value is present only when Amazon ECS detects a
    # difference between the task definition and the actual runtime
    # configuration.
    member overrides : AWS::ECS::ServiceRevisionOverrides, "overrides"

    # The gateway connectors that are associated with the service revision.
    member gateway_connectors : ::Array(AWS::ECS::GatewayConnector), "gatewayConnectors"

    # The optional monitoring configuration for the service, which defines
    # the resolution for the service-level `CPUUtilization` and
    # `MemoryUtilization` Amazon CloudWatch metrics. When not specified,
    # Amazon ECS uses the default resolution of `60` seconds.
    member monitoring : AWS::ECS::MonitoringConfiguration, "monitoring"

    define_shape_methods
  end

  # The time when Amazon ECS removes the source revisions' tasks relative to
  # deployment completion. When set to `BLOCKING`, Amazon ECS removes the
  # previous tasks before completing the deployment. When set to `DEFERRED`,
  # Amazon ECS completes the deployment first and removes the previous tasks
  # in the background.
  ::AWS::Core.define_aws_enum(::AWS::ECS::ServiceRevisionCleanup, ServiceRevisionCleanup,
    {Blocking, "BLOCKING", ""},
    {Deferred, "DEFERRED", ""},
  )

  # The resolved load balancer configuration for a service revision. This
  # includes information about which target groups serve traffic and which
  # listener rules direct traffic to them.
  class ServiceRevisionLoadBalancer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the target group associated with the
    # service revision.
    member target_group_arn : ::String, "targetGroupArn"

    # The Amazon Resource Name (ARN) of the production listener rule or
    # listener that directs traffic to the target group associated with the
    # service revision.
    member production_listener_rule : ::String, "productionListenerRule"

    define_shape_methods
  end

  # Contains the runtime overrides that Amazon ECS automatically applies to
  # a service revision when the effective runtime configuration differs from
  # the task definition. This value is read-only.
  class ServiceRevisionOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The runtime platform override that Amazon ECS automatically applies to
    # the service revision. You can't set this value.
    member runtime_platform : AWS::ECS::RuntimePlatformOverride, "runtimePlatform"

    define_shape_methods
  end

  # The information about the number of requested, pending, and running
  # tasks for a service revision.
  class ServiceRevisionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the service revision.
    member arn : ::String, "arn"

    # The number of requested tasks for the service revision.
    member requested_task_count : ::Int32, "requestedTaskCount", default: 0

    # The number of running tasks for the service revision.
    member running_task_count : ::Int32, "runningTaskCount", default: 0

    # The number of pending tasks for the service revision.
    member pending_task_count : ::Int32, "pendingTaskCount", default: 0

    # The percentage of test traffic that is directed to this service
    # revision. This value represents a snapshot of the traffic distribution
    # and may not reflect real-time changes during active deployments. Valid
    # values are 0.0 to 100.0.
    member requested_test_traffic_weight : ::Float64, "requestedTestTrafficWeight", converter: AWS::JSON::Float64Converter

    # The percentage of production traffic that is directed to this service
    # revision. This value represents a snapshot of the traffic distribution
    # and may not reflect real-time changes during active deployments. Valid
    # values are 0.0 to 100.0.
    member requested_production_traffic_weight : ::Float64, "requestedProductionTrafficWeight", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The resolved VPC Lattice configuration for a service revision. This
  # includes information about which target groups serve traffic and which
  # listener rules direct traffic to them.
  class ServiceRevisionVpcLatticeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the target group associated with the
    # service revision.
    member target_group_arn : ::String, "targetGroupArn"

    # The Amazon Resource Name (ARN) of the production listener rule or
    # listener that directs traffic to the target group associated with the
    # service revision.
    member production_listener_rule : ::String, "productionListenerRule"

    define_shape_methods
  end

  # The configuration for a volume specified in the task definition as a
  # volume that is configured at launch time. Currently, the only supported
  # volume type is an Amazon EBS volume.
  class ServiceVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the volume. This value must match the volume name from the
    # `Volume` object in the task definition.
    member name : ::String, "name", required: true

    # The configuration for the Amazon EBS volume that Amazon ECS creates
    # and manages on your behalf. These settings are used to create each
    # Amazon EBS volume, with one volume created for each task in the
    # service. The Amazon EBS volumes are visible in your account in the
    # Amazon EC2 console once they are created.
    member managed_ebs_volume : AWS::ECS::ServiceManagedEBSVolumeConfiguration, "managedEBSVolume"

    define_shape_methods
  end

  # The details for the execute command session.
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the execute command session.
    member session_id : ::String, "sessionId"

    # A URL to the managed agent on the container that the SSM Session
    # Manager client uses to send commands and receive output from the
    # container.
    member stream_url : ::String, "streamUrl"

    # An encrypted token value containing session and caller information.
    # It's used to authenticate the connection to the container.
    member token_value : ::String, "tokenValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", stream_url="
      @stream_url.inspect(io)
      io << ", token_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The current account setting for a resource.
  class Setting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon ECS resource name.
    member name : (AWS::ECS::SettingName | ::String), "name", converter: AWS::ECS::Converters::SettingName

    # Determines whether the account setting is on or off for the specified
    # resource.
    member value : ::String, "value"

    # The ARN of the principal. It can be a user, role, or the root user. If
    # this field is omitted, the authenticated user is assumed.
    member principal_arn : ::String, "principalArn"

    # Indicates whether Amazon Web Services manages the account setting, or
    # if the user manages it.
    #
    # `aws_managed` account settings are read-only, as Amazon Web Services
    # manages such on the customer's behalf. Currently, the
    # `guardDutyActivate` account setting is the only one Amazon Web
    # Services manages.
    member type_ : (AWS::ECS::SettingType | ::String), "type", converter: AWS::ECS::Converters::SettingType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::SettingName, SettingName,
    {ServiceLongArnFormat, "serviceLongArnFormat", ""},
    {TaskLongArnFormat, "taskLongArnFormat", ""},
    {ContainerInstanceLongArnFormat, "containerInstanceLongArnFormat", ""},
    {AwsvpcTrunking, "awsvpcTrunking", ""},
    {ContainerInsights, "containerInsights", ""},
    {FargateFipsMode, "fargateFIPSMode", ""},
    {TagResourceAuthorization, "tagResourceAuthorization", ""},
    {FargateTaskRetirementWaitPeriod, "fargateTaskRetirementWaitPeriod", ""},
    {GuardDutyActivate, "guardDutyActivate", ""},
    {DefaultLogDriverMode, "defaultLogDriverMode", ""},
    {FargateEventWindows, "fargateEventWindows", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::SettingType, SettingType,
    {User, "user", ""},
    {AwsManaged, "aws_managed", ""},
  )

  # The strategy that a container uses to share a GPU with other containers.
  # Specify exactly one member.
  module SharingStrategy
    module Readers
      define_variant_readers(
        {as_nvidia_mps, Variants::NvidiaMps, AWS::ECS::NvidiaMpsAllocation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Shares a GPU between containers by using NVIDIA Multi-Process Service
      # (MPS). You specify the GPU memory to allocate to the container and,
      # optionally, the maximum percentage of the GPU's compute capacity that
      # the container can use.
      class NvidiaMps
        getter value : AWS::ECS::NvidiaMpsAllocation

        def initialize(@value : AWS::ECS::NvidiaMpsAllocation)
        end

        include Readers
        override_variant_reader(as_nvidia_mps, AWS::ECS::NvidiaMpsAllocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ECS::NvidiaMpsAllocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::NvidiaMps | Unknown

    define_variant_factories(
      {nvidia_mps, NvidiaMps, AWS::ECS::NvidiaMpsAllocation},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "nvidiaMps" then Variants::NvidiaMps.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SharingStrategy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SharingStrategy",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::NvidiaMps then "nvidiaMps"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::SharingStrategy::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::SharingStrategy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::SharingStrategy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::SharingStrategy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::SharingStrategy.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::StabilityStatus, StabilityStatus,
    {SteadyState, "STEADY_STATE", ""},
    {Stabilizing, "STABILIZING", ""},
  )

  class StartTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster where
    # to start your task. If you do not specify a cluster, the default
    # cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # The container instance IDs or full ARN entries for the container
    # instances where you would like to place your task. You can specify up
    # to 10 container instances.
    member container_instances : ::Array(::String), "containerInstances", required: true

    # Specifies whether to use Amazon ECS managed tags for the task. For
    # more information, see [Tagging Your Amazon ECS
    # Resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member enable_ecs_managed_tags : ::Bool, "enableECSManagedTags"

    # Whether or not the execute command functionality is turned on for the
    # task. If `true`, this turns on the execute command functionality on
    # all containers in the task.
    member enable_execute_command : ::Bool, "enableExecuteCommand"

    # The name of the task group to associate with the task. The default
    # value is the family name of the task definition (for example,
    # family:my-family-name).
    member group : ::String, "group"

    # The VPC subnet and security group configuration for tasks that receive
    # their own elastic network interface by using the `awsvpc` networking
    # mode.
    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # A list of container overrides in JSON format that specify the name of
    # a container in the specified task definition and the overrides it
    # receives. You can override the default command for a container (that's
    # specified in the task definition or Docker image) with a `command`
    # override. You can also override existing environment variables (that
    # are specified in the task definition or Docker image) on a container
    # or add new environment variables to it with an `environment` override.
    #
    # **Note:**
    #
    # A total of 8192 characters are allowed for overrides. This limit
    # includes the JSON formatting characters of the override structure.
    member overrides : AWS::ECS::TaskOverride, "overrides"

    # Specifies whether to propagate the tags from the task definition or
    # the service to the task. If no value is specified, the tags aren't
    # propagated.
    member propagate_tags : (AWS::ECS::PropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateTags

    # This parameter is only used by Amazon ECS. It is not intended for use
    # by customers.
    member reference_id : ::String, "referenceId"

    # An optional tag specified when a task is started. For example, if you
    # automatically trigger a task to run a batch process job, you could
    # apply a unique identifier for that job to your task with the
    # `startedBy` parameter. You can then identify which tasks belong to
    # that job by filtering the results of a
    # [ListTasks](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListTasks.html)
    # call with the `startedBy` value. Up to 36 letters (uppercase and
    # lowercase), numbers, hyphens (-), forward slash (/), and underscores
    # (_) are allowed.
    #
    # If a task is started by an Amazon ECS service, the `startedBy`
    # parameter contains the deployment ID of the service that starts it.
    member started_by : ::String, "startedBy"

    # The metadata that you apply to the task to help you categorize and
    # organize them. Each tag consists of a key and an optional value, both
    # of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # **Required.**
    # The `family` and `revision` (`family:revision`) or full ARN of the
    # task definition to start. If a `revision` isn't specified, the latest
    # `ACTIVE` revision is used.
    member task_definition : ::String, "taskDefinition", required: true

    # The details of the volume that was `configuredAtLaunch`. You can
    # configure the size, volumeType, IOPS, throughput, snapshot and
    # encryption in
    # [TaskManagedEBSVolumeConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_TaskManagedEBSVolumeConfiguration.html).
    # The `name` of the volume must match the `name` from the task
    # definition.
    member volume_configurations : ::Array(AWS::ECS::TaskVolumeConfiguration), "volumeConfigurations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      @cluster.inspect(io)
      io << ", container_instances="
      @container_instances.inspect(io)
      io << ", enable_ecs_managed_tags="
      @enable_ecs_managed_tags.inspect(io)
      io << ", enable_execute_command="
      @enable_execute_command.inspect(io)
      io << ", group="
      @group.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", overrides="
      io << "[REDACTED]"
      io << ", propagate_tags="
      @propagate_tags.inspect(io)
      io << ", reference_id="
      @reference_id.inspect(io)
      io << ", started_by="
      @started_by.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", task_definition="
      @task_definition.inspect(io)
      io << ", volume_configurations="
      @volume_configurations.inspect(io)
      io << ">"
    end
  end

  class StartTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A full description of the tasks that were started. Each task that was
    # successfully placed on your container instances is described.
    member tasks : ::Array(AWS::ECS::Task), "tasks"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", failures="
      @failures.inspect(io)
      io << ">"
    end
  end

  class StopServiceDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the service deployment that you want to stop.
    member service_deployment_arn : ::String, "serviceDeploymentArn", required: true

    # How you want Amazon ECS to stop the service.
    #
    # The valid values are `ROLLBACK`.
    member stop_type : (AWS::ECS::StopServiceDeploymentStopType | ::String), "stopType", converter: AWS::ECS::Converters::StopServiceDeploymentStopType

    define_shape_methods
  end

  class StopServiceDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the stopped service deployment.
    member service_deployment_arn : ::String, "serviceDeploymentArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::StopServiceDeploymentStopType, StopServiceDeploymentStopType,
    {Abort, "ABORT", ""},
    {Rollback, "ROLLBACK", ""},
  )

  class StopTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the task to stop. If you do not specify a cluster, the default
    # cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # Thefull Amazon Resource Name (ARN) of the task.
    member task : ::String, "task", required: true

    # An optional message specified when a task is stopped. For example, if
    # you're using a custom scheduler, you can use this parameter to specify
    # the reason for stopping the task here, and the message appears in
    # subsequent
    # [DescribeTasks](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeTasks.html)>
    # API operations on this task.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class StopTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The task that was stopped.
    member task : AWS::ECS::Task, "task"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SubmitAttachmentStateChangesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full ARN of the cluster that hosts the container
    # instance the attachment belongs to.
    member cluster : ::String, "cluster"

    # **Required.**
    # Any attachments associated with the state change request.
    member attachments : ::Array(AWS::ECS::AttachmentStateChange), "attachments", required: true

    define_shape_methods
  end

  class SubmitAttachmentStateChangesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Acknowledgement of the state change.
    member acknowledgment : ::String, "acknowledgment"

    define_shape_methods
  end

  class SubmitContainerStateChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full ARN of the cluster that hosts the container.
    member cluster : ::String, "cluster"

    # The task ID or full Amazon Resource Name (ARN) of the task that hosts
    # the container.
    member task : ::String, "task"

    # The name of the container.
    member container_name : ::String, "containerName"

    # The ID of the Docker container.
    member runtime_id : ::String, "runtimeId"

    # The status of the state change request.
    member status : ::String, "status"

    # The exit code that's returned for the state change request.
    member exit_code : ::Int32, "exitCode"

    # The reason for the state change request.
    member reason : ::String, "reason"

    # The network bindings of the container.
    member network_bindings : ::Array(AWS::ECS::NetworkBinding), "networkBindings"

    define_shape_methods
  end

  class SubmitContainerStateChangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Acknowledgement of the state change.
    member acknowledgment : ::String, "acknowledgment"

    define_shape_methods
  end

  class SubmitTaskStateChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the task.
    member cluster : ::String, "cluster"

    # The task ID or full ARN of the task in the state change request.
    member task : ::String, "task"

    # The status of the state change request.
    member status : ::String, "status"

    # The reason for the state change request.
    member reason : ::String, "reason"

    # Any containers that's associated with the state change request.
    member containers : ::Array(AWS::ECS::ContainerStateChange), "containers"

    # Any attachments associated with the state change request.
    member attachments : ::Array(AWS::ECS::AttachmentStateChange), "attachments"

    # The details for the managed agent that's associated with the task.
    member managed_agents : ::Array(AWS::ECS::ManagedAgentStateChange), "managedAgents"

    # The Unix timestamp for the time when the container image pull started.
    member pull_started_at : ::Time, "pullStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the container image pull
    # completed.
    member pull_stopped_at : ::Time, "pullStoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the task execution stopped.
    member execution_stopped_at : ::Time, "executionStoppedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class SubmitTaskStateChangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Acknowledgement of the state change.
    member acknowledgment : ::String, "acknowledgment"

    define_shape_methods
  end

  # A list of namespaced kernel parameters to set in the container. This
  # parameter maps to `Sysctls` in the docker container create command and
  # the `--sysctl` option to docker run. For example, you can configure
  # `net.ipv4.tcp_keepalive_time` setting to maintain longer lived
  # connections.
  #
  # We don't recommend that you specify network-related `systemControls`
  # parameters for multiple containers in a single task that also uses
  # either the `awsvpc` or `host` network mode. Doing this has the following
  # disadvantages:
  #
  # - For tasks that use the `awsvpc` network mode including Fargate, if you
  #   set `systemControls` for any container, it applies to all containers
  #   in the task. If you set different `systemControls` for multiple
  #   containers in a single task, the container that's started last
  #   determines which `systemControls` take effect.
  # - For tasks that use the `host` network mode, the network namespace
  #   `systemControls` aren't supported.
  #
  # If you're setting an IPC resource namespace to use for the containers in
  # the task, the following conditions apply to your system controls. For
  # more information, see [IPC
  # mode](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html#task_definition_ipcmode).
  #
  # - For tasks that use the `host` IPC mode, IPC namespace `systemControls`
  #   aren't supported.
  # - For tasks that use the `task` IPC mode, IPC namespace `systemControls`
  #   values apply to all containers within a task.
  #
  # **Note:**
  #
  # This parameter is not supported for Windows containers.
  #
  # **Note:**
  #
  # This parameter is only supported for tasks that are hosted on Fargate if
  # the tasks are using platform version `1.4.0` or later (Linux). This
  # isn't supported for Windows containers on Fargate.
  class SystemControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The namespaced kernel parameter to set a `value` for.
    member namespace : ::String, "namespace"

    # The namespaced kernel parameter to set a `value` for.
    #
    # Valid IPC namespace values: `"kernel.msgmax" | "kernel.msgmnb" |
    # "kernel.msgmni" | "kernel.sem" | "kernel.shmall" | "kernel.shmmax" |
    # "kernel.shmmni" | "kernel.shm_rmid_forced"`, and `Sysctls` that start
    # with `"fs.mqueue.*"`
    #
    # Valid network namespace values: `Sysctls` that start with `"net.*"`.
    # Only namespaced `Sysctls` that exist within the container starting
    # with "net.* are accepted.
    #
    # All of these values are supported by Fargate.
    member value : ::String, "value"

    define_shape_methods
  end

  # The metadata that you apply to a resource to help you categorize and
  # organize them. Each tag consists of a key and an optional value. You
  # define them.
  #
  # The following basic restrictions apply to tags:
  #
  # - Maximum number of tags per resource - 50
  # - For each resource, each tag key must be unique, and each tag key can
  #   have only one value.
  # - Maximum key length - 128 Unicode characters in UTF-8
  # - Maximum value length - 256 Unicode characters in UTF-8
  # - If your tagging schema is used across multiple services and resources,
  #   remember that other services may have restrictions on allowed
  #   characters. Generally allowed characters are: letters, numbers, and
  #   spaces representable in UTF-8, and the following characters: + - = . _
  #   : / @.
  # - Tag keys and values are case-sensitive.
  # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
  #   such as a prefix for either keys or values as it is reserved for
  #   Amazon Web Services use. You cannot edit or delete tag keys or values
  #   with this prefix. Tags with this prefix do not count against your tags
  #   per resource limit.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One part of a key-value pair that make up a tag. A `key` is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "key"

    # The optional part of a key-value pair that make up a tag. A `value`
    # acts as a descriptor within a tag category (key).
    member value : ::String, "value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to add tags to.
    # Currently, the supported resources are Amazon ECS capacity providers,
    # tasks, services, task definitions, clusters, and container instances.
    #
    # In order to tag a service that has the following ARN format, you need
    # to migrate the service to the long ARN. For more information, see
    # [Migrate an Amazon ECS short service ARN to a long
    # ARN](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-arn-migration.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # `arn:aws:ecs:region:aws_account_id:service/service-name`
    #
    # After the migration is complete, the service has the long ARN format,
    # as shown below. Use this ARN to tag the service.
    #
    # `arn:aws:ecs:region:aws_account_id:service/cluster-name/service-name`
    #
    # If you try to tag a service with a short ARN, you receive an
    # `InvalidParameterException` error.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add to the resource. A tag is an array of key-value pairs.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TargetNotConnectedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The execute command cannot run. This error can be caused by any of the
  # following configuration issues:
  #
  # - Incorrect IAM permissions
  # - The SSM agent is not installed or is not running
  # - There is an interface Amazon VPC endpoint for Amazon ECS, but there is
  #   not one for Systems Manager Session Manager
  #
  # For information about how to troubleshoot the issues, see
  # [Troubleshooting issues with ECS
  # Exec](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-exec.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class TargetNotConnectedException < ServiceError
    json_error TargetNotConnectedExceptionPayload, message: message, message_key: "message"
  end

  struct TargetNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified target wasn't found. You can view your available container
  # instances with
  # [ListContainerInstances](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListContainerInstances.html).
  # Amazon ECS container instances are cluster-specific and Region-specific.
  class TargetNotFoundException < ServiceError
    json_error TargetNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::TargetType, TargetType,
    {ContainerInstance, "container-instance", ""},
  )

  # Details on a task in a cluster.
  class Task
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Elastic Network Adapter that's associated with the task if the
    # task uses the `awsvpc` network mode.
    member attachments : ::Array(AWS::ECS::Attachment), "attachments"

    # The attributes of the task
    member attributes : ::Array(AWS::ECS::Attribute), "attributes"

    # The Availability Zone for the task.
    member availability_zone : ::String, "availabilityZone"

    # The capacity provider that's associated with the task.
    member capacity_provider_name : ::String, "capacityProviderName"

    # The ARN of the cluster that hosts the task.
    member cluster_arn : ::String, "clusterArn"

    # The connectivity status of a task.
    member connectivity : (AWS::ECS::Connectivity | ::String), "connectivity", converter: AWS::ECS::Converters::Connectivity

    # The Unix timestamp for the time when the task last went into
    # `CONNECTED` status.
    member connectivity_at : ::Time, "connectivityAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the container instances that host the task.
    member container_instance_arn : ::String, "containerInstanceArn"

    # The containers that's associated with the task.
    member containers : ::Array(AWS::ECS::Container), "containers"

    # The number of CPU units used by the task as expressed in a task
    # definition. It can be expressed as an integer using CPU units (for
    # example, `1024`). It can also be expressed as a string using vCPUs
    # (for example, `1 vCPU` or `1 vcpu`). String values are converted to an
    # integer that indicates the CPU units when the task definition is
    # registered.
    #
    # If you're using the EC2 launch type or the external launch type, this
    # field is optional. Supported values are between `128` CPU units
    # (`0.125` vCPUs) and `196608` CPU units (`192` vCPUs). If you do not
    # specify a value, the parameter is ignored.
    #
    # This field is required for Fargate. For information about the valid
    # values, see [Task
    # size](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html#task_size)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member cpu : ::String, "cpu"

    # The Unix timestamp for the time when the task was created. More
    # specifically, it's for the time when the task entered the `PENDING`
    # state.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The desired status of the task. For more information, see [Task
    # Lifecycle](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-lifecycle.html).
    member desired_status : ::String, "desiredStatus"

    # Determines whether execute command functionality is turned on for this
    # task. If `true`, execute command functionality is turned on all the
    # containers in the task.
    member enable_execute_command : ::Bool, "enableExecuteCommand", default: false

    # The Unix timestamp for the time when the task execution stopped.
    member execution_stopped_at : ::Time, "executionStoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the task group that's associated with the task.
    member group : ::String, "group"

    # The health status for the task. It's determined by the health of the
    # essential containers in the task. If all essential containers in the
    # task are reporting as `HEALTHY`, the task status also reports as
    # `HEALTHY`. If any essential containers in the task are reporting as
    # `UNHEALTHY` or `UNKNOWN`, the task status also reports as `UNHEALTHY`
    # or `UNKNOWN`.
    #
    # **Note:**
    #
    # The Amazon ECS container agent doesn't monitor or report on Docker
    # health checks that are embedded in a container image and not specified
    # in the container definition. For example, this includes those
    # specified in a parent image or from the image's Dockerfile. Health
    # check parameters that are specified in a container definition override
    # any Docker health checks that are found in the container image.
    member health_status : (AWS::ECS::HealthStatus | ::String), "healthStatus", converter: AWS::ECS::Converters::HealthStatus

    # The Elastic Inference accelerator that's associated with the task.
    member inference_accelerators : ::Array(AWS::ECS::InferenceAccelerator), "inferenceAccelerators"

    # The last known status for the task. For more information, see [Task
    # Lifecycle](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-lifecycle.html).
    member last_status : ::String, "lastStatus"

    # The infrastructure where your task runs on. For more information, see
    # [Amazon ECS launch
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The amount of memory (in MiB) that the task uses as expressed in a
    # task definition. It can be expressed as an integer using MiB (for
    # example, `1024`). If it's expressed as a string using GB (for example,
    # `1GB` or `1 GB`), it's converted to an integer indicating the MiB when
    # the task definition is registered.
    #
    # If you use the EC2 launch type, this field is optional.
    #
    # If you use the Fargate launch type, this field is required. You must
    # use one of the following values. The value that you choose determines
    # the range of supported values for the `cpu` parameter.
    #
    # - 512 (0.5 GB), 1024 (1 GB), 2048 (2 GB) - Available `cpu` values: 256
    #   (.25 vCPU)
    # - 1024 (1 GB), 2048 (2 GB), 3072 (3 GB), 4096 (4 GB) - Available `cpu`
    #   values: 512 (.5 vCPU)
    # - 2048 (2 GB), 3072 (3 GB), 4096 (4 GB), 5120 (5 GB), 6144 (6 GB),
    #   7168 (7 GB), 8192 (8 GB) - Available `cpu` values: 1024 (1 vCPU)
    # - Between 4096 (4 GB) and 16384 (16 GB) in increments of 1024 (1 GB) -
    #   Available `cpu` values: 2048 (2 vCPU)
    # - Between 8192 (8 GB) and 30720 (30 GB) in increments of 1024 (1 GB) -
    #   Available `cpu` values: 4096 (4 vCPU)
    # - Between 16 GB and 60 GB in 4 GB increments - Available `cpu` values:
    #   8192 (8 vCPU) This option requires Linux platform `1.4.0` or later.
    # - Between 32GB and 120 GB in 8 GB increments - Available `cpu` values:
    #   16384 (16 vCPU) This option requires Linux platform `1.4.0` or
    #   later.
    member memory : ::String, "memory"

    # One or more container overrides.
    member overrides : AWS::ECS::TaskOverride, "overrides"

    # The platform version where your task runs on. A platform version is
    # only specified for tasks that use the Fargate launch type. If you
    # didn't specify one, the `LATEST` platform version is used. For more
    # information, see [Fargate Platform
    # Versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member platform_version : ::String, "platformVersion"

    # The operating system that your tasks are running on. A platform family
    # is specified only for tasks that use the Fargate launch type.
    #
    # All tasks that run as part of this service must use the same
    # `platformFamily` value as the service (for example, `LINUX.`).
    member platform_family : ::String, "platformFamily"

    # The Unix timestamp for the time when the container image pull began.
    member pull_started_at : ::Time, "pullStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the container image pull
    # completed.
    member pull_stopped_at : ::Time, "pullStoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the task started. More
    # specifically, it's for the time when the task transitioned from the
    # `PENDING` state to the `RUNNING` state.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tag specified when a task is started. If an Amazon ECS service
    # started the task, the `startedBy` parameter contains the deployment ID
    # of that service.
    member started_by : ::String, "startedBy"

    # The stop code indicating why a task was stopped. The `stoppedReason`
    # might contain additional details.
    #
    # For more information about stop code, see [Stopped tasks error
    # codes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/stopped-task-error-codes.html)
    # in the *Amazon ECS Developer Guide*.
    member stop_code : (AWS::ECS::TaskStopCode | ::String), "stopCode", converter: AWS::ECS::Converters::TaskStopCode

    # The Unix timestamp for the time when the task was stopped. More
    # specifically, it's for the time when the task transitioned from the
    # `RUNNING` state to the `STOPPED` state.
    member stopped_at : ::Time, "stoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason that the task was stopped.
    member stopped_reason : ::String, "stoppedReason"

    # The Unix timestamp for the time when the task stops. More
    # specifically, it's for the time when the task transitions from the
    # `RUNNING` state to `STOPPING`.
    member stopping_at : ::Time, "stoppingAt", converter: AWS::JSON::EpochSecondsConverter

    # The metadata that you apply to the task to help you categorize and
    # organize the task. Each tag consists of a key and an optional value.
    # You define both the key and value.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The Amazon Resource Name (ARN) of the task.
    member task_arn : ::String, "taskArn"

    # The ARN of the task definition that creates the task.
    member task_definition_arn : ::String, "taskDefinitionArn"

    # The version counter for the task. Every time a task experiences a
    # change that starts a CloudWatch event, the version counter is
    # incremented. If you replicate your Amazon ECS task state with
    # CloudWatch Events, you can compare the version of a task reported by
    # the Amazon ECS API actions with the version reported in CloudWatch
    # Events for the task (inside the `detail` object) to verify that the
    # version in your event stream is current.
    member version : ::Int64, "version", default: 0_i64

    # The ephemeral storage settings for the task.
    member ephemeral_storage : AWS::ECS::EphemeralStorage, "ephemeralStorage"

    # The Fargate ephemeral storage settings for the task.
    member fargate_ephemeral_storage : AWS::ECS::TaskEphemeralStorage, "fargateEphemeralStorage"

    # A summary of the trusted execution configuration for the task,
    # including the isolation mode. This is a read-only view of the
    # configuration that was set on the task definition.
    #
    # **Note:**
    #
    # Trusted execution is supported only for Amazon ECS Managed Instances.
    member trusted_execution_summary : AWS::ECS::TrustedExecutionSummary, "trustedExecutionSummary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attachments="
      @attachments.inspect(io)
      io << ", attributes="
      @attributes.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ", capacity_provider_name="
      @capacity_provider_name.inspect(io)
      io << ", cluster_arn="
      @cluster_arn.inspect(io)
      io << ", connectivity="
      @connectivity.inspect(io)
      io << ", connectivity_at="
      @connectivity_at.inspect(io)
      io << ", container_instance_arn="
      @container_instance_arn.inspect(io)
      io << ", containers="
      @containers.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", desired_status="
      @desired_status.inspect(io)
      io << ", enable_execute_command="
      @enable_execute_command.inspect(io)
      io << ", execution_stopped_at="
      @execution_stopped_at.inspect(io)
      io << ", group="
      @group.inspect(io)
      io << ", health_status="
      @health_status.inspect(io)
      io << ", inference_accelerators="
      @inference_accelerators.inspect(io)
      io << ", last_status="
      @last_status.inspect(io)
      io << ", launch_type="
      @launch_type.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", overrides="
      io << "[REDACTED]"
      io << ", platform_version="
      @platform_version.inspect(io)
      io << ", platform_family="
      @platform_family.inspect(io)
      io << ", pull_started_at="
      @pull_started_at.inspect(io)
      io << ", pull_stopped_at="
      @pull_stopped_at.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", started_by="
      @started_by.inspect(io)
      io << ", stop_code="
      @stop_code.inspect(io)
      io << ", stopped_at="
      @stopped_at.inspect(io)
      io << ", stopped_reason="
      @stopped_reason.inspect(io)
      io << ", stopping_at="
      @stopping_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", task_definition_arn="
      @task_definition_arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", ephemeral_storage="
      @ephemeral_storage.inspect(io)
      io << ", fargate_ephemeral_storage="
      @fargate_ephemeral_storage.inspect(io)
      io << ", trusted_execution_summary="
      @trusted_execution_summary.inspect(io)
      io << ">"
    end
  end

  # The details of a task definition which describes the container and
  # volume definitions of an Amazon Elastic Container Service task. You can
  # specify which Docker images to use, the required resources, and other
  # configurations related to launching the task definition through an
  # Amazon ECS service or task.
  class TaskDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full Amazon Resource Name (ARN) of the task definition.
    member task_definition_arn : ::String, "taskDefinitionArn"

    # A list of container definitions in JSON format that describe the
    # different containers that make up your task. For more information
    # about container definition parameters and defaults, see [Amazon ECS
    # Task
    # Definitions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_defintions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member container_definitions : ::Array(AWS::ECS::ContainerDefinition), "containerDefinitions"

    # The name of a family that this task definition is registered to. Up to
    # 255 characters are allowed. Letters (both uppercase and lowercase
    # letters), numbers, hyphens (-), and underscores (_) are allowed.
    #
    # A family groups multiple versions of a task definition. Amazon ECS
    # gives the first task definition that you registered to a family a
    # revision number of 1. Amazon ECS gives sequential revision numbers to
    # each task definition that you add.
    member family : ::String, "family"

    # The short name or full Amazon Resource Name (ARN) of the Identity and
    # Access Management role that grants containers in the task permission
    # to call Amazon Web Services APIs on your behalf. For informationabout
    # the required IAM roles for Amazon ECS, see [IAM roles for Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/security-ecs-iam-role-overview.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member task_role_arn : ::String, "taskRoleArn"

    # The Amazon Resource Name (ARN) of the task execution role that grants
    # the Amazon ECS container agent permission to make Amazon Web Services
    # API calls on your behalf. For informationabout the required IAM roles
    # for Amazon ECS, see [IAM roles for Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/security-ecs-iam-role-overview.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member execution_role_arn : ::String, "executionRoleArn"

    # The Docker networking mode to use for the containers in the task. The
    # valid values are `none`, `bridge`, `awsvpc`, and `host`. If no network
    # mode is specified, the default is `bridge`.
    #
    # For Amazon ECS tasks on Fargate, the `awsvpc` network mode is
    # required. For Amazon ECS tasks on Amazon EC2 Linux instances, any
    # network mode can be used. For Amazon ECS tasks on Amazon EC2 Windows
    # instances, `` or `awsvpc` can be used. If the network mode is set to
    # `none`, you cannot specify port mappings in your container
    # definitions, and the tasks containers do not have external
    # connectivity. The `host` and `awsvpc` network modes offer the highest
    # networking performance for containers because they use the EC2 network
    # stack instead of the virtualized network stack provided by the
    # `bridge` mode.
    #
    # With the `host` and `awsvpc` network modes, exposed container ports
    # are mapped directly to the corresponding host port (for the `host`
    # network mode) or the attached elastic network interface port (for the
    # `awsvpc` network mode), so you cannot take advantage of dynamic host
    # port mappings.
    #
    # **Important:**
    #
    # When using the `host` network mode, you should not run containers
    # using the root user (UID 0). It is considered best practice to use a
    # non-root user.
    #
    # If the network mode is `awsvpc`, the task is allocated an elastic
    # network interface, and you must specify a
    # [NetworkConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_NetworkConfiguration.html)
    # value when you create a service or run a task with the task
    # definition. For more information, see [Task
    # Networking](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-networking.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # If the network mode is `host`, you cannot run multiple instantiations
    # of the same task on a single container instance when port mappings are
    # used.
    member network_mode : (AWS::ECS::NetworkMode | ::String), "networkMode", converter: AWS::ECS::Converters::NetworkMode

    # The revision of the task in a particular family. The revision is a
    # version number of a task definition in a family. When you register a
    # task definition for the first time, the revision is `1`. Each time
    # that you register a new revision of a task definition in the same
    # family, the revision value always increases by one. This is even if
    # you deregistered previous revisions in this family.
    member revision : ::Int32, "revision", default: 0

    # The list of data volume definitions for the task. For more
    # information, see [Using data volumes in
    # tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_data_volumes.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # The `host` and `sourcePath` parameters aren't supported for tasks run
    # on Fargate.
    member volumes : ::Array(AWS::ECS::Volume), "volumes"

    # The status of the task definition.
    member status : (AWS::ECS::TaskDefinitionStatus | ::String), "status", converter: AWS::ECS::Converters::TaskDefinitionStatus

    # The container instance attributes required by your task. When an
    # Amazon EC2 instance is registered to your cluster, the Amazon ECS
    # container agent assigns some standard attributes to the instance. You
    # can apply custom attributes. These are specified as key-value pairs
    # using the Amazon ECS console or the
    # [PutAttributes](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutAttributes.html)
    # API. These attributes are used when determining task placement for
    # tasks hosted on Amazon EC2 instances. For more information, see
    # [Attributes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-constraints.html#attributes)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # This parameter isn't supported for tasks run on Fargate.
    member requires_attributes : ::Array(AWS::ECS::Attribute), "requiresAttributes"

    # An array of placement constraint objects to use for tasks.
    #
    # **Note:**
    #
    # This parameter isn't supported for tasks run on Fargate.
    member placement_constraints : ::Array(AWS::ECS::TaskDefinitionPlacementConstraint), "placementConstraints"

    # Amazon ECS validates the task definition parameters with those
    # supported by the launch type. For more information, see [Amazon ECS
    # launch
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member compatibilities : ::Array((AWS::ECS::Compatibility | ::String)), "compatibilities", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::Compatibility)

    # The operating system that your task definitions are running on. A
    # platform family is specified only for tasks using the Fargate launch
    # type.
    #
    # When you specify a task in a service, this value must match the
    # `runtimePlatform` value of the service.
    member runtime_platform : AWS::ECS::RuntimePlatform, "runtimePlatform"

    # The task launch types the task definition was validated against. The
    # valid values are `MANAGED_INSTANCES`, `EC2`, `FARGATE`, and
    # `EXTERNAL`. For more information, see [Amazon ECS launch
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member requires_compatibilities : ::Array((AWS::ECS::Compatibility | ::String)), "requiresCompatibilities", converter: ::JSON::ArrayConverter(AWS::ECS::Converters::Compatibility)

    # The number of `cpu` units used by the task. If you use the EC2 launch
    # type, this field is optional. Any value can be used. If you use the
    # Fargate launch type, this field is required. You must use one of the
    # following values. The value that you choose determines your range of
    # valid values for the `memory` parameter.
    #
    # If you're using the EC2 launch type or the external launch type, this
    # field is optional. Supported values are between `128` CPU units
    # (`0.125` vCPUs) and `196608` CPU units (`192` vCPUs).
    #
    # This field is required for Fargate. For information about the valid
    # values, see [Task
    # size](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html#task_size)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member cpu : ::String, "cpu"

    # The amount (in MiB) of memory used by the task.
    #
    # If your tasks runs on Amazon EC2 instances, you must specify either a
    # task-level memory value or a container-level memory value. This field
    # is optional and any value can be used. If a task-level memory value is
    # specified, the container-level memory value is optional. For more
    # information regarding container-level memory and memory reservation,
    # see
    # [ContainerDefinition](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html).
    #
    # If your tasks runs on Fargate, this field is required. You must use
    # one of the following values. The value you choose determines your
    # range of valid values for the `cpu` parameter.
    #
    # - 512 (0.5 GB), 1024 (1 GB), 2048 (2 GB) - Available `cpu` values: 256
    #   (.25 vCPU)
    # - 1024 (1 GB), 2048 (2 GB), 3072 (3 GB), 4096 (4 GB) - Available `cpu`
    #   values: 512 (.5 vCPU)
    # - 2048 (2 GB), 3072 (3 GB), 4096 (4 GB), 5120 (5 GB), 6144 (6 GB),
    #   7168 (7 GB), 8192 (8 GB) - Available `cpu` values: 1024 (1 vCPU)
    # - Between 4096 (4 GB) and 16384 (16 GB) in increments of 1024 (1 GB) -
    #   Available `cpu` values: 2048 (2 vCPU)
    # - Between 8192 (8 GB) and 30720 (30 GB) in increments of 1024 (1 GB) -
    #   Available `cpu` values: 4096 (4 vCPU)
    # - Between 16 GB and 60 GB in 4 GB increments - Available `cpu` values:
    #   8192 (8 vCPU) This option requires Linux platform `1.4.0` or later.
    # - Between 32GB and 120 GB in 8 GB increments - Available `cpu` values:
    #   16384 (16 vCPU) This option requires Linux platform `1.4.0` or
    #   later.
    member memory : ::String, "memory"

    # The Elastic Inference accelerator that's associated with the task.
    member inference_accelerators : ::Array(AWS::ECS::InferenceAccelerator), "inferenceAccelerators"

    # The process namespace to use for the containers in the task. The valid
    # values are `host` or `task`. On Fargate for Linux containers, the only
    # valid value is `task`. For example, monitoring sidecars might need
    # `pidMode` to access information about other containers running in the
    # same task.
    #
    # If `host` is specified, all containers within the tasks that specified
    # the `host` PID mode on the same container instance share the same
    # process namespace with the host Amazon EC2 instance.
    #
    # If `task` is specified, all containers within the specified task share
    # the same process namespace.
    #
    # If no value is specified, the The default is a private namespace for
    # each container.
    #
    # If the `host` PID mode is used, there's a heightened risk of undesired
    # process namespace exposure.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers.
    #
    # **Note:**
    #
    # This parameter is only supported for tasks that are hosted on Fargate
    # if the tasks are using platform version `1.4.0` or later (Linux). This
    # isn't supported for Windows containers on Fargate.
    member pid_mode : (AWS::ECS::PidMode | ::String), "pidMode", converter: AWS::ECS::Converters::PidMode

    # The IPC resource namespace to use for the containers in the task. The
    # valid values are `host`, `task`, or `none`. If `host` is specified,
    # then all containers within the tasks that specified the `host` IPC
    # mode on the same container instance share the same IPC resources with
    # the host Amazon EC2 instance. If `task` is specified, all containers
    # within the specified task share the same IPC resources. If `none` is
    # specified, then IPC resources within the containers of a task are
    # private and not shared with other containers in a task or on the
    # container instance. If no value is specified, then the IPC resource
    # namespace sharing depends on the Docker daemon setting on the
    # container instance.
    #
    # If the `host` IPC mode is used, be aware that there is a heightened
    # risk of undesired IPC namespace expose.
    #
    # If you are setting namespaced kernel parameters using `systemControls`
    # for the containers in the task, the following will apply to your IPC
    # resource namespace. For more information, see [System
    # Controls](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # - For tasks that use the `host` IPC mode, IPC namespace related
    #   `systemControls` are not supported.
    # - For tasks that use the `task` IPC mode, IPC namespace related
    #   `systemControls` will apply to all containers within a task.
    #
    # **Note:**
    #
    # This parameter is not supported for Windows containers or tasks run on
    # Fargate.
    member ipc_mode : (AWS::ECS::IpcMode | ::String), "ipcMode", converter: AWS::ECS::Converters::IpcMode

    # The configuration details for the App Mesh proxy.
    #
    # Your Amazon ECS container instances require at least version 1.26.0 of
    # the container agent and at least version 1.26.0-1 of the `ecs-init`
    # package to use a proxy configuration. If your container instances are
    # launched from the Amazon ECS optimized AMI version `20190301` or
    # later, they contain the required versions of the container agent and
    # `ecs-init`. For more information, see [Amazon ECS-optimized Linux
    # AMI](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-optimized_AMI.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member proxy_configuration : AWS::ECS::ProxyConfiguration, "proxyConfiguration"

    # The Unix timestamp for the time when the task definition was
    # registered.
    member registered_at : ::Time, "registeredAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the task definition was
    # deregistered.
    member deregistered_at : ::Time, "deregisteredAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the task definition delete was
    # requested.
    member delete_requested_at : ::Time, "deleteRequestedAt", converter: AWS::JSON::EpochSecondsConverter

    # The principal that registered the task definition.
    member registered_by : ::String, "registeredBy"

    # The ephemeral storage settings to use for tasks run with the task
    # definition.
    member ephemeral_storage : AWS::ECS::EphemeralStorage, "ephemeralStorage"

    # Enables fault injection and allows for fault injection requests to be
    # accepted from the task's containers. The default value is `false`.
    member enable_fault_injection : ::Bool, "enableFaultInjection"

    # The trusted execution configuration for tasks that use this task
    # definition, including the isolation mode and, if configured, an
    # attestation policy.
    #
    # **Note:**
    #
    # Trusted execution is supported only for Amazon ECS Managed Instances.
    member trusted_execution_configuration : AWS::ECS::TrustedExecutionConfiguration, "trustedExecutionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_definition_arn="
      @task_definition_arn.inspect(io)
      io << ", container_definitions="
      io << "[REDACTED]"
      io << ", family="
      @family.inspect(io)
      io << ", task_role_arn="
      @task_role_arn.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", network_mode="
      @network_mode.inspect(io)
      io << ", revision="
      @revision.inspect(io)
      io << ", volumes="
      @volumes.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", requires_attributes="
      @requires_attributes.inspect(io)
      io << ", placement_constraints="
      @placement_constraints.inspect(io)
      io << ", compatibilities="
      @compatibilities.inspect(io)
      io << ", runtime_platform="
      @runtime_platform.inspect(io)
      io << ", requires_compatibilities="
      @requires_compatibilities.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", inference_accelerators="
      @inference_accelerators.inspect(io)
      io << ", pid_mode="
      @pid_mode.inspect(io)
      io << ", ipc_mode="
      @ipc_mode.inspect(io)
      io << ", proxy_configuration="
      @proxy_configuration.inspect(io)
      io << ", registered_at="
      @registered_at.inspect(io)
      io << ", deregistered_at="
      @deregistered_at.inspect(io)
      io << ", delete_requested_at="
      @delete_requested_at.inspect(io)
      io << ", registered_by="
      @registered_by.inspect(io)
      io << ", ephemeral_storage="
      @ephemeral_storage.inspect(io)
      io << ", enable_fault_injection="
      @enable_fault_injection.inspect(io)
      io << ", trusted_execution_configuration="
      @trusted_execution_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::TaskDefinitionFamilyStatus, TaskDefinitionFamilyStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::TaskDefinitionField, TaskDefinitionField,
    {Tags, "TAGS", ""},
  )

  # The constraint on task placement in the task definition. For more
  # information, see [Task placement
  # constraints](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-constraints.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # **Note:**
  #
  # Task placement constraints aren't supported for tasks run on Fargate.
  class TaskDefinitionPlacementConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of constraint. The `MemberOf` constraint restricts selection
    # to be from a group of valid candidates.
    member type_ : (AWS::ECS::TaskDefinitionPlacementConstraintType | ::String), "type", converter: AWS::ECS::Converters::TaskDefinitionPlacementConstraintType

    # A cluster query language expression to apply to the constraint. For
    # more information, see [Cluster query
    # language](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cluster-query-language.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member expression : ::String, "expression"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::TaskDefinitionPlacementConstraintType, TaskDefinitionPlacementConstraintType,
    {MemberOf, "memberOf", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::TaskDefinitionStatus, TaskDefinitionStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
  )

  # The amount of ephemeral storage to allocate for the task.
  class TaskEphemeralStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total amount, in GiB, of the ephemeral storage to set for the
    # task. The minimum supported value is `20` GiB and the maximum
    # supported value is `200` GiB.
    member size_in_gi_b : ::Int32, "sizeInGiB", default: 0

    # Specify an Key Management Service key ID to encrypt the ephemeral
    # storage for the task.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::TaskField, TaskField,
    {Tags, "TAGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECS::TaskFilesystemType, TaskFilesystemType,
    {Ext3, "ext3", ""},
    {Ext4, "ext4", ""},
    {Xfs, "xfs", ""},
    {Ntfs, "ntfs", ""},
  )

  # The configuration for the Amazon EBS volume that Amazon ECS creates and
  # manages on your behalf. These settings are used to create each Amazon
  # EBS volume, with one volume created for each task.
  class TaskManagedEBSVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM role to associate with this volume. This is the
    # Amazon ECS infrastructure IAM role that is used to manage your Amazon
    # Web Services infrastructure. We recommend using the Amazon ECS-managed
    # `AmazonECSInfrastructureRolePolicyForVolumes` IAM policy with this
    # role. For more information, see [Amazon ECS infrastructure IAM
    # role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/infrastructure_IAM_role.html)
    # in the *Amazon ECS Developer Guide*.
    member role_arn : ::String, "roleArn", required: true

    # Indicates whether the volume should be encrypted. If you turn on
    # Region-level Amazon EBS encryption by default but set this value as
    # `false`, the setting is overridden and the volume is encrypted with
    # the KMS key specified for Amazon EBS encryption by default. This
    # parameter maps 1:1 with the `Encrypted` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    member encrypted : ::Bool, "encrypted"

    # The Amazon Resource Name (ARN) identifier of the Amazon Web Services
    # Key Management Service key to use for Amazon EBS encryption. When a
    # key is specified using this parameter, it overrides Amazon EBS default
    # encryption or any KMS key that you specified for cluster-level managed
    # storage encryption. This parameter maps 1:1 with the `KmsKeyId`
    # parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*. For more information about
    # encrypting Amazon EBS volumes attached to a task, see [Encrypt data
    # stored in Amazon EBS volumes attached to Amazon ECS
    # tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-kms-encryption.html).
    #
    # **Important:**
    #
    # Amazon Web Services authenticates the Amazon Web Services Key
    # Management Service key asynchronously. Therefore, if you specify an
    # ID, alias, or ARN that is invalid, the action can appear to complete,
    # but eventually fails.
    member kms_key_id : ::String, "kmsKeyId"

    # The volume type. This parameter maps 1:1 with the `VolumeType`
    # parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*. For more information, see [Amazon
    # EBS volume
    # types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-volume-types.html)
    # in the *Amazon EC2 User Guide*.
    #
    # The following are the supported volume types.
    #
    # - General Purpose SSD: `gp2`|`gp3`
    # - Provisioned IOPS SSD: `io1`|`io2`
    # - Throughput Optimized HDD: `st1`
    # - Cold HDD: `sc1`
    # - Magnetic: `standard` The magnetic volume type is not supported on
    #   Fargate.
    member volume_type : ::String, "volumeType"

    # The size of the volume in GiB. You must specify either a volume size
    # or a snapshot ID. If you specify a snapshot ID, the snapshot size is
    # used for the volume size by default. You can optionally specify a
    # volume size greater than or equal to the snapshot size. This parameter
    # maps 1:1 with the `Size` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    #
    # The following are the supported volume size values for each volume
    # type.
    #
    # - `gp2` and `gp3`: 1-16,384
    # - `io1` and `io2`: 4-16,384
    # - `st1` and `sc1`: 125-16,384
    # - `standard`: 1-1,024
    member size_in_gi_b : ::Int32, "sizeInGiB"

    # The snapshot that Amazon ECS uses to create the volume. You must
    # specify either a snapshot ID or a volume size. This parameter maps 1:1
    # with the `SnapshotId` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    member snapshot_id : ::String, "snapshotId"

    # The rate, in MiB/s, at which data is fetched from a snapshot of an
    # existing Amazon EBS volume to create a new volume for attachment to
    # the task. This property can be specified only if you specify a
    # `snapshotId`. For more information, see [Initialize Amazon EBS
    # volumes](https://docs.aws.amazon.com/ebs/latest/userguide/initalize-volume.html)
    # in the *Amazon EBS User Guide*.
    member volume_initialization_rate : ::Int32, "volumeInitializationRate"

    # The number of I/O operations per second (IOPS). For `gp3`, `io1`, and
    # `io2` volumes, this represents the number of IOPS that are provisioned
    # for the volume. For `gp2` volumes, this represents the baseline
    # performance of the volume and the rate at which the volume accumulates
    # I/O credits for bursting.
    #
    # The following are the supported values for each volume type.
    #
    # - `gp3`: 3,000 - 16,000 IOPS
    # - `io1`: 100 - 64,000 IOPS
    # - `io2`: 100 - 256,000 IOPS
    #
    # This parameter is required for `io1` and `io2` volume types. The
    # default for `gp3` volumes is `3,000 IOPS`. This parameter is not
    # supported for `st1`, `sc1`, or `standard` volume types.
    #
    # This parameter maps 1:1 with the `Iops` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    member iops : ::Int32, "iops"

    # The throughput to provision for a volume, in MiB/s, with a maximum of
    # 1,000 MiB/s. This parameter maps 1:1 with the `Throughput` parameter
    # of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    #
    # **Important:**
    #
    # This parameter is only supported for the `gp3` volume type.
    member throughput : ::Int32, "throughput"

    # The tags to apply to the volume. Amazon ECS applies service-managed
    # tags by default. This parameter maps 1:1 with the
    # `TagSpecifications.N` parameter of the [CreateVolume
    # API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVolume.html)
    # in the *Amazon EC2 API Reference*.
    member tag_specifications : ::Array(AWS::ECS::EBSTagSpecification), "tagSpecifications"

    # The termination policy for the volume when the task exits. This
    # provides a way to control whether Amazon ECS terminates the Amazon EBS
    # volume when the task stops.
    member termination_policy : AWS::ECS::TaskManagedEBSVolumeTerminationPolicy, "terminationPolicy"

    # The Linux filesystem type for the volume. For volumes created from a
    # snapshot, you must specify the same filesystem type that the volume
    # was using when the snapshot was created. If there is a filesystem type
    # mismatch, the task will fail to start.
    #
    # The available filesystem types are `ext3`, `ext4`, and `xfs`. If no
    # value is specified, the `xfs` filesystem type is used by default.
    member filesystem_type : (AWS::ECS::TaskFilesystemType | ::String), "filesystemType", converter: AWS::ECS::Converters::TaskFilesystemType

    define_shape_methods
  end

  # The termination policy for the Amazon EBS volume when the task exits.
  # For more information, see [Amazon ECS volume termination
  # policy](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-volumes.html#ebs-volume-types).
  class TaskManagedEBSVolumeTerminationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether the volume should be deleted on when the task stops.
    # If a value of `true` is specified, Amazon ECS deletes the Amazon EBS
    # volume on your behalf when the task goes into the `STOPPED` state. If
    # no value is specified, the default value is `true` is used. When set
    # to `false`, Amazon ECS leaves the volume in your account.
    member delete_on_termination : ::Bool, "deleteOnTermination", required: true

    define_shape_methods
  end

  # The overrides that are associated with a task.
  class TaskOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more container overrides that are sent to a task.
    member container_overrides : ::Array(AWS::ECS::ContainerOverride), "containerOverrides"

    # The CPU override for the task.
    member cpu : ::String, "cpu"

    # The Elastic Inference accelerator override for the task.
    member inference_accelerator_overrides : ::Array(AWS::ECS::InferenceAcceleratorOverride), "inferenceAcceleratorOverrides"

    # The Amazon Resource Name (ARN) of the task execution role override for
    # the task. For more information, see [Amazon ECS task execution IAM
    # role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_execution_IAM_role.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member execution_role_arn : ::String, "executionRoleArn"

    # The memory override for the task.
    member memory : ::String, "memory"

    # The Amazon Resource Name (ARN) of the role that containers in this
    # task can assume. All containers in this task are granted the
    # permissions that are specified in this role. For more information, see
    # [IAM Role for
    # Tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-iam-roles.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member task_role_arn : ::String, "taskRoleArn"

    # The ephemeral storage setting override for the task.
    #
    # **Note:**
    #
    # This parameter is only supported for tasks hosted on Fargate that use
    # the following platform versions:
    #
    # - Linux platform version `1.4.0` or later.
    member ephemeral_storage : AWS::ECS::EphemeralStorage, "ephemeralStorage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_overrides="
      io << "[REDACTED]"
      io << ", cpu="
      @cpu.inspect(io)
      io << ", inference_accelerator_overrides="
      @inference_accelerator_overrides.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", task_role_arn="
      @task_role_arn.inspect(io)
      io << ", ephemeral_storage="
      @ephemeral_storage.inspect(io)
      io << ">"
    end
  end

  # Information about a set of Amazon ECS tasks in either an CodeDeploy or
  # an `EXTERNAL` deployment. An Amazon ECS task set includes details such
  # as the desired number of tasks, how many tasks are running, and whether
  # the task set serves production traffic.
  class TaskSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the task set.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the task set.
    member task_set_arn : ::String, "taskSetArn"

    # The Amazon Resource Name (ARN) of the service the task set exists in.
    member service_arn : ::String, "serviceArn"

    # The Amazon Resource Name (ARN) of the cluster that the service that
    # hosts the task set exists in.
    member cluster_arn : ::String, "clusterArn"

    # The tag specified when a task set is started. If an CodeDeploy
    # deployment created the task set, the `startedBy` parameter is
    # `CODE_DEPLOY`. If an external deployment created the task set, the
    # `startedBy` field isn't used.
    member started_by : ::String, "startedBy"

    # The external ID associated with the task set.
    #
    # If an CodeDeploy deployment created a task set, the `externalId`
    # parameter contains the CodeDeploy deployment ID.
    #
    # If a task set is created for an external deployment and is associated
    # with a service discovery registry, the `externalId` parameter contains
    # the `ECS_TASK_SET_EXTERNAL_ID` Cloud Map attribute.
    member external_id : ::String, "externalId"

    # The status of the task set. The following describes each state.
    #
    # PRIMARY
    #
    # The task set is serving production traffic.
    #
    # ACTIVE
    #
    # The task set isn't serving production traffic.
    #
    # DRAINING
    #
    # The tasks in the task set are being stopped, and their corresponding
    # targets are being deregistered from their target group.
    member status : ::String, "status"

    # The task definition that the task set is using.
    member task_definition : ::String, "taskDefinition"

    # The computed desired count for the task set. This is calculated by
    # multiplying the service's `desiredCount` by the task set's `scale`
    # percentage. The result is always rounded up. For example, if the
    # computed desired count is 1.2, it rounds up to 2 tasks.
    member computed_desired_count : ::Int32, "computedDesiredCount", default: 0

    # The number of tasks in the task set that are in the `PENDING` status
    # during a deployment. A task in the `PENDING` state is preparing to
    # enter the `RUNNING` state. A task set enters the `PENDING` status when
    # it launches for the first time or when it's restarted after being in
    # the `STOPPED` state.
    member pending_count : ::Int32, "pendingCount", default: 0

    # The number of tasks in the task set that are in the `RUNNING` status
    # during a deployment. A task in the `RUNNING` state is running and
    # ready for use.
    member running_count : ::Int32, "runningCount", default: 0

    # The Unix timestamp for the time when the task set was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the task set was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The launch type the tasks in the task set are using. For more
    # information, see [Amazon ECS launch
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member launch_type : (AWS::ECS::LaunchType | ::String), "launchType", converter: AWS::ECS::Converters::LaunchType

    # The capacity provider strategy that are associated with the task set.
    member capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "capacityProviderStrategy"

    # The Fargate platform version where the tasks in the task set are
    # running. A platform version is only specified for tasks run on
    # Fargate. For more information, see [Fargate platform
    # versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member platform_version : ::String, "platformVersion"

    # The operating system that your tasks in the set are running on. A
    # platform family is specified only for tasks that use the Fargate
    # launch type.
    #
    # All tasks in the set must have the same value.
    member platform_family : ::String, "platformFamily"

    # The network configuration for the task set.
    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # Details on a load balancer that are used with a task set.
    member load_balancers : ::Array(AWS::ECS::LoadBalancer), "loadBalancers"

    # The details for the service discovery registries to assign to this
    # task set. For more information, see [Service
    # discovery](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-discovery.html).
    member service_registries : ::Array(AWS::ECS::ServiceRegistry), "serviceRegistries"

    # A floating-point percentage of your desired number of tasks to place
    # and keep running in the task set.
    member scale : AWS::ECS::Scale, "scale"

    # The stability status. This indicates whether the task set has reached
    # a steady state. If the following conditions are met, the task set are
    # in `STEADY_STATE`:
    #
    # - The task `runningCount` is equal to the `computedDesiredCount`.
    # - The `pendingCount` is `0`.
    # - There are no tasks that are running on container instances in the
    #   `DRAINING` status.
    # - All tasks are reporting a healthy status from the load balancers,
    #   service discovery, and container health checks.
    #
    # If any of those conditions aren't met, the stability status returns
    # `STABILIZING`.
    member stability_status : (AWS::ECS::StabilityStatus | ::String), "stabilityStatus", converter: AWS::ECS::Converters::StabilityStatus

    # The Unix timestamp for the time when the task set stability status was
    # retrieved.
    member stability_status_at : ::Time, "stabilityStatusAt", converter: AWS::JSON::EpochSecondsConverter

    # The metadata that you apply to the task set to help you categorize and
    # organize them. Each tag consists of a key and an optional value. You
    # define both.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8
    # - Maximum value length - 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Array(AWS::ECS::Tag), "tags"

    # The Fargate ephemeral storage settings for the task set.
    member fargate_ephemeral_storage : AWS::ECS::DeploymentEphemeralStorage, "fargateEphemeralStorage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::TaskSetField, TaskSetField,
    {Tags, "TAGS", ""},
  )

  struct TaskSetNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified task set wasn't found. You can view your available task
  # sets with
  # [DescribeTaskSets](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeTaskSets.html).
  # Task sets are specific to each cluster, service and Region.
  class TaskSetNotFoundException < ServiceError
    json_error TaskSetNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::TaskStopCode, TaskStopCode,
    {TaskFailedToStart, "TaskFailedToStart", ""},
    {EssentialContainerExited, "EssentialContainerExited", ""},
    {UserInitiated, "UserInitiated", ""},
    {ServiceSchedulerInitiated, "ServiceSchedulerInitiated", ""},
    {SpotInterruption, "SpotInterruption", ""},
    {TerminationNotice, "TerminationNotice", ""},
    {InfrastructureHealth, "InfrastructureHealth", ""},
  )

  # Configuration settings for the task volume that was `configuredAtLaunch`
  # that weren't set during `RegisterTaskDef`.
  class TaskVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the volume. This value must match the volume name from the
    # `Volume` object in the task definition.
    member name : ::String, "name", required: true

    # The configuration for the Amazon EBS volume that Amazon ECS creates
    # and manages on your behalf. These settings are used to create each
    # Amazon EBS volume, with one volume created for each task. The Amazon
    # EBS volumes are visible in your account in the Amazon EC2 console once
    # they are created.
    member managed_ebs_volume : AWS::ECS::TaskManagedEBSVolumeConfiguration, "managedEBSVolume"

    define_shape_methods
  end

  # Defines the failure threshold that the deployment circuit breaker uses
  # to monitor a deployment. The `type` and `value` together determine the
  # number of task failures that are tolerated before the circuit breaker
  # triggers.
  #
  # By default, the threshold configuration uses a `type` of
  # `BOUNDED_PERCENT` with a `value` of `50`.
  class ThresholdConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Determines how Amazon ECS uses `value` to calculate the failure
    # threshold. For the percentage types (`BOUNDED_PERCENT` and
    # `UNBOUNDED_PERCENT`), Amazon ECS multiplies `value` by the latest
    # service desired count. For `COUNT`, Amazon ECS uses `value` directly
    # as the threshold. The default is `BOUNDED_PERCENT`.
    member type_ : (AWS::ECS::ThresholdType | ::String), "type", converter: AWS::ECS::Converters::ThresholdType, required: true

    # **Required.**
    # Specifies the integer that Amazon ECS uses to calculate the failure
    # threshold. When `type` is `COUNT`, this value is the failure threshold
    # itself. When `type` is a percentage type, Amazon ECS multiplies this
    # value by the latest service desired count to produce the failure
    # threshold. The default is `50`.
    member value : ::Int32, "value", default: 0, required: true

    define_shape_methods
  end

  # Determines how the deployment circuit breaker calculates the number of
  # task failures tolerated before it triggers, based on the configured
  # `value`.
  ::AWS::Core.define_aws_enum(::AWS::ECS::ThresholdType, ThresholdType,
    {Count, "COUNT", "Amazon ECS uses the integer provided in `value` directly as the failure\nthreshold."},
    {BoundedPercent, "BOUNDED_PERCENT", "Amazon ECS calculates the failure threshold by multiplying `value` by the\nlatest service desired count, then clamping the result to a minimum of `3`\nand a maximum of `200`. This is the default threshold type, with a default\n`value` of `50`."},
    {UnboundedPercent, "UNBOUNDED_PERCENT", "Amazon ECS calculates the failure threshold by multiplying `value` by the\nlatest service desired count, without applying the `3`-to-`200` bounds.\nUse this when the desired count is large enough that the calculated\nthreshold should be allowed to exceed `200`."},
  )

  # An object that represents the timeout configurations for Service
  # Connect.
  #
  # **Note:**
  #
  # If `idleTimeout` is set to a time that is less than `perRequestTimeout`,
  # the connection will close when the `idleTimeout` is reached and not the
  # `perRequestTimeout`.
  class TimeoutConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of time in seconds a connection will stay active while
    # idle. A value of `0` can be set to disable `idleTimeout`.
    #
    # The `idleTimeout` default for `HTTP`/`HTTP2`/`GRPC` is 5 minutes.
    #
    # The `idleTimeout` default for `TCP` is 1 hour.
    member idle_timeout_seconds : ::Int32, "idleTimeoutSeconds"

    # The amount of time waiting for the upstream to respond with a complete
    # response per request. A value of `0` can be set to disable
    # `perRequestTimeout`. `perRequestTimeout` can only be set if Service
    # Connect `appProtocol` isn't `TCP`. Only `idleTimeout` is allowed for
    # `TCP` `appProtocol`.
    member per_request_timeout_seconds : ::Int32, "perRequestTimeoutSeconds"

    define_shape_methods
  end

  # The container path, mount options, and size of the tmpfs mount.
  class Tmpfs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The absolute file path where the tmpfs volume is to be mounted.
    member container_path : ::String, "containerPath", required: true

    # **Required.**
    # The maximum size (in MiB) of the tmpfs volume.
    member size : ::Int32, "size", default: 0, required: true

    # The list of tmpfs volume mount options.
    #
    # Valid values: `"defaults" | "ro" | "rw" | "suid" | "nosuid" | "dev" |
    # "nodev" | "exec" | "noexec" | "sync" | "async" | "dirsync" | "remount"
    # | "mand" | "nomand" | "atime" | "noatime" | "diratime" | "nodiratime"
    # | "bind" | "rbind" | "unbindable" | "runbindable" | "private" |
    # "rprivate" | "shared" | "rshared" | "slave" | "rslave" | "relatime" |
    # "norelatime" | "strictatime" | "nostrictatime" | "mode" | "uid" |
    # "gid" | "nr_inodes" | "nr_blocks" | "mpol"`
    member mount_options : ::Array(::String), "mountOptions"

    define_shape_methods
  end

  # The minimum and maximum total local storage in gigabytes (GB) for
  # instance types with local storage. This is useful for workloads that
  # require local storage for temporary data or caching.
  class TotalLocalStorageGBRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum total local storage in GB. Instance types with less local
    # storage are excluded from selection.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The maximum total local storage in GB. Instance types with more local
    # storage are excluded from selection.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::TransportProtocol, TransportProtocol,
    {Tcp, "tcp", ""},
    {Udp, "udp", ""},
  )

  # The trusted execution configuration for a task. This configuration
  # controls the isolation mode and attestation policy. You set this
  # configuration when you register a task definition.
  #
  # **Note:**
  #
  # Trusted execution is supported only for Amazon ECS Managed Instances.
  class TrustedExecutionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The isolation mode for tasks that use this task definition. The
    # isolation mode determines how a task is isolated from other tasks on
    # the same Amazon EC2 instance.
    #
    # - `SHARED`: The task shares the underlying Amazon EC2 instance with
    #   other tasks. This is the default isolation mode.
    # - `ISOLATED_SANDBOX`: The task runs in its own [Nitro
    #   Sandbox](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html),
    #   which is a lightweight virtual machine that is isolated by the
    #   Amazon Web Services Nitro System. Each task's sandbox is isolated
    #   from every other task's sandbox on the same Amazon EC2 instance, so
    #   one task can't access another task's memory or storage. For more
    #   information, see [Isolated and confidential
    #   tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/isolated-confidential-tasks.html)
    #   in *Amazon Elastic Container Service Developer Guide*.
    # - `CONFIDENTIAL_SANDBOX`: The task runs in its own [Nitro
    #   Sandbox](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html),
    #   which is a lightweight virtual machine that is isolated by the
    #   Amazon Web Services Nitro System, with cryptographic attestation.
    #   The host can't access the sandbox's memory or storage, and only the
    #   approved workload can decrypt data that you encrypt with your Key
    #   Management Service key. For more information, see [Isolated and
    #   confidential
    #   tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/isolated-confidential-tasks.html)
    #   in *Amazon Elastic Container Service Developer Guide*.
    member isolation_mode : (AWS::ECS::IsolationMode | ::String), "isolationMode", converter: AWS::ECS::Converters::IsolationMode, required: true

    # The base64-encoded attestation policy envelope for the task. The
    # policy specifies which containers are allowed to run and the runtime
    # configuration that is cryptographically attested. This parameter is
    # required when `isolationMode` is `CONFIDENTIAL_SANDBOX`.
    member attestation_policy : ::String, "attestationPolicy"

    define_shape_methods
  end

  # A summary of the trusted execution configuration for a task. This is a
  # read-only view of the isolation configuration that was set on the task
  # definition. Use it to see a task's isolation configuration in the
  # response to `DescribeTasks`, `RunTask`, or `StopTask` without calling
  # `DescribeTaskDefinition`. This summary never includes the attestation
  # policy itself.
  #
  # **Note:**
  #
  # Trusted execution is supported only for Amazon ECS Managed Instances.
  class TrustedExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The isolation mode that the task runs in. This value mirrors the
    # `isolationMode` that was set in the task definition's
    # `TrustedExecutionConfiguration`.
    #
    # - `SHARED`: The task shares the underlying Amazon EC2 instance with
    #   other tasks. This is the default isolation mode.
    # - `ISOLATED_SANDBOX`: The task runs in its own [Nitro
    #   Sandbox](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html),
    #   which is a lightweight virtual machine that is isolated by the
    #   Amazon Web Services Nitro System. Each task's sandbox is isolated
    #   from every other task's sandbox on the same Amazon EC2 instance, so
    #   one task can't access another task's memory or storage. For more
    #   information, see [Isolated and confidential
    #   tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/isolated-confidential-tasks.html)
    #   in *Amazon Elastic Container Service Developer Guide*.
    # - `CONFIDENTIAL_SANDBOX`: The task runs in its own [Nitro
    #   Sandbox](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html),
    #   which is a lightweight virtual machine that is isolated by the
    #   Amazon Web Services Nitro System, with cryptographic attestation.
    #   The host can't access the sandbox's memory or storage, and only the
    #   approved workload can decrypt data that you encrypt with your Key
    #   Management Service key. For more information, see [Isolated and
    #   confidential
    #   tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/isolated-confidential-tasks.html)
    #   in *Amazon Elastic Container Service Developer Guide*.
    member isolation_mode : (AWS::ECS::IsolationMode | ::String), "isolationMode", converter: AWS::ECS::Converters::IsolationMode, required: true

    # The status of the attestation policy for the task. This value is
    # present only for tasks that use the `CONFIDENTIAL_SANDBOX` isolation
    # mode.
    member attestation_policy_status : (AWS::ECS::AttestationPolicyStatus | ::String), "attestationPolicyStatus", converter: AWS::ECS::Converters::AttestationPolicyStatus

    define_shape_methods
  end

  # The `ulimit` settings to pass to the container.
  #
  # Amazon ECS tasks hosted on Fargate use the default resource limit values
  # set by the operating system with the exception of the `nofile` resource
  # limit parameter which Fargate overrides. The `nofile` resource limit
  # sets a restriction on the number of open files that a container can use.
  # The default `nofile` soft limit is `65535` and the default hard limit is
  # `65535`.
  #
  # You can specify the `ulimit` settings for a container in a task
  # definition.
  class Ulimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `type` of the `ulimit`.
    member name : (AWS::ECS::UlimitName | ::String), "name", converter: AWS::ECS::Converters::UlimitName, required: true

    # **Required.**
    # The soft limit for the `ulimit` type. The value can be specified in
    # bytes, seconds, or as a count, depending on the `type` of the
    # `ulimit`.
    member soft_limit : ::Int32, "softLimit", default: 0, required: true

    # **Required.**
    # The hard limit for the `ulimit` type. The value can be specified in
    # bytes, seconds, or as a count, depending on the `type` of the
    # `ulimit`.
    member hard_limit : ::Int32, "hardLimit", default: 0, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::UlimitName, UlimitName,
    {Core, "core", ""},
    {Cpu, "cpu", ""},
    {Data, "data", ""},
    {Fsize, "fsize", ""},
    {Locks, "locks", ""},
    {Memlock, "memlock", ""},
    {Msgqueue, "msgqueue", ""},
    {Nice, "nice", ""},
    {Nofile, "nofile", ""},
    {Nproc, "nproc", ""},
    {Rss, "rss", ""},
    {Rtprio, "rtprio", ""},
    {Rttime, "rttime", ""},
    {Sigpending, "sigpending", ""},
    {Stack, "stack", ""},
  )

  struct UnsupportedFeatureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified task isn't supported in this Region.
  class UnsupportedFeatureException < ServiceError
    json_error UnsupportedFeatureExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to delete tags from.
    # Currently, the supported resources are Amazon ECS capacity providers,
    # tasks, services, task definitions, clusters, and container instances.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to be removed.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCapacityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the capacity provider to update.
    member name : ::String, "name", required: true

    # The name of the cluster that contains the capacity provider to update.
    # Managed instances capacity providers are cluster-scoped and can only
    # be updated within their associated cluster.
    member cluster : ::String, "cluster"

    # An object that represent the parameters to update for the Auto Scaling
    # group capacity provider.
    member auto_scaling_group_provider : AWS::ECS::AutoScalingGroupProviderUpdate, "autoScalingGroupProvider"

    # The updated configuration for the Amazon ECS Managed Instances
    # provider. You can modify the infrastructure role, instance launch
    # template, and tag propagation settings. Changes take effect for new
    # instances launched after the update.
    member managed_instances_provider : AWS::ECS::UpdateManagedInstancesProviderConfiguration, "managedInstancesProvider"

    define_shape_methods
  end

  class UpdateCapacityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the capacity provider.
    member capacity_provider : AWS::ECS::CapacityProvider, "capacityProvider"

    define_shape_methods
  end

  class UpdateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the cluster to modify the settings for.
    member cluster : ::String, "cluster", required: true

    # The cluster settings for your cluster.
    member settings : ::Array(AWS::ECS::ClusterSetting), "settings"

    # The execute command configuration for the cluster.
    member configuration : AWS::ECS::ClusterConfiguration, "configuration"

    # Use this parameter to set a default Service Connect namespace. After
    # you set a default Service Connect namespace, any new services with
    # Service Connect turned on that are created in the cluster are added as
    # client services in the namespace. This setting only applies to new
    # services that set the `enabled` parameter to `true` in the
    # `ServiceConnectConfiguration`. You can set the namespace of each
    # service individually in the `ServiceConnectConfiguration` to override
    # this default parameter.
    #
    # Tasks that run in a namespace can use short names to connect to
    # services in the namespace. Tasks can connect to services across all of
    # the clusters in the namespace. Tasks connect through a managed proxy
    # container that collects logs and metrics for increased visibility.
    # Only the tasks that Amazon ECS services create are supported with
    # Service Connect. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member service_connect_defaults : AWS::ECS::ClusterServiceConnectDefaultsRequest, "serviceConnectDefaults"

    define_shape_methods
  end

  class UpdateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the cluster.
    member cluster : AWS::ECS::Cluster, "cluster"

    define_shape_methods
  end

  class UpdateClusterSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the cluster to modify the settings for.
    member cluster : ::String, "cluster", required: true

    # **Required.**
    # The setting to use by default for a cluster. This parameter is used to
    # turn on CloudWatch Container Insights for a cluster. If this value is
    # specified, it overrides the `containerInsights` value set with
    # [PutAccountSetting](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutAccountSetting.html)
    # or
    # [PutAccountSettingDefault](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutAccountSettingDefault.html).
    #
    # **Important:**
    #
    # Currently, if you delete an existing cluster that does not have
    # Container Insights turned on, and then create a new cluster with the
    # same name with Container Insights tuned on, Container Insights will
    # not actually be turned on. If you want to preserve the same name for
    # your existing cluster and turn on Container Insights, you must wait 7
    # days before you can re-create it.
    member settings : ::Array(AWS::ECS::ClusterSetting), "settings", required: true

    define_shape_methods
  end

  class UpdateClusterSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the cluster
    member cluster : AWS::ECS::Cluster, "cluster"

    define_shape_methods
  end

  class UpdateContainerAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # your container instance is running on. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # The container instance ID or full ARN entries for the container
    # instance where you would like to update the Amazon ECS container
    # agent.
    member container_instance : ::String, "containerInstance", required: true

    define_shape_methods
  end

  class UpdateContainerAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The container instance that the container agent was updated for.
    member container_instance : AWS::ECS::ContainerInstance, "containerInstance"

    define_shape_methods
  end

  class UpdateContainerInstancesStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the container instance to update. If you do not specify a
    # cluster, the default cluster is assumed.
    member cluster : ::String, "cluster"

    # **Required.**
    # A list of up to 10 container instance IDs or full ARN entries.
    member container_instances : ::Array(::String), "containerInstances", required: true

    # **Required.**
    # The container instance state to update the container instance with.
    # The only valid values for this action are `ACTIVE` and `DRAINING`. A
    # container instance can only be updated to `DRAINING` status once it
    # has reached an `ACTIVE` state. If a container instance is in
    # `REGISTERING`, `DEREGISTERING`, or `REGISTRATION_FAILED` state you can
    # describe the container instance but can't update the container
    # instance state.
    member status : (AWS::ECS::ContainerInstanceStatus | ::String), "status", converter: AWS::ECS::Converters::ContainerInstanceStatus, required: true

    define_shape_methods
  end

  class UpdateContainerInstancesStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of container instances.
    member container_instances : ::Array(AWS::ECS::ContainerInstance), "containerInstances"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class UpdateDaemonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the daemon to update.
    member daemon_arn : ::String, "daemonArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the daemon task definition to use
    # for the updated daemon.
    member daemon_task_definition_arn : ::String, "daemonTaskDefinitionArn", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the capacity providers to
    # associate with the daemon.
    member capacity_provider_arns : ::Array(::String), "capacityProviderArns", required: true

    # Optional deployment parameters that control how the daemon rolls out
    # updates, including the drain percentage, alarm-based rollback, and
    # bake time.
    member deployment_configuration : AWS::ECS::DaemonDeploymentConfiguration, "deploymentConfiguration"

    # Specifies whether to propagate the tags from the daemon to the daemon
    # tasks. If you don't specify a value, the tags aren't propagated. You
    # can only propagate tags to daemon tasks during task creation.
    member propagate_tags : (AWS::ECS::DaemonPropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::DaemonPropagateTags

    # Specifies whether to turn on Amazon ECS managed tags for the tasks in
    # the daemon. For more information, see [Tagging your Amazon ECS
    # resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member enable_ecs_managed_tags : ::Bool, "enableECSManagedTags"

    # If `true`, the execute command functionality is turned on for all
    # tasks in the daemon. If `false`, the execute command functionality is
    # turned off.
    member enable_execute_command : ::Bool, "enableExecuteCommand"

    # If the `critical` parameter of a daemon is `true`, and the daemon task
    # fails, stops, or becomes unhealthy, Amazon ECS drains the container
    # instance and stops the other tasks running on it. If the `critical`
    # parameter is `false`, the daemon task failure doesn't affect the other
    # tasks on the instance. The default value is `true`.
    #
    # A non-critical daemon doesn't block instance registration. The
    # container instance becomes active and continues to run your other
    # tasks, whether the daemon task fails during scale-out or during a
    # deployment.
    #
    # Amazon ECS emits an EventBridge event when a daemon task fails to
    # start, for both critical and non-critical daemons.
    #
    # Daemon task launch failures during a deployment are still counted by
    # the deployment circuit breaker. The circuit breaker can roll back an
    # unstable target revision.
    member critical : ::Bool, "critical"

    define_shape_methods
  end

  class UpdateDaemonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the daemon.
    member daemon_arn : ::String, "daemonArn"

    # The status of the daemon.
    member status : (AWS::ECS::DaemonStatus | ::String), "status", converter: AWS::ECS::Converters::DaemonStatus

    # The Unix timestamp for the time when the daemon was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the daemon was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the daemon deployment that was
    # triggered by the update.
    member deployment_arn : ::String, "deploymentArn"

    define_shape_methods
  end

  class UpdateExpressGatewayServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Express service to update.
    member service_arn : ::String, "serviceArn", required: true

    # The Amazon Resource Name (ARN) of the task execution role for the
    # Express service.
    member execution_role_arn : ::String, "executionRoleArn"

    # The path on the container for Application Load Balancer health checks.
    member health_check_path : ::String, "healthCheckPath"

    # The primary container configuration for the Express service.
    member primary_container : AWS::ECS::ExpressGatewayContainer, "primaryContainer"

    # The Amazon Resource Name (ARN) of the IAM role for containers in this
    # task.
    member task_role_arn : ::String, "taskRoleArn"

    # The network configuration for the Express service tasks. By default,
    # the network configuration for an Express service uses the default VPC.
    member network_configuration : AWS::ECS::ExpressGatewayServiceNetworkConfiguration, "networkConfiguration"

    # The number of CPU units used by the task.
    member cpu : ::String, "cpu"

    # The amount of memory (in MiB) used by the task.
    member memory : ::String, "memory"

    # The CPU architecture that the task runs on. If you don't specify a
    # value, the service keeps its current architecture.
    #
    # Valid values:
    #
    # - `X86_64` - The x86 64-bit architecture.
    # - `ARM64` - The 64-bit ARM architecture.
    #
    # Changing the architecture starts a new deployment that replaces the
    # running tasks. Ensure that the container image you specify supports
    # the architecture you choose. The operating system family for an
    # Express service is always `LINUX`.
    #
    # You can't specify `cpuArchitecture` together with `taskDefinitionArn`.
    member cpu_architecture : (AWS::ECS::ExpressCpuArchitecture | ::String), "cpuArchitecture", converter: AWS::ECS::Converters::ExpressCpuArchitecture

    # The auto-scaling configuration for the Express service.
    member scaling_target : AWS::ECS::ExpressGatewayScalingTarget, "scalingTarget"

    # The Amazon Resource Name (ARN) of a task definition to use to update
    # the Express Gateway service. This allows you to manage your own task
    # definition, giving you more control over the service configuration
    # such as adding sidecar containers.
    #
    # The task definition must have a container named `Main` with a single
    # TCP port mapping that includes a container port and port name. The
    # task definition must also have `FARGATE` compatibility.
    #
    # If you provide a task definition ARN, you cannot also specify
    # `primaryContainer`, `executionRoleArn`, `taskRoleArn`, `cpu`,
    # `memory`, or `cpuArchitecture`.
    member task_definition_arn : ::String, "taskDefinitionArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_arn="
      @service_arn.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", health_check_path="
      @health_check_path.inspect(io)
      io << ", primary_container="
      io << "[REDACTED]"
      io << ", task_role_arn="
      @task_role_arn.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", cpu="
      @cpu.inspect(io)
      io << ", memory="
      @memory.inspect(io)
      io << ", cpu_architecture="
      @cpu_architecture.inspect(io)
      io << ", scaling_target="
      @scaling_target.inspect(io)
      io << ", task_definition_arn="
      @task_definition_arn.inspect(io)
      io << ">"
    end
  end

  class UpdateExpressGatewayServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your express gateway service following the
    # update call.
    member service : AWS::ECS::UpdatedExpressGatewayService, "service"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The mutable configuration fields for a gateway that uses shared
  # Application Load Balancers. Only fields that can be changed without
  # interrupting traffic are included.
  class UpdateGatewayAlbConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The mutable network configuration for the load balancers that the
    # gateway manages.
    member network_configuration : AWS::ECS::UpdateGatewayNetworkConfiguration, "networkConfiguration"

    # The maximum number of Application Load Balancers that the gateway
    # manages.
    member max_alb_count : ::Int32, "maxAlbCount"

    # The Amazon Resource Name (ARN) of the WAF web ACL to associate with
    # the load balancers that the gateway manages.
    member web_acl_arn : ::String, "webACLArn"

    # The access log configuration for the load balancers that the gateway
    # manages.
    member access_logs : AWS::ECS::GatewayElbAccessLogConfiguration, "accessLogs"

    # The desync mitigation mode for the load balancers that the gateway
    # manages.
    member http_desync : (AWS::ECS::GatewayAlbDesyncMitigationMode | ::String), "httpDesync", converter: AWS::ECS::Converters::GatewayAlbDesyncMitigationMode

    # The rules that route test traffic for progressive deployments.
    member test_traffic_rules : AWS::ECS::GatewayAlbTestTrafficRules, "testTrafficRules"

    define_shape_methods
  end

  # The type-specific configuration to change on a gateway. The variant must
  # match the gateway's existing type.
  module UpdateGatewayConfiguration
    module Readers
      define_variant_readers(
        {as_host_shared_alb, Variants::HostSharedAlb, AWS::ECS::UpdateGatewayAlbConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The mutable configuration for a host-based, shared Application Load
      # Balancer gateway.
      class HostSharedAlb
        getter value : AWS::ECS::UpdateGatewayAlbConfiguration

        def initialize(@value : AWS::ECS::UpdateGatewayAlbConfiguration)
        end

        include Readers
        override_variant_reader(as_host_shared_alb, AWS::ECS::UpdateGatewayAlbConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ECS::UpdateGatewayAlbConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::HostSharedAlb | Unknown

    define_variant_factories(
      {host_shared_alb, HostSharedAlb, AWS::ECS::UpdateGatewayAlbConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "hostSharedAlb" then Variants::HostSharedAlb.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateGatewayConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateGatewayConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::HostSharedAlb then "hostSharedAlb"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ECS::UpdateGatewayConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ECS::UpdateGatewayConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ECS::UpdateGatewayConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ECS::UpdateGatewayConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ECS::UpdateGatewayConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The mutable network configuration for the load balancers that a gateway
  # manages.
  class UpdateGatewayNetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a security group that you provide to control inbound traffic
    # to the load balancers that the gateway manages. When you specify a
    # security group, the gateway doesn't create inbound rules on the
    # security group it manages.
    member inbound_security_group : ::String, "inboundSecurityGroup"

    define_shape_methods
  end

  class UpdateGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the gateway to update.
    member gateway : ::String, "gateway", required: true

    # The Amazon Resource Name (ARN) of the IAM role that the gateway
    # assumes to manage infrastructure on your behalf.
    member infrastructure_role_arn : ::String, "infrastructureRoleArn"

    # Specifies whether to enable deletion protection for the gateway. When
    # enabled, the gateway can't be deleted.
    member deletion_protection : ::Bool, "deletionProtection"

    # The updated type-specific configuration for the gateway. The
    # configuration variant must match the gateway's existing type, and only
    # mutable fields can be changed.
    member configuration : AWS::ECS::UpdateGatewayConfiguration::Type, "configuration", converter: AWS::ECS::UpdateGatewayConfiguration

    # Specifies whether to propagate the tags from the gateway to the
    # infrastructure that the gateway manages. If you don't specify a value,
    # the gateway's existing setting is unchanged.
    member propagate_tags : (AWS::ECS::PropagateGatewayTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateGatewayTags

    define_shape_methods
  end

  class UpdateGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn"

    # The name of the gateway.
    member name : ::String, "name"

    # The status of the gateway. After a successful update request, the
    # status is `UPDATE_IN_PROGRESS`.
    member status : (AWS::ECS::GatewayStatus | ::String), "status", converter: AWS::ECS::Converters::GatewayStatus

    define_shape_methods
  end

  struct UpdateInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Message that describes the cause of the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # There's already a current Amazon ECS container agent update in progress
  # on the container instance that's specified. If the container agent
  # becomes disconnected while it's in a transitional stage, such as
  # `PENDING` or `STAGING`, the update process can get stuck in that state.
  # However, when the agent reconnects, it resumes where it stopped
  # previously.
  class UpdateInProgressException < ServiceError
    json_error UpdateInProgressExceptionPayload, message: message, message_key: "message"
  end

  # The updated configuration for a Amazon ECS Managed Instances provider.
  # You can modify the infrastructure role, instance launch template, and
  # tag propagation settings. Changes apply to new instances launched after
  # the update.
  class UpdateManagedInstancesProviderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated Amazon Resource Name (ARN) of the infrastructure role. The
    # new role must have the necessary permissions to manage instances and
    # access required Amazon Web Services services.
    #
    # For more information, see [Amazon ECS infrastructure IAM
    # role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/infrastructure_IAM_role.html)
    # in the *Amazon ECS Developer Guide*.
    member infrastructure_role_arn : ::String, "infrastructureRoleArn", required: true

    # **Required.**
    # The updated launch template configuration. Changes to the launch
    # template affect new instances launched after the update, while
    # existing instances continue to use their original configuration.
    member instance_launch_template : AWS::ECS::InstanceLaunchTemplateUpdate, "instanceLaunchTemplate", required: true

    # The updated tag propagation setting. When changed, this affects only
    # new instances launched after the update.
    member propagate_tags : (AWS::ECS::PropagateMITags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateMITags

    # The updated infrastructure optimization configuration. Changes to this
    # setting affect how Amazon ECS optimizes instances going forward.
    member infrastructure_optimization : AWS::ECS::InfrastructureOptimization, "infrastructureOptimization"

    # The updated auto repair configuration for the Amazon ECS Managed
    # Instances capacity provider.
    member auto_repair_configuration : AWS::ECS::AutoRepairConfiguration, "autoRepairConfiguration"

    define_shape_methods
  end

  class UpdateServicePrimaryTaskSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the service that the task set exists in.
    member cluster : ::String, "cluster", required: true

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the service that
    # the task set exists in.
    member service : ::String, "service", required: true

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the task set to
    # set as the primary task set in the deployment.
    member primary_task_set : ::String, "primaryTaskSet", required: true

    define_shape_methods
  end

  class UpdateServicePrimaryTaskSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details about the task set.
    member task_set : AWS::ECS::TaskSet, "taskSet"

    define_shape_methods
  end

  class UpdateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # your service runs on. If you do not specify a cluster, the default
    # cluster is assumed.
    #
    # You can't change the cluster name.
    member cluster : ::String, "cluster"

    # **Required.**
    # The name of the service to update.
    member service : ::String, "service", required: true

    # The number of instantiations of the task to place and keep running in
    # your service.
    #
    # This parameter doesn't trigger a new service deployment.
    member desired_count : ::Int32, "desiredCount"

    # The `family` and `revision` (`family:revision`) or full ARN of the
    # task definition to run in your service. If a `revision` is not
    # specified, the latest `ACTIVE` revision is used. If you modify the
    # task definition with `UpdateService`, Amazon ECS spawns a task with
    # the new version of the task definition and then stops an old task
    # after the new version is running.
    #
    # This parameter triggers a new service deployment.
    member task_definition : ::String, "taskDefinition"

    # The details of a capacity provider strategy. You can set a capacity
    # provider when you create a cluster, run a task, or update a service.
    #
    # **Note:**
    #
    # If you want to use Amazon ECS Managed Instances, you must use the
    # `capacityProviderStrategy` request parameter.
    #
    # When you use Fargate, the capacity providers are `FARGATE` or
    # `FARGATE_SPOT`.
    #
    # When you use Amazon EC2, the capacity providers are Auto Scaling
    # groups.
    #
    # You can change capacity providers for rolling deployments and
    # blue/green deployments.
    #
    # The following list provides the valid transitions:
    #
    # - Update the Fargate launch type to an Auto Scaling group capacity
    #   provider.
    # - Update the Amazon EC2 launch type to a Fargate capacity provider.
    # - Update the Fargate capacity provider to an Auto Scaling group
    #   capacity provider.
    # - Update the Amazon EC2 capacity provider to a Fargate capacity
    #   provider.
    # - Update the Auto Scaling group or Fargate capacity provider back to
    #   the launch type. Pass an empty list in the
    #   `capacityProviderStrategy` parameter.
    #
    # For information about Amazon Web Services CDK considerations, see
    # [Amazon Web Services CDK
    # considerations](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/update-service-parameters.html).
    #
    # This parameter doesn't trigger a new service deployment.
    member capacity_provider_strategy : ::Array(AWS::ECS::CapacityProviderStrategyItem), "capacityProviderStrategy"

    # Optional deployment parameters that control how many tasks run during
    # the deployment and the ordering of stopping and starting tasks.
    #
    # This parameter doesn't trigger a new service deployment.
    member deployment_configuration : AWS::ECS::DeploymentConfiguration, "deploymentConfiguration"

    # Indicates whether to use Availability Zone rebalancing for the
    # service.
    #
    # For more information, see [Balancing an Amazon ECS service across
    # Availability
    # Zones](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-rebalancing.html)
    # in the *Amazon Elastic Container Service Developer Guide* .
    #
    # The default behavior of `AvailabilityZoneRebalancing` differs between
    # create and update requests:
    #
    # - For create service requests, when no value is specified for
    #   `AvailabilityZoneRebalancing`, Amazon ECS defaults the value to
    #   `ENABLED`.
    # - For update service requests, when no value is specified for
    #   `AvailabilityZoneRebalancing`, Amazon ECS defaults to the existing
    #   service’s `AvailabilityZoneRebalancing` value. If the service
    #   never had an `AvailabilityZoneRebalancing` value set, Amazon ECS
    #   treats this as `DISABLED`.
    #
    # This parameter doesn't trigger a new service deployment.
    member availability_zone_rebalancing : (AWS::ECS::AvailabilityZoneRebalancing | ::String), "availabilityZoneRebalancing", converter: AWS::ECS::Converters::AvailabilityZoneRebalancing

    # An object representing the network configuration for the service.
    #
    # This parameter triggers a new service deployment.
    member network_configuration : AWS::ECS::NetworkConfiguration, "networkConfiguration"

    # An array of task placement constraint objects to update the service to
    # use. If no value is specified, the existing placement constraints for
    # the service will remain unchanged. If this value is specified, it will
    # override any existing placement constraints defined for the service.
    # To remove all existing placement constraints, specify an empty array.
    #
    # You can specify a maximum of 10 constraints for each task. This limit
    # includes constraints in the task definition and those specified at
    # runtime.
    #
    # This parameter doesn't trigger a new service deployment.
    member placement_constraints : ::Array(AWS::ECS::PlacementConstraint), "placementConstraints"

    # The task placement strategy objects to update the service to use. If
    # no value is specified, the existing placement strategy for the service
    # will remain unchanged. If this value is specified, it will override
    # the existing placement strategy defined for the service. To remove an
    # existing placement strategy, specify an empty object.
    #
    # You can specify a maximum of five strategy rules for each service.
    #
    # This parameter doesn't trigger a new service deployment.
    member placement_strategy : ::Array(AWS::ECS::PlacementStrategy), "placementStrategy"

    # The platform version that your tasks in the service run on. A platform
    # version is only specified for tasks using the Fargate launch type. If
    # a platform version is not specified, the `LATEST` platform version is
    # used. For more information, see [Fargate Platform
    # Versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # This parameter triggers a new service deployment.
    member platform_version : ::String, "platformVersion"

    # Determines whether to force a new deployment of the service. By
    # default, deployments aren't forced. You can use this option to start a
    # new deployment with no service definition changes. For example, you
    # can update a service's tasks to use a newer Docker image with the same
    # image/tag combination (`my_image:latest`) or to roll Fargate tasks
    # onto a newer platform version.
    member force_new_deployment : ::Bool, "forceNewDeployment"

    # The period of time, in seconds, that the Amazon ECS service scheduler
    # ignores unhealthy Elastic Load Balancing, VPC Lattice, and container
    # health checks after a task has first started. If you don't specify a
    # health check grace period value, the default value of `0` is used. If
    # you don't use any of the health checks, then
    # `healthCheckGracePeriodSeconds` is unused.
    #
    # If your service's tasks take a while to start and respond to health
    # checks, you can specify a health check grace period of up to
    # 2,147,483,647 seconds (about 69 years). During that time, the Amazon
    # ECS service scheduler ignores health check status. This grace period
    # can prevent the service scheduler from marking tasks as unhealthy and
    # stopping them before they have time to come up.
    #
    # If your service has more running tasks than desired, unhealthy tasks
    # in the grace period might be stopped to reach the desired count.
    #
    # This parameter doesn't trigger a new service deployment.
    member health_check_grace_period_seconds : ::Int32, "healthCheckGracePeriodSeconds"

    member deployment_controller : AWS::ECS::DeploymentController, "deploymentController"

    # If `true`, this enables execute command functionality on all task
    # containers.
    #
    # If you do not want to override the value that was set when the service
    # was created, you can set this to `null` when performing this action.
    #
    # This parameter doesn't trigger a new service deployment.
    member enable_execute_command : ::Bool, "enableExecuteCommand"

    # Determines whether to turn on Amazon ECS managed tags for the tasks in
    # the service. For more information, see [Tagging Your Amazon ECS
    # Resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # Only tasks launched after the update will reflect the update. To
    # update the tags on all tasks, set `forceNewDeployment` to `true`, so
    # that Amazon ECS starts new tasks with the updated tags.
    #
    # This parameter doesn't trigger a new service deployment.
    member enable_ecs_managed_tags : ::Bool, "enableECSManagedTags"

    # **Note:**
    #
    # You must have a service-linked role when you update this property
    #
    # A list of Elastic Load Balancing load balancer objects. It contains
    # the load balancer name, the container name, and the container port to
    # access from the load balancer. The container name is as it appears in
    # a container definition.
    #
    # When you add, update, or remove a load balancer configuration, Amazon
    # ECS starts new tasks with the updated Elastic Load Balancing
    # configuration, and then stops the old tasks when the new tasks are
    # running.
    #
    # For services that use rolling updates, you can add, update, or remove
    # Elastic Load Balancing target groups. You can update from a single
    # target group to multiple target groups and from multiple target groups
    # to a single target group.
    #
    # For services that use blue/green deployments, you can update Elastic
    # Load Balancing target groups by using `CreateDeployment` through
    # CodeDeploy. Note that multiple target groups are not supported for
    # blue/green deployments. For more information see [Register multiple
    # target groups with a
    # service](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/register-multiple-targetgroups.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # For services that use the external deployment controller, you can add,
    # update, or remove load balancers by using
    # [CreateTaskSet](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateTaskSet.html).
    # Note that multiple target groups are not supported for external
    # deployments. For more information see [Register multiple target groups
    # with a
    # service](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/register-multiple-targetgroups.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # You can remove existing `loadBalancers` by passing an empty list.
    #
    # This parameter triggers a new service deployment.
    member load_balancers : ::Array(AWS::ECS::LoadBalancer), "loadBalancers"

    # Determines whether to propagate the tags from the task definition or
    # the service to the task. If no value is specified, the tags aren't
    # propagated.
    #
    # Only tasks launched after the update will reflect the update. To
    # update the tags on all tasks, set `forceNewDeployment` to `true`, so
    # that Amazon ECS starts new tasks with the updated tags.
    #
    # This parameter doesn't trigger a new service deployment.
    member propagate_tags : (AWS::ECS::PropagateTags | ::String), "propagateTags", converter: AWS::ECS::Converters::PropagateTags

    # **Note:**
    #
    # You must have a service-linked role when you update this property.
    #
    # For more information about the role see the `CreateService` request
    # parameter
    # [`role`](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateService.html#ECS-CreateService-request-role).
    #
    # The details for the service discovery registries to assign to this
    # service. For more information, see [Service
    # Discovery](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-discovery.html).
    #
    # When you add, update, or remove the service registries configuration,
    # Amazon ECS starts new tasks with the updated service registries
    # configuration, and then stops the old tasks when the new tasks are
    # running.
    #
    # You can remove existing `serviceRegistries` by passing an empty list.
    #
    # This parameter triggers a new service deployment.
    member service_registries : ::Array(AWS::ECS::ServiceRegistry), "serviceRegistries"

    # The configuration for this service to discover and connect to
    # services, and be discovered by, and connected from, other services
    # within a namespace.
    #
    # Tasks that run in a namespace can use short names to connect to
    # services in the namespace. Tasks can connect to services across all of
    # the clusters in the namespace. Tasks connect through a managed proxy
    # container that collects logs and metrics for increased visibility.
    # Only the tasks that Amazon ECS services create are supported with
    # Service Connect. For more information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # This parameter triggers a new service deployment.
    member service_connect_configuration : AWS::ECS::ServiceConnectConfiguration, "serviceConnectConfiguration"

    # The details of the volume that was `configuredAtLaunch`. You can
    # configure the size, volumeType, IOPS, throughput, snapshot and
    # encryption in
    # [ServiceManagedEBSVolumeConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ServiceManagedEBSVolumeConfiguration.html).
    # The `name` of the volume must match the `name` from the task
    # definition. If set to null, no new deployment is triggered. Otherwise,
    # if this configuration differs from the existing one, it triggers a new
    # deployment.
    #
    # This parameter triggers a new service deployment.
    member volume_configurations : ::Array(AWS::ECS::ServiceVolumeConfiguration), "volumeConfigurations"

    # An object representing the VPC Lattice configuration for the service
    # being updated.
    #
    # This parameter triggers a new service deployment.
    member vpc_lattice_configurations : ::Array(AWS::ECS::VpcLatticeConfiguration), "vpcLatticeConfigurations"

    # The updated set of gateway connectors that connect the service to a
    # gateway ingress path. A service supports no more than one gateway
    # connector.
    member gateway_connectors : ::Array(AWS::ECS::GatewayConnector), "gatewayConnectors"

    # The optional monitoring configuration for the service, which defines
    # the resolution for the service-level `CPUUtilization` and
    # `MemoryUtilization` Amazon CloudWatch metrics. When not specified,
    # Amazon ECS uses the default resolution of `60` seconds.
    member monitoring : AWS::ECS::MonitoringConfiguration, "monitoring"

    define_shape_methods
  end

  class UpdateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your service following the update call.
    #
    # The response includes a `lifecycleHookDetails` field, which is an
    # empty array when the service is created or updated. The values are
    # populated when a lifecycle hook executes and are available as part of
    # the service deployment details
    # ([DescribeServiceDeployments](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeServiceDeployments.html)).
    member service : AWS::ECS::Service, "service"

    define_shape_methods
  end

  class UpdateTaskProtectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the service that the task sets exist in.
    member cluster : ::String, "cluster", required: true

    # **Required.**
    # A list of up to 10 task IDs or full ARN entries.
    member tasks : ::Array(::String), "tasks", required: true

    # **Required.**
    # Specify `true` to mark a task for protection and `false` to unset
    # protection, making it eligible for termination.
    member protection_enabled : ::Bool, "protectionEnabled", required: true

    # If you set `protectionEnabled` to `true`, you can specify the duration
    # for task protection in minutes. You can specify a value from 1 minute
    # to up to 2,880 minutes (48 hours). During this time, your task will
    # not be terminated by scale-in events from Service Auto Scaling or
    # deployments. After this time period lapses, `protectionEnabled` will
    # be reset to `false`.
    #
    # If you don’t specify the time, then the task is automatically
    # protected for 120 minutes (2 hours).
    member expires_in_minutes : ::Int32, "expiresInMinutes"

    define_shape_methods
  end

  class UpdateTaskProtectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tasks with the following information.
    #
    # - `taskArn`: The task ARN.
    # - `protectionEnabled`: The protection status of the task. If scale-in
    #   protection is turned on for a task, the value is `true`. Otherwise,
    #   it is `false`.
    # - `expirationDate`: The epoch time when protection for the task will
    #   expire.
    member protected_tasks : ::Array(AWS::ECS::ProtectedTask), "protectedTasks"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECS::Failure), "failures"

    define_shape_methods
  end

  class UpdateTaskSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the cluster that
    # hosts the service that the task set is found in.
    member cluster : ::String, "cluster", required: true

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the service that
    # the task set is found in.
    member service : ::String, "service", required: true

    # **Required.**
    # The short name or full Amazon Resource Name (ARN) of the task set to
    # update.
    member task_set : ::String, "taskSet", required: true

    # **Required.**
    # A floating-point percentage of the desired number of tasks to place
    # and keep running in the task set.
    member scale : AWS::ECS::Scale, "scale", required: true

    define_shape_methods
  end

  class UpdateTaskSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the task set.
    member task_set : AWS::ECS::TaskSet, "taskSet"

    define_shape_methods
  end

  # An object that describes an Express service to be updated.
  class UpdatedExpressGatewayService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Express service that is being updated.
    member service_arn : ::String, "serviceArn"

    # The cluster associated with the Express service that is being updated.
    member cluster : ::String, "cluster"

    # The name of the Express service that is being updated.
    member service_name : ::String, "serviceName"

    # The status of the Express service that is being updated.
    member status : AWS::ECS::ExpressGatewayServiceStatus, "status"

    # The configuration to which the current Express service is being
    # updated to.
    member target_configuration : AWS::ECS::ExpressGatewayServiceConfiguration, "targetConfiguration"

    # The Unix timestamp for when the Express service that is being updated
    # was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for when the Express service that is being updated
    # was most recently updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_arn="
      @service_arn.inspect(io)
      io << ", cluster="
      @cluster.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", target_configuration="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # The minimum and maximum number of vCPUs for instance type selection.
  # This allows you to specify a range of vCPU counts that meet your
  # workload requirements.
  class VCpuCountRangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum number of vCPUs. Instance types with fewer vCPUs than this
    # value are excluded from selection.
    member min : ::Int32, "min", required: true

    # The maximum number of vCPUs. Instance types with more vCPUs than this
    # value are excluded from selection.
    member max : ::Int32, "max"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECS::VersionConsistency, VersionConsistency,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # The Docker and Amazon ECS container agent version information about a
  # container instance.
  class VersionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version number of the Amazon ECS container agent.
    member agent_version : ::String, "agentVersion"

    # The Git commit hash for the Amazon ECS container agent build on the
    # [amazon-ecs-agent](https://github.com/aws/amazon-ecs-agent) GitHub
    # repository.
    member agent_hash : ::String, "agentHash"

    # The Docker version that's running on the container instance.
    member docker_version : ::String, "dockerVersion"

    define_shape_methods
  end

  # The data volume configuration for tasks launched using this task
  # definition. Specifying a volume configuration in a task definition is
  # optional. The volume configuration may contain multiple volumes but only
  # one volume configured at launch is supported. Each volume defined in the
  # volume configuration may only specify a `name` and one of either
  # `configuredAtLaunch`, `dockerVolumeConfiguration`,
  # `efsVolumeConfiguration`, `s3filesVolumeConfiguration`,
  # `fsxWindowsFileServerVolumeConfiguration`, or `host`. If an empty volume
  # configuration is specified, by default Amazon ECS uses a host volume.
  # For more information, see [Using data volumes in
  # tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using_data_volumes.html).
  class Volume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the volume. Up to 255 letters (uppercase and lowercase),
    # numbers, underscores, and hyphens are allowed.
    #
    # When using a volume configured at launch, the `name` is required and
    # must also be specified as the volume name in the
    # `ServiceVolumeConfiguration` or `TaskVolumeConfiguration` parameter
    # when creating your service or standalone task.
    #
    # For all other types of volumes, this name is referenced in the
    # `sourceVolume` parameter of the `mountPoints` object in the container
    # definition.
    #
    # When a volume is using the `efsVolumeConfiguration`, the name is
    # required.
    #
    # When a volume is using the `s3filesVolumeConfiguration`, the name is
    # required.
    member name : ::String, "name"

    # This parameter is specified when you use bind mount host volumes. The
    # contents of the `host` parameter determine whether your bind mount
    # host volume persists on the host container instance and where it's
    # stored. If the `host` parameter is empty, then the Docker daemon
    # assigns a host path for your data volume. However, the data isn't
    # guaranteed to persist after the containers that are associated with it
    # stop running.
    #
    # Windows containers can mount whole directories on the same drive as
    # `$env:ProgramData`. Windows containers can't mount directories on a
    # different drive, and mount point can't be across drives. For example,
    # you can mount `C:\my\path:C:\my\path` and `D:\:D:\`, but not
    # `D:\my\path:C:\my\path` or `D:\:C:\my\path`.
    member host : AWS::ECS::HostVolumeProperties, "host"

    # This parameter is specified when you use Docker volumes.
    #
    # Windows containers only support the use of the `local` driver. To use
    # bind mounts, specify the `host` parameter instead.
    #
    # **Note:**
    #
    # Docker volumes aren't supported by tasks run on Fargate.
    member docker_volume_configuration : AWS::ECS::DockerVolumeConfiguration, "dockerVolumeConfiguration"

    # This parameter is specified when you use an Amazon Elastic File System
    # file system for task storage.
    member efs_volume_configuration : AWS::ECS::EFSVolumeConfiguration, "efsVolumeConfiguration"

    # This parameter is specified when you use an Amazon S3 Files file
    # system for task storage.
    member s3files_volume_configuration : AWS::ECS::S3FilesVolumeConfiguration, "s3filesVolumeConfiguration"

    # This parameter is specified when you use Amazon FSx for Windows File
    # Server file system for task storage.
    member fsx_windows_file_server_volume_configuration : AWS::ECS::FSxWindowsFileServerVolumeConfiguration, "fsxWindowsFileServerVolumeConfiguration"

    # Indicates whether the volume should be configured at launch time. This
    # is used to create Amazon EBS volumes for standalone tasks or tasks
    # created as part of a service. Each task definition revision may only
    # have one volume configured at launch in the volume configuration.
    #
    # To configure a volume at launch time, use this task definition
    # revision and specify a `volumeConfigurations` object when calling the
    # `CreateService`, `UpdateService`, `RunTask` or `StartTask` APIs.
    member configured_at_launch : ::Bool, "configuredAtLaunch"

    define_shape_methods
  end

  # Details on a data volume from another container in the same task
  # definition.
  class VolumeFrom
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of another container within the same task definition to mount
    # volumes from.
    member source_container : ::String, "sourceContainer"

    # If this value is `true`, the container has read-only access to the
    # volume. If this value is `false`, then the container can write to the
    # volume. The default value is `false`.
    member read_only : ::Bool, "readOnly"

    define_shape_methods
  end

  # The advanced settings for VPC Lattice used in blue/green deployments.
  # Specify the alternate target group and listener rules required for
  # traffic shifting during blue/green deployments. For more information,
  # see [Required resources for Amazon ECS blue/green
  # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/blue-green-deployment-implementation.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class VpcLatticeAdvancedConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the alternate target group
    # associated with the VPC Lattice Configuration for Amazon ECS
    # blue/green deployments.
    member alternate_target_group_arn : ::String, "alternateTargetGroupArn"

    # The Amazon Resource Name (ARN) that identifies the production listener
    # rule or listener for routing production traffic.
    member production_listener_rule : ::String, "productionListenerRule"

    # The Amazon Resource Name (ARN) that identifies the test listener rule
    # or listener for routing test traffic.
    member test_listener_rule : ::String, "testListenerRule"

    define_shape_methods
  end

  # The VPC Lattice configuration for your service that holds the
  # information for the target group(s) Amazon ECS tasks will be registered
  # to.
  class VpcLatticeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM role to associate with this VPC Lattice
    # configuration. This is the Amazon ECS infrastructure IAM role that is
    # used to manage your VPC Lattice infrastructure.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The full Amazon Resource Name (ARN) of the target group or groups
    # associated with the VPC Lattice configuration that the Amazon ECS
    # tasks will be registered to.
    member target_group_arn : ::String, "targetGroupArn", required: true

    # **Required.**
    # The name of the port mapping to register in the VPC Lattice target
    # group. This is the name of the `portMapping` you defined in your task
    # definition.
    member port_name : ::String, "portName", required: true

    member advanced_configuration : AWS::ECS::VpcLatticeAdvancedConfiguration, "advancedConfiguration"

    define_shape_methods
  end
end
