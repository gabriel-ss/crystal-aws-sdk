require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PCS
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permission to perform the action.
  #
  # Examples
  #
  # - The launch template instance profile doesn't pass `iam:PassRole`
  #   verification.
  # - There is a mismatch between the account ID and cluster ID.
  # - The cluster ID doesn't exist.
  # - The EC2 instance isn't present.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The accounting configuration includes configurable settings for Slurm
  # accounting. It's a property of the **ClusterSlurmConfiguration** object.
  class Accounting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The default value for `mode` is `NONE`. A value of `STANDARD` means
    # Slurm accounting is enabled.
    member mode : (AWS::PCS::AccountingMode | ::String), "mode", converter: AWS::PCS::Converters::AccountingMode, required: true

    # The default value for all purge settings for `slurmdbd.conf`. For more
    # information, see the [slurmdbd.conf documentation at
    # SchedMD](https://slurm.schedmd.com/slurmdbd.conf.html).
    #
    # The default value for `defaultPurgeTimeInDays` is `-1`.
    #
    # A value of `-1` means there is no purge time and records persist as
    # long as the cluster exists.
    #
    # **Important:**
    #
    # `0` isn't a valid value.
    member default_purge_time_in_days : ::Int32, "defaultPurgeTimeInDays"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::AccountingMode, AccountingMode,
    {Standard, "STANDARD", ""},
    {None, "NONE", ""},
  )

  # The accounting configuration includes configurable settings for Slurm
  # accounting. It's a property of the **ClusterSlurmConfiguration** object.
  class AccountingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The default value for `mode` is `NONE`. A value of `STANDARD` means
    # Slurm accounting is enabled.
    member mode : (AWS::PCS::AccountingMode | ::String), "mode", converter: AWS::PCS::Converters::AccountingMode, required: true

    # The default value for all purge settings for `slurmdbd.conf`. For more
    # information, see the [slurmdbd.conf documentation at
    # SchedMD](https://slurm.schedmd.com/slurmdbd.conf.html).
    #
    # The default value for `defaultPurgeTimeInDays` is `-1`.
    #
    # A value of `-1` means there is no purge time and records persist as
    # long as the cluster exists.
    #
    # **Important:**
    #
    # `0` isn't a valid value.
    member default_purge_time_in_days : ::Int32, "defaultPurgeTimeInDays"

    define_shape_methods
  end

  # Additional settings that directly map to Cgroup settings.
  #
  # **Important:**
  #
  # PCS supports a subset of Cgroup settings. For more information, see
  # [Configuring custom Cgroup settings in
  # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/cgroup-custom-settings.html)
  # in the *PCS User Guide*.
  class CgroupCustomSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # PCS supports custom Cgroup settings for clusters. For more
    # information, see [Configuring custom Cgroup settings in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/cgroup-custom-settings.html)
    # in the *PCS User Guide*.
    member parameter_name : ::String, "parameterName", required: true

    # **Required.**
    # The values for the configured Cgroup settings.
    member parameter_value : ::String, "parameterValue", required: true

    define_shape_methods
  end

  # The cluster resource and configuration.
  class Cluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that identifies the cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # The generated unique ID of the cluster.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the cluster.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The provisioning status of the cluster.
    #
    # **Note:**
    #
    # The provisioning status doesn't indicate the overall health of the
    # cluster.
    #
    # **Important:**
    #
    # The resource enters the `SUSPENDING` and `SUSPENDED` states when the
    # scheduler is beyond end of life and we have suspended the cluster.
    # When in these states, you can't use the cluster. The cluster
    # controller is down and all compute instances are terminated. The
    # resources still count toward your service quotas. You can delete a
    # resource if its status is `SUSPENDED`. For more information, see
    # [Frequently asked questions about Slurm versions in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-versions_faq.html)
    # in the *PCS User Guide*.
    member status : (AWS::PCS::ClusterStatus | ::String), "status", converter: AWS::PCS::Converters::ClusterStatus, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the resource was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member scheduler : AWS::PCS::Scheduler, "scheduler", required: true

    # **Required.**
    # The size of the cluster.
    #
    # - `SMALL`: 32 compute nodes and 256 jobs
    # - `MEDIUM`: 512 compute nodes and 8192 jobs
    # - `LARGE`: 2048 compute nodes and 16,384 jobs
    member size : (AWS::PCS::Size | ::String), "size", converter: AWS::PCS::Converters::Size, required: true

    # **Required.**
    member networking : AWS::PCS::Networking, "networking", required: true

    # Additional options related to the Slurm scheduler.
    member slurm_configuration : AWS::PCS::ClusterSlurmConfiguration, "slurmConfiguration"

    # The list of endpoints available for interaction with the scheduler.
    member endpoints : ::Array(AWS::PCS::Endpoint), "endpoints"

    # The list of errors that occurred during cluster provisioning.
    member error_info : ::Array(AWS::PCS::ErrorInfo), "errorInfo"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class ClusterSlurmConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time (in seconds) before an idle node is scaled down.
    #
    # Default: `600`
    member scale_down_idle_time_in_seconds : ::Int32, "scaleDownIdleTimeInSeconds"

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    # Additional SlurmDBD-specific configuration that directly maps to
    # SlurmDBD settings.
    member slurmdbd_custom_settings : ::Array(AWS::PCS::SlurmdbdCustomSetting), "slurmdbdCustomSettings"

    # Additional Cgroup-specific configuration that directly maps to Cgroup
    # settings.
    member cgroup_custom_settings : ::Array(AWS::PCS::CgroupCustomSetting), "cgroupCustomSettings"

    # The job submit plugins to run on the cluster controller. Use job
    # submit plugins to execute custom scripts during job submission and job
    # modification to validate or modify the job's configuration. Custom
    # scripts can accept or reject jobs based on their configuration or
    # modify the configuration before job execution.
    member job_submit_plugins : ::Array(AWS::PCS::JobSubmitPlugin), "jobSubmitPlugins"

    # The shared Slurm key for authentication, also known as the **cluster
    # secret**.
    member auth_key : AWS::PCS::SlurmAuthKey, "authKey"

    # The JWT authentication configuration for Slurm REST API access.
    member jwt_auth : AWS::PCS::JwtAuth, "jwtAuth"

    # The accounting configuration includes configurable settings for Slurm
    # accounting.
    member accounting : AWS::PCS::Accounting, "accounting"

    # The Slurm REST API configuration for the cluster.
    member slurm_rest : AWS::PCS::SlurmRest, "slurmRest"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class ClusterSlurmConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time (in seconds) before an idle node is scaled down.
    #
    # Default: `600`
    member scale_down_idle_time_in_seconds : ::Int32, "scaleDownIdleTimeInSeconds"

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    # Additional SlurmDBD-specific configuration that directly maps to
    # SlurmDBD settings.
    member slurmdbd_custom_settings : ::Array(AWS::PCS::SlurmdbdCustomSetting), "slurmdbdCustomSettings"

    # Additional Cgroup-specific configuration that directly maps to Cgroup
    # settings.
    member cgroup_custom_settings : ::Array(AWS::PCS::CgroupCustomSetting), "cgroupCustomSettings"

    # The job submit plugins to run on the cluster controller. Use job
    # submit plugins to execute custom scripts during job submission and job
    # modification to validate or modify the job's configuration. Custom
    # scripts can accept or reject jobs based on their configuration or
    # modify the configuration before job execution.
    member job_submit_plugins : ::Array(AWS::PCS::JobSubmitPlugin), "jobSubmitPlugins"

    # The accounting configuration includes configurable settings for Slurm
    # accounting.
    member accounting : AWS::PCS::AccountingRequest, "accounting"

    # The Slurm REST API configuration for the cluster.
    member slurm_rest : AWS::PCS::SlurmRestRequest, "slurmRest"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::ClusterStatus, ClusterStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Suspending, "SUSPENDING", ""},
    {Suspended, "SUSPENDED", ""},
    {Resuming, "RESUMING", ""},
  )

  # The object returned by the `ListClusters` API action.
  class ClusterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that identifies the cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # The generated unique ID of the cluster.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the cluster.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the resource was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The provisioning status of the cluster.
    #
    # **Note:**
    #
    # The provisioning status doesn't indicate the overall health of the
    # cluster.
    #
    # **Important:**
    #
    # The resource enters the `SUSPENDING` and `SUSPENDED` states when the
    # scheduler is beyond end of life and we have suspended the cluster.
    # When in these states, you can't use the cluster. The cluster
    # controller is down and all compute instances are terminated. The
    # resources still count toward your service quotas. You can delete a
    # resource if its status is `SUSPENDED`. For more information, see
    # [Frequently asked questions about Slurm versions in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-versions_faq.html)
    # in the *PCS User Guide*.
    member status : (AWS::PCS::ClusterStatus | ::String), "status", converter: AWS::PCS::Converters::ClusterStatus, required: true

    define_shape_methods
  end

  # A compute node group associated with a cluster.
  class ComputeNodeGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that identifies the compute node group.
    member name : ::String, "name", required: true

    # **Required.**
    # The generated unique ID of the compute node group.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the compute node group.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the cluster of the compute node group.
    member cluster_id : ::String, "clusterId", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the resource was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The provisioning status of the compute node group.
    #
    # **Note:**
    #
    # The provisioning status doesn't indicate the overall health of the
    # compute node group.
    #
    # **Important:**
    #
    # The resource enters the `SUSPENDING` and `SUSPENDED` states when the
    # scheduler is beyond end of life and we have suspended the cluster.
    # When in these states, you can't use the cluster. The cluster
    # controller is down and all compute instances are terminated. The
    # resources still count toward your service quotas. You can delete a
    # resource if its status is `SUSPENDED`. For more information, see
    # [Frequently asked questions about Slurm versions in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-versions_faq.html)
    # in the *PCS User Guide*.
    member status : (AWS::PCS::ComputeNodeGroupStatus | ::String), "status", converter: AWS::PCS::Converters::ComputeNodeGroupStatus, required: true

    # **Required.**
    # The list of subnet IDs where instances are provisioned by the compute
    # node group. The subnets must be in the same VPC as the cluster.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM instance profile used to
    # pass an IAM role when launching EC2 instances. The role contained in
    # your instance profile must have the
    # `pcs:RegisterComputeNodeGroupInstance` permission and the role name
    # must start with `AWSPCS` or must have the path `/aws-pcs/`. For more
    # information, see [IAM instance profiles for
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/security-instance-profiles.html)
    # in the *PCS User Guide*.
    member iam_instance_profile_arn : ::String, "iamInstanceProfileArn", required: true

    # **Required.**
    member scaling_configuration : AWS::PCS::ScalingConfiguration, "scalingConfiguration", required: true

    # **Required.**
    # A list of EC2 instance configurations that PCS can provision in the
    # compute node group.
    member instance_configs : ::Array(AWS::PCS::InstanceConfig), "instanceConfigs", required: true

    # The ID of the Amazon Machine Image (AMI) that PCS uses to launch
    # instances. If not present, PCS uses the AMI ID specified in the custom
    # launch template.
    member ami_id : ::String, "amiId"

    # The IDs of the EC2 security groups configured directly on the compute
    # node group. PCS uses these security groups instead of the security
    # groups in the custom launch template. This value isn't present if
    # security groups aren't configured directly on the compute node group.
    # In that case, PCS uses the security groups in the custom launch
    # template.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The name of the EC2 key pair configured directly on the compute node
    # group. PCS uses this key pair instead of the key pair in the custom
    # launch template. This value isn't present if a key pair isn't
    # configured directly on the compute node group. In that case, PCS uses
    # the key pair in the custom launch template, if one is specified.
    member ssh_key_name : ::String, "sshKeyName"

    # Specifies how EC2 instances are purchased on your behalf. PCS supports
    # On-Demand Instances, Spot Instances, Interruptible Capacity
    # Reservations, On-Demand Capacity Reservations, and Amazon EC2 Capacity
    # Blocks for ML. For more information, see [Amazon EC2 billing and
    # purchasing
    # options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-purchasing-options.html)
    # in the *Amazon Elastic Compute Cloud User Guide*. For more information
    # about PCS support for Capacity Blocks, see [Using Amazon EC2 Capacity
    # Blocks for ML with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-blocks.html)
    # in the *PCS User Guide*. For more information about PCS support for
    # interruptible capacity reservations, see [Using I-ODCRs with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-reservations-iodcr.html)
    # in the *PCS User Guide*. Choose On-Demand if you plan to use an
    # On-Demand Capacity Reservation (ODCR). For more information, see
    # [Using ODCRs with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-reservations-odcr.html).
    # If you don't provide this option, it defaults to On-Demand.
    member purchase_option : (AWS::PCS::PurchaseOption | ::String), "purchaseOption", converter: AWS::PCS::Converters::PurchaseOption

    # Indicates whether the compute node group uses a custom launch template
    # or a launch template that PCS manages. The default value is `CUSTOM`.
    #
    # Valid values:
    #
    # - `CUSTOM` – The compute node group uses the launch template in
    #   `customLaunchTemplate`.
    # - `MANAGED` – PCS creates and manages the launch template.
    member launch_template_mode : (AWS::PCS::LaunchTemplateMode | ::String), "launchTemplateMode", default: AWS::PCS::LaunchTemplateMode::Custom, converter: AWS::PCS::Converters::LaunchTemplateMode

    # The custom Amazon EC2 launch template associated with the compute node
    # group. This value is present when `launchTemplateMode` is `CUSTOM` and
    # isn't present when `launchTemplateMode` is `MANAGED`.
    member custom_launch_template : AWS::PCS::CustomLaunchTemplate, "customLaunchTemplate"

    member spot_options : AWS::PCS::SpotOptions, "spotOptions"

    member slurm_configuration : AWS::PCS::ComputeNodeGroupSlurmConfiguration, "slurmConfiguration"

    # The lifecycle actions to run on compute nodes in the compute node
    # group. Use lifecycle actions to run custom scripts at defined stages
    # of a compute node's lifecycle, such as when a compute node finishes
    # bootstrapping or becomes ready to accept jobs.
    member node_lifecycle_actions : AWS::PCS::NodeLifecycleActions, "nodeLifecycleActions"

    # The instance health check settings of the compute node group. Instance
    # health checks detect faults on instances in the compute node group and
    # respond with the repair action that you choose.
    member instance_health_checks : AWS::PCS::InstanceHealthChecks, "instanceHealthChecks"

    # The list of errors that occurred during compute node group
    # provisioning.
    member error_info : ::Array(AWS::PCS::ErrorInfo), "errorInfo"

    define_shape_methods
  end

  # The compute node group configuration for a queue.
  class ComputeNodeGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The compute node group ID for the compute node group configuration.
    member compute_node_group_id : ::String, "computeNodeGroupId"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class ComputeNodeGroupSlurmConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time (in seconds) before an idle node is scaled down. If not
    # specified, the cluster-level setting applies. This overrides the
    # cluster-level `scaleDownIdleTimeInSeconds` setting. A value of `-1`
    # removes the override and applies the cluster-level setting to this
    # compute node group. Requires Slurm version 25.11 or later.
    member scale_down_idle_time_in_seconds : ::Int32, "scaleDownIdleTimeInSeconds"

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    # The additional Slurm `gres.conf` records for the compute node group.
    # Each item is a map of `gres.conf` attribute names to values that
    # describes one `gres.conf` record, such as a GPU topology, MIG, MPS, or
    # custom GRES entry. PCS adds the `NodeName=` prefix and merges these
    # records with the GPU record it derives from the instance type.
    member gres_custom_settings : ::Array(::Hash(::String, ::String)), "gresCustomSettings"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class ComputeNodeGroupSlurmConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time (in seconds) before an idle node is scaled down. If not
    # specified, the cluster-level setting applies. This overrides the
    # cluster-level `scaleDownIdleTimeInSeconds` setting. A value of `-1`
    # removes the override and applies the cluster-level setting to this
    # compute node group. Requires Slurm version 25.11 or later.
    member scale_down_idle_time_in_seconds : ::Int32, "scaleDownIdleTimeInSeconds"

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    # The additional Slurm `gres.conf` records for the compute node group.
    # Each item is a map of `gres.conf` attribute names to values that
    # describes one `gres.conf` record, such as a GPU topology, MIG, MPS, or
    # custom GRES entry. PCS adds the `NodeName=` prefix and merges these
    # records with the GPU record it derives from the instance type.
    member gres_custom_settings : ::Array(::Hash(::String, ::String)), "gresCustomSettings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::ComputeNodeGroupStatus, ComputeNodeGroupStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleted, "DELETED", ""},
    {Suspending, "SUSPENDING", ""},
    {Suspended, "SUSPENDED", ""},
    {Resuming, "RESUMING", ""},
  )

  # The object returned by the `ListComputeNodeGroups` API action.
  class ComputeNodeGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that identifies the compute node group.
    member name : ::String, "name", required: true

    # **Required.**
    # The generated unique ID of the compute node group.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the compute node group.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the cluster of the compute node group.
    member cluster_id : ::String, "clusterId", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the resource was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The provisioning status of the compute node group.
    #
    # **Note:**
    #
    # The provisioning status doesn't indicate the overall health of the
    # compute node group.
    #
    # **Important:**
    #
    # The resource enters the `SUSPENDING` and `SUSPENDED` states when the
    # scheduler is beyond end of life and we have suspended the cluster.
    # When in these states, you can't use the cluster. The cluster
    # controller is down and all compute instances are terminated. The
    # resources still count toward your service quotas. You can delete a
    # resource if its status is `SUSPENDED`. For more information, see
    # [Frequently asked questions about Slurm versions in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-versions_faq.html)
    # in the *PCS User Guide*.
    member status : (AWS::PCS::ComputeNodeGroupStatus | ::String), "status", converter: AWS::PCS::Converters::ComputeNodeGroupStatus, required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique identifier of the resource that caused the conflict
    # exception.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type or category of the resource that caused the conflict
    # exception."
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Your request has conflicting operations. This can occur if you're trying
  # to perform more than 1 operation on the same resource at the same time.
  #
  # Examples
  #
  # - A cluster with the same name already exists.
  # - A cluster isn't in `ACTIVE` status.
  # - A cluster to delete is in an unstable state. For example, because it
  #   still has `ACTIVE` node groups or queues.
  # - A queue already exists in a cluster.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name to identify the cluster. Example: `MyCluster`
    member cluster_name : ::String, "clusterName", required: true

    # **Required.**
    # The cluster management and job scheduling software associated with the
    # cluster.
    member scheduler : AWS::PCS::SchedulerRequest, "scheduler", required: true

    # **Required.**
    # A value that determines the maximum number of compute nodes in the
    # cluster and the maximum number of jobs (active and queued).
    #
    # - `SMALL`: 32 compute nodes and 256 jobs
    # - `MEDIUM`: 512 compute nodes and 8192 jobs
    # - `LARGE`: 2048 compute nodes and 16,384 jobs
    member size : (AWS::PCS::Size | ::String), "size", converter: AWS::PCS::Converters::Size, required: true

    # **Required.**
    # The networking configuration used to set up the cluster's control
    # plane.
    member networking : AWS::PCS::NetworkingRequest, "networking", required: true

    # Additional options related to the Slurm scheduler.
    member slurm_configuration : AWS::PCS::ClusterSlurmConfigurationRequest, "slurmConfiguration"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    # 1 or more tags added to the resource. Each tag consists of a tag key
    # and tag value. The tag value is optional and can be an empty string.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster resource.
    member cluster : AWS::PCS::Cluster, "cluster"

    define_shape_methods
  end

  class CreateComputeNodeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Machine Image (AMI) that PCS uses to launch
    # compute nodes (Amazon EC2 instances). This value overrides the AMI ID
    # in the custom launch template. If you don't provide this value, PCS
    # uses the AMI ID specified in the custom launch template. You must
    # provide this value if `launchTemplateMode` is `MANAGED`.
    member ami_id : ::String, "amiId"

    # The IDs of the EC2 security groups to configure directly on the
    # compute node group. The security groups must be in the same VPC as the
    # cluster. PCS uses these security groups instead of the security groups
    # in the custom launch template. You can't specify this value if the
    # custom launch template defines network interfaces. If you don't
    # provide this value, PCS uses the security groups in the custom launch
    # template. You must provide this value if `launchTemplateMode` is
    # `MANAGED`. For more information, see [Configuring instance settings
    # for compute node groups in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/working-with_cng_instance-settings.html)
    # in the *PCS User Guide*.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The name of the EC2 key pair to configure directly on the compute node
    # group. The key pair must exist in your account and Amazon Web Services
    # Region. PCS uses this key pair instead of the key pair in the custom
    # launch template. If you don't provide this value, PCS uses the key
    # pair in the custom launch template, if one is specified. You must have
    # permission for `ec2:DescribeKeyPairs`. If you delete the key pair
    # later, future instance launches can fail. For more information, see
    # [Configuring instance settings for compute node groups in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/working-with_cng_instance-settings.html)
    # in the *PCS User Guide*.
    member ssh_key_name : ::String, "sshKeyName"

    # **Required.**
    # The name or ID of the cluster to create a compute node group in.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # A name to identify the cluster. Example: `MyCluster`
    member compute_node_group_name : ::String, "computeNodeGroupName", required: true

    # **Required.**
    # The list of subnet IDs where the compute node group launches
    # instances. Subnets must be in the same VPC as the cluster.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # Specifies how EC2 instances are purchased on your behalf. PCS supports
    # On-Demand Instances, Spot Instances, Interruptible Capacity
    # Reservations, On-Demand Capacity Reservations, and Amazon EC2 Capacity
    # Blocks for ML. For more information, see [Amazon EC2 billing and
    # purchasing
    # options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-purchasing-options.html)
    # in the *Amazon Elastic Compute Cloud User Guide*. For more information
    # about PCS support for Capacity Blocks, see [Using Amazon EC2 Capacity
    # Blocks for ML with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-blocks.html)
    # in the *PCS User Guide*. For more information about PCS support for
    # interruptible capacity reservations, see [Using I-ODCRs with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-reservations-iodcr.html)
    # in the *PCS User Guide*. Choose On-Demand if you plan to use an
    # On-Demand Capacity Reservation (ODCR). For more information, see
    # [Using ODCRs with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-reservations-odcr.html).
    # If you don't provide this option, it defaults to On-Demand.
    member purchase_option : (AWS::PCS::PurchaseOption | ::String), "purchaseOption", converter: AWS::PCS::Converters::PurchaseOption

    # Specifies whether the compute node group uses a custom launch template
    # or a launch template that PCS manages. The default value is `CUSTOM`.
    #
    # If the value is `CUSTOM`, provide `customLaunchTemplate`. If the value
    # is `MANAGED`, omit `customLaunchTemplate` and provide `amiId` and
    # `securityGroupIds`.
    member launch_template_mode : (AWS::PCS::LaunchTemplateMode | ::String), "launchTemplateMode", converter: AWS::PCS::Converters::LaunchTemplateMode

    # The custom Amazon EC2 launch template to associate with the compute
    # node group. Specify the launch template `id` and `version` when
    # `launchTemplateMode` is `CUSTOM`. Don't specify this value when
    # `launchTemplateMode` is `MANAGED`.
    member custom_launch_template : AWS::PCS::CustomLaunchTemplate, "customLaunchTemplate"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM instance profile used to
    # pass an IAM role when launching EC2 instances. The role contained in
    # your instance profile must have the
    # `pcs:RegisterComputeNodeGroupInstance` permission and the role name
    # must start with `AWSPCS` or must have the path `/aws-pcs/`. For more
    # information, see [IAM instance profiles for
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/security-instance-profiles.html)
    # in the *PCS User Guide*.
    member iam_instance_profile_arn : ::String, "iamInstanceProfileArn", required: true

    # **Required.**
    # Specifies the boundaries of the compute node group auto scaling.
    member scaling_configuration : AWS::PCS::ScalingConfigurationRequest, "scalingConfiguration", required: true

    # **Required.**
    # A list of EC2 instance configurations that PCS can provision in the
    # compute node group.
    member instance_configs : ::Array(AWS::PCS::InstanceConfig), "instanceConfigs", required: true

    member spot_options : AWS::PCS::SpotOptions, "spotOptions"

    # Additional options related to the Slurm scheduler.
    member slurm_configuration : AWS::PCS::ComputeNodeGroupSlurmConfigurationRequest, "slurmConfiguration"

    # The lifecycle actions to run on compute nodes in the compute node
    # group. Use lifecycle actions to run custom scripts at defined stages
    # of a compute node's lifecycle, such as when a compute node finishes
    # bootstrapping or becomes ready to accept jobs.
    member node_lifecycle_actions : AWS::PCS::NodeLifecycleActionsRequest, "nodeLifecycleActions"

    # The instance health check settings for the compute node group.
    # Instance health checks detect faults on instances in the compute node
    # group and respond with the repair action that you choose. You can
    # configure health monitoring, deep health checks, or both. You can't
    # specify an empty object (`{}`). Instance health checks require Slurm
    # version 26.05 or later.
    member instance_health_checks : AWS::PCS::InstanceHealthChecksRequest, "instanceHealthChecks"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    # 1 or more tags added to the resource. Each tag consists of a tag key
    # and tag value. The tag value is optional and can be an empty string.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateComputeNodeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member compute_node_group : AWS::PCS::ComputeNodeGroup, "computeNodeGroup"

    define_shape_methods
  end

  class CreateQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster for which to create a queue.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # A name to identify the queue.
    member queue_name : ::String, "queueName", required: true

    # The list of compute node group configurations to associate with the
    # queue. Queues assign jobs to associated compute node groups.
    member compute_node_group_configurations : ::Array(AWS::PCS::ComputeNodeGroupConfiguration), "computeNodeGroupConfigurations"

    # Additional options related to the Slurm scheduler.
    member slurm_configuration : AWS::PCS::QueueSlurmConfigurationRequest, "slurmConfiguration"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    # 1 or more tags added to the resource. Each tag consists of a tag key
    # and tag value. The tag value is optional and can be an empty string.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member queue : AWS::PCS::Queue, "queue"

    define_shape_methods
  end

  # An Amazon EC2 launch template PCS uses to launch compute nodes. The
  # structure contains the launch template ID and version.
  class CustomLaunchTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the EC2 launch template to use to provision instances.
    # Specify this value together with `version`.
    #
    # Example: `lt-xxxx`
    member id : ::String, "id", required: true

    # **Required.**
    # The version of the EC2 launch template to use to provision instances.
    # Specify this value together with `id`.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # The deep health check that runs each time an instance starts, including
  # after a reboot, before the compute node accepts jobs.
  class DeepHealthCheckOnStart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deep health check profile to run. Each profile other than `NONE`
    # runs NVIDIA Data Center GPU Manager (DCGM) diagnostics. More thorough
    # profiles run more tests and add more time to instance launch. A
    # profile other than `NONE` requires instance types with NVIDIA GPUs.
    # This value is required when you specify `onStart`. There is no default
    # value. Valid values:
    #
    # - `NONE` – Turns off the deep health check. You can't specify
    #   `repairAction` with this profile.
    # - `QUICK` – Runs basic GPU tests (DCGM diagnostics level 1). This
    #   profile adds the least time to instance launch.
    # - `MEDIUM` – Runs extended GPU tests (DCGM diagnostics level 2).
    # - `LONG` – Runs GPU stress and diagnostic tests (DCGM diagnostics
    #   level 3). This profile adds the most time to instance launch.
    member profile : (AWS::PCS::DeepHealthCheckOnStartProfile | ::String), "profile", converter: AWS::PCS::Converters::DeepHealthCheckOnStartProfile

    # The action that PCS takes when an instance fails the deep health
    # check. You can't specify this value when `profile` is `NONE`. If you
    # don't specify this value and `profile` isn't `NONE`, PCS uses `AUTO`.
    # `GetComputeNodeGroup` doesn't return a `repairAction` that you didn't
    # specify. Valid values:
    #
    # - `AUTO` – PCS chooses the repair action based on the fault.
    # - `REPLACE` – Replaces the instance before it accepts jobs.
    # - `ISOLATE` – Stops new jobs on the instance and keeps the instance
    #   running until you investigate.
    # - `NONE` – Records the fault in Slurm and leaves the instance
    #   available for jobs.
    member repair_action : (AWS::PCS::DeepHealthCheckOnStartRepairAction | ::String), "repairAction", converter: AWS::PCS::Converters::DeepHealthCheckOnStartRepairAction

    define_shape_methods
  end

  # The deep health check profile to run each time an instance starts. Each
  # profile other than `NONE` runs NVIDIA Data Center GPU Manager (DCGM)
  # diagnostics. More thorough profiles run more tests and add more time to
  # instance launch. Valid values:
  #
  # - `NONE` – Turns off the deep health check. You can't specify
  #   `repairAction` with this profile.
  # - `QUICK` – Runs basic GPU tests (DCGM diagnostics level 1). This
  #   profile adds the least time to instance launch.
  # - `MEDIUM` – Runs extended GPU tests (DCGM diagnostics level 2).
  # - `LONG` – Runs GPU stress and diagnostic tests (DCGM diagnostics
  #   level 3). This profile adds the most time to instance launch.
  ::AWS::Core.define_aws_enum(::AWS::PCS::DeepHealthCheckOnStartProfile, DeepHealthCheckOnStartProfile,
    {None, "NONE", ""},
    {Quick, "QUICK", ""},
    {Medium, "MEDIUM", ""},
    {Long, "LONG", ""},
  )

  # The action that PCS takes when an instance fails the deep health check.
  # Valid values:
  #
  # - `AUTO` – PCS chooses the repair action based on the fault.
  # - `REPLACE` – Replaces the instance before it accepts jobs.
  # - `ISOLATE` – Stops new jobs on the instance and keeps the instance
  #   running until you investigate.
  # - `NONE` – Records the fault in Slurm and leaves the instance
  #   available for jobs.
  ::AWS::Core.define_aws_enum(::AWS::PCS::DeepHealthCheckOnStartRepairAction, DeepHealthCheckOnStartRepairAction,
    {Auto, "AUTO", ""},
    {Replace, "REPLACE", ""},
    {Isolate, "ISOLATE", ""},
    {None, "NONE", ""},
  )

  # The deep health check settings of a compute node group. Deep health
  # checks test the graphics processing units (GPUs) of an instance each
  # time it starts, including after a reboot, before it accepts jobs. Deep
  # health checks with a profile other than `NONE` require instance types
  # with NVIDIA GPUs.
  class DeepHealthChecks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deep health check to run each time an instance starts, including
    # after a reboot, before the compute node accepts jobs. If the check
    # fails after a reboot, PCS takes the same `repairAction` as at launch.
    # For example, with `REPLACE`, PCS replaces the instance instead of
    # returning it to service. If the compute node group has scripts in the
    # `nodeBootstrapped` stage of `nodeLifecycleActions`, the deep health
    # check runs after those scripts. If a script fails and its `onError`
    # setting terminates the compute node, the deep health check doesn't
    # run. This value is required when you specify `deepHealthChecks`.
    member on_start : AWS::PCS::DeepHealthCheckOnStart, "onStart"

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster to delete.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteComputeNodeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster of the compute node group.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The name or ID of the compute node group to delete.
    member compute_node_group_identifier : ::String, "computeNodeGroupIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteComputeNodeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster of the queue.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The name or ID of the queue to delete.
    member queue_identifier : ::String, "queueIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An endpoint available for interaction with the scheduler.
  class Endpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the type of endpoint running at the specific IP address.
    member type_ : (AWS::PCS::EndpointType | ::String), "type", converter: AWS::PCS::Converters::EndpointType, required: true

    # **Required.**
    # For clusters that use IPv4, this is the endpoint's private IP address.
    #
    # Example: `10.1.2.3`
    #
    # For clusters configured to use IPv6, this is an empty string.
    member private_ip_address : ::String, "privateIpAddress", required: true

    # **Required.**
    # The endpoint's connection port number.
    #
    # Example: `1234`
    member port : ::String, "port", required: true

    # The endpoint's public IP address.
    #
    # Example: `192.0.2.1`
    member public_ip_address : ::String, "publicIpAddress"

    # The endpoint's IPv6 address.
    #
    # Example: `2001:db8::1`
    member ipv6_address : ::String, "ipv6Address"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::EndpointType, EndpointType,
    {Slurmctld, "SLURMCTLD", ""},
    {Slurmdbd, "SLURMDBD", ""},
    {Slurmrestd, "SLURMRESTD", ""},
  )

  # An error that occurred during resource creation.
  class ErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short-form error code.
    member code : ::String, "code"

    # The detailed error information.
    member message : ::String, "message"

    define_shape_methods
  end

  # The policy that determines when a node lifecycle script runs. Valid
  # values:
  #
  # - `FIRST_BOOT_ONLY` – Runs the script only the first time the compute
  #   node boots.
  # - `EVERY_BOOT` – Runs the script every time the compute node boots,
  #   including reboots.
  ::AWS::Core.define_aws_enum(::AWS::PCS::ExecutionPolicy, ExecutionPolicy,
    {FirstBootOnly, "FIRST_BOOT_ONLY", ""},
    {EveryBoot, "EVERY_BOOT", ""},
  )

  class GetClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    define_shape_methods
  end

  class GetClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster resource.
    member cluster : AWS::PCS::Cluster, "cluster"

    define_shape_methods
  end

  class GetComputeNodeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The name or ID of the compute node group.
    member compute_node_group_identifier : ::String, "computeNodeGroupIdentifier", required: true

    define_shape_methods
  end

  class GetComputeNodeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member compute_node_group : AWS::PCS::ComputeNodeGroup, "computeNodeGroup"

    define_shape_methods
  end

  class GetQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster of the queue.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The name or ID of the queue.
    member queue_identifier : ::String, "queueIdentifier", required: true

    define_shape_methods
  end

  class GetQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member queue : AWS::PCS::Queue, "queue"

    define_shape_methods
  end

  # The health monitoring settings of a compute node group. Health
  # monitoring continuously checks running instances for hardware and
  # software faults.
  class HealthMonitoring
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The health monitoring mode. This value is required when you specify
    # `healthMonitoring`. There is no default value. Valid values:
    #
    # - `NONE` – Turns off health monitoring. You can't specify
    #   `repairAction` with this mode.
    # - `STANDARD` – Continuously checks running instances for hardware
    #   and software faults.
    member mode : (AWS::PCS::HealthMonitoringMode | ::String), "mode", converter: AWS::PCS::Converters::HealthMonitoringMode

    # The action that PCS takes when health monitoring finds a fault on an
    # instance. You can't specify this value when `mode` is `NONE`. If you
    # don't specify this value and `mode` isn't `NONE`, PCS uses `AUTO`.
    # `GetComputeNodeGroup` doesn't return a `repairAction` that you didn't
    # specify. Valid values:
    #
    # - `AUTO` – PCS chooses the repair action based on the fault.
    # - `REPLACE` – Replaces the instance after running jobs finish.
    # - `ISOLATE` – Stops new jobs on the instance and keeps the instance
    #   running until you investigate.
    # - `NONE` – Records the fault in Slurm and leaves the instance
    #   available for jobs.
    member repair_action : (AWS::PCS::HealthMonitoringRepairAction | ::String), "repairAction", converter: AWS::PCS::Converters::HealthMonitoringRepairAction

    define_shape_methods
  end

  # The health monitoring mode. Valid values:
  #
  # - `NONE` – Turns off health monitoring. You can't specify
  #   `repairAction` with this mode.
  # - `STANDARD` – Continuously checks running instances for hardware and
  #   software faults.
  ::AWS::Core.define_aws_enum(::AWS::PCS::HealthMonitoringMode, HealthMonitoringMode,
    {None, "NONE", ""},
    {Standard, "STANDARD", ""},
  )

  # The action that PCS takes when health monitoring finds a fault on an
  # instance. Valid values:
  #
  # - `AUTO` – PCS chooses the repair action based on the fault.
  # - `REPLACE` – Replaces the instance after running jobs finish.
  # - `ISOLATE` – Stops new jobs on the instance and keeps the instance
  #   running until you investigate.
  # - `NONE` – Records the fault in Slurm and leaves the instance
  #   available for jobs.
  ::AWS::Core.define_aws_enum(::AWS::PCS::HealthMonitoringRepairAction, HealthMonitoringRepairAction,
    {Auto, "AUTO", ""},
    {Replace, "REPLACE", ""},
    {Isolate, "ISOLATE", ""},
    {None, "NONE", ""},
  )

  # An EC2 instance configuration PCS uses to launch compute nodes.
  class InstanceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EC2 instance type that PCS can provision in the compute node
    # group.
    #
    # Example: `t2.xlarge`
    member instance_type : ::String, "instanceType"

    define_shape_methods
  end

  # The instance health check settings of a compute node group. Instance
  # health checks detect faults on instances in the compute node group and
  # respond with the repair action that you choose.
  class InstanceHealthChecks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The health monitoring settings. Health monitoring continuously checks
    # running instances for hardware and software faults.
    member health_monitoring : AWS::PCS::HealthMonitoring, "healthMonitoring"

    # The deep health check settings. Deep health checks test the graphics
    # processing units (GPUs) of an instance each time it starts, including
    # after a reboot, before it accepts jobs.
    member deep_health_checks : AWS::PCS::DeepHealthChecks, "deepHealthChecks"

    define_shape_methods
  end

  # The instance health check settings to configure on a compute node group
  # when you create it. Specify `healthMonitoring`, `deepHealthChecks`, or
  # both. You can't specify an empty object (`{}`).
  class InstanceHealthChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The health monitoring settings. Health monitoring continuously checks
    # running instances for hardware and software faults. If you specify
    # this object, it can't be empty.
    member health_monitoring : AWS::PCS::HealthMonitoring, "healthMonitoring"

    # The deep health check settings. Deep health checks test the graphics
    # processing units (GPUs) of an instance each time it starts, including
    # after a reboot, before it accepts jobs. If you specify this object, it
    # can't be empty.
    member deep_health_checks : AWS::PCS::DeepHealthChecks, "deepHealthChecks"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # PCS can't process your request right now. Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # A job submit plugin configuration, including its name, runtime language,
  # and script source.
  class JobSubmitPlugin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique name for the plugin. The name can be up to 64 characters
    # long. Valid characters are letters, numbers, underscores (`_`), and
    # hyphens (`-`). The first character must be a letter or a number.
    member name : ::String, "name", required: true

    # **Required.**
    # The runtime language used to execute the custom script. Valid values:
    #
    # - `STARLARK` – The script uses Starlark syntax.
    member type_ : (AWS::PCS::JobSubmitPluginType | ::String), "type", converter: AWS::PCS::Converters::JobSubmitPluginType, required: true

    # **Required.**
    # The source location and integrity information for the script.
    member script_source : AWS::PCS::JobSubmitScriptSource, "scriptSource", required: true

    define_shape_methods
  end

  # The runtime language used to execute the custom script. Valid values:
  #
  # - `STARLARK` – The script uses Starlark syntax.
  ::AWS::Core.define_aws_enum(::AWS::PCS::JobSubmitPluginType, JobSubmitPluginType,
    {Starlark, "STARLARK", ""},
  )

  # The source location and integrity information for the script.
  class JobSubmitScriptSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location of the script. Specify an Amazon S3 URI in the format
    # `s3://bucket-name/key`.
    member script_location : ::String, "scriptLocation", required: true

    # The Amazon S3 version ID of the script. Use this value to pin the
    # script to a specific version in a versioned Amazon S3 bucket.
    member s3_version_id : ::String, "s3VersionId"

    # The SHA-256 checksum of the script content, as a 64-character
    # hexadecimal string. This value is optional. When specified, PCS uses
    # this value to verify the integrity of the downloaded script.
    member checksum : ::String, "checksum"

    define_shape_methods
  end

  # The JWT authentication configuration for Slurm REST API access.
  class JwtAuth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JWT key for Slurm REST API authentication.
    member jwt_key : AWS::PCS::JwtKey, "jwtKey"

    define_shape_methods
  end

  # The JWT key stored in Amazon Web Services Secrets Manager for Slurm REST
  # API authentication.
  class JwtKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret containing the JWT key.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The version of the Amazon Web Services Secrets Manager secret
    # containing the JWT key.
    member secret_version : ::String, "secretVersion", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::LaunchTemplateMode, LaunchTemplateMode,
    {Custom, "CUSTOM", ""},
    {Managed, "MANAGED", ""},
  )

  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of `nextToken` is a unique pagination token for each page of
    # results returned. If `nextToken` is returned, there are more results
    # available. Make the call again using the returned token to retrieve
    # the next page. Keep all other arguments unchanged. Each pagination
    # token expires after 24 hours. Using an expired pagination token
    # returns an `HTTP 400 InvalidToken` error.
    member next_token : ::String, "nextToken"

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 10
    # results, and the maximum allowed page size is 100 results. A value of
    # 0 uses the default.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of clusters.
    member clusters : ::Array(AWS::PCS::ClusterSummary), "clusters", required: true

    # The value of `nextToken` is a unique pagination token for each page of
    # results returned. If `nextToken` is returned, there are more results
    # available. Make the call again using the returned token to retrieve
    # the next page. Keep all other arguments unchanged. Each pagination
    # token expires after 24 hours. Using an expired pagination token
    # returns an `HTTP 400 InvalidToken` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComputeNodeGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster to list compute node groups for.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # The value of `nextToken` is a unique pagination token for each page of
    # results returned. If `nextToken` is returned, there are more results
    # available. Make the call again using the returned token to retrieve
    # the next page. Keep all other arguments unchanged. Each pagination
    # token expires after 24 hours. Using an expired pagination token
    # returns an `HTTP 400 InvalidToken` error.
    member next_token : ::String, "nextToken"

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 10
    # results, and the maximum allowed page size is 100 results. A value of
    # 0 uses the default.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListComputeNodeGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of compute node groups for the cluster.
    member compute_node_groups : ::Array(AWS::PCS::ComputeNodeGroupSummary), "computeNodeGroups", required: true

    # The value of `nextToken` is a unique pagination token for each page of
    # results returned. If `nextToken` is returned, there are more results
    # available. Make the call again using the returned token to retrieve
    # the next page. Keep all other arguments unchanged. Each pagination
    # token expires after 24 hours. Using an expired pagination token
    # returns an `HTTP 400 InvalidToken` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQueuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster to list queues for.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # The value of `nextToken` is a unique pagination token for each page of
    # results returned. If `nextToken` is returned, there are more results
    # available. Make the call again using the returned token to retrieve
    # the next page. Keep all other arguments unchanged. Each pagination
    # token expires after 24 hours. Using an expired pagination token
    # returns an `HTTP 400 InvalidToken` error.
    member next_token : ::String, "nextToken"

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 10
    # results, and the maximum allowed page size is 100 results. A value of
    # 0 uses the default.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListQueuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of queues associated with the cluster.
    member queues : ::Array(AWS::PCS::QueueSummary), "queues", required: true

    # The value of `nextToken` is a unique pagination token for each page of
    # results returned. If `nextToken` is returned, there are more results
    # available. Make the call again using the returned token to retrieve
    # the next page. Keep all other arguments unchanged. Each pagination
    # token expires after 24 hours. Using an expired pagination token
    # returns an `HTTP 400 InvalidToken` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which to list tags.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 1 or more tags added to the resource. Each tag consists of a tag key
    # and tag value. The tag value is optional and can be an empty string.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::NetworkType, NetworkType,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
  )

  # The networking configuration for the cluster's control plane.
  class Networking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the subnet where PCS creates an Elastic Network Interface
    # (ENI) to enable communication between managed controllers and PCS
    # resources. The subnet must have an available IP address, cannot reside
    # in Outposts, Wavelength, or an Amazon Web Services Local Zone.
    #
    # Example: `subnet-abcd1234`
    member subnet_ids : ::Array(::String), "subnetIds"

    # The list of security group IDs associated with the Elastic Network
    # Interface (ENI) created in subnets.
    #
    # The following rules are required:
    #
    # - Inbound rule 1 Protocol: All
    # - Ports: All
    # - Source: Self
    #
    # Outbound rule 1
    #
    # - Protocol: All
    # - Ports: All
    # - Destination: 0.0.0.0/0 (IPv4) or ::/0 (IPv6)
    #
    # Outbound rule 2
    #
    # - Protocol: All
    # - Ports: All
    # - Destination: Self
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The IP address version the cluster uses. The default is `IPV4`.
    member network_type : (AWS::PCS::NetworkType | ::String), "networkType", converter: AWS::PCS::Converters::NetworkType

    define_shape_methods
  end

  # The networking configuration for the cluster's control plane.
  class NetworkingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of subnet IDs where PCS creates an Elastic Network Interface
    # (ENI) to enable communication between managed controllers and PCS
    # resources. Subnet IDs have the form `subnet-0123456789abcdef0`.
    #
    # Subnets can't be in Outposts, Wavelength or an Amazon Web Services
    # Local Zone.
    #
    # **Note:**
    #
    # PCS currently supports only 1 subnet in this list.
    member subnet_ids : ::Array(::String), "subnetIds"

    # A list of security group IDs associated with the Elastic Network
    # Interface (ENI) created in subnets.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The IP address version the cluster uses. The default is `IPV4`.
    member network_type : (AWS::PCS::NetworkType | ::String), "networkType", converter: AWS::PCS::Converters::NetworkType

    define_shape_methods
  end

  # The lifecycle actions configured on a compute node group. Lifecycle
  # actions define scripts that PCS runs on compute nodes at specific stages
  # of their lifecycle.
  class NodeLifecycleActions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lifecycle stages where you configure scripts to run.
    member stages : AWS::PCS::NodeLifecycleStages, "stages", required: true

    # The caching policy for node lifecycle scripts. The default value is
    # `CACHE_ONCE`. Valid values:
    #
    # - `CACHE_ONCE` – Downloads each script once and reuses it on
    #   subsequent boots.
    # - `REFRESH_ON_REBOOT` – Downloads each script on every boot.
    member script_caching_policy : (AWS::PCS::ScriptCachingPolicy | ::String), "scriptCachingPolicy", default: AWS::PCS::ScriptCachingPolicy::CacheOnce, converter: AWS::PCS::Converters::ScriptCachingPolicy

    define_shape_methods
  end

  # The lifecycle actions to configure on a compute node group when you
  # create it. Lifecycle actions define scripts that PCS runs on compute
  # nodes at specific stages of their lifecycle.
  class NodeLifecycleActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lifecycle stages where you configure scripts to run.
    member stages : AWS::PCS::NodeLifecycleStages, "stages", required: true

    # The caching policy for node lifecycle scripts. The default value is
    # `CACHE_ONCE`. Valid values:
    #
    # - `CACHE_ONCE` – Downloads each script once and reuses it on
    #   subsequent boots.
    # - `REFRESH_ON_REBOOT` – Downloads each script on every boot.
    member script_caching_policy : (AWS::PCS::ScriptCachingPolicy | ::String), "scriptCachingPolicy", default: AWS::PCS::ScriptCachingPolicy::CacheOnce, converter: AWS::PCS::Converters::ScriptCachingPolicy

    define_shape_methods
  end

  # A script to run during a compute node lifecycle stage.
  class NodeLifecycleScript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique name for the script. The name can be up to 64 characters
    # long. Valid characters are letters, numbers, spaces, underscores
    # (`_`), and hyphens (`-`). The first character must be a letter or a
    # number.
    member name : ::String, "name", required: true

    # **Required.**
    # The source location and integrity information for the script.
    member script_source : AWS::PCS::ScriptSource, "scriptSource", required: true

    # The command-line arguments to pass to the script. You can specify up
    # to 20 arguments, and each argument can be up to 256 characters long.
    member arguments : ::Array(::String), "arguments"

    # The behavior when the script fails. The default value is `TERMINATE`.
    # Valid values:
    #
    # - `TERMINATE` – Terminates the compute node.
    # - `STOP_SEQUENCE` – Stops running subsequent scripts in the sequence
    #   but doesn't terminate the compute node.
    # - `CONTINUE` – Ignores the error and continues running the next
    #   script.
    member on_error : (AWS::PCS::OnError | ::String), "onError", default: AWS::PCS::OnError::Terminate, converter: AWS::PCS::Converters::OnError

    # The policy that determines when the script runs. The default value is
    # `FIRST_BOOT_ONLY`. Valid values:
    #
    # - `FIRST_BOOT_ONLY` – Runs the script only the first time the
    #   compute node boots.
    # - `EVERY_BOOT` – Runs the script every time the compute node boots,
    #   including reboots.
    member execution_policy : (AWS::PCS::ExecutionPolicy | ::String), "executionPolicy", default: AWS::PCS::ExecutionPolicy::FirstBootOnly, converter: AWS::PCS::Converters::ExecutionPolicy

    define_shape_methods
  end

  # The stages of a compute node's lifecycle where you can configure scripts
  # to run.
  class NodeLifecycleStages
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scripts to run after PCS finishes setting up the compute node and
    # before the Slurm daemon (`slurmd`) starts. Use this stage for tasks
    # that must complete before the node accepts jobs, such as mounting
    # shared storage, configuring networking, or installing software
    # packages.
    member node_bootstrapped : ::Array(AWS::PCS::NodeLifecycleScript), "nodeBootstrapped"

    # The scripts to run after the Slurm daemon (`slurmd`) starts and the
    # compute node registers with the Slurm controller. Use this stage for
    # tasks that require Slurm to be running, such as running Slurm
    # commands.
    member node_ready : ::Array(AWS::PCS::NodeLifecycleScript), "nodeReady"

    define_shape_methods
  end

  # The behavior when a node lifecycle script fails. Valid values:
  #
  # - `TERMINATE` – Terminates the compute node.
  # - `STOP_SEQUENCE` – Stops running subsequent scripts in the sequence
  #   but doesn't terminate the compute node.
  # - `CONTINUE` – Ignores the error and continues running the next
  #   script.
  ::AWS::Core.define_aws_enum(::AWS::PCS::OnError, OnError,
    {Terminate, "TERMINATE", ""},
    {StopSequence, "STOP_SEQUENCE", ""},
    {Continue, "CONTINUE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PCS::PurchaseOption, PurchaseOption,
    {Ondemand, "ONDEMAND", ""},
    {Spot, "SPOT", ""},
    {CapacityBlock, "CAPACITY_BLOCK", ""},
    {InterruptibleCapacityReservation, "INTERRUPTIBLE_CAPACITY_RESERVATION", ""},
  )

  # A queue resource.
  class Queue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that identifies the queue.
    member name : ::String, "name", required: true

    # **Required.**
    # The generated unique ID of the queue.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the queue.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the cluster of the queue.
    member cluster_id : ::String, "clusterId", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the resource was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The provisioning status of the queue.
    #
    # **Note:**
    #
    # The provisioning status doesn't indicate the overall health of the
    # queue.
    #
    # **Important:**
    #
    # The resource enters the `SUSPENDING` and `SUSPENDED` states when the
    # scheduler is beyond end of life and we have suspended the cluster.
    # When in these states, you can't use the cluster. The cluster
    # controller is down and all compute instances are terminated. The
    # resources still count toward your service quotas. You can delete a
    # resource if its status is `SUSPENDED`. For more information, see
    # [Frequently asked questions about Slurm versions in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-versions_faq.html)
    # in the *PCS User Guide*.
    member status : (AWS::PCS::QueueStatus | ::String), "status", converter: AWS::PCS::Converters::QueueStatus, required: true

    # **Required.**
    # The list of compute node group configurations associated with the
    # queue. Queues assign jobs to associated compute node groups.
    member compute_node_group_configurations : ::Array(AWS::PCS::ComputeNodeGroupConfiguration), "computeNodeGroupConfigurations", required: true

    # Additional options related to the Slurm scheduler.
    member slurm_configuration : AWS::PCS::QueueSlurmConfiguration, "slurmConfiguration"

    # The list of errors that occurred during queue provisioning.
    member error_info : ::Array(AWS::PCS::ErrorInfo), "errorInfo"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class QueueSlurmConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class QueueSlurmConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::QueueStatus, QueueStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Suspending, "SUSPENDING", ""},
    {Suspended, "SUSPENDED", ""},
    {Resuming, "RESUMING", ""},
  )

  # The object returned by the `ListQueues` API action.
  class QueueSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that identifies the queue.
    member name : ::String, "name", required: true

    # **Required.**
    # The generated unique ID of the queue.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the queue.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the cluster of the queue.
    member cluster_id : ::String, "clusterId", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the resource was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The provisioning status of the queue.
    #
    # **Note:**
    #
    # The provisioning status doesn't indicate the overall health of the
    # queue.
    #
    # **Important:**
    #
    # The resource enters the `SUSPENDING` and `SUSPENDED` states when the
    # scheduler is beyond end of life and we have suspended the cluster.
    # When in these states, you can't use the cluster. The cluster
    # controller is down and all compute instances are terminated. The
    # resources still count toward your service quotas. You can delete a
    # resource if its status is `SUSPENDED`. For more information, see
    # [Frequently asked questions about Slurm versions in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-versions_faq.html)
    # in the *PCS User Guide*.
    member status : (AWS::PCS::QueueStatus | ::String), "status", converter: AWS::PCS::Converters::QueueStatus, required: true

    define_shape_methods
  end

  class RegisterComputeNodeGroupInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster to register the compute node group
    # instance in.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The client-generated token to allow for retries.
    member bootstrap_id : ::String, "bootstrapId", required: true

    define_shape_methods
  end

  class RegisterComputeNodeGroupInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scheduler node ID for this instance.
    member node_id : ::String, "nodeID", required: true

    # **Required.**
    # For the Slurm scheduler, this is the shared Munge key the scheduler
    # uses to authenticate compute node group instances.
    member shared_secret : ::String, "sharedSecret", required: true

    # **Required.**
    # The list of endpoints available for interaction with the scheduler.
    member endpoints : ::Array(AWS::PCS::Endpoint), "endpoints", required: true

    # The name of the cluster that the compute node registered into.
    member cluster_name : ::String, "clusterName"

    # The ID of the compute node group that the compute node registered
    # into.
    member compute_node_group_id : ::String, "computeNodeGroupId"

    # The name of the compute node group that the compute node registered
    # into.
    member compute_node_group_name : ::String, "computeNodeGroupName"

    # The node lifecycle actions configured for the node group, including
    # scripts to run when a compute node finishes bootstrapping or becomes
    # ready to accept jobs.
    member node_lifecycle_actions : AWS::PCS::NodeLifecycleActions, "nodeLifecycleActions"

    # The scheduler version that the cluster is running. A compute node uses
    # this value to run the matching scheduler version.
    member scheduler_version : ::String, "schedulerVersion"

    # The instance health check settings configured for the compute node
    # group that the compute node registered into. The compute node uses
    # these settings to configure health monitoring and deep health checks.
    member instance_health_checks : AWS::PCS::InstanceHealthChecks, "instanceHealthChecks"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_id="
      @node_id.inspect(io)
      io << ", shared_secret="
      io << "[REDACTED]"
      io << ", endpoints="
      @endpoints.inspect(io)
      io << ", cluster_name="
      @cluster_name.inspect(io)
      io << ", compute_node_group_id="
      @compute_node_group_id.inspect(io)
      io << ", compute_node_group_name="
      @compute_node_group_name.inspect(io)
      io << ", node_lifecycle_actions="
      @node_lifecycle_actions.inspect(io)
      io << ", scheduler_version="
      @scheduler_version.inspect(io)
      io << ", instance_health_checks="
      @instance_health_checks.inspect(io)
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type or category of the resource that was not found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested resource can't be found. The cluster, node group, or queue
  # you're attempting to get, update, list, or delete doesn't exist.
  #
  # Examples
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the boundaries of the compute node group auto scaling.
  class ScalingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lower bound of the number of instances allowed in the compute
    # fleet.
    member min_instance_count : ::Int32, "minInstanceCount", default: 0, required: true

    # **Required.**
    # The upper bound of the number of instances allowed in the compute
    # fleet.
    member max_instance_count : ::Int32, "maxInstanceCount", default: 0, required: true

    define_shape_methods
  end

  # Specifies the boundaries of the compute node group auto scaling.
  class ScalingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lower bound of the number of instances allowed in the compute
    # fleet.
    member min_instance_count : ::Int32, "minInstanceCount", default: 0, required: true

    # **Required.**
    # The upper bound of the number of instances allowed in the compute
    # fleet.
    member max_instance_count : ::Int32, "maxInstanceCount", default: 0, required: true

    define_shape_methods
  end

  # The cluster management and job scheduling software associated with the
  # cluster.
  class Scheduler
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The software PCS uses to manage cluster scaling and job scheduling.
    member type_ : (AWS::PCS::SchedulerType | ::String), "type", converter: AWS::PCS::Converters::SchedulerType, required: true

    # **Required.**
    # The version of the specified scheduling software that PCS uses to
    # manage cluster scaling and job scheduling. You can update this version
    # using the `UpdateCluster` API action. For more information, see
    # [Updating the scheduler version on a
    # cluster](https://docs.aws.amazon.com/pcs/latest/userguide/working-with_clusters_version_update.html)
    # and [Slurm versions in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-versions.html)
    # in the *PCS User Guide*.
    #
    # Valid Values: `23.11 | 24.05 | 24.11 | 25.05 | 25.11 | 26.05`
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # The cluster management and job scheduling software associated with the
  # cluster.
  class SchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The software PCS uses to manage cluster scaling and job scheduling.
    member type_ : (AWS::PCS::SchedulerType | ::String), "type", converter: AWS::PCS::Converters::SchedulerType, required: true

    # **Required.**
    # The version of the specified scheduling software that PCS uses to
    # manage cluster scaling and job scheduling. For more information, see
    # [Slurm versions in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-versions.html)
    # in the *PCS User Guide*.
    #
    # Valid Values: `24.11 | 25.05 | 25.11 | 26.05`
    member version : ::String, "version", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::SchedulerType, SchedulerType,
    {Slurm, "SLURM", ""},
  )

  # The caching policy for a node lifecycle script. Valid values:
  #
  # - `CACHE_ONCE` – Downloads the script once and reuses it on subsequent
  #   boots.
  # - `REFRESH_ON_REBOOT` – Downloads the script on every boot.
  ::AWS::Core.define_aws_enum(::AWS::PCS::ScriptCachingPolicy, ScriptCachingPolicy,
    {CacheOnce, "CACHE_ONCE", ""},
    {RefreshOnReboot, "REFRESH_ON_REBOOT", ""},
  )

  # The source location and integrity information for a node lifecycle
  # script.
  class ScriptSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location of the script. Specify either an Amazon S3 URI in the
    # format `s3://bucket-name/key` or an HTTPS URL.
    member script_location : ::String, "scriptLocation", required: true

    # The Amazon S3 version ID of the script. Use this value to pin the
    # script to a specific version in a versioned Amazon S3 bucket. This
    # value is only valid when `scriptLocation` is an Amazon S3 URI.
    member s3_version_id : ::String, "s3VersionId"

    # The SHA-256 checksum of the script content, as a 64-character
    # hexadecimal string. This value is optional. When specified, PCS uses
    # this value to verify the integrity of the downloaded script.
    member checksum : ::String, "checksum"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The service code associated with the quota that was exceeded.
    member service_code : ::String, "serviceCode"

    # The unique identifier of the resource that caused the quota to be
    # exceeded.
    member resource_id : ::String, "resourceId"

    # The type or category of the resource that caused the quota to be
    # exceeded.
    member resource_type : ::String, "resourceType"

    # The **quota code** of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # You exceeded your service quota. Service quotas, also referred to as
  # limits, are the maximum number of service resources or operations for
  # your Amazon Web Services account. To learn how to increase your service
  # quota, see [Requesting a quota
  # increase](https://docs.aws.amazon.com/servicequotas/latest/userguide/request-quota-increase.html)
  # in the *Service Quotas User Guide*
  #
  # Examples
  #
  # - The max number of clusters or queues has been reached for the account.
  # - The max number of compute node groups has been reached for the
  #   associated cluster.
  # - The total of `maxInstances` across all compute node groups has been
  #   reached for associated cluster.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::Size, Size,
    {Small, "SMALL", ""},
    {Medium, "MEDIUM", ""},
    {Large, "LARGE", ""},
  )

  # The shared Slurm key for authentication, also known as the **cluster
  # secret**.
  class SlurmAuthKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the shared Slurm key.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The version of the shared Slurm key.
    member secret_version : ::String, "secretVersion", required: true

    define_shape_methods
  end

  # Additional settings that directly map to Slurm settings.
  #
  # **Important:**
  #
  # PCS supports a subset of Slurm settings. For more information, see
  # [Configuring custom Slurm settings in
  # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-custom-settings.html)
  # in the *PCS User Guide*.
  class SlurmCustomSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # PCS supports custom Slurm settings for clusters, compute node groups,
    # and queues. For more information, see [Configuring custom Slurm
    # settings in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurm-custom-settings.html)
    # in the *PCS User Guide*.
    member parameter_name : ::String, "parameterName", required: true

    # **Required.**
    # The values for the configured Slurm settings.
    member parameter_value : ::String, "parameterValue", required: true

    define_shape_methods
  end

  # The Slurm REST API configuration includes settings for enabling and
  # configuring the Slurm REST API. It's a property of the
  # **ClusterSlurmConfiguration** object.
  class SlurmRest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The default value for `mode` is `NONE`. A value of `STANDARD` means
    # the Slurm REST API is enabled.
    member mode : (AWS::PCS::SlurmRestMode | ::String), "mode", converter: AWS::PCS::Converters::SlurmRestMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::SlurmRestMode, SlurmRestMode,
    {Standard, "STANDARD", ""},
    {None, "NONE", ""},
  )

  # The Slurm REST API configuration includes settings for enabling and
  # configuring the Slurm REST API. It's a property of the
  # **ClusterSlurmConfiguration** object.
  class SlurmRestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The default value for `mode` is `NONE`. A value of `STANDARD` means
    # the Slurm REST API is enabled.
    member mode : (AWS::PCS::SlurmRestMode | ::String), "mode", converter: AWS::PCS::Converters::SlurmRestMode, required: true

    define_shape_methods
  end

  # Additional settings that directly map to SlurmDBD settings.
  #
  # **Important:**
  #
  # PCS supports a subset of SlurmDBD settings. For more information, see
  # [Configuring custom SlurmDBD settings in
  # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurmdbd-custom-settings.html)
  # in the *PCS User Guide*.
  class SlurmdbdCustomSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # PCS supports custom SlurmDBD settings for clusters. For more
    # information, see [Configuring custom SlurmDBD settings in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/slurmdbd-custom-settings.html)
    # in the *PCS User Guide*.
    member parameter_name : ::String, "parameterName", required: true

    # **Required.**
    # The values for the configured SlurmDBD settings.
    member parameter_value : ::String, "parameterValue", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::SpotAllocationStrategy, SpotAllocationStrategy,
    {LowestPrice, "lowest-price", ""},
    {CapacityOptimized, "capacity-optimized", ""},
    {PriceCapacityOptimized, "price-capacity-optimized", ""},
  )

  # Additional configuration when you specify `SPOT` as the `purchaseOption`
  # for the `CreateComputeNodeGroup` API action.
  class SpotOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 allocation strategy PCS uses to provision EC2
    # instances. PCS supports **lowest price**, **capacity optimized**, and
    # **price capacity optimized**. For more information, see [Use
    # allocation strategies to determine how EC2 Fleet or Spot Fleet
    # fulfills Spot and On-Demand
    # capacity](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-fleet-allocation-strategy.html)
    # in the *Amazon Elastic Compute Cloud User Guide*. If you don't provide
    # this option, it defaults to **price capacity optimized**.
    member allocation_strategy : (AWS::PCS::SpotAllocationStrategy | ::String), "allocationStrategy", converter: AWS::PCS::Converters::SpotAllocationStrategy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # 1 or more tags added to the resource. Each tag consists of a tag key
    # and tag value. The tag value is optional and can be an empty string.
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

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # Your request exceeded a request rate quota. Check the resource's request
  # rate quota and try again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # 1 or more tag keys to remove from the resource. Specify only tag keys
    # and not tag values.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The accounting configuration includes configurable settings for Slurm
  # accounting.
  class UpdateAccountingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default value for all purge settings for `slurmdbd.conf`. For more
    # information, see the [slurmdbd.conf documentation at
    # SchedMD](https://slurm.schedmd.com/slurmdbd.conf.html).
    #
    # The default value for `defaultPurgeTimeInDays` is `-1`.
    #
    # A value of `-1` means there is no purge time and records persist as
    # long as the cluster exists.
    #
    # **Important:**
    #
    # `0` isn't a valid value.
    member default_purge_time_in_days : ::Int32, "defaultPurgeTimeInDays"

    # The default value for `mode` is `NONE`. A value of `STANDARD` means
    # Slurm accounting is enabled.
    member mode : (AWS::PCS::AccountingMode | ::String), "mode", converter: AWS::PCS::Converters::AccountingMode

    define_shape_methods
  end

  class UpdateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster to update.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    # Additional options related to the Slurm scheduler.
    member slurm_configuration : AWS::PCS::UpdateClusterSlurmConfigurationRequest, "slurmConfiguration"

    # The scheduler configuration to update for the cluster. Use this to
    # update the scheduler version. For more information, see [Updating the
    # scheduler version on a
    # cluster](https://docs.aws.amazon.com/pcs/latest/userguide/working-with_clusters_version_update.html)
    # in the *PCS User Guide*.
    member scheduler : AWS::PCS::UpdateSchedulerRequest, "scheduler"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cluster : AWS::PCS::Cluster, "cluster"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class UpdateClusterSlurmConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time (in seconds) before an idle node is scaled down.
    #
    # Default: `600`
    member scale_down_idle_time_in_seconds : ::Int32, "scaleDownIdleTimeInSeconds"

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    # Additional SlurmDBD-specific configuration that directly maps to
    # SlurmDBD settings.
    member slurmdbd_custom_settings : ::Array(AWS::PCS::SlurmdbdCustomSetting), "slurmdbdCustomSettings"

    # Additional Cgroup-specific configuration that directly maps to Cgroup
    # settings.
    member cgroup_custom_settings : ::Array(AWS::PCS::CgroupCustomSetting), "cgroupCustomSettings"

    # The job submit plugins to run on the cluster controller. Use job
    # submit plugins to execute custom scripts during job submission and job
    # modification to validate or modify the job's configuration. Custom
    # scripts can accept or reject jobs based on their configuration or
    # modify the configuration before job execution.
    member job_submit_plugins : ::Array(AWS::PCS::JobSubmitPlugin), "jobSubmitPlugins"

    # The accounting configuration includes configurable settings for Slurm
    # accounting.
    member accounting : AWS::PCS::UpdateAccountingRequest, "accounting"

    # The Slurm REST API configuration for the cluster.
    member slurm_rest : AWS::PCS::UpdateSlurmRestRequest, "slurmRest"

    define_shape_methods
  end

  class UpdateComputeNodeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Machine Image (AMI) that PCS uses to launch
    # instances. This value overrides the AMI ID in the custom launch
    # template. Specify an empty string (`""`) to remove the AMI ID from the
    # compute node group and use the AMI ID specified in the custom launch
    # template. Omit this value to leave the current setting unchanged.
    member ami_id : ::String, "amiId"

    # The IDs of the EC2 security groups to configure directly on the
    # compute node group. The security groups must be in the same VPC as the
    # cluster. PCS uses these security groups instead of the security groups
    # in the custom launch template. You can't specify this value if the
    # custom launch template defines network interfaces. Specify an empty
    # list (`[]`) to remove the security groups from the compute node group
    # and use the security groups in the custom launch template. Omit this
    # value to leave the current setting unchanged.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The name of the EC2 key pair to configure directly on the compute node
    # group. The key pair must exist in your account and Amazon Web Services
    # Region. PCS uses this key pair instead of the key pair in the custom
    # launch template. Specify an empty string (`""`) to remove the key pair
    # from the compute node group and use the key pair in the custom launch
    # template. Omit this value to leave the current setting unchanged. You
    # must have permission for `ec2:DescribeKeyPairs` to specify a key pair.
    # If you delete the key pair later, future instance launches can fail.
    member ssh_key_name : ::String, "sshKeyName"

    # **Required.**
    # The name or ID of the cluster of the compute node group.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The name or ID of the compute node group.
    member compute_node_group_identifier : ::String, "computeNodeGroupIdentifier", required: true

    # The list of subnet IDs where the compute node group provisions
    # instances. The subnets must be in the same VPC as the cluster.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Specifies whether the compute node group uses a custom launch template
    # or a launch template that PCS manages. Omit this value to keep the
    # current mode.
    #
    # Valid values:
    #
    # - `CUSTOM` – Use a custom launch template. To switch from `MANAGED`,
    #   also provide `customLaunchTemplate`. If the compute node group
    #   already uses `CUSTOM` and you omit `customLaunchTemplate`, the
    #   existing launch template is unchanged.
    # - `MANAGED` – Use a launch template created and managed by PCS. Omit
    #   `customLaunchTemplate`. Switching to this mode removes the custom
    #   launch template association but doesn't delete the launch template.
    #
    # When switching to `MANAGED`, the compute node group must have `amiId`
    # and `securityGroupIds` configured. You can set these values in the
    # same request.
    member launch_template_mode : (AWS::PCS::LaunchTemplateMode | ::String), "launchTemplateMode", converter: AWS::PCS::Converters::LaunchTemplateMode

    # The custom Amazon EC2 launch template to associate with the compute
    # node group. To set or change the custom launch template, specify `id`
    # and `version`. If you provide this value and omit
    # `launchTemplateMode`, the compute node group must already use `CUSTOM`
    # mode. To switch from `MANAGED` to `CUSTOM`, specify
    # `launchTemplateMode` as `CUSTOM` and provide this value. If the
    # compute node group already uses `CUSTOM`, omit this value while also
    # omitting `launchTemplateMode`, or while specifying `CUSTOM`, to keep
    # the existing custom launch template. For more information, see
    # [Migrating a compute node group from a custom launch
    # template](https://docs.aws.amazon.com/pcs/latest/userguide/working-with_cng_instance-settings-migrate.html)
    # in the *PCS User Guide*.
    member custom_launch_template : AWS::PCS::CustomLaunchTemplate, "customLaunchTemplate"

    # Specifies how EC2 instances are purchased on your behalf. PCS supports
    # On-Demand Instances, Spot Instances, Interruptible Capacity
    # Reservations, On-Demand Capacity Reservations, and Amazon EC2 Capacity
    # Blocks for ML. For more information, see [Amazon EC2 billing and
    # purchasing
    # options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-purchasing-options.html)
    # in the *Amazon Elastic Compute Cloud User Guide*. For more information
    # about PCS support for Capacity Blocks, see [Using Amazon EC2 Capacity
    # Blocks for ML with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-blocks.html)
    # in the *PCS User Guide*. For more information about PCS support for
    # interruptible capacity reservations, see [Using I-ODCRs with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-reservations-iodcr.html)
    # in the *PCS User Guide*. Choose On-Demand if you plan to use an
    # On-Demand Capacity Reservation (ODCR). For more information, see
    # [Using ODCRs with
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/capacity-reservations-odcr.html).
    # If you don't provide this option, it defaults to On-Demand.
    member purchase_option : (AWS::PCS::PurchaseOption | ::String), "purchaseOption", converter: AWS::PCS::Converters::PurchaseOption

    member spot_options : AWS::PCS::SpotOptions, "spotOptions"

    # Specifies the boundaries of the compute node group auto scaling.
    member scaling_configuration : AWS::PCS::ScalingConfigurationRequest, "scalingConfiguration"

    # The Amazon Resource Name (ARN) of the IAM instance profile used to
    # pass an IAM role when launching EC2 instances. The role contained in
    # your instance profile must have the
    # `pcs:RegisterComputeNodeGroupInstance` permission and the role name
    # must start with `AWSPCS` or must have the path `/aws-pcs/`. For more
    # information, see [IAM instance profiles for
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/security-instance-profiles.html)
    # in the *PCS User Guide*.
    member iam_instance_profile_arn : ::String, "iamInstanceProfileArn"

    # Additional options related to the Slurm scheduler.
    member slurm_configuration : AWS::PCS::UpdateComputeNodeGroupSlurmConfigurationRequest, "slurmConfiguration"

    # The lifecycle actions to run on compute nodes in the compute node
    # group. Use lifecycle actions to run custom scripts at defined stages
    # of a compute node's lifecycle, such as when a compute node finishes
    # bootstrapping or becomes ready to accept jobs.
    member node_lifecycle_actions : AWS::PCS::UpdateNodeLifecycleActionsRequest, "nodeLifecycleActions"

    # The instance health check settings for the compute node group.
    # Instance health checks detect faults on instances in the compute node
    # group and respond with the repair action that you choose. You can
    # configure health monitoring, deep health checks, or both. You can't
    # specify an empty object (`{}`). Instance health checks require Slurm
    # version 26.05 or later.
    #
    # The settings that you specify replace all of the current instance
    # health check settings of the compute node group. Include every setting
    # that you want to keep. If you omit this member, the current settings
    # don't change. If you omit `healthMonitoring` or `deepHealthChecks`,
    # that check is turned off. You can also turn off a check: set
    # `healthMonitoring.mode` or `deepHealthChecks.onStart.profile` to
    # `NONE` and omit its `repairAction`. When you change these settings,
    # PCS drains and replaces the instances in the compute node group.
    member instance_health_checks : AWS::PCS::UpdateInstanceHealthChecksRequest, "instanceHealthChecks"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateComputeNodeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member compute_node_group : AWS::PCS::ComputeNodeGroup, "computeNodeGroup"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class UpdateComputeNodeGroupSlurmConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time (in seconds) before an idle node is scaled down. If not
    # specified, the cluster-level setting applies. This overrides the
    # cluster-level `scaleDownIdleTimeInSeconds` setting. A value of `-1`
    # removes the override and applies the cluster-level setting to this
    # compute node group. Requires Slurm version 25.11 or later.
    member scale_down_idle_time_in_seconds : ::Int32, "scaleDownIdleTimeInSeconds"

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    # The additional Slurm `gres.conf` records for the compute node group.
    # Each item is a map of `gres.conf` attribute names to values that
    # describes one `gres.conf` record, such as a GPU topology, MIG, MPS, or
    # custom GRES entry. PCS adds the `NodeName=` prefix and merges these
    # records with the GPU record it derives from the instance type.
    member gres_custom_settings : ::Array(::Hash(::String, ::String)), "gresCustomSettings"

    define_shape_methods
  end

  # The instance health check settings to configure on a compute node group
  # when you update it. These settings replace all of the current instance
  # health check settings of the compute node group. Specify
  # `healthMonitoring`, `deepHealthChecks`, or both. You can't specify an
  # empty object (`{}`).
  class UpdateInstanceHealthChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The health monitoring settings. Health monitoring continuously checks
    # running instances for hardware and software faults. If you specify
    # this object, it can't be empty. If you omit this object, health
    # monitoring is turned off.
    member health_monitoring : AWS::PCS::HealthMonitoring, "healthMonitoring"

    # The deep health check settings. Deep health checks test the graphics
    # processing units (GPUs) of an instance each time it starts, including
    # after a reboot, before it accepts jobs. If you specify this object, it
    # can't be empty. If you omit this object, deep health checks are turned
    # off.
    member deep_health_checks : AWS::PCS::DeepHealthChecks, "deepHealthChecks"

    define_shape_methods
  end

  # The lifecycle actions to configure on a compute node group when you
  # update it. Lifecycle actions define scripts that PCS runs on compute
  # nodes at specific stages of their lifecycle.
  class UpdateNodeLifecycleActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lifecycle stages where you configure scripts to run.
    member stages : AWS::PCS::NodeLifecycleStages, "stages", required: true

    # The caching policy for node lifecycle scripts. The default value is
    # `CACHE_ONCE`. Valid values:
    #
    # - `CACHE_ONCE` – Downloads each script once and reuses it on
    #   subsequent boots.
    # - `REFRESH_ON_REBOOT` – Downloads each script on every boot.
    member script_caching_policy : (AWS::PCS::ScriptCachingPolicy | ::String), "scriptCachingPolicy", default: AWS::PCS::ScriptCachingPolicy::CacheOnce, converter: AWS::PCS::Converters::ScriptCachingPolicy

    define_shape_methods
  end

  class UpdateQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the cluster of the queue.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The name or ID of the queue.
    member queue_identifier : ::String, "queueIdentifier", required: true

    # The list of compute node group configurations to associate with the
    # queue. Queues assign jobs to associated compute node groups.
    member compute_node_group_configurations : ::Array(AWS::PCS::ComputeNodeGroupConfiguration), "computeNodeGroupConfigurations"

    # Additional options related to the Slurm scheduler.
    member slurm_configuration : AWS::PCS::UpdateQueueSlurmConfigurationRequest, "slurmConfiguration"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect. If you don't specify a client
    # token, the CLI and SDK automatically generate one for you.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member queue : AWS::PCS::Queue, "queue"

    define_shape_methods
  end

  # Additional options related to the Slurm scheduler.
  class UpdateQueueSlurmConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional Slurm-specific configuration that directly maps to Slurm
    # settings.
    member slurm_custom_settings : ::Array(AWS::PCS::SlurmCustomSetting), "slurmCustomSettings"

    define_shape_methods
  end

  # The scheduler configuration for updating a cluster. Use this to specify
  # the scheduler version to update to.
  class UpdateSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scheduler version to update the cluster to. You can only update to
    # a newer version. For more information about supported versions and
    # update paths, see [Updating the scheduler version on a
    # cluster](https://docs.aws.amazon.com/pcs/latest/userguide/working-with_clusters_version_update.html)
    # in the *PCS User Guide*.
    #
    # Valid Values: `24.05 | 24.11 | 25.05 | 25.11 | 26.05`
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # The Slurm REST API configuration includes settings for enabling and
  # configuring the Slurm REST API.
  class UpdateSlurmRestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default value for `mode` is `NONE`. A value of `STANDARD` means
    # the Slurm REST API is enabled.
    member mode : (AWS::PCS::SlurmRestMode | ::String), "mode", converter: AWS::PCS::Converters::SlurmRestMode

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The specific reason or cause of the validation error.
    member reason : (AWS::PCS::ValidationExceptionReason | ::String), "reason", converter: AWS::PCS::Converters::ValidationExceptionReason

    # A list of fields or properties that failed validation.
    member field_list : ::Array(AWS::PCS::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request isn't valid.
  #
  # Examples
  #
  # - Your request contains malformed JSON or unsupported characters.
  # - The scheduler version isn't supported.
  # - There are networking related errors, such as network validation
  #   failure.
  # - AMI type is `CUSTOM` and the launch template doesn't define the AMI
  #   ID, or the AMI type is AL2 and the launch template defines the AMI.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Stores information about a field in a request that caused an exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the exception.
    member name : ::String, "name", required: true

    # **Required.**
    # The message body of the exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PCS::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
