require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Drs
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # AWS account.
  class Account
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Account ID of AWS account.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class AssociateSourceNetworkStackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Source Network ID to associate with CloudFormation template.
    member source_network_id : ::String, "sourceNetworkID", required: true

    # **Required.**
    # CloudFormation template to associate with a Source Network.
    member cfn_stack_name : ::String, "cfnStackName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_network_id="
      @source_network_id.inspect(io)
      io << ", cfn_stack_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateSourceNetworkStackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Source Network association Job.
    member job : AWS::Drs::Job, "job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about a server's CPU.
  class CPU
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of CPU cores.
    member cores : ::Int64, "cores", default: 0_i64

    # The model name of the CPU.
    member model_name : ::String, "modelName"

    define_shape_methods
  end

  class CancelRecoveryPlanExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan execution to cancel.
    member recovery_plan_execution_arn : ::String, "recoveryPlanExecutionArn", required: true

    define_shape_methods
  end

  class CancelRecoveryPlanExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cancelled Recovery Plan execution.
    member recovery_plan_execution : AWS::Drs::RecoveryPlanExecution, "recoveryPlanExecution", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan_execution="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # The type of the resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the target resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Properties of a conversion job
  class ConversionProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A mapping between the volumes being converted and the converted
    # snapshot ids
    member volume_to_conversion_map : ::Hash(::String, ::Hash(::String, ::String)), "volumeToConversionMap"

    # The root volume name of a conversion job
    member root_volume_name : ::String, "rootVolumeName"

    # Whether the volume being converted uses UEFI or not
    member force_uefi : ::Bool, "forceUefi"

    # The timestamp of when the snapshot being converted was taken
    member data_timestamp : ::String, "dataTimestamp"

    # A mapping between the volumes and their sizes
    member volume_to_volume_size : ::Hash(::String, ::Int64), "volumeToVolumeSize"

    # A mapping between the volumes being converted and the product codes
    # associated with them
    member volume_to_product_codes : ::Hash(::String, ::Array(AWS::Drs::ProductCode)), "volumeToProductCodes"

    define_shape_methods
  end

  class CreateExtendedSourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This defines the ARN of the source server in staging Account based on
    # which you want to create an extended source server.
    member source_server_arn : ::String, "sourceServerArn", required: true

    # A list of tags associated with the extended source server.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server_arn="
      @source_server_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateExtendedSourceServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Created extended source server.
    member source_server : AWS::Drs::SourceServer, "sourceServer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateLaunchConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Request to associate tags during creation of a Launch Configuration
    # Template.
    member tags : ::Hash(::String, ::String), "tags"

    # Launch disposition.
    member launch_disposition : (AWS::Drs::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Drs::Converters::LaunchDisposition

    # Target instance type right-sizing method.
    member target_instance_type_right_sizing_method : (AWS::Drs::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Drs::Converters::TargetInstanceTypeRightSizingMethod

    # Copy private IP.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Copy tags.
    member copy_tags : ::Bool, "copyTags"

    # Licensing.
    member licensing : AWS::Drs::Licensing, "licensing"

    # S3 bucket ARN to export Source Network templates.
    member export_bucket_arn : ::String, "exportBucketArn"

    # Whether we want to activate post-launch actions.
    member post_launch_enabled : ::Bool, "postLaunchEnabled"

    # DRS will set the 'launch into instance ID' of any source server when
    # performing a drill, recovery or failback to the previous region or
    # availability zone, using the instance ID of the source instance.
    member launch_into_source_instance : ::Bool, "launchIntoSourceInstance"

    # Recovery mode.
    member recovery_mode : (AWS::Drs::RecoveryMode | ::String), "recoveryMode", converter: AWS::Drs::Converters::RecoveryMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ", launch_disposition="
      @launch_disposition.inspect(io)
      io << ", target_instance_type_right_sizing_method="
      @target_instance_type_right_sizing_method.inspect(io)
      io << ", copy_private_ip="
      @copy_private_ip.inspect(io)
      io << ", copy_tags="
      @copy_tags.inspect(io)
      io << ", licensing="
      @licensing.inspect(io)
      io << ", export_bucket_arn="
      @export_bucket_arn.inspect(io)
      io << ", post_launch_enabled="
      @post_launch_enabled.inspect(io)
      io << ", launch_into_source_instance="
      @launch_into_source_instance.inspect(io)
      io << ", recovery_mode="
      @recovery_mode.inspect(io)
      io << ">"
    end
  end

  class CreateLaunchConfigurationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Created Launch Configuration Template.
    member launch_configuration_template : AWS::Drs::LaunchConfigurationTemplate, "launchConfigurationTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " launch_configuration_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRecoveryPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    # A unique string provided to ensure request idempotency.
    member client_token : ::String, "clientToken"

    # The tags to apply to the Recovery Plan.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRecoveryPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan : AWS::Drs::RecoveryPlan, "recoveryPlan", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRecoveryPlanStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan to add the step to.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    # **Required.**
    member step_name : ::String, "stepName", required: true

    member step_order : ::Int32, "stepOrder"

    # **Required.**
    member configuration : AWS::Drs::RecoveryPlanStepConfiguration::Type, "configuration", converter: AWS::Drs::RecoveryPlanStepConfiguration, required: true

    # A unique string provided to ensure request idempotency.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRecoveryPlanStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan_step : AWS::Drs::RecoveryPlanStep, "recoveryPlanStep", required: true

    define_shape_methods
  end

  class CreateReplicationConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subnet to be used by the replication staging area.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId", required: true

    # Whether to associate the default Elastic Disaster Recovery Security
    # group with the Replication Configuration Template.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # **Required.**
    # The security group IDs that will be used by the replication server.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs", required: true

    # The instance type to be used for the replication server.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Whether to use a dedicated Replication Server in the replication
    # staging area.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # The Staging Disk EBS volume type to be used during replication.
    member default_large_staging_disk_type : (AWS::Drs::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Drs::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # **Required.**
    # The type of EBS encryption to be used during replication.
    member ebs_encryption : (AWS::Drs::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Drs::Converters::ReplicationConfigurationEbsEncryption, required: true

    # The ARN of the EBS encryption key to be used during replication.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # **Required.**
    # Configure bandwidth throttling for the outbound data transfer rate of
    # the Source Server in Mbps.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling", required: true

    # The data plane routing mechanism that will be used for replication.
    member data_plane_routing : (AWS::Drs::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Drs::Converters::ReplicationConfigurationDataPlaneRouting

    # Whether to create a Public IP for the Recovery Instance by default.
    member create_public_ip : ::Bool, "createPublicIP"

    # **Required.**
    # A set of tags to be associated with all resources created in the
    # replication staging area: EC2 replication server, EBS volumes, EBS
    # snapshots, etc.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags", required: true

    # **Required.**
    # The Point in time (PIT) policy to manage snapshots taken during
    # replication.
    member pit_policy : ::Array(AWS::Drs::PITPolicyRule), "pitPolicy", required: true

    # A set of tags to be associated with the Replication Configuration
    # Template resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Whether to allow the AWS replication agent to automatically replicate
    # newly added disks.
    member auto_replicate_new_disks : ::Bool, "autoReplicateNewDisks"

    # Which version of the Internet Protocol to use for replication of data.
    # (IPv4 or IPv6)
    member internet_protocol : (AWS::Drs::InternetProtocol | ::String), "internetProtocol", converter: AWS::Drs::Converters::InternetProtocol

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " staging_area_subnet_id="
      @staging_area_subnet_id.inspect(io)
      io << ", associate_default_security_group="
      @associate_default_security_group.inspect(io)
      io << ", replication_servers_security_groups_i_ds="
      @replication_servers_security_groups_i_ds.inspect(io)
      io << ", replication_server_instance_type="
      @replication_server_instance_type.inspect(io)
      io << ", use_dedicated_replication_server="
      @use_dedicated_replication_server.inspect(io)
      io << ", default_large_staging_disk_type="
      @default_large_staging_disk_type.inspect(io)
      io << ", ebs_encryption="
      @ebs_encryption.inspect(io)
      io << ", ebs_encryption_key_arn="
      @ebs_encryption_key_arn.inspect(io)
      io << ", bandwidth_throttling="
      @bandwidth_throttling.inspect(io)
      io << ", data_plane_routing="
      @data_plane_routing.inspect(io)
      io << ", create_public_ip="
      @create_public_ip.inspect(io)
      io << ", staging_area_tags="
      io << "[REDACTED]"
      io << ", pit_policy="
      @pit_policy.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", auto_replicate_new_disks="
      @auto_replicate_new_disks.inspect(io)
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ">"
    end
  end

  class CreateSourceNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Which VPC ID to protect.
    member vpc_id : ::String, "vpcID", required: true

    # **Required.**
    # Account containing the VPC to protect.
    member origin_account_id : ::String, "originAccountID", required: true

    # **Required.**
    # Region containing the VPC to protect.
    member origin_region : ::String, "originRegion", required: true

    # A set of tags to be associated with the Source Network resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vpc_id="
      @vpc_id.inspect(io)
      io << ", origin_account_id="
      @origin_account_id.inspect(io)
      io << ", origin_region="
      @origin_region.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSourceNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the created Source Network.
    member source_network_id : ::String, "sourceNetworkID"

    define_shape_methods
  end

  # Error in data replication.
  class DataReplicationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error in data replication.
    member error : (AWS::Drs::DataReplicationErrorString | ::String), "error", converter: AWS::Drs::Converters::DataReplicationErrorString

    # Error in data replication.
    member raw_error : ::String, "rawError"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::DataReplicationErrorString, DataReplicationErrorString,
    {AgentNotSeen, "AGENT_NOT_SEEN", ""},
    {SnapshotsFailure, "SNAPSHOTS_FAILURE", ""},
    {NotConverging, "NOT_CONVERGING", ""},
    {UnstableNetwork, "UNSTABLE_NETWORK", ""},
    {FailedToCreateSecurityGroup, "FAILED_TO_CREATE_SECURITY_GROUP", ""},
    {FailedToLaunchReplicationServer, "FAILED_TO_LAUNCH_REPLICATION_SERVER", ""},
    {FailedToBootReplicationServer, "FAILED_TO_BOOT_REPLICATION_SERVER", ""},
    {FailedToAuthenticateWithService, "FAILED_TO_AUTHENTICATE_WITH_SERVICE", ""},
    {FailedToDownloadReplicationSoftware, "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", ""},
    {FailedToCreateStagingDisks, "FAILED_TO_CREATE_STAGING_DISKS", ""},
    {FailedToAttachStagingDisks, "FAILED_TO_ATTACH_STAGING_DISKS", ""},
    {FailedToPairReplicationServerWithAgent, "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", ""},
    {FailedToConnectAgentToReplicationServer, "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", ""},
    {FailedToStartDataTransfer, "FAILED_TO_START_DATA_TRANSFER", ""},
  )

  # Information about Data Replication
  class DataReplicationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Data replication lag duration.
    member lag_duration : ::String, "lagDuration"

    # An estimate of when the data replication will be completed.
    member eta_date_time : ::String, "etaDateTime"

    # The disks that should be replicated.
    member replicated_disks : ::Array(AWS::Drs::DataReplicationInfoReplicatedDisk), "replicatedDisks"

    # The state of the data replication.
    member data_replication_state : (AWS::Drs::DataReplicationState | ::String), "dataReplicationState", converter: AWS::Drs::Converters::DataReplicationState

    # Information about whether the data replication has been initiated.
    member data_replication_initiation : AWS::Drs::DataReplicationInitiation, "dataReplicationInitiation"

    # Error in data replication.
    member data_replication_error : AWS::Drs::DataReplicationError, "dataReplicationError"

    # AWS Availability zone into which data is being replicated.
    member staging_availability_zone : ::String, "stagingAvailabilityZone"

    # The ARN of the staging Outpost
    member staging_outpost_arn : ::String, "stagingOutpostArn"

    define_shape_methods
  end

  # A disk that should be replicated.
  class DataReplicationInfoReplicatedDisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the device.
    member device_name : ::String, "deviceName"

    # The total amount of data to be replicated in bytes.
    member total_storage_bytes : ::Int64, "totalStorageBytes", default: 0_i64

    # The amount of data replicated so far in bytes.
    member replicated_storage_bytes : ::Int64, "replicatedStorageBytes", default: 0_i64

    # The amount of data to be rescanned in bytes.
    member rescanned_storage_bytes : ::Int64, "rescannedStorageBytes", default: 0_i64

    # The size of the replication backlog in bytes.
    member backlogged_storage_bytes : ::Int64, "backloggedStorageBytes", default: 0_i64

    # The status of the volume.
    member volume_status : (AWS::Drs::VolumeStatus | ::String), "volumeStatus", converter: AWS::Drs::Converters::VolumeStatus

    define_shape_methods
  end

  # Data replication initiation.
  class DataReplicationInitiation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time of the current attempt to initiate data replication.
    member start_date_time : ::String, "startDateTime"

    # The date and time of the next attempt to initiate data replication.
    member next_attempt_date_time : ::String, "nextAttemptDateTime"

    # The steps of the current attempt to initiate data replication.
    member steps : ::Array(AWS::Drs::DataReplicationInitiationStep), "steps"

    define_shape_methods
  end

  # Data replication initiation step.
  class DataReplicationInitiationStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step.
    member name : (AWS::Drs::DataReplicationInitiationStepName | ::String), "name", converter: AWS::Drs::Converters::DataReplicationInitiationStepName

    # The status of the step.
    member status : (AWS::Drs::DataReplicationInitiationStepStatus | ::String), "status", converter: AWS::Drs::Converters::DataReplicationInitiationStepStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::DataReplicationInitiationStepName, DataReplicationInitiationStepName,
    {Wait, "WAIT", ""},
    {CreateSecurityGroup, "CREATE_SECURITY_GROUP", ""},
    {LaunchReplicationServer, "LAUNCH_REPLICATION_SERVER", ""},
    {BootReplicationServer, "BOOT_REPLICATION_SERVER", ""},
    {AuthenticateWithService, "AUTHENTICATE_WITH_SERVICE", ""},
    {DownloadReplicationSoftware, "DOWNLOAD_REPLICATION_SOFTWARE", ""},
    {CreateStagingDisks, "CREATE_STAGING_DISKS", ""},
    {AttachStagingDisks, "ATTACH_STAGING_DISKS", ""},
    {PairReplicationServerWithAgent, "PAIR_REPLICATION_SERVER_WITH_AGENT", ""},
    {ConnectAgentToReplicationServer, "CONNECT_AGENT_TO_REPLICATION_SERVER", ""},
    {StartDataTransfer, "START_DATA_TRANSFER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::DataReplicationInitiationStepStatus, DataReplicationInitiationStepStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::DataReplicationState, DataReplicationState,
    {Stopped, "STOPPED", ""},
    {Initiating, "INITIATING", ""},
    {InitialSync, "INITIAL_SYNC", ""},
    {Backlog, "BACKLOG", ""},
    {CreatingSnapshot, "CREATING_SNAPSHOT", ""},
    {Continuous, "CONTINUOUS", ""},
    {Paused, "PAUSED", ""},
    {Rescan, "RESCAN", ""},
    {Stalled, "STALLED", ""},
    {Disconnected, "DISCONNECTED", ""},
  )

  class DeleteJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Job to be deleted.
    member job_id : ::String, "jobID", required: true

    define_shape_methods
  end

  class DeleteJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLaunchActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    member action_id : ::String, "actionId", required: true

    define_shape_methods
  end

  class DeleteLaunchActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLaunchConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Launch Configuration Template to be deleted.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID", required: true

    define_shape_methods
  end

  class DeleteLaunchConfigurationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRecoveryInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Recovery Instance to be deleted.
    member recovery_instance_id : ::String, "recoveryInstanceID", required: true

    define_shape_methods
  end

  class DeleteRecoveryPlanExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan execution to delete.
    member recovery_plan_execution_arn : ::String, "recoveryPlanExecutionArn", required: true

    define_shape_methods
  end

  class DeleteRecoveryPlanExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted Recovery Plan execution.
    member recovery_plan_execution_arn : ::String, "recoveryPlanExecutionArn", required: true

    define_shape_methods
  end

  class DeleteRecoveryPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan to delete.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    define_shape_methods
  end

  class DeleteRecoveryPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted Recovery Plan.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    define_shape_methods
  end

  class DeleteRecoveryPlanStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan step to delete.
    member recovery_plan_step_arn : ::String, "recoveryPlanStepArn", required: true

    define_shape_methods
  end

  class DeleteRecoveryPlanStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted Recovery Plan step.
    member recovery_plan_step_arn : ::String, "recoveryPlanStepArn", required: true

    define_shape_methods
  end

  class DeleteReplicationConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Replication Configuration Template to be deleted.
    member replication_configuration_template_id : ::String, "replicationConfigurationTemplateID", required: true

    define_shape_methods
  end

  class DeleteReplicationConfigurationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSourceNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Source Network to delete.
    member source_network_id : ::String, "sourceNetworkID", required: true

    define_shape_methods
  end

  class DeleteSourceNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server to be deleted.
    member source_server_id : ::String, "sourceServerID", required: true

    define_shape_methods
  end

  class DeleteSourceServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeJobLogItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Job for which Job log items will be retrieved.
    member job_id : ::String, "jobID", required: true

    # Maximum number of Job log items to retrieve.
    member max_results : ::Int32, "maxResults"

    # The token of the next Job log items to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeJobLogItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of Job log items.
    member items : ::Array(AWS::Drs::JobLog), "items"

    # The token of the next Job log items to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A set of filters by which to return Jobs.
    member filters : AWS::Drs::DescribeJobsRequestFilters, "filters"

    # Maximum number of Jobs to retrieve.
    member max_results : ::Int32, "maxResults"

    # The token of the next Job to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A set of filters by which to return Jobs.
  class DescribeJobsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of Job IDs that should be returned. An empty array means all
    # jobs.
    member job_i_ds : ::Array(::String), "jobIDs"

    # The start date in a date range query.
    member from_date : ::String, "fromDate"

    # The end date in a date range query.
    member to_date : ::String, "toDate"

    define_shape_methods
  end

  class DescribeJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of Jobs.
    member items : ::Array(AWS::Drs::Job), "items"

    # The token of the next Job to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeLaunchConfigurationTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Request to filter Launch Configuration Templates list by Launch
    # Configuration Template ID.
    member launch_configuration_template_i_ds : ::Array(::String), "launchConfigurationTemplateIDs"

    # Maximum results to be returned in
    # DescribeLaunchConfigurationTemplates.
    member max_results : ::Int32, "maxResults"

    # The token of the next Launch Configuration Template to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeLaunchConfigurationTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of items returned by DescribeLaunchConfigurationTemplates.
    member items : ::Array(AWS::Drs::LaunchConfigurationTemplate), "items"

    # The token of the next Launch Configuration Template to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeRecoveryInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A set of filters by which to return Recovery Instances.
    member filters : AWS::Drs::DescribeRecoveryInstancesRequestFilters, "filters"

    # Maximum number of Recovery Instances to retrieve.
    member max_results : ::Int32, "maxResults"

    # The token of the next Recovery Instance to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A set of filters by which to return Recovery Instances.
  class DescribeRecoveryInstancesRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of Recovery Instance IDs that should be returned. An empty
    # array means all Recovery Instances.
    member recovery_instance_i_ds : ::Array(::String), "recoveryInstanceIDs"

    # An array of Source Server IDs for which associated Recovery Instances
    # should be returned.
    member source_server_i_ds : ::Array(::String), "sourceServerIDs"

    define_shape_methods
  end

  class DescribeRecoveryInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token of the next Recovery Instance to retrieve.
    member next_token : ::String, "nextToken"

    # An array of Recovery Instances.
    member items : ::Array(AWS::Drs::RecoveryInstance), "items"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeRecoverySnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Filter Recovery Snapshots by Source Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # A set of filters by which to return Recovery Snapshots.
    member filters : AWS::Drs::DescribeRecoverySnapshotsRequestFilters, "filters"

    # The sorted ordering by which to return Recovery Snapshots.
    member order : (AWS::Drs::RecoverySnapshotsOrder | ::String), "order", converter: AWS::Drs::Converters::RecoverySnapshotsOrder

    # Maximum number of Recovery Snapshots to retrieve.
    member max_results : ::Int32, "maxResults"

    # The token of the next Recovery Snapshot to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A set of filters by which to return Recovery Snapshots.
  class DescribeRecoverySnapshotsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start date in a date range query.
    member from_date_time : ::String, "fromDateTime"

    # The end date in a date range query.
    member to_date_time : ::String, "toDateTime"

    define_shape_methods
  end

  class DescribeRecoverySnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of Recovery Snapshots.
    member items : ::Array(AWS::Drs::RecoverySnapshot), "items"

    # The token of the next Recovery Snapshot to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeReplicationConfigurationTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IDs of the Replication Configuration Templates to retrieve. An
    # empty list means all Replication Configuration Templates.
    member replication_configuration_template_i_ds : ::Array(::String), "replicationConfigurationTemplateIDs"

    # Maximum number of Replication Configuration Templates to retrieve.
    member max_results : ::Int32, "maxResults"

    # The token of the next Replication Configuration Template to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeReplicationConfigurationTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of Replication Configuration Templates.
    member items : ::Array(AWS::Drs::ReplicationConfigurationTemplate), "items"

    # The token of the next Replication Configuration Template to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeSourceNetworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A set of filters by which to return Source Networks.
    member filters : AWS::Drs::DescribeSourceNetworksRequestFilters, "filters"

    # Maximum number of Source Networks to retrieve.
    member max_results : ::Int32, "maxResults"

    # The token of the next Source Networks to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A set of filters by which to return Source Networks.
  class DescribeSourceNetworksRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of Source Network IDs that should be returned. An empty array
    # means all Source Networks.
    member source_network_i_ds : ::Array(::String), "sourceNetworkIDs"

    # Filter Source Networks by account ID containing the protected VPCs.
    member origin_account_id : ::String, "originAccountID"

    # Filter Source Networks by the region containing the protected VPCs.
    member origin_region : ::String, "originRegion"

    define_shape_methods
  end

  class DescribeSourceNetworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of Source Networks.
    member items : ::Array(AWS::Drs::SourceNetwork), "items"

    # The token of the next Source Networks to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeSourceServersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A set of filters by which to return Source Servers.
    member filters : AWS::Drs::DescribeSourceServersRequestFilters, "filters"

    # Maximum number of Source Servers to retrieve.
    member max_results : ::Int32, "maxResults"

    # The token of the next Source Server to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A set of filters by which to return Source Servers.
  class DescribeSourceServersRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of Source Servers IDs that should be returned. An empty array
    # means all Source Servers.
    member source_server_i_ds : ::Array(::String), "sourceServerIDs"

    # An ID that describes the hardware of the Source Server. This is either
    # an EC2 instance id, a VMware uuid or a mac address.
    member hardware_id : ::String, "hardwareId"

    # An array of staging account IDs that extended source servers belong
    # to. An empty array means all source servers will be shown.
    member staging_account_i_ds : ::Array(::String), "stagingAccountIDs"

    define_shape_methods
  end

  class DescribeSourceServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of Source Servers.
    member items : ::Array(AWS::Drs::SourceServer), "items"

    # The token of the next Source Server to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DisconnectRecoveryInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Recovery Instance to disconnect.
    member recovery_instance_id : ::String, "recoveryInstanceID", required: true

    define_shape_methods
  end

  class DisconnectSourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server to disconnect.
    member source_server_id : ::String, "sourceServerID", required: true

    define_shape_methods
  end

  # An object representing a data storage device on a server.
  class Disk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The disk or device name.
    member device_name : ::String, "deviceName"

    # The amount of storage on the disk in bytes.
    member bytes : ::Int64, "bytes", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::EC2InstanceState, EC2InstanceState,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {ShuttingDown, "SHUTTING-DOWN", ""},
    {Terminated, "TERMINATED", ""},
    {NotFound, "NOT_FOUND", ""},
  )

  # Error details for a failed operation.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    # **Required.**
    # The error code.
    member code : ::String, "code", required: true

    define_shape_methods
  end

  # Properties of resource related to a job event.
  module EventResourceData
    module Readers
      define_variant_readers(
        {as_source_network_data, Variants::SourceNetworkData, AWS::Drs::SourceNetworkData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Source Network properties.
      class SourceNetworkData
        getter value : AWS::Drs::SourceNetworkData

        def initialize(@value : AWS::Drs::SourceNetworkData)
        end

        include Readers
        override_variant_reader(as_source_network_data, AWS::Drs::SourceNetworkData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Drs::SourceNetworkData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SourceNetworkData | Unknown

    define_variant_factories(
      {source_network_data, SourceNetworkData, AWS::Drs::SourceNetworkData},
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
                 when "sourceNetworkData" then Variants::SourceNetworkData.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EventResourceData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EventResourceData",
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
              in Variants::SourceNetworkData then "sourceNetworkData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Drs::EventResourceData::Unknown"))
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
        pull.read_array { arr << ::AWS::Drs::EventResourceData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Drs::EventResourceData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Drs::EventResourceData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Drs::EventResourceData.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for a `SERVER` type execution step.
  class ExecutionServerStepConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of servers in this execution step.
    member servers : ::Array(AWS::Drs::RecoveryPlanExecutionServer), "servers", required: true

    define_shape_methods
  end

  class ExportSourceNetworkCfnTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Source Network ID to export its CloudFormation template to an S3
    # bucket.
    member source_network_id : ::String, "sourceNetworkID", required: true

    define_shape_methods
  end

  class ExportSourceNetworkCfnTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # S3 bucket URL where the Source Network CloudFormation template was
    # exported to.
    member s3_destination_url : ::String, "s3DestinationUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::ExtensionStatus, ExtensionStatus,
    {Extended, "EXTENDED", ""},
    {ExtensionError, "EXTENSION_ERROR", ""},
    {NotExtended, "NOT_EXTENDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::FailbackLaunchType, FailbackLaunchType,
    {Recovery, "RECOVERY", ""},
    {Drill, "DRILL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::FailbackReplicationError, FailbackReplicationError,
    {AgentNotSeen, "AGENT_NOT_SEEN", ""},
    {FailbackClientNotSeen, "FAILBACK_CLIENT_NOT_SEEN", ""},
    {NotConverging, "NOT_CONVERGING", ""},
    {UnstableNetwork, "UNSTABLE_NETWORK", ""},
    {FailedToEstablishRecoveryInstanceCommunication, "FAILED_TO_ESTABLISH_RECOVERY_INSTANCE_COMMUNICATION", ""},
    {FailedToDownloadReplicationSoftwareToFailbackClient, "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE_TO_FAILBACK_CLIENT", ""},
    {FailedToConfigureReplicationSoftware, "FAILED_TO_CONFIGURE_REPLICATION_SOFTWARE", ""},
    {FailedToPairAgentWithReplicationSoftware, "FAILED_TO_PAIR_AGENT_WITH_REPLICATION_SOFTWARE", ""},
    {FailedToEstablishAgentReplicatorSoftwareCommunication, "FAILED_TO_ESTABLISH_AGENT_REPLICATOR_SOFTWARE_COMMUNICATION", ""},
    {FailedGettingReplicationState, "FAILED_GETTING_REPLICATION_STATE", ""},
    {SnapshotsFailure, "SNAPSHOTS_FAILURE", ""},
    {FailedToCreateSecurityGroup, "FAILED_TO_CREATE_SECURITY_GROUP", ""},
    {FailedToLaunchReplicationServer, "FAILED_TO_LAUNCH_REPLICATION_SERVER", ""},
    {FailedToBootReplicationServer, "FAILED_TO_BOOT_REPLICATION_SERVER", ""},
    {FailedToAuthenticateWithService, "FAILED_TO_AUTHENTICATE_WITH_SERVICE", ""},
    {FailedToDownloadReplicationSoftware, "FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE", ""},
    {FailedToCreateStagingDisks, "FAILED_TO_CREATE_STAGING_DISKS", ""},
    {FailedToAttachStagingDisks, "FAILED_TO_ATTACH_STAGING_DISKS", ""},
    {FailedToPairReplicationServerWithAgent, "FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT", ""},
    {FailedToConnectAgentToReplicationServer, "FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER", ""},
    {FailedToStartDataTransfer, "FAILED_TO_START_DATA_TRANSFER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::FailbackState, FailbackState,
    {FailbackNotStarted, "FAILBACK_NOT_STARTED", ""},
    {FailbackInProgress, "FAILBACK_IN_PROGRESS", ""},
    {FailbackReadyForLaunch, "FAILBACK_READY_FOR_LAUNCH", ""},
    {FailbackCompleted, "FAILBACK_COMPLETED", ""},
    {FailbackError, "FAILBACK_ERROR", ""},
    {FailbackNotReadyForLaunch, "FAILBACK_NOT_READY_FOR_LAUNCH", ""},
    {FailbackLaunchStateNotAvailable, "FAILBACK_LAUNCH_STATE_NOT_AVAILABLE", ""},
  )

  class GetFailbackReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Recovery Instance whose failback replication
    # configuration should be returned.
    member recovery_instance_id : ::String, "recoveryInstanceID", required: true

    define_shape_methods
  end

  class GetFailbackReplicationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Recovery Instance.
    member recovery_instance_id : ::String, "recoveryInstanceID", required: true

    # The name of the Failback Replication Configuration.
    member name : ::String, "name"

    # Configure bandwidth throttling for the outbound data transfer rate of
    # the Recovery Instance in Mbps.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling", default: 0_i64

    # Whether to use Private IP for the failback replication of the Recovery
    # Instance.
    member use_private_ip : ::Bool, "usePrivateIP"

    # Which version of the Internet Protocol to use for replication of data.
    # (IPv4 or IPv6)
    member internet_protocol : (AWS::Drs::InternetProtocol | ::String), "internetProtocol", converter: AWS::Drs::Converters::InternetProtocol

    define_shape_methods
  end

  class GetLaunchConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server that we want to retrieve a Launch
    # Configuration for.
    member source_server_id : ::String, "sourceServerID", required: true

    define_shape_methods
  end

  class GetRecoveryPlanExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan execution.
    member recovery_plan_execution_arn : ::String, "recoveryPlanExecutionArn", required: true

    define_shape_methods
  end

  class GetRecoveryPlanExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Recovery Plan execution details.
    member recovery_plan_execution : AWS::Drs::RecoveryPlanExecution, "recoveryPlanExecution", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan_execution="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRecoveryPlanExecutionStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the execution step.
    member recovery_plan_execution_step_arn : ::String, "recoveryPlanExecutionStepArn", required: true

    define_shape_methods
  end

  class GetRecoveryPlanExecutionStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan_execution_step : AWS::Drs::RecoveryPlanExecutionStep, "recoveryPlanExecutionStep", required: true

    define_shape_methods
  end

  class GetRecoveryPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan to retrieve.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    define_shape_methods
  end

  class GetRecoveryPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan : AWS::Drs::RecoveryPlan, "recoveryPlan", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRecoveryPlanStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan step to retrieve.
    member recovery_plan_step_arn : ::String, "recoveryPlanStepArn", required: true

    define_shape_methods
  end

  class GetRecoveryPlanStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan_step : AWS::Drs::RecoveryPlanStep, "recoveryPlanStep", required: true

    define_shape_methods
  end

  class GetReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Serve for this Replication Configuration.r
    member source_server_id : ::String, "sourceServerID", required: true

    define_shape_methods
  end

  # Hints used to uniquely identify a machine.
  class IdentificationHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Fully Qualified Domain Name identification hint.
    member fqdn : ::String, "fqdn"

    # Hostname identification hint.
    member hostname : ::String, "hostname"

    # vCenter VM path identification hint.
    member vm_ware_uuid : ::String, "vmWareUuid"

    # AWS Instance ID identification hint.
    member aws_instance_id : ::String, "awsInstanceID"

    define_shape_methods
  end

  class InitializeServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class InitializeServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::InitiatedBy, InitiatedBy,
    {StartRecovery, "START_RECOVERY", ""},
    {StartDrill, "START_DRILL", ""},
    {Failback, "FAILBACK", ""},
    {Diagnostic, "DIAGNOSTIC", ""},
    {TerminateRecoveryInstances, "TERMINATE_RECOVERY_INSTANCES", ""},
    {TargetAccount, "TARGET_ACCOUNT", ""},
    {CreateNetworkRecovery, "CREATE_NETWORK_RECOVERY", ""},
    {UpdateNetworkRecovery, "UPDATE_NETWORK_RECOVERY", ""},
    {AssociateNetworkRecovery, "ASSOCIATE_NETWORK_RECOVERY", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds after which the request should be safe to retry.
    member retry_after_seconds : ::Int64, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::InternetProtocol, InternetProtocol,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
  )

  # A job is an asynchronous workflow.
  class Job
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Job.
    member job_id : ::String, "jobID", required: true

    # The ARN of a Job.
    member arn : ::String, "arn"

    # The type of the Job.
    member type_ : (AWS::Drs::JobType | ::String), "type", converter: AWS::Drs::Converters::JobType

    # A string representing who initiated the Job.
    member initiated_by : (AWS::Drs::InitiatedBy | ::String), "initiatedBy", converter: AWS::Drs::Converters::InitiatedBy

    # The date and time of when the Job was created.
    member creation_date_time : ::String, "creationDateTime"

    # The date and time of when the Job ended.
    member end_date_time : ::String, "endDateTime"

    # The status of the Job.
    member status : (AWS::Drs::JobStatus | ::String), "status", converter: AWS::Drs::Converters::JobStatus

    # A list of servers that the Job is acting upon.
    member participating_servers : ::Array(AWS::Drs::ParticipatingServer), "participatingServers"

    # A list of tags associated with the Job.
    member tags : ::Hash(::String, ::String), "tags"

    # A list of resources that the Job is acting upon.
    member participating_resources : ::Array(AWS::Drs::ParticipatingResource), "participatingResources"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", initiated_by="
      @initiated_by.inspect(io)
      io << ", creation_date_time="
      @creation_date_time.inspect(io)
      io << ", end_date_time="
      @end_date_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", participating_servers="
      @participating_servers.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", participating_resources="
      @participating_resources.inspect(io)
      io << ">"
    end
  end

  # A log outputted by a Job.
  class JobLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time the log was taken.
    member log_date_time : ::String, "logDateTime"

    # The event represents the type of a log.
    member event : (AWS::Drs::JobLogEvent | ::String), "event", converter: AWS::Drs::Converters::JobLogEvent

    # Metadata associated with a Job log.
    member event_data : AWS::Drs::JobLogEventData, "eventData"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::JobLogEvent, JobLogEvent,
    {JobStart, "JOB_START", ""},
    {ServerSkipped, "SERVER_SKIPPED", ""},
    {CleanupStart, "CLEANUP_START", ""},
    {CleanupEnd, "CLEANUP_END", ""},
    {CleanupFail, "CLEANUP_FAIL", ""},
    {SnapshotStart, "SNAPSHOT_START", ""},
    {SnapshotEnd, "SNAPSHOT_END", ""},
    {SnapshotFail, "SNAPSHOT_FAIL", ""},
    {UsingPreviousSnapshot, "USING_PREVIOUS_SNAPSHOT", ""},
    {UsingPreviousSnapshotFailed, "USING_PREVIOUS_SNAPSHOT_FAILED", ""},
    {ConversionStart, "CONVERSION_START", ""},
    {ConversionEnd, "CONVERSION_END", ""},
    {ConversionFail, "CONVERSION_FAIL", ""},
    {LaunchStart, "LAUNCH_START", ""},
    {LaunchFailed, "LAUNCH_FAILED", ""},
    {JobCancel, "JOB_CANCEL", ""},
    {JobEnd, "JOB_END", ""},
    {DeployNetworkConfigurationStart, "DEPLOY_NETWORK_CONFIGURATION_START", ""},
    {DeployNetworkConfigurationEnd, "DEPLOY_NETWORK_CONFIGURATION_END", ""},
    {DeployNetworkConfigurationFailed, "DEPLOY_NETWORK_CONFIGURATION_FAILED", ""},
    {UpdateNetworkConfigurationStart, "UPDATE_NETWORK_CONFIGURATION_START", ""},
    {UpdateNetworkConfigurationEnd, "UPDATE_NETWORK_CONFIGURATION_END", ""},
    {UpdateNetworkConfigurationFailed, "UPDATE_NETWORK_CONFIGURATION_FAILED", ""},
    {UpdateLaunchTemplateStart, "UPDATE_LAUNCH_TEMPLATE_START", ""},
    {UpdateLaunchTemplateEnd, "UPDATE_LAUNCH_TEMPLATE_END", ""},
    {UpdateLaunchTemplateFailed, "UPDATE_LAUNCH_TEMPLATE_FAILED", ""},
    {NetworkRecoveryFail, "NETWORK_RECOVERY_FAIL", ""},
  )

  # Metadata associated with a Job log.
  class JobLogEventData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a Source Server.
    member source_server_id : ::String, "sourceServerID"

    # The ID of a conversion server.
    member conversion_server_id : ::String, "conversionServerID"

    # The ID of a Recovery Instance.
    member target_instance_id : ::String, "targetInstanceID"

    # A string representing a job error.
    member raw_error : ::String, "rawError"

    # Properties of a conversion job
    member conversion_properties : AWS::Drs::ConversionProperties, "conversionProperties"

    # Properties of resource related to a job event.
    member event_resource_data : AWS::Drs::EventResourceData::Type, "eventResourceData", converter: AWS::Drs::EventResourceData

    # Retries for this operation.
    member attempt_count : ::Int64, "attemptCount", default: 0_i64

    # The maximum number of retries that will be attempted if this operation
    # failed.
    member max_attempts_count : ::Int64, "maxAttemptsCount", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::JobStatus, JobStatus,
    {Pending, "PENDING", ""},
    {Started, "STARTED", ""},
    {Completed, "COMPLETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::JobType, JobType,
    {Launch, "LAUNCH", ""},
    {Terminate, "TERMINATE", ""},
    {CreateConvertedSnapshot, "CREATE_CONVERTED_SNAPSHOT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::LastLaunchResult, LastLaunchResult,
    {NotStarted, "NOT_STARTED", ""},
    {Pending, "PENDING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::LastLaunchType, LastLaunchType,
    {Recovery, "RECOVERY", ""},
    {Drill, "DRILL", ""},
  )

  # Launch action.
  class LaunchAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member action_id : ::String, "actionId"

    # Launch action code.
    member action_code : ::String, "actionCode"

    # Launch action type.
    member type_ : (AWS::Drs::LaunchActionType | ::String), "type", converter: AWS::Drs::Converters::LaunchActionType

    member name : ::String, "name"

    # Whether the launch action is active.
    member active : ::Bool, "active"

    member order : ::Int32, "order"

    member action_version : ::String, "actionVersion"

    # Whether the launch will not be marked as failed if this action fails.
    member optional : ::Bool, "optional"

    member parameters : ::Hash(::String, AWS::Drs::LaunchActionParameter), "parameters"

    member description : ::String, "description"

    member category : (AWS::Drs::LaunchActionCategory | ::String), "category", converter: AWS::Drs::Converters::LaunchActionCategory

    define_shape_methods
  end

  # Launch action category.
  ::AWS::Core.define_aws_enum(::AWS::Drs::LaunchActionCategory, LaunchActionCategory,
    {Monitoring, "MONITORING", ""},
    {Validation, "VALIDATION", ""},
    {Configuration, "CONFIGURATION", ""},
    {Security, "SECURITY", ""},
    {Other, "OTHER", ""},
  )

  # Launch action parameter.
  class LaunchActionParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Value.
    member value : ::String, "value"

    # Type.
    member type_ : (AWS::Drs::LaunchActionParameterType | ::String), "type", converter: AWS::Drs::Converters::LaunchActionParameterType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::LaunchActionParameterType, LaunchActionParameterType,
    {SsmStore, "SSM_STORE", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  # Launch action run.
  class LaunchActionRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Action.
    member action : AWS::Drs::LaunchAction, "action"

    # Run Id.
    member run_id : ::String, "runId"

    # Run status.
    member status : (AWS::Drs::LaunchActionRunStatus | ::String), "status", converter: AWS::Drs::Converters::LaunchActionRunStatus

    # Failure reason.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::LaunchActionRunStatus, LaunchActionRunStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::LaunchActionType, LaunchActionType,
    {SsmAutomation, "SSM_AUTOMATION", ""},
    {SsmCommand, "SSM_COMMAND", ""},
  )

  # Resource launch actions filter.
  class LaunchActionsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Launch actions Ids.
    member action_ids : ::Array(::String), "actionIds"

    define_shape_methods
  end

  # Launch actions status.
  class LaunchActionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Time where the AWS Systems Manager was detected as running on the
    # launched instance.
    member ssm_agent_discovery_datetime : ::String, "ssmAgentDiscoveryDatetime"

    # List of post launch action status.
    member runs : ::Array(AWS::Drs::LaunchActionRun), "runs"

    define_shape_methods
  end

  class LaunchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Source Server for this launch configuration.
    member source_server_id : ::String, "sourceServerID"

    # The name of the launch configuration.
    member name : ::String, "name"

    # The EC2 launch template ID of this launch configuration.
    member ec2_launch_template_id : ::String, "ec2LaunchTemplateID"

    # The state of the Recovery Instance in EC2 after the recovery
    # operation.
    member launch_disposition : (AWS::Drs::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Drs::Converters::LaunchDisposition

    # Whether Elastic Disaster Recovery should try to automatically choose
    # the instance type that best matches the OS, CPU, and RAM of your
    # Source Server.
    member target_instance_type_right_sizing_method : (AWS::Drs::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Drs::Converters::TargetInstanceTypeRightSizingMethod

    # Whether we should copy the Private IP of the Source Server to the
    # Recovery Instance.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Whether we want to copy the tags of the Source Server to the EC2
    # machine of the Recovery Instance.
    member copy_tags : ::Bool, "copyTags"

    # The licensing configuration to be used for this launch configuration.
    member licensing : AWS::Drs::Licensing, "licensing"

    # Whether we want to activate post-launch actions for the Source Server.
    member post_launch_enabled : ::Bool, "postLaunchEnabled"

    # Launch into existing instance properties.
    member launch_into_instance_properties : AWS::Drs::LaunchIntoInstanceProperties, "launchIntoInstanceProperties"

    # Recovery mode.
    member recovery_mode : (AWS::Drs::RecoveryMode | ::String), "recoveryMode", converter: AWS::Drs::Converters::RecoveryMode

    define_shape_methods
  end

  # Account level Launch Configuration Template.
  class LaunchConfigurationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the Launch Configuration Template.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID"

    # ARN of the Launch Configuration Template.
    member arn : ::String, "arn"

    # Tags of the Launch Configuration Template.
    member tags : ::Hash(::String, ::String), "tags"

    # Launch disposition.
    member launch_disposition : (AWS::Drs::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Drs::Converters::LaunchDisposition

    # Target instance type right-sizing method.
    member target_instance_type_right_sizing_method : (AWS::Drs::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Drs::Converters::TargetInstanceTypeRightSizingMethod

    # Copy private IP.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Copy tags.
    member copy_tags : ::Bool, "copyTags"

    # Licensing.
    member licensing : AWS::Drs::Licensing, "licensing"

    # S3 bucket ARN to export Source Network templates.
    member export_bucket_arn : ::String, "exportBucketArn"

    # Post-launch actions activated.
    member post_launch_enabled : ::Bool, "postLaunchEnabled"

    # DRS will set the 'launch into instance ID' of any source server when
    # performing a drill, recovery or failback to the previous region or
    # availability zone, using the instance ID of the source instance.
    member launch_into_source_instance : ::Bool, "launchIntoSourceInstance"

    # Recovery mode.
    member recovery_mode : (AWS::Drs::RecoveryMode | ::String), "recoveryMode", converter: AWS::Drs::Converters::RecoveryMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " launch_configuration_template_id="
      @launch_configuration_template_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", launch_disposition="
      @launch_disposition.inspect(io)
      io << ", target_instance_type_right_sizing_method="
      @target_instance_type_right_sizing_method.inspect(io)
      io << ", copy_private_ip="
      @copy_private_ip.inspect(io)
      io << ", copy_tags="
      @copy_tags.inspect(io)
      io << ", licensing="
      @licensing.inspect(io)
      io << ", export_bucket_arn="
      @export_bucket_arn.inspect(io)
      io << ", post_launch_enabled="
      @post_launch_enabled.inspect(io)
      io << ", launch_into_source_instance="
      @launch_into_source_instance.inspect(io)
      io << ", recovery_mode="
      @recovery_mode.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::LaunchDisposition, LaunchDisposition,
    {Stopped, "STOPPED", ""},
    {Started, "STARTED", ""},
  )

  # Launch into existing instance.
  class LaunchIntoInstanceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optionally holds EC2 instance ID of an instance to launch into,
    # instead of launching a new instance during drill, recovery or
    # failback.
    member launch_into_ec2_instance_id : ::String, "launchIntoEC2InstanceID"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::LaunchStatus, LaunchStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Launched, "LAUNCHED", ""},
    {Failed, "FAILED", ""},
    {Terminated, "TERMINATED", ""},
  )

  # Configuration of a machine's license.
  class Licensing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to enable "Bring your own license" or not.
    member os_byol : ::Bool, "osByol"

    define_shape_methods
  end

  # An object representing the Source Server Lifecycle.
  class LifeCycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time of when the Source Server was added to the service.
    member added_to_service_date_time : ::String, "addedToServiceDateTime"

    # The date and time of the first byte that was replicated from the
    # Source Server.
    member first_byte_date_time : ::String, "firstByteDateTime"

    # The amount of time that the Source Server has been replicating for.
    member elapsed_replication_duration : ::String, "elapsedReplicationDuration"

    # The date and time this Source Server was last seen by the service.
    member last_seen_by_service_date_time : ::String, "lastSeenByServiceDateTime"

    # An object containing information regarding the last launch of the
    # Source Server.
    member last_launch : AWS::Drs::LifeCycleLastLaunch, "lastLaunch"

    define_shape_methods
  end

  # An object containing information regarding the last launch of a Source
  # Server.
  class LifeCycleLastLaunch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing information regarding the initiation of the last
    # launch of a Source Server.
    member initiated : AWS::Drs::LifeCycleLastLaunchInitiated, "initiated"

    # Status of Source Server's last launch.
    member status : (AWS::Drs::LaunchStatus | ::String), "status", converter: AWS::Drs::Converters::LaunchStatus

    define_shape_methods
  end

  # An object containing information regarding the initiation of the last
  # launch of a Source Server.
  class LifeCycleLastLaunchInitiated
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time the last Source Server launch was initiated.
    member api_call_date_time : ::String, "apiCallDateTime"

    # The ID of the Job that was used to last launch the Source Server.
    member job_id : ::String, "jobID"

    # The Job type that was used to last launch the Source Server.
    member type_ : (AWS::Drs::LastLaunchType | ::String), "type", converter: AWS::Drs::Converters::LastLaunchType

    define_shape_methods
  end

  class ListExtensibleSourceServersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the staging Account to retrieve extensible source servers
    # from.
    member staging_account_id : ::String, "stagingAccountID", required: true

    # The maximum number of extensible source servers to retrieve.
    member max_results : ::Int32, "maxResults"

    # The token of the next extensible source server to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExtensibleSourceServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of source servers on a staging Account that are extensible.
    member items : ::Array(AWS::Drs::StagingSourceServer), "items"

    # The token of the next extensible source server to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListLaunchActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_id : ::String, "resourceId", required: true

    # Filters to apply when listing resource launch actions.
    member filters : AWS::Drs::LaunchActionsRequestFilters, "filters"

    # Maximum amount of items to return when listing resource launch
    # actions.
    member max_results : ::Int32, "maxResults"

    # Next token to use when listing resource launch actions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLaunchActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of resource launch actions.
    member items : ::Array(AWS::Drs::LaunchAction), "items"

    # Next token returned when listing resource launch actions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing Recovery Plan execution steps.
  class ListRecoveryPlanExecutionStepsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by execution step status.
    member status : (AWS::Drs::RecoveryPlanExecutionStepStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanExecutionStepStatus

    define_shape_methods
  end

  class ListRecoveryPlanExecutionStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan execution.
    member recovery_plan_execution_arn : ::String, "recoveryPlanExecutionArn", required: true

    # Filters for listing execution steps.
    member filter : AWS::Drs::ListRecoveryPlanExecutionStepsFilter, "filter"

    # Maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecoveryPlanExecutionStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of execution steps.
    member recovery_plan_execution_steps : ::Array(AWS::Drs::RecoveryPlanExecutionStepSummary), "recoveryPlanExecutionSteps", required: true

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecoveryPlanExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter executions by Recovery Plan ARN.
    member recovery_plan_arn : ::String, "recoveryPlanArn"

    # Filter executions by status.
    member status : (AWS::Drs::RecoveryPlanExecutionStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanExecutionStatus

    # Maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecoveryPlanExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Recovery Plan executions.
    member recovery_plan_executions : ::Array(AWS::Drs::RecoveryPlanExecutionSummary), "recoveryPlanExecutions", required: true

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecoveryPlanStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    # Maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecoveryPlanStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Recovery Plan steps.
    member recovery_plan_steps : ::Array(AWS::Drs::RecoveryPlanStep), "recoveryPlanSteps", required: true

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecoveryPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecoveryPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Recovery Plans.
    member recovery_plans : ::Array(AWS::Drs::RecoveryPlanSummary), "recoveryPlans", required: true

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStagingAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of staging Accounts to retrieve.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token of the next staging Account to retrieve.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListStagingAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of staging AWS Accounts.
    member accounts : ::Array(AWS::Drs::Account), "accounts"

    # The token of the next staging Account to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource whose tags should be returned.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags of the requested resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::MultiAzEnabledType, MultiAzEnabledType,
    {MultiAzEnabledVolume, "MULTI_AZ_ENABLED_VOLUME", ""},
  )

  # Network interface.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MAC address of the network interface.
    member mac_address : ::String, "macAddress"

    # Network interface IPs.
    member ips : ::Array(::String), "ips"

    # Whether this is the primary network interface.
    member is_primary : ::Bool, "isPrimary"

    define_shape_methods
  end

  # Operating System.
  class OS
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The long name of the Operating System.
    member full_string : ::String, "fullString"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::OriginEnvironment, OriginEnvironment,
    {OnPremises, "ON_PREMISES", ""},
    {Aws, "AWS", ""},
  )

  # A rule in the Point in Time (PIT) policy representing when to take
  # snapshots and how long to retain them for.
  class PITPolicyRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The units used to measure the interval and retentionDuration.
    member units : (AWS::Drs::PITPolicyRuleUnits | ::String), "units", converter: AWS::Drs::Converters::PITPolicyRuleUnits, required: true

    # **Required.**
    # How often, in the chosen units, a snapshot should be taken.
    member interval : ::Int32, "interval", required: true

    # **Required.**
    # The duration to retain a snapshot for, in the chosen units.
    member retention_duration : ::Int32, "retentionDuration", required: true

    # The ID of the rule.
    member rule_id : ::Int64, "ruleID", default: 0_i64

    # Whether this rule is enabled or not.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::PITPolicyRuleUnits, PITPolicyRuleUnits,
    {Minute, "MINUTE", ""},
    {Hour, "HOUR", ""},
    {Day, "DAY", ""},
  )

  # Represents a resource participating in an asynchronous Job.
  class ParticipatingResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a participating resource.
    member participating_resource_id : AWS::Drs::ParticipatingResourceID::Type, "participatingResourceID", converter: AWS::Drs::ParticipatingResourceID

    # The launch status of a participating resource.
    member launch_status : (AWS::Drs::LaunchStatus | ::String), "launchStatus", converter: AWS::Drs::Converters::LaunchStatus

    define_shape_methods
  end

  # ID of a resource participating in an asynchronous Job.
  module ParticipatingResourceID
    module Readers
      define_variant_readers(
        {as_source_network_id, Variants::SourceNetworkID, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Source Network ID.
      class SourceNetworkID
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_source_network_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SourceNetworkID | Unknown

    define_variant_factories(
      {source_network_id, SourceNetworkID, ::String},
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
                 when "sourceNetworkID" then Variants::SourceNetworkID.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ParticipatingResourceID",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ParticipatingResourceID",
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
              in Variants::SourceNetworkID then "sourceNetworkID"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Drs::ParticipatingResourceID::Unknown"))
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
        pull.read_array { arr << ::AWS::Drs::ParticipatingResourceID.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Drs::ParticipatingResourceID.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Drs::ParticipatingResourceID.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Drs::ParticipatingResourceID.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a server participating in an asynchronous Job.
  class ParticipatingServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Source Server ID of a participating server.
    member source_server_id : ::String, "sourceServerID"

    # The Recovery Instance ID of a participating server.
    member recovery_instance_id : ::String, "recoveryInstanceID"

    # The launch status of a participating server.
    member launch_status : (AWS::Drs::LaunchStatus | ::String), "launchStatus", converter: AWS::Drs::Converters::LaunchStatus

    # The post-launch action runs of a participating server.
    member launch_actions_status : AWS::Drs::LaunchActionsStatus, "launchActionsStatus"

    define_shape_methods
  end

  # Properties of a product code associated with a volume.
  class ProductCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Id of a product code associated with a volume.
    member product_code_id : ::String, "productCodeId"

    # Mode of a product code associated with a volume.
    member product_code_mode : (AWS::Drs::ProductCodeMode | ::String), "productCodeMode", converter: AWS::Drs::Converters::ProductCodeMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::ProductCodeMode, ProductCodeMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class PutLaunchActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # Launch action code.
    member action_code : ::String, "actionCode", required: true

    # **Required.**
    member order : ::Int32, "order", required: true

    # **Required.**
    member action_id : ::String, "actionId", required: true

    # **Required.**
    # Whether the launch will not be marked as failed if this action fails.
    member optional : ::Bool, "optional", required: true

    # **Required.**
    # Whether the launch action is active.
    member active : ::Bool, "active", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member action_version : ::String, "actionVersion", required: true

    # **Required.**
    member category : (AWS::Drs::LaunchActionCategory | ::String), "category", converter: AWS::Drs::Converters::LaunchActionCategory, required: true

    member parameters : ::Hash(::String, AWS::Drs::LaunchActionParameter), "parameters"

    # **Required.**
    member description : ::String, "description", required: true

    define_shape_methods
  end

  class PutLaunchActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_id : ::String, "resourceId"

    member action_id : ::String, "actionId"

    # Launch action code.
    member action_code : ::String, "actionCode"

    # Launch action type.
    member type_ : (AWS::Drs::LaunchActionType | ::String), "type", converter: AWS::Drs::Converters::LaunchActionType

    member name : ::String, "name"

    # Whether the launch action is active.
    member active : ::Bool, "active"

    member order : ::Int32, "order"

    member action_version : ::String, "actionVersion"

    # Whether the launch will not be marked as failed if this action fails.
    member optional : ::Bool, "optional"

    member parameters : ::Hash(::String, AWS::Drs::LaunchActionParameter), "parameters"

    member description : ::String, "description"

    member category : (AWS::Drs::LaunchActionCategory | ::String), "category", converter: AWS::Drs::Converters::LaunchActionCategory

    define_shape_methods
  end

  # A Recovery Instance is a replica of a Source Server running on EC2.
  class RecoveryInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EC2 instance ID of the Recovery Instance.
    member ec2_instance_id : ::String, "ec2InstanceID"

    # The state of the EC2 instance for this Recovery Instance.
    member ec2_instance_state : (AWS::Drs::EC2InstanceState | ::String), "ec2InstanceState", converter: AWS::Drs::Converters::EC2InstanceState

    # The ID of the Job that created the Recovery Instance.
    member job_id : ::String, "jobID"

    # The ID of the Recovery Instance.
    member recovery_instance_id : ::String, "recoveryInstanceID"

    # The Source Server ID that this Recovery Instance is associated with.
    member source_server_id : ::String, "sourceServerID"

    # The ARN of the Recovery Instance.
    member arn : ::String, "arn"

    # An array of tags that are associated with the Recovery Instance.
    member tags : ::Hash(::String, ::String), "tags"

    # An object representing failback related information of the Recovery
    # Instance.
    member failback : AWS::Drs::RecoveryInstanceFailback, "failback"

    # The Data Replication Info of the Recovery Instance.
    member data_replication_info : AWS::Drs::RecoveryInstanceDataReplicationInfo, "dataReplicationInfo"

    # Properties of the Recovery Instance machine.
    member recovery_instance_properties : AWS::Drs::RecoveryInstanceProperties, "recoveryInstanceProperties"

    # The date and time of the Point in Time (PIT) snapshot that this
    # Recovery Instance was launched from.
    member point_in_time_snapshot_date_time : ::String, "pointInTimeSnapshotDateTime"

    # Whether this Recovery Instance was created for a drill or for an
    # actual Recovery event.
    member is_drill : ::Bool, "isDrill"

    # Environment (On Premises / AWS) of the instance that the recovery
    # instance originated from.
    member origin_environment : (AWS::Drs::OriginEnvironment | ::String), "originEnvironment", converter: AWS::Drs::Converters::OriginEnvironment

    # AWS availability zone associated with the recovery instance.
    member origin_availability_zone : ::String, "originAvailabilityZone"

    # The version of the DRS agent installed on the recovery instance
    member agent_version : ::String, "agentVersion"

    # The ARN of the source Outpost
    member source_outpost_arn : ::String, "sourceOutpostArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ec2_instance_id="
      @ec2_instance_id.inspect(io)
      io << ", ec2_instance_state="
      @ec2_instance_state.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", recovery_instance_id="
      @recovery_instance_id.inspect(io)
      io << ", source_server_id="
      @source_server_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", failback="
      @failback.inspect(io)
      io << ", data_replication_info="
      @data_replication_info.inspect(io)
      io << ", recovery_instance_properties="
      @recovery_instance_properties.inspect(io)
      io << ", point_in_time_snapshot_date_time="
      @point_in_time_snapshot_date_time.inspect(io)
      io << ", is_drill="
      @is_drill.inspect(io)
      io << ", origin_environment="
      @origin_environment.inspect(io)
      io << ", origin_availability_zone="
      @origin_availability_zone.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", source_outpost_arn="
      @source_outpost_arn.inspect(io)
      io << ">"
    end
  end

  # Error in data replication.
  class RecoveryInstanceDataReplicationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error in data replication.
    member error : (AWS::Drs::FailbackReplicationError | ::String), "error", converter: AWS::Drs::Converters::FailbackReplicationError

    # Error in data replication.
    member raw_error : ::String, "rawError"

    define_shape_methods
  end

  # Information about Data Replication
  class RecoveryInstanceDataReplicationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Data replication lag duration.
    member lag_duration : ::String, "lagDuration"

    # An estimate of when the data replication will be completed.
    member eta_date_time : ::String, "etaDateTime"

    # The disks that should be replicated.
    member replicated_disks : ::Array(AWS::Drs::RecoveryInstanceDataReplicationInfoReplicatedDisk), "replicatedDisks"

    # The state of the data replication.
    member data_replication_state : (AWS::Drs::RecoveryInstanceDataReplicationState | ::String), "dataReplicationState", converter: AWS::Drs::Converters::RecoveryInstanceDataReplicationState

    # Information about whether the data replication has been initiated.
    member data_replication_initiation : AWS::Drs::RecoveryInstanceDataReplicationInitiation, "dataReplicationInitiation"

    # Information about Data Replication
    member data_replication_error : AWS::Drs::RecoveryInstanceDataReplicationError, "dataReplicationError"

    # AWS Availability zone into which data is being replicated.
    member staging_availability_zone : ::String, "stagingAvailabilityZone"

    # The ARN of the staging Outpost
    member staging_outpost_arn : ::String, "stagingOutpostArn"

    define_shape_methods
  end

  # A disk that should be replicated.
  class RecoveryInstanceDataReplicationInfoReplicatedDisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the device.
    member device_name : ::String, "deviceName"

    # The total amount of data to be replicated in bytes.
    member total_storage_bytes : ::Int64, "totalStorageBytes", default: 0_i64

    # The amount of data replicated so far in bytes.
    member replicated_storage_bytes : ::Int64, "replicatedStorageBytes", default: 0_i64

    # The amount of data to be rescanned in bytes.
    member rescanned_storage_bytes : ::Int64, "rescannedStorageBytes", default: 0_i64

    # The size of the replication backlog in bytes.
    member backlogged_storage_bytes : ::Int64, "backloggedStorageBytes", default: 0_i64

    define_shape_methods
  end

  # Data replication initiation.
  class RecoveryInstanceDataReplicationInitiation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time of the current attempt to initiate data replication.
    member start_date_time : ::String, "startDateTime"

    # The steps of the current attempt to initiate data replication.
    member steps : ::Array(AWS::Drs::RecoveryInstanceDataReplicationInitiationStep), "steps"

    define_shape_methods
  end

  # Data replication initiation step.
  class RecoveryInstanceDataReplicationInitiationStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step.
    member name : (AWS::Drs::RecoveryInstanceDataReplicationInitiationStepName | ::String), "name", converter: AWS::Drs::Converters::RecoveryInstanceDataReplicationInitiationStepName

    # The status of the step.
    member status : (AWS::Drs::RecoveryInstanceDataReplicationInitiationStepStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryInstanceDataReplicationInitiationStepStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryInstanceDataReplicationInitiationStepName, RecoveryInstanceDataReplicationInitiationStepName,
    {LinkFailbackClientWithRecoveryInstance, "LINK_FAILBACK_CLIENT_WITH_RECOVERY_INSTANCE", ""},
    {CompleteVolumeMapping, "COMPLETE_VOLUME_MAPPING", ""},
    {EstablishRecoveryInstanceCommunication, "ESTABLISH_RECOVERY_INSTANCE_COMMUNICATION", ""},
    {DownloadReplicationSoftwareToFailbackClient, "DOWNLOAD_REPLICATION_SOFTWARE_TO_FAILBACK_CLIENT", ""},
    {ConfigureReplicationSoftware, "CONFIGURE_REPLICATION_SOFTWARE", ""},
    {PairAgentWithReplicationSoftware, "PAIR_AGENT_WITH_REPLICATION_SOFTWARE", ""},
    {EstablishAgentReplicatorSoftwareCommunication, "ESTABLISH_AGENT_REPLICATOR_SOFTWARE_COMMUNICATION", ""},
    {Wait, "WAIT", ""},
    {CreateSecurityGroup, "CREATE_SECURITY_GROUP", ""},
    {LaunchReplicationServer, "LAUNCH_REPLICATION_SERVER", ""},
    {BootReplicationServer, "BOOT_REPLICATION_SERVER", ""},
    {AuthenticateWithService, "AUTHENTICATE_WITH_SERVICE", ""},
    {DownloadReplicationSoftware, "DOWNLOAD_REPLICATION_SOFTWARE", ""},
    {CreateStagingDisks, "CREATE_STAGING_DISKS", ""},
    {AttachStagingDisks, "ATTACH_STAGING_DISKS", ""},
    {PairReplicationServerWithAgent, "PAIR_REPLICATION_SERVER_WITH_AGENT", ""},
    {ConnectAgentToReplicationServer, "CONNECT_AGENT_TO_REPLICATION_SERVER", ""},
    {StartDataTransfer, "START_DATA_TRANSFER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryInstanceDataReplicationInitiationStepStatus, RecoveryInstanceDataReplicationInitiationStepStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryInstanceDataReplicationState, RecoveryInstanceDataReplicationState,
    {Stopped, "STOPPED", ""},
    {Initiating, "INITIATING", ""},
    {InitialSync, "INITIAL_SYNC", ""},
    {Backlog, "BACKLOG", ""},
    {CreatingSnapshot, "CREATING_SNAPSHOT", ""},
    {Continuous, "CONTINUOUS", ""},
    {Paused, "PAUSED", ""},
    {Rescan, "RESCAN", ""},
    {Stalled, "STALLED", ""},
    {Disconnected, "DISCONNECTED", ""},
    {ReplicationStateNotAvailable, "REPLICATION_STATE_NOT_AVAILABLE", ""},
    {NotStarted, "NOT_STARTED", ""},
  )

  # An object representing a block storage device on the Recovery Instance.
  class RecoveryInstanceDisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The internal device name of this disk. This is the name that is
    # visible on the machine itself and not from the EC2 console.
    member internal_device_name : ::String, "internalDeviceName"

    # The amount of storage on the disk in bytes.
    member bytes : ::Int64, "bytes", default: 0_i64

    # The EBS Volume ID of this disk.
    member ebs_volume_id : ::String, "ebsVolumeID"

    define_shape_methods
  end

  # An object representing failback related information of the Recovery
  # Instance.
  class RecoveryInstanceFailback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the failback client that this Recovery Instance is
    # associated with.
    member failback_client_id : ::String, "failbackClientID"

    # The Job ID of the last failback log for this Recovery Instance.
    member failback_job_id : ::String, "failbackJobID"

    # The date and time that the failback initiation started.
    member failback_initiation_time : ::String, "failbackInitiationTime"

    # The state of the failback process that this Recovery Instance is in.
    member state : (AWS::Drs::FailbackState | ::String), "state", converter: AWS::Drs::Converters::FailbackState

    # The date and time the agent on the Recovery Instance was last seen by
    # the service.
    member agent_last_seen_by_service_date_time : ::String, "agentLastSeenByServiceDateTime"

    # The date and time that the failback client was last seen by the
    # service.
    member failback_client_last_seen_by_service_date_time : ::String, "failbackClientLastSeenByServiceDateTime"

    # Whether we are failing back to the original Source Server for this
    # Recovery Instance.
    member failback_to_original_server : ::Bool, "failbackToOriginalServer"

    # The date and time of the first byte that was replicated from the
    # Recovery Instance.
    member first_byte_date_time : ::String, "firstByteDateTime"

    # The amount of time that the Recovery Instance has been replicating
    # for.
    member elapsed_replication_duration : ::String, "elapsedReplicationDuration"

    # The launch type (Recovery / Drill) of the last launch for the failback
    # replication of this recovery instance.
    member failback_launch_type : (AWS::Drs::FailbackLaunchType | ::String), "failbackLaunchType", converter: AWS::Drs::Converters::FailbackLaunchType

    define_shape_methods
  end

  # Properties of the Recovery Instance machine.
  class RecoveryInstanceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time the Recovery Instance properties were last updated
    # on.
    member last_updated_date_time : ::String, "lastUpdatedDateTime"

    # Hints used to uniquely identify a machine.
    member identification_hints : AWS::Drs::IdentificationHints, "identificationHints"

    # An array of network interfaces.
    member network_interfaces : ::Array(AWS::Drs::NetworkInterface), "networkInterfaces"

    # An array of disks.
    member disks : ::Array(AWS::Drs::RecoveryInstanceDisk), "disks"

    # An array of CPUs.
    member cpus : ::Array(AWS::Drs::CPU), "cpus"

    # The amount of RAM in bytes.
    member ram_bytes : ::Int64, "ramBytes", default: 0_i64

    # Operating system.
    member os : AWS::Drs::OS, "os"

    define_shape_methods
  end

  # An object representing the Source Network recovery Lifecycle.
  class RecoveryLifeCycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time the last Source Network recovery was initiated.
    member api_call_date_time : ::Time, "apiCallDateTime", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the Job that was used to last recover the Source Network.
    member job_id : ::String, "jobID"

    # The status of the last recovery status of this Source Network.
    member last_recovery_result : (AWS::Drs::RecoveryResult | ::String), "lastRecoveryResult", converter: AWS::Drs::Converters::RecoveryResult

    define_shape_methods
  end

  # Recovery mode to use during launch. `FAST` skips conversion to reduce
  # recovery time. `OPTIMAL` runs full conversion for maximum compatibility.
  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryMode, RecoveryMode,
    {Fast, "FAST", ""},
    {Optimal, "OPTIMAL", ""},
  )

  # A Recovery Plan resource.
  class RecoveryPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Recovery Plan.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the Recovery Plan.
    member status : (AWS::Drs::RecoveryPlanStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanStatus, required: true

    # **Required.**
    # The timestamp when the Recovery Plan was created.
    member created_at : ::String, "createdAt", required: true

    # **Required.**
    # The timestamp when the Recovery Plan was last updated.
    member updated_at : ::String, "updatedAt", required: true

    member description : ::String, "description"

    # The tags associated with the Recovery Plan.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan_arn="
      @recovery_plan_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A Recovery Plan execution.
  class RecoveryPlanExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Recovery Plan execution.
    member recovery_plan_execution_arn : ::String, "recoveryPlanExecutionArn", required: true

    # **Required.**
    # The ARN of the Recovery Plan being executed.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    # **Required.**
    # The execution mode.
    member mode : (AWS::Drs::RecoveryPlanExecutionMode | ::String), "mode", converter: AWS::Drs::Converters::RecoveryPlanExecutionMode, required: true

    # **Required.**
    # The execution status.
    member status : (AWS::Drs::RecoveryPlanExecutionStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanExecutionStatus, required: true

    # **Required.**
    # The timestamp when the execution started.
    member started_at : ::String, "startedAt", required: true

    # The timestamp when the execution completed.
    member completed_at : ::String, "completedAt"

    # Error details if the execution failed.
    member error_detail : AWS::Drs::ErrorDetail, "errorDetail"

    # The tags associated with the Recovery Plan execution.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan_execution_arn="
      @recovery_plan_execution_arn.inspect(io)
      io << ", recovery_plan_arn="
      @recovery_plan_arn.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", completed_at="
      @completed_at.inspect(io)
      io << ", error_detail="
      @error_detail.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Execution mode. `DRILL` for testing, `RECOVERY` for actual disaster
  # recovery.
  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryPlanExecutionMode, RecoveryPlanExecutionMode,
    {Drill, "DRILL", ""},
    {Recovery, "RECOVERY", ""},
  )

  # A server within a recovery plan execution step, enriched with execution
  # state.
  class RecoveryPlanExecutionServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the source server.
    member server_arn : ::String, "serverArn", required: true

    # Defaults to CRITICAL if not specified.
    member impact_level : (AWS::Drs::RecoveryPlanServerImpactLevel | ::String), "impactLevel", converter: AWS::Drs::Converters::RecoveryPlanServerImpactLevel

    # The DRS recovery job ID. Populated when recovery is initiated for this
    # server.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  # A source server with a specific recovery snapshot for plan execution.
  class RecoveryPlanExecutionSourceServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source server.
    member source_server_id : ::String, "sourceServerID", required: true

    # **Required.**
    # The ID of the recovery snapshot to use.
    member recovery_snapshot_id : ::String, "recoverySnapshotID", required: true

    define_shape_methods
  end

  # The status of a Recovery Plan execution.
  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryPlanExecutionStatus, RecoveryPlanExecutionStatus,
    {Created, "CREATED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # A Recovery Plan Execution Step resource.
  class RecoveryPlanExecutionStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the execution step.
    member recovery_plan_execution_step_arn : ::String, "recoveryPlanExecutionStepArn", required: true

    # **Required.**
    member step_index : ::Int32, "stepIndex", required: true

    # **Required.**
    # The status of the execution step.
    member status : (AWS::Drs::RecoveryPlanExecutionStepStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanExecutionStepStatus, required: true

    # **Required.**
    member step_name : ::String, "stepName", required: true

    # **Required.**
    member configuration : AWS::Drs::RecoveryPlanExecutionStepConfiguration::Type, "configuration", converter: AWS::Drs::RecoveryPlanExecutionStepConfiguration, required: true

    # **Required.**
    # The number of times this step has been attempted.
    member attempt : ::Int32, "attempt", required: true

    # **Required.**
    # The timestamp when the execution step was created.
    member created_at : ::String, "createdAt", required: true

    # **Required.**
    # The timestamp when the execution step was last updated.
    member updated_at : ::String, "updatedAt", required: true

    # Error details if the step failed.
    member error_detail : AWS::Drs::ErrorDetail, "errorDetail"

    define_shape_methods
  end

  # Type-specific configuration for an execution step response. Mirrors
  # RecoveryPlanStepConfiguration but uses execution-enriched server shapes.
  module RecoveryPlanExecutionStepConfiguration
    module Readers
      define_variant_readers(
        {as_execution_server_step_configuration, Variants::ExecutionServerStepConfiguration, AWS::Drs::ExecutionServerStepConfiguration},
        {as_wait_step_configuration, Variants::WaitStepConfiguration, AWS::Drs::WaitStepConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for a SERVER type step (with execution state like
      # jobID).
      class ExecutionServerStepConfiguration
        getter value : AWS::Drs::ExecutionServerStepConfiguration

        def initialize(@value : AWS::Drs::ExecutionServerStepConfiguration)
        end

        include Readers
        override_variant_reader(as_execution_server_step_configuration, AWS::Drs::ExecutionServerStepConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Drs::ExecutionServerStepConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for a WAIT type step.
      class WaitStepConfiguration
        getter value : AWS::Drs::WaitStepConfiguration

        def initialize(@value : AWS::Drs::WaitStepConfiguration)
        end

        include Readers
        override_variant_reader(as_wait_step_configuration, AWS::Drs::WaitStepConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Drs::WaitStepConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ExecutionServerStepConfiguration | Variants::WaitStepConfiguration | Unknown

    define_variant_factories(
      {execution_server_step_configuration, ExecutionServerStepConfiguration, AWS::Drs::ExecutionServerStepConfiguration},
      {wait_step_configuration, WaitStepConfiguration, AWS::Drs::WaitStepConfiguration},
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
                 when "executionServerStepConfiguration" then Variants::ExecutionServerStepConfiguration.new(pull)
                 when "waitStepConfiguration"            then Variants::WaitStepConfiguration.new(pull)
                 else                                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecoveryPlanExecutionStepConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecoveryPlanExecutionStepConfiguration",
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
              in Variants::ExecutionServerStepConfiguration then "executionServerStepConfiguration"
              in Variants::WaitStepConfiguration            then "waitStepConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Drs::RecoveryPlanExecutionStepConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Drs::RecoveryPlanExecutionStepConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Drs::RecoveryPlanExecutionStepConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Drs::RecoveryPlanExecutionStepConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Drs::RecoveryPlanExecutionStepConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The status of a step within a Recovery Plan execution.
  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryPlanExecutionStepStatus, RecoveryPlanExecutionStepStatus,
    {NotStarted, "NOT_STARTED", ""},
    {Executing, "EXECUTING", ""},
    {Waiting, "WAITING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Skipped, "SKIPPED", ""},
  )

  # Summary information about a Recovery Plan execution step.
  class RecoveryPlanExecutionStepSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the execution step.
    member recovery_plan_execution_step_arn : ::String, "recoveryPlanExecutionStepArn", required: true

    # **Required.**
    member step_name : ::String, "stepName", required: true

    # **Required.**
    member step_index : ::Int32, "stepIndex", required: true

    # **Required.**
    # The status of the execution step.
    member status : (AWS::Drs::RecoveryPlanExecutionStepStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanExecutionStepStatus, required: true

    # **Required.**
    member configuration : AWS::Drs::RecoveryPlanExecutionStepConfiguration::Type, "configuration", converter: AWS::Drs::RecoveryPlanExecutionStepConfiguration, required: true

    # Error details if the step failed.
    member error_detail : AWS::Drs::ErrorDetail, "errorDetail"

    define_shape_methods
  end

  # Summary information about a Recovery Plan execution.
  class RecoveryPlanExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Recovery Plan execution.
    member recovery_plan_execution_arn : ::String, "recoveryPlanExecutionArn", required: true

    # **Required.**
    # The ARN of the Recovery Plan.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    # **Required.**
    # The execution mode.
    member mode : (AWS::Drs::RecoveryPlanExecutionMode | ::String), "mode", converter: AWS::Drs::Converters::RecoveryPlanExecutionMode, required: true

    # **Required.**
    # The execution status.
    member status : (AWS::Drs::RecoveryPlanExecutionStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanExecutionStatus, required: true

    # **Required.**
    # The timestamp when the execution started.
    member started_at : ::String, "startedAt", required: true

    # Error details if the execution failed.
    member error_detail : AWS::Drs::ErrorDetail, "errorDetail"

    define_shape_methods
  end

  # A server associated with a Recovery Plan Step.
  class RecoveryPlanServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the source server.
    member server_arn : ::String, "serverArn", required: true

    # Defaults to CRITICAL if not specified.
    member impact_level : (AWS::Drs::RecoveryPlanServerImpactLevel | ::String), "impactLevel", converter: AWS::Drs::Converters::RecoveryPlanServerImpactLevel

    define_shape_methods
  end

  # The impact level of a server within a Recovery Plan step. `CRITICAL`
  # means the step fails if this server fails. `OPTIONAL` means the step
  # continues even if this server fails.
  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryPlanServerImpactLevel, RecoveryPlanServerImpactLevel,
    {Critical, "CRITICAL", ""},
    {Optional, "OPTIONAL", ""},
  )

  # Recovery Plan status. `ACTIVE` means executable. `INVALID` means the
  # plan has no `SERVER` type steps and cannot be executed.
  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryPlanStatus, RecoveryPlanStatus,
    {Active, "ACTIVE", ""},
    {Invalid, "INVALID", ""},
  )

  # A Recovery Plan Step resource.
  class RecoveryPlanStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Recovery Plan step.
    member recovery_plan_step_arn : ::String, "recoveryPlanStepArn", required: true

    # **Required.**
    member step_order : ::Int32, "stepOrder", required: true

    # **Required.**
    member step_name : ::String, "stepName", required: true

    # **Required.**
    member configuration : AWS::Drs::RecoveryPlanStepConfiguration::Type, "configuration", converter: AWS::Drs::RecoveryPlanStepConfiguration, required: true

    # **Required.**
    # The timestamp when the step was created.
    member created_at : ::String, "createdAt", required: true

    # **Required.**
    # The timestamp when the step was last updated.
    member updated_at : ::String, "updatedAt", required: true

    define_shape_methods
  end

  # Type-specific configuration for a recovery plan step. Exactly one member
  # must be set.
  module RecoveryPlanStepConfiguration
    module Readers
      define_variant_readers(
        {as_server_step_configuration, Variants::ServerStepConfiguration, AWS::Drs::ServerStepConfiguration},
        {as_wait_step_configuration, Variants::WaitStepConfiguration, AWS::Drs::WaitStepConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for a SERVER type step.
      class ServerStepConfiguration
        getter value : AWS::Drs::ServerStepConfiguration

        def initialize(@value : AWS::Drs::ServerStepConfiguration)
        end

        include Readers
        override_variant_reader(as_server_step_configuration, AWS::Drs::ServerStepConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Drs::ServerStepConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for a WAIT type step.
      class WaitStepConfiguration
        getter value : AWS::Drs::WaitStepConfiguration

        def initialize(@value : AWS::Drs::WaitStepConfiguration)
        end

        include Readers
        override_variant_reader(as_wait_step_configuration, AWS::Drs::WaitStepConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Drs::WaitStepConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ServerStepConfiguration | Variants::WaitStepConfiguration | Unknown

    define_variant_factories(
      {server_step_configuration, ServerStepConfiguration, AWS::Drs::ServerStepConfiguration},
      {wait_step_configuration, WaitStepConfiguration, AWS::Drs::WaitStepConfiguration},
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
                 when "serverStepConfiguration" then Variants::ServerStepConfiguration.new(pull)
                 when "waitStepConfiguration"   then Variants::WaitStepConfiguration.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecoveryPlanStepConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecoveryPlanStepConfiguration",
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
              in Variants::ServerStepConfiguration then "serverStepConfiguration"
              in Variants::WaitStepConfiguration   then "waitStepConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Drs::RecoveryPlanStepConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Drs::RecoveryPlanStepConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Drs::RecoveryPlanStepConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Drs::RecoveryPlanStepConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Drs::RecoveryPlanStepConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information about a Recovery Plan.
  class RecoveryPlanSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Recovery Plan.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the Recovery Plan.
    member status : (AWS::Drs::RecoveryPlanStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanStatus, required: true

    # **Required.**
    # The timestamp when the Recovery Plan was created.
    member created_at : ::String, "createdAt", required: true

    # **Required.**
    # The timestamp when the Recovery Plan was last updated.
    member updated_at : ::String, "updatedAt", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoveryResult, RecoveryResult,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Fail, "FAIL", ""},
    {PartialSuccess, "PARTIAL_SUCCESS", ""},
    {AssociateSuccess, "ASSOCIATE_SUCCESS", ""},
    {AssociateFail, "ASSOCIATE_FAIL", ""},
  )

  # A snapshot of a Source Server used during recovery.
  class RecoverySnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Recovery Snapshot.
    member snapshot_id : ::String, "snapshotID", required: true

    # **Required.**
    # The ID of the Source Server that the snapshot was taken for.
    member source_server_id : ::String, "sourceServerID", required: true

    # **Required.**
    # The timestamp of when we expect the snapshot to be taken.
    member expected_timestamp : ::String, "expectedTimestamp", required: true

    # The actual timestamp that the snapshot was taken.
    member timestamp : ::String, "timestamp"

    # A list of EBS snapshots.
    member ebs_snapshots : ::Array(::String), "ebsSnapshots"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::RecoverySnapshotsOrder, RecoverySnapshotsOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  class ReorderRecoveryPlanStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    # **Required.**
    # Ordered list of all step ARNs representing the desired sequence.
    member ordered_step_arns : ::Array(::String), "orderedStepArns", required: true

    define_shape_methods
  end

  class ReorderRecoveryPlanStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The steps with updated order.
    member recovery_plan_steps : ::Array(AWS::Drs::RecoveryPlanStep), "recoveryPlanSteps", required: true

    define_shape_methods
  end

  class ReplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Source Server for this Replication Configuration.
    member source_server_id : ::String, "sourceServerID"

    # The name of the Replication Configuration.
    member name : ::String, "name"

    # The subnet to be used by the replication staging area.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId"

    # Whether to associate the default Elastic Disaster Recovery Security
    # group with the Replication Configuration.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # The security group IDs that will be used by the replication server.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs"

    # The instance type to be used for the replication server.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Whether to use a dedicated Replication Server in the replication
    # staging area.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # The Staging Disk EBS volume type to be used during replication.
    member default_large_staging_disk_type : (AWS::Drs::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Drs::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # The configuration of the disks of the Source Server to be replicated.
    member replicated_disks : ::Array(AWS::Drs::ReplicationConfigurationReplicatedDisk), "replicatedDisks"

    # The type of EBS encryption to be used during replication.
    member ebs_encryption : (AWS::Drs::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Drs::Converters::ReplicationConfigurationEbsEncryption

    # The ARN of the EBS encryption key to be used during replication.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Configure bandwidth throttling for the outbound data transfer rate of
    # the Source Server in Mbps.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling", default: 0_i64

    # The data plane routing mechanism that will be used for replication.
    member data_plane_routing : (AWS::Drs::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Drs::Converters::ReplicationConfigurationDataPlaneRouting

    # Whether to create a Public IP for the Recovery Instance by default.
    member create_public_ip : ::Bool, "createPublicIP"

    # A set of tags to be associated with all resources created in the
    # replication staging area: EC2 replication server, EBS volumes, EBS
    # snapshots, etc.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags"

    # The Point in time (PIT) policy to manage snapshots taken during
    # replication.
    member pit_policy : ::Array(AWS::Drs::PITPolicyRule), "pitPolicy"

    # Whether to allow the AWS replication agent to automatically replicate
    # newly added disks.
    member auto_replicate_new_disks : ::Bool, "autoReplicateNewDisks"

    # Which version of the Internet Protocol to use for replication of data.
    # (IPv4 or IPv6)
    member internet_protocol : (AWS::Drs::InternetProtocol | ::String), "internetProtocol", converter: AWS::Drs::Converters::InternetProtocol

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server_id="
      @source_server_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", staging_area_subnet_id="
      @staging_area_subnet_id.inspect(io)
      io << ", associate_default_security_group="
      @associate_default_security_group.inspect(io)
      io << ", replication_servers_security_groups_i_ds="
      @replication_servers_security_groups_i_ds.inspect(io)
      io << ", replication_server_instance_type="
      @replication_server_instance_type.inspect(io)
      io << ", use_dedicated_replication_server="
      @use_dedicated_replication_server.inspect(io)
      io << ", default_large_staging_disk_type="
      @default_large_staging_disk_type.inspect(io)
      io << ", replicated_disks="
      @replicated_disks.inspect(io)
      io << ", ebs_encryption="
      @ebs_encryption.inspect(io)
      io << ", ebs_encryption_key_arn="
      @ebs_encryption_key_arn.inspect(io)
      io << ", bandwidth_throttling="
      @bandwidth_throttling.inspect(io)
      io << ", data_plane_routing="
      @data_plane_routing.inspect(io)
      io << ", create_public_ip="
      @create_public_ip.inspect(io)
      io << ", staging_area_tags="
      io << "[REDACTED]"
      io << ", pit_policy="
      @pit_policy.inspect(io)
      io << ", auto_replicate_new_disks="
      @auto_replicate_new_disks.inspect(io)
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::ReplicationConfigurationDataPlaneRouting, ReplicationConfigurationDataPlaneRouting,
    {PrivateIp, "PRIVATE_IP", ""},
    {PublicIp, "PUBLIC_IP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::ReplicationConfigurationDefaultLargeStagingDiskType, ReplicationConfigurationDefaultLargeStagingDiskType,
    {Gp2, "GP2", ""},
    {Gp3, "GP3", ""},
    {St1, "ST1", ""},
    {Auto, "AUTO", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::ReplicationConfigurationEbsEncryption, ReplicationConfigurationEbsEncryption,
    {Default, "DEFAULT", ""},
    {Custom, "CUSTOM", ""},
    {None, "NONE", ""},
  )

  # The configuration of a disk of the Source Server to be replicated.
  class ReplicationConfigurationReplicatedDisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the device.
    member device_name : ::String, "deviceName"

    # Whether to boot from this disk or not.
    member is_boot_disk : ::Bool, "isBootDisk"

    # The Staging Disk EBS volume type to be used during replication.
    member staging_disk_type : (AWS::Drs::ReplicationConfigurationReplicatedDiskStagingDiskType | ::String), "stagingDiskType", converter: AWS::Drs::Converters::ReplicationConfigurationReplicatedDiskStagingDiskType

    # The requested number of I/O operations per second (IOPS).
    member iops : ::Int64, "iops", default: 0_i64

    # The throughput to use for the EBS volume in MiB/s. This parameter is
    # valid only for gp3 volumes.
    member throughput : ::Int64, "throughput", default: 0_i64

    # The Staging Disk EBS volume type to be used during replication when
    # `stagingDiskType` is set to Auto. This is a read-only field.
    member optimized_staging_disk_type : (AWS::Drs::ReplicationConfigurationReplicatedDiskStagingDiskType | ::String), "optimizedStagingDiskType", converter: AWS::Drs::Converters::ReplicationConfigurationReplicatedDiskStagingDiskType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::ReplicationConfigurationReplicatedDiskStagingDiskType, ReplicationConfigurationReplicatedDiskStagingDiskType,
    {Auto, "AUTO", ""},
    {Gp2, "GP2", ""},
    {Gp3, "GP3", ""},
    {Io1, "IO1", ""},
    {Io2, "IO2", ""},
    {Sc1, "SC1", ""},
    {St1, "ST1", ""},
    {Standard, "STANDARD", ""},
  )

  class ReplicationConfigurationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Replication Configuration Template ID.
    member replication_configuration_template_id : ::String, "replicationConfigurationTemplateID", required: true

    # The Replication Configuration Template ARN.
    member arn : ::String, "arn"

    # The subnet to be used by the replication staging area.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId"

    # Whether to associate the default Elastic Disaster Recovery Security
    # group with the Replication Configuration Template.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # The security group IDs that will be used by the replication server.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs"

    # The instance type to be used for the replication server.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Whether to use a dedicated Replication Server in the replication
    # staging area.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # The Staging Disk EBS volume type to be used during replication.
    member default_large_staging_disk_type : (AWS::Drs::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Drs::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # The type of EBS encryption to be used during replication.
    member ebs_encryption : (AWS::Drs::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Drs::Converters::ReplicationConfigurationEbsEncryption

    # The ARN of the EBS encryption key to be used during replication.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Configure bandwidth throttling for the outbound data transfer rate of
    # the Source Server in Mbps.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling", default: 0_i64

    # The data plane routing mechanism that will be used for replication.
    member data_plane_routing : (AWS::Drs::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Drs::Converters::ReplicationConfigurationDataPlaneRouting

    # Whether to create a Public IP for the Recovery Instance by default.
    member create_public_ip : ::Bool, "createPublicIP"

    # A set of tags to be associated with all resources created in the
    # replication staging area: EC2 replication server, EBS volumes, EBS
    # snapshots, etc.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags"

    # A set of tags to be associated with the Replication Configuration
    # Template resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The Point in time (PIT) policy to manage snapshots taken during
    # replication.
    member pit_policy : ::Array(AWS::Drs::PITPolicyRule), "pitPolicy"

    # Whether to allow the AWS replication agent to automatically replicate
    # newly added disks.
    member auto_replicate_new_disks : ::Bool, "autoReplicateNewDisks"

    # Which version of the Internet Protocol to use for replication of data.
    # (IPv4 or IPv6)
    member internet_protocol : (AWS::Drs::InternetProtocol | ::String), "internetProtocol", converter: AWS::Drs::Converters::InternetProtocol

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " replication_configuration_template_id="
      @replication_configuration_template_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", staging_area_subnet_id="
      @staging_area_subnet_id.inspect(io)
      io << ", associate_default_security_group="
      @associate_default_security_group.inspect(io)
      io << ", replication_servers_security_groups_i_ds="
      @replication_servers_security_groups_i_ds.inspect(io)
      io << ", replication_server_instance_type="
      @replication_server_instance_type.inspect(io)
      io << ", use_dedicated_replication_server="
      @use_dedicated_replication_server.inspect(io)
      io << ", default_large_staging_disk_type="
      @default_large_staging_disk_type.inspect(io)
      io << ", ebs_encryption="
      @ebs_encryption.inspect(io)
      io << ", ebs_encryption_key_arn="
      @ebs_encryption_key_arn.inspect(io)
      io << ", bandwidth_throttling="
      @bandwidth_throttling.inspect(io)
      io << ", data_plane_routing="
      @data_plane_routing.inspect(io)
      io << ", create_public_ip="
      @create_public_ip.inspect(io)
      io << ", staging_area_tags="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ", pit_policy="
      @pit_policy.inspect(io)
      io << ", auto_replicate_new_disks="
      @auto_replicate_new_disks.inspect(io)
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ">"
    end
  end

  # Replication direction designates if this is a failover replication, or a
  # failback replication. When a DRS agent is installed on an instance, the
  # replication direction is failover. In cases where a recovery launch was
  # made in the recovery location and a new recovery instance was created,
  # and then a failback replication was initiated from that recovery
  # instance back to the origin location, then the replication direction
  # will be failback.
  ::AWS::Core.define_aws_enum(::AWS::Drs::ReplicationDirection, ReplicationDirection,
    {Failover, "FAILOVER", ""},
    {Failback, "FAILBACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::ReplicationStatus, ReplicationStatus,
    {Stopped, "STOPPED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Protected, "PROTECTED", ""},
    {Error, "ERROR", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # The type of the resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource for this operation was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # **Deprecated.** WARNING: RetryDataReplication is deprecated
  class RetryDataReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server whose data replication should be retried.
    member source_server_id : ::String, "sourceServerID", required: true

    define_shape_methods
  end

  class RetryRecoveryPlanExecutionStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the execution step to retry.
    member recovery_plan_execution_step_arn : ::String, "recoveryPlanExecutionStepArn", required: true

    define_shape_methods
  end

  class RetryRecoveryPlanExecutionStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan_execution_step : AWS::Drs::RecoveryPlanExecutionStep, "recoveryPlanExecutionStep", required: true

    define_shape_methods
  end

  class ReverseReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Recovery Instance that we want to reverse the
    # replication for.
    member recovery_instance_id : ::String, "recoveryInstanceID", required: true

    define_shape_methods
  end

  class ReverseReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of created SourceServer.
    member reversed_direction_source_server_arn : ::String, "reversedDirectionSourceServerArn"

    define_shape_methods
  end

  # Configuration for a `SERVER` type step.
  class ServerStepConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of servers to recover in this step.
    member servers : ::Array(AWS::Drs::RecoveryPlanServer), "servers", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # The type of the resource.
    member resource_type : ::String, "resourceType"

    # Service code.
    member service_code : ::String, "serviceCode"

    # Quota code.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request could not be completed because its exceeded the service
  # quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Properties of the cloud environment where this Source Server originated
  # from.
  class SourceCloudProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # AWS Account ID for an EC2-originated Source Server.
    member origin_account_id : ::String, "originAccountID"

    # AWS Region for an EC2-originated Source Server.
    member origin_region : ::String, "originRegion"

    # AWS Availability Zone for an EC2-originated Source Server.
    member origin_availability_zone : ::String, "originAvailabilityZone"

    # The ARN of the source Outpost
    member source_outpost_arn : ::String, "sourceOutpostArn"

    define_shape_methods
  end

  # The ARN of the Source Network.
  class SourceNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source Network ID.
    member source_network_id : ::String, "sourceNetworkID"

    # VPC ID protected by the Source Network.
    member source_vpc_id : ::String, "sourceVpcID"

    # The ARN of the Source Network.
    member arn : ::String, "arn"

    # A list of tags associated with the Source Network.
    member tags : ::Hash(::String, ::String), "tags"

    # Status of Source Network Replication. Possible values: (a) STOPPED -
    # Source Network is not replicating. (b) IN_PROGRESS - Source Network is
    # being replicated. (c) PROTECTED - Source Network was replicated
    # successfully and is being synchronized for changes. (d) ERROR - Source
    # Network replication has failed
    member replication_status : (AWS::Drs::ReplicationStatus | ::String), "replicationStatus", converter: AWS::Drs::Converters::ReplicationStatus

    # Error details in case Source Network replication status is ERROR.
    member replication_status_details : ::String, "replicationStatusDetails"

    # CloudFormation stack name that was deployed for recovering the Source
    # Network.
    member cfn_stack_name : ::String, "cfnStackName"

    # Region containing the VPC protected by the Source Network.
    member source_region : ::String, "sourceRegion"

    # Account ID containing the VPC protected by the Source Network.
    member source_account_id : ::String, "sourceAccountID"

    # An object containing information regarding the last recovery of the
    # Source Network.
    member last_recovery : AWS::Drs::RecoveryLifeCycle, "lastRecovery"

    # ID of the recovered VPC following Source Network recovery.
    member launched_vpc_id : ::String, "launchedVpcID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_network_id="
      @source_network_id.inspect(io)
      io << ", source_vpc_id="
      @source_vpc_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", replication_status="
      @replication_status.inspect(io)
      io << ", replication_status_details="
      io << "[REDACTED]"
      io << ", cfn_stack_name="
      io << "[REDACTED]"
      io << ", source_region="
      @source_region.inspect(io)
      io << ", source_account_id="
      @source_account_id.inspect(io)
      io << ", last_recovery="
      @last_recovery.inspect(io)
      io << ", launched_vpc_id="
      @launched_vpc_id.inspect(io)
      io << ">"
    end
  end

  # Properties of Source Network related to a job event.
  class SourceNetworkData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source Network ID.
    member source_network_id : ::String, "sourceNetworkID"

    # VPC ID protected by the Source Network.
    member source_vpc : ::String, "sourceVpc"

    # ID of the recovered VPC following Source Network recovery.
    member target_vpc : ::String, "targetVpc"

    # CloudFormation stack name that was deployed for recovering the Source
    # Network.
    member stack_name : ::String, "stackName"

    define_shape_methods
  end

  # Properties of the Source Server machine.
  class SourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time the Source Properties were last updated on.
    member last_updated_date_time : ::String, "lastUpdatedDateTime"

    # The recommended EC2 instance type that will be used when recovering
    # the Source Server.
    member recommended_instance_type : ::String, "recommendedInstanceType"

    # Hints used to uniquely identify a machine.
    member identification_hints : AWS::Drs::IdentificationHints, "identificationHints"

    # An array of network interfaces.
    member network_interfaces : ::Array(AWS::Drs::NetworkInterface), "networkInterfaces"

    # An array of disks.
    member disks : ::Array(AWS::Drs::Disk), "disks"

    # An array of CPUs.
    member cpus : ::Array(AWS::Drs::CPU), "cpus"

    # The amount of RAM in bytes.
    member ram_bytes : ::Int64, "ramBytes", default: 0_i64

    # Operating system.
    member os : AWS::Drs::OS, "os"

    # Are EC2 nitro instance types supported when recovering the Source
    # Server.
    member supports_nitro_instances : ::Bool, "supportsNitroInstances"

    # The architecture of the Source Server.
    member architecture : (AWS::Drs::SourceServerArchitecture | ::String), "architecture", converter: AWS::Drs::Converters::SourceServerArchitecture

    define_shape_methods
  end

  class SourceServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Source Server.
    member source_server_id : ::String, "sourceServerID"

    # The ARN of the Source Server.
    member arn : ::String, "arn"

    # The tags associated with the Source Server.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the Recovery Instance associated with this Source Server.
    member recovery_instance_id : ::String, "recoveryInstanceId"

    # The status of the last recovery launch of this Source Server.
    member last_launch_result : (AWS::Drs::LastLaunchResult | ::String), "lastLaunchResult", converter: AWS::Drs::Converters::LastLaunchResult

    # The Data Replication Info of the Source Server.
    member data_replication_info : AWS::Drs::DataReplicationInfo, "dataReplicationInfo"

    # The lifecycle information of this Source Server.
    member life_cycle : AWS::Drs::LifeCycle, "lifeCycle"

    # The source properties of the Source Server.
    member source_properties : AWS::Drs::SourceProperties, "sourceProperties"

    # The staging area of the source server.
    member staging_area : AWS::Drs::StagingArea, "stagingArea"

    # Source cloud properties of the Source Server.
    member source_cloud_properties : AWS::Drs::SourceCloudProperties, "sourceCloudProperties"

    # Replication direction of the Source Server.
    member replication_direction : (AWS::Drs::ReplicationDirection | ::String), "replicationDirection", converter: AWS::Drs::Converters::ReplicationDirection

    # For EC2-originated Source Servers which have been failed over and then
    # failed back, this value will mean the ARN of the Source Server on the
    # opposite replication direction.
    member reversed_direction_source_server_arn : ::String, "reversedDirectionSourceServerArn"

    # ID of the Source Network which is protecting this Source Server's
    # network.
    member source_network_id : ::String, "sourceNetworkID"

    # The version of the DRS agent installed on the source server
    member agent_version : ::String, "agentVersion"

    # Specifies whether Multi-AZ is enabled for the source server.
    member multi_az_enabled_type : (AWS::Drs::MultiAzEnabledType | ::String), "multiAzEnabledType", converter: AWS::Drs::Converters::MultiAzEnabledType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server_id="
      @source_server_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", recovery_instance_id="
      @recovery_instance_id.inspect(io)
      io << ", last_launch_result="
      @last_launch_result.inspect(io)
      io << ", data_replication_info="
      @data_replication_info.inspect(io)
      io << ", life_cycle="
      @life_cycle.inspect(io)
      io << ", source_properties="
      @source_properties.inspect(io)
      io << ", staging_area="
      @staging_area.inspect(io)
      io << ", source_cloud_properties="
      @source_cloud_properties.inspect(io)
      io << ", replication_direction="
      @replication_direction.inspect(io)
      io << ", reversed_direction_source_server_arn="
      @reversed_direction_source_server_arn.inspect(io)
      io << ", source_network_id="
      @source_network_id.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", multi_az_enabled_type="
      @multi_az_enabled_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::SourceServerArchitecture, SourceServerArchitecture,
    {X8664, "x86_64", ""},
    {Arm64, "arm64", ""},
  )

  # Staging information related to source server.
  class StagingArea
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of Source server extension. Possible values: (a) NOT_EXTENDED -
    # This is a source server that is replicating in the current account.
    # (b) EXTENDED - Source server is extended from a staging source server.
    # In this case, the value of stagingSourceServerArn is pointing to the
    # Arn of the source server in the staging account. (c) EXTENSION_ERROR -
    # Some issue occurred when accessing staging source server. In this
    # case, errorMessage field will contain an error message that explains
    # what happened.
    member status : (AWS::Drs::ExtensionStatus | ::String), "status", converter: AWS::Drs::Converters::ExtensionStatus

    # Account ID of the account to which source server belongs. If this
    # source server is extended - shows Account ID of staging source server.
    member staging_account_id : ::String, "stagingAccountID"

    # Arn of the staging source server if this source server is extended
    member staging_source_server_arn : ::String, "stagingSourceServerArn"

    # Shows an error message that occurred when DRS tried to access the
    # staging source server. In this case StagingArea$status will have value
    # EXTENSION_ERROR
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # Source server in staging account that extended source server connected
  # to.
  class StagingSourceServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Hostname of staging source server.
    member hostname : ::String, "hostname"

    # The ARN of the source server.
    member arn : ::String, "arn"

    # A list of tags associated with the staging source server.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " hostname="
      @hostname.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartFailbackLaunchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IDs of the Recovery Instance whose failback launch we want to
    # request.
    member recovery_instance_i_ds : ::Array(::String), "recoveryInstanceIDs", required: true

    # The tags to be associated with the failback launch Job.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_instance_i_ds="
      @recovery_instance_i_ds.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartFailbackLaunchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The failback launch Job.
    member job : AWS::Drs::Job, "job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartRecoveryPlanExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan to execute.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    # **Required.**
    # The execution mode (`DRILL` or `RECOVERY`).
    member mode : (AWS::Drs::RecoveryPlanExecutionMode | ::String), "mode", converter: AWS::Drs::Converters::RecoveryPlanExecutionMode, required: true

    # A unique string provided to ensure request idempotency.
    member client_token : ::String, "clientToken"

    # Optional list of source servers with specific recovery snapshots. If
    # not provided, the latest snapshot is used for each server.
    member source_servers : ::Array(AWS::Drs::RecoveryPlanExecutionSourceServer), "sourceServers"

    # The tags to apply to the Recovery Plan execution.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan_arn="
      @recovery_plan_arn.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", source_servers="
      @source_servers.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartRecoveryPlanExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The started Recovery Plan execution.
    member recovery_plan_execution : AWS::Drs::RecoveryPlanExecution, "recoveryPlanExecution", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan_execution="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartRecoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Source Servers that we want to start a Recovery Job for.
    member source_servers : ::Array(AWS::Drs::StartRecoveryRequestSourceServer), "sourceServers", required: true

    # Whether this Source Server Recovery operation is a drill or not.
    member is_drill : ::Bool, "isDrill"

    # The tags to be associated with the Recovery Job.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_servers="
      @source_servers.inspect(io)
      io << ", is_drill="
      @is_drill.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object representing the Source Server to recover.
  class StartRecoveryRequestSourceServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server you want to recover.
    member source_server_id : ::String, "sourceServerID", required: true

    # The ID of a Recovery Snapshot we want to recover from. Omit this field
    # to launch from the latest data by taking an on-demand snapshot.
    member recovery_snapshot_id : ::String, "recoverySnapshotID"

    define_shape_methods
  end

  class StartRecoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Recovery Job.
    member job : AWS::Drs::Job, "job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server to start replication for.
    member source_server_id : ::String, "sourceServerID", required: true

    define_shape_methods
  end

  class StartReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Source Server that this action was targeted on.
    member source_server : AWS::Drs::SourceServer, "sourceServer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartSourceNetworkRecoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Source Networks that we want to start a Recovery Job for.
    member source_networks : ::Array(AWS::Drs::StartSourceNetworkRecoveryRequestNetworkEntry), "sourceNetworks", required: true

    # Don't update existing CloudFormation Stack, recover the network using
    # a new stack.
    member deploy_as_new : ::Bool, "deployAsNew"

    # The tags to be associated with the Source Network recovery Job.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_networks="
      io << "[REDACTED]"
      io << ", deploy_as_new="
      @deploy_as_new.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object representing the Source Network to recover.
  class StartSourceNetworkRecoveryRequestNetworkEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Network you want to recover.
    member source_network_id : ::String, "sourceNetworkID", required: true

    # CloudFormation stack name to be used for recovering the network.
    member cfn_stack_name : ::String, "cfnStackName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_network_id="
      @source_network_id.inspect(io)
      io << ", cfn_stack_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartSourceNetworkRecoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Source Network recovery Job.
    member job : AWS::Drs::Job, "job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartSourceNetworkReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Source Network to replicate.
    member source_network_id : ::String, "sourceNetworkID", required: true

    define_shape_methods
  end

  class StartSourceNetworkReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source Network which was requested for replication.
    member source_network : AWS::Drs::SourceNetwork, "sourceNetwork"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_network="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopFailbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Recovery Instance we want to stop failback for.
    member recovery_instance_id : ::String, "recoveryInstanceID", required: true

    define_shape_methods
  end

  class StopReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server to stop replication for.
    member source_server_id : ::String, "sourceServerID", required: true

    define_shape_methods
  end

  class StopReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Source Server that this action was targeted on.
    member source_server : AWS::Drs::SourceServer, "sourceServer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopSourceNetworkReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Source Network to stop replication.
    member source_network_id : ::String, "sourceNetworkID", required: true

    define_shape_methods
  end

  class StopSourceNetworkReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source Network which was requested to stop replication.
    member source_network : AWS::Drs::SourceNetwork, "sourceNetwork"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_network="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the resource for which tags are to be added or updated.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Array of tags to be added or updated.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::TargetInstanceTypeRightSizingMethod, TargetInstanceTypeRightSizingMethod,
    {None, "NONE", ""},
    {Basic, "BASIC", ""},
    {InAws, "IN_AWS", ""},
  )

  class TerminateRecoveryInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IDs of the Recovery Instances that should be terminated.
    member recovery_instance_i_ds : ::Array(::String), "recoveryInstanceIDs", required: true

    define_shape_methods
  end

  class TerminateRecoveryInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Job for terminating the Recovery Instances.
    member job : AWS::Drs::Job, "job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Service code.
    member service_code : ::String, "serviceCode"

    # Quota code.
    member quota_code : ::String, "quotaCode"

    # The number of seconds after which the request should be safe to retry.
    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  struct UninitializedAccountExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # The account performing the request has not been initialized.
  class UninitializedAccountException < ServiceError
    json_error UninitializedAccountExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the resource for which tags are to be removed.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Array of tags to be removed.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateFailbackReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Recovery Instance.
    member recovery_instance_id : ::String, "recoveryInstanceID", required: true

    # The name of the Failback Replication Configuration.
    member name : ::String, "name"

    # Configure bandwidth throttling for the outbound data transfer rate of
    # the Recovery Instance in Mbps.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling"

    # Whether to use Private IP for the failback replication of the Recovery
    # Instance.
    member use_private_ip : ::Bool, "usePrivateIP"

    # Which version of the Internet Protocol to use for replication of data.
    # (IPv4 or IPv6)
    member internet_protocol : (AWS::Drs::InternetProtocol | ::String), "internetProtocol", converter: AWS::Drs::Converters::InternetProtocol

    define_shape_methods
  end

  class UpdateLaunchConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server that we want to retrieve a Launch
    # Configuration for.
    member source_server_id : ::String, "sourceServerID", required: true

    # The name of the launch configuration.
    member name : ::String, "name"

    # The state of the Recovery Instance in EC2 after the recovery
    # operation.
    member launch_disposition : (AWS::Drs::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Drs::Converters::LaunchDisposition

    # Whether Elastic Disaster Recovery should try to automatically choose
    # the instance type that best matches the OS, CPU, and RAM of your
    # Source Server.
    member target_instance_type_right_sizing_method : (AWS::Drs::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Drs::Converters::TargetInstanceTypeRightSizingMethod

    # Whether we should copy the Private IP of the Source Server to the
    # Recovery Instance.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Whether we want to copy the tags of the Source Server to the EC2
    # machine of the Recovery Instance.
    member copy_tags : ::Bool, "copyTags"

    # The licensing configuration to be used for this launch configuration.
    member licensing : AWS::Drs::Licensing, "licensing"

    # Whether we want to enable post-launch actions for the Source Server.
    member post_launch_enabled : ::Bool, "postLaunchEnabled"

    # Launch into existing instance properties.
    member launch_into_instance_properties : AWS::Drs::LaunchIntoInstanceProperties, "launchIntoInstanceProperties"

    # Recovery mode.
    member recovery_mode : (AWS::Drs::RecoveryMode | ::String), "recoveryMode", converter: AWS::Drs::Converters::RecoveryMode

    define_shape_methods
  end

  class UpdateLaunchConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Launch Configuration Template ID.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID", required: true

    # Launch disposition.
    member launch_disposition : (AWS::Drs::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Drs::Converters::LaunchDisposition

    # Target instance type right-sizing method.
    member target_instance_type_right_sizing_method : (AWS::Drs::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Drs::Converters::TargetInstanceTypeRightSizingMethod

    # Copy private IP.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Copy tags.
    member copy_tags : ::Bool, "copyTags"

    # Licensing.
    member licensing : AWS::Drs::Licensing, "licensing"

    # S3 bucket ARN to export Source Network templates.
    member export_bucket_arn : ::String, "exportBucketArn"

    # Whether we want to activate post-launch actions.
    member post_launch_enabled : ::Bool, "postLaunchEnabled"

    # DRS will set the 'launch into instance ID' of any source server when
    # performing a drill, recovery or failback to the previous region or
    # availability zone, using the instance ID of the source instance.
    member launch_into_source_instance : ::Bool, "launchIntoSourceInstance"

    # Recovery mode.
    member recovery_mode : (AWS::Drs::RecoveryMode | ::String), "recoveryMode", converter: AWS::Drs::Converters::RecoveryMode

    define_shape_methods
  end

  class UpdateLaunchConfigurationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updated Launch Configuration Template.
    member launch_configuration_template : AWS::Drs::LaunchConfigurationTemplate, "launchConfigurationTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " launch_configuration_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRecoveryPlanExecutionStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the execution step to update.
    member recovery_plan_execution_step_arn : ::String, "recoveryPlanExecutionStepArn", required: true

    # Only SKIPPED is accepted. Step must be in NOT_STARTED or FAILED
    # status.
    member status : (AWS::Drs::RecoveryPlanExecutionStepStatus | ::String), "status", converter: AWS::Drs::Converters::RecoveryPlanExecutionStepStatus

    # Full replacement of the server list. Only allowed when the step is in
    # NOT_STARTED status (Server type steps only).
    member servers : ::Array(AWS::Drs::RecoveryPlanServer), "servers"

    # Updated wait duration. Only allowed when the step is in NOT_STARTED
    # status (Wait type steps only).
    member wait_duration_minutes : ::Int32, "waitDurationMinutes"

    define_shape_methods
  end

  class UpdateRecoveryPlanExecutionStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan_execution_step : AWS::Drs::RecoveryPlanExecutionStep, "recoveryPlanExecutionStep", required: true

    define_shape_methods
  end

  class UpdateRecoveryPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan to update.
    member recovery_plan_arn : ::String, "recoveryPlanArn", required: true

    member name : ::String, "name"

    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateRecoveryPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan : AWS::Drs::RecoveryPlan, "recoveryPlan", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRecoveryPlanStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recovery Plan step to update.
    member recovery_plan_step_arn : ::String, "recoveryPlanStepArn", required: true

    member step_name : ::String, "stepName"

    member configuration : AWS::Drs::RecoveryPlanStepConfiguration::Type, "configuration", converter: AWS::Drs::RecoveryPlanStepConfiguration

    define_shape_methods
  end

  class UpdateRecoveryPlanStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member recovery_plan_step : AWS::Drs::RecoveryPlanStep, "recoveryPlanStep", required: true

    define_shape_methods
  end

  class UpdateReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Source Server for this Replication Configuration.
    member source_server_id : ::String, "sourceServerID", required: true

    # The name of the Replication Configuration.
    member name : ::String, "name"

    # The subnet to be used by the replication staging area.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId"

    # Whether to associate the default Elastic Disaster Recovery Security
    # group with the Replication Configuration.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # The security group IDs that will be used by the replication server.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs"

    # The instance type to be used for the replication server.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Whether to use a dedicated Replication Server in the replication
    # staging area.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # The Staging Disk EBS volume type to be used during replication.
    member default_large_staging_disk_type : (AWS::Drs::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Drs::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # The configuration of the disks of the Source Server to be replicated.
    member replicated_disks : ::Array(AWS::Drs::ReplicationConfigurationReplicatedDisk), "replicatedDisks"

    # The type of EBS encryption to be used during replication.
    member ebs_encryption : (AWS::Drs::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Drs::Converters::ReplicationConfigurationEbsEncryption

    # The ARN of the EBS encryption key to be used during replication.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Configure bandwidth throttling for the outbound data transfer rate of
    # the Source Server in Mbps.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling"

    # The data plane routing mechanism that will be used for replication.
    member data_plane_routing : (AWS::Drs::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Drs::Converters::ReplicationConfigurationDataPlaneRouting

    # Whether to create a Public IP for the Recovery Instance by default.
    member create_public_ip : ::Bool, "createPublicIP"

    # A set of tags to be associated with all resources created in the
    # replication staging area: EC2 replication server, EBS volumes, EBS
    # snapshots, etc.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags"

    # The Point in time (PIT) policy to manage snapshots taken during
    # replication.
    member pit_policy : ::Array(AWS::Drs::PITPolicyRule), "pitPolicy"

    # Whether to allow the AWS replication agent to automatically replicate
    # newly added disks.
    member auto_replicate_new_disks : ::Bool, "autoReplicateNewDisks"

    # Which version of the Internet Protocol to use for replication of data.
    # (IPv4 or IPv6)
    member internet_protocol : (AWS::Drs::InternetProtocol | ::String), "internetProtocol", converter: AWS::Drs::Converters::InternetProtocol

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server_id="
      @source_server_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", staging_area_subnet_id="
      @staging_area_subnet_id.inspect(io)
      io << ", associate_default_security_group="
      @associate_default_security_group.inspect(io)
      io << ", replication_servers_security_groups_i_ds="
      @replication_servers_security_groups_i_ds.inspect(io)
      io << ", replication_server_instance_type="
      @replication_server_instance_type.inspect(io)
      io << ", use_dedicated_replication_server="
      @use_dedicated_replication_server.inspect(io)
      io << ", default_large_staging_disk_type="
      @default_large_staging_disk_type.inspect(io)
      io << ", replicated_disks="
      @replicated_disks.inspect(io)
      io << ", ebs_encryption="
      @ebs_encryption.inspect(io)
      io << ", ebs_encryption_key_arn="
      @ebs_encryption_key_arn.inspect(io)
      io << ", bandwidth_throttling="
      @bandwidth_throttling.inspect(io)
      io << ", data_plane_routing="
      @data_plane_routing.inspect(io)
      io << ", create_public_ip="
      @create_public_ip.inspect(io)
      io << ", staging_area_tags="
      io << "[REDACTED]"
      io << ", pit_policy="
      @pit_policy.inspect(io)
      io << ", auto_replicate_new_disks="
      @auto_replicate_new_disks.inspect(io)
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ">"
    end
  end

  class UpdateReplicationConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Replication Configuration Template ID.
    member replication_configuration_template_id : ::String, "replicationConfigurationTemplateID", required: true

    # The Replication Configuration Template ARN.
    member arn : ::String, "arn"

    # The subnet to be used by the replication staging area.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId"

    # Whether to associate the default Elastic Disaster Recovery Security
    # group with the Replication Configuration Template.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # The security group IDs that will be used by the replication server.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs"

    # The instance type to be used for the replication server.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Whether to use a dedicated Replication Server in the replication
    # staging area.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # The Staging Disk EBS volume type to be used during replication.
    member default_large_staging_disk_type : (AWS::Drs::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Drs::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # The type of EBS encryption to be used during replication.
    member ebs_encryption : (AWS::Drs::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Drs::Converters::ReplicationConfigurationEbsEncryption

    # The ARN of the EBS encryption key to be used during replication.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Configure bandwidth throttling for the outbound data transfer rate of
    # the Source Server in Mbps.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling"

    # The data plane routing mechanism that will be used for replication.
    member data_plane_routing : (AWS::Drs::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Drs::Converters::ReplicationConfigurationDataPlaneRouting

    # Whether to create a Public IP for the Recovery Instance by default.
    member create_public_ip : ::Bool, "createPublicIP"

    # A set of tags to be associated with all resources created in the
    # replication staging area: EC2 replication server, EBS volumes, EBS
    # snapshots, etc.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags"

    # The Point in time (PIT) policy to manage snapshots taken during
    # replication.
    member pit_policy : ::Array(AWS::Drs::PITPolicyRule), "pitPolicy"

    # Whether to allow the AWS replication agent to automatically replicate
    # newly added disks.
    member auto_replicate_new_disks : ::Bool, "autoReplicateNewDisks"

    # Which version of the Internet Protocol to use for replication of data.
    # (IPv4 or IPv6)
    member internet_protocol : (AWS::Drs::InternetProtocol | ::String), "internetProtocol", converter: AWS::Drs::Converters::InternetProtocol

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " replication_configuration_template_id="
      @replication_configuration_template_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", staging_area_subnet_id="
      @staging_area_subnet_id.inspect(io)
      io << ", associate_default_security_group="
      @associate_default_security_group.inspect(io)
      io << ", replication_servers_security_groups_i_ds="
      @replication_servers_security_groups_i_ds.inspect(io)
      io << ", replication_server_instance_type="
      @replication_server_instance_type.inspect(io)
      io << ", use_dedicated_replication_server="
      @use_dedicated_replication_server.inspect(io)
      io << ", default_large_staging_disk_type="
      @default_large_staging_disk_type.inspect(io)
      io << ", ebs_encryption="
      @ebs_encryption.inspect(io)
      io << ", ebs_encryption_key_arn="
      @ebs_encryption_key_arn.inspect(io)
      io << ", bandwidth_throttling="
      @bandwidth_throttling.inspect(io)
      io << ", data_plane_routing="
      @data_plane_routing.inspect(io)
      io << ", create_public_ip="
      @create_public_ip.inspect(io)
      io << ", staging_area_tags="
      io << "[REDACTED]"
      io << ", pit_policy="
      @pit_policy.inspect(io)
      io << ", auto_replicate_new_disks="
      @auto_replicate_new_disks.inspect(io)
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    # Validation exception reason.
    member reason : (AWS::Drs::ValidationExceptionReason | ::String), "reason", converter: AWS::Drs::Converters::ValidationExceptionReason

    # A list of fields that failed validation.
    member field_list : ::Array(AWS::Drs::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Validate exception field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Validate exception field name.
    member name : ::String, "name"

    # Validate exception field message.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Drs::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Drs::VolumeStatus, VolumeStatus,
    {Regular, "REGULAR", ""},
    {ContainsMarketplaceProductCodes, "CONTAINS_MARKETPLACE_PRODUCT_CODES", ""},
    {MissingVolumeAttributes, "MISSING_VOLUME_ATTRIBUTES", ""},
    {MissingVolumeAttributesAndPrecheckUnavailable, "MISSING_VOLUME_ATTRIBUTES_AND_PRECHECK_UNAVAILABLE", ""},
    {Pending, "PENDING", ""},
  )

  # Configuration for a `WAIT` type step.
  class WaitStepConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member wait_duration_minutes : ::Int32, "waitDurationMinutes", required: true

    define_shape_methods
  end
end
