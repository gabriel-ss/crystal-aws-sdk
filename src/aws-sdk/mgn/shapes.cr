require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Mgn
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # Operation denied due to a file permission or access check error.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ActionCategory, ActionCategory,
    {DisasterRecovery, "DISASTER_RECOVERY", ""},
    {OperatingSystem, "OPERATING_SYSTEM", ""},
    {LicenseAndSubscription, "LICENSE_AND_SUBSCRIPTION", ""},
    {Validation, "VALIDATION", ""},
    {Observability, "OBSERVABILITY", ""},
    {Refactoring, "REFACTORING", ""},
    {Security, "SECURITY", ""},
    {Networking, "NETWORKING", ""},
    {Configuration, "CONFIGURATION", ""},
    {Backup, "BACKUP", ""},
    {Other, "OTHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::AnalyzerType, AnalyzerType,
    {ReachabilityAnalyzer, "REACHABILITY_ANALYZER", ""},
  )

  class Application
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Application ID.
    member application_id : ::String, "applicationID"

    # Application ARN.
    member arn : ::String, "arn"

    # Application name.
    member name : ::String, "name"

    # Application description.
    member description : ::String, "description"

    # Application archival status.
    member is_archived : ::Bool, "isArchived"

    # Application aggregated status.
    member application_aggregated_status : AWS::Mgn::ApplicationAggregatedStatus, "applicationAggregatedStatus"

    # Application creation dateTime.
    member creation_date_time : ::String, "creationDateTime"

    # Application last modified dateTime.
    member last_modified_date_time : ::String, "lastModifiedDateTime"

    # Application tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Application wave ID.
    member wave_id : ::String, "waveID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", is_archived="
      @is_archived.inspect(io)
      io << ", application_aggregated_status="
      @application_aggregated_status.inspect(io)
      io << ", creation_date_time="
      @creation_date_time.inspect(io)
      io << ", last_modified_date_time="
      @last_modified_date_time.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", wave_id="
      @wave_id.inspect(io)
      io << ">"
    end
  end

  # Application aggregated status.
  class ApplicationAggregatedStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Application aggregated status last update dateTime.
    member last_update_date_time : ::String, "lastUpdateDateTime"

    # Application aggregated status health status.
    member health_status : (AWS::Mgn::ApplicationHealthStatus | ::String), "healthStatus", converter: AWS::Mgn::Converters::ApplicationHealthStatus

    # Application aggregated status progress status.
    member progress_status : (AWS::Mgn::ApplicationProgressStatus | ::String), "progressStatus", converter: AWS::Mgn::Converters::ApplicationProgressStatus

    # Application aggregated status total source servers amount.
    member total_source_servers : ::Int64, "totalSourceServers", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ApplicationHealthStatus, ApplicationHealthStatus,
    {Healthy, "HEALTHY", ""},
    {Lagging, "LAGGING", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ApplicationProgressStatus, ApplicationProgressStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
  )

  class ArchiveApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Application ID.
    member application_id : ::String, "applicationID", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class ArchiveWaveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Wave ID.
    member wave_id : ::String, "waveID", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class AssociateApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Wave ID.
    member wave_id : ::String, "waveID", required: true

    # **Required.**
    # Application IDs list.
    member application_i_ds : ::Array(::String), "applicationIDs", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class AssociateApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateSourceServersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Application ID.
    member application_id : ::String, "applicationID", required: true

    # **Required.**
    # Source server IDs list.
    member source_server_i_ds : ::Array(::String), "sourceServerIDs", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class AssociateSourceServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::BootMode, BootMode,
    {LegacyBios, "LEGACY_BIOS", ""},
    {Uefi, "UEFI", ""},
    {UseSource, "USE_SOURCE", ""},
  )

  # Source server CPU information.
  class CPU
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of CPU cores on the source server.
    member cores : ::Int64, "cores", default: 0_i64

    # The source server's CPU model name.
    member model_name : ::String, "modelName"

    define_shape_methods
  end

  class ChangeServerLifeCycleStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request to change the source server migration lifecycle state by
    # source server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # **Required.**
    # The request to change the source server migration lifecycle state.
    member life_cycle : AWS::Mgn::ChangeServerLifeCycleStateSourceServerLifecycle, "lifeCycle", required: true

    # The request to change the source server migration account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # The request to change the source server migration lifecycle state.
  class ChangeServerLifeCycleStateSourceServerLifecycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request to change the source server migration lifecycle state.
    member state : (AWS::Mgn::ChangeServerLifeCycleStateSourceServerLifecycleState | ::String), "state", converter: AWS::Mgn::Converters::ChangeServerLifeCycleStateSourceServerLifecycleState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ChangeServerLifeCycleStateSourceServerLifecycleState, ChangeServerLifeCycleStateSourceServerLifecycleState,
    {ReadyForTest, "READY_FOR_TEST", ""},
    {ReadyForCutover, "READY_FOR_CUTOVER", ""},
    {Cutover, "CUTOVER", ""},
  )

  # A checksum structure used to verify data integrity.
  class Checksum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The encryption algorithm used to generate the checksum.
    member encryption_algorithm : (AWS::Mgn::EncryptionAlgorithm | ::String), "encryptionAlgorithm", converter: AWS::Mgn::Converters::EncryptionAlgorithm

    # The hash value of the checksum.
    member hash : ::String, "hash", accessor: hash_v

    define_shape_methods
  end

  # Maps a source CIDR range to the corresponding target CIDR range to use
  # in the target network.
  class CidrMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The original CIDR range in the source network.
    member original_cidr : ::String, "originalCidr", required: true

    # **Required.**
    # The updated CIDR range to use in the target network.
    member updated_cidr : ::String, "updatedCidr", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::CodeGenerationOutputFormatStatus, CodeGenerationOutputFormatStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Status details for a specific code generation output format.
  class CodeGenerationOutputFormatStatusDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the code generation for this output format.
    member status : (AWS::Mgn::CodeGenerationOutputFormatStatus | ::String), "status", converter: AWS::Mgn::Converters::CodeGenerationOutputFormatStatus

    # A list of detailed status information for the code generation.
    member status_detail_list : ::String, "statusDetailList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::CodeGenerationOutputFormatType, CodeGenerationOutputFormatType,
    {CdkL1, "CDK_L1", ""},
    {CdkL2, "CDK_L2", ""},
    {Terraform, "TERRAFORM", ""},
    {Lza, "LZA", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    # A conflict occurred when prompting for the Resource ID.
    member resource_id : ::String, "resourceId"

    # A conflict occurred when prompting for resource type.
    member resource_type : ::String, "resourceType"

    # Conflict Exception specific errors.
    member errors : ::Array(AWS::Mgn::ErrorDetails), "errors"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the target resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class Connector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Connector ID.
    member connector_id : ::String, "connectorID"

    # Connector name.
    member name : ::String, "name"

    # Connector SSM instance ID.
    member ssm_instance_id : ::String, "ssmInstanceID"

    # Connector arn.
    member arn : ::String, "arn"

    # Connector tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Connector SSM command config.
    member ssm_command_config : AWS::Mgn::ConnectorSsmCommandConfig, "ssmCommandConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_id="
      @connector_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ssm_instance_id="
      @ssm_instance_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", ssm_command_config="
      @ssm_command_config.inspect(io)
      io << ">"
    end
  end

  # Connector SSM command config.
  class ConnectorSsmCommandConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Connector SSM command config S3 output enabled.
    member s3_output_enabled : ::Bool, "s3OutputEnabled", required: true

    # **Required.**
    # Connector SSM command config CloudWatch output enabled.
    member cloud_watch_output_enabled : ::Bool, "cloudWatchOutputEnabled", required: true

    # Connector SSM command config output S3 bucket name.
    member output_s3_bucket_name : ::String, "outputS3BucketName"

    # Connector SSM command config CloudWatch log group name.
    member cloud_watch_log_group_name : ::String, "cloudWatchLogGroupName"

    define_shape_methods
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Application name.
    member name : ::String, "name", required: true

    # Application description.
    member description : ::String, "description"

    # Application tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class CreateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Create Connector request name.
    member name : ::String, "name", required: true

    # **Required.**
    # Create Connector request SSM instance ID.
    member ssm_instance_id : ::String, "ssmInstanceID", required: true

    # Create Connector request tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Create Connector request SSM command config.
    member ssm_command_config : AWS::Mgn::ConnectorSsmCommandConfig, "ssmCommandConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", ssm_instance_id="
      @ssm_instance_id.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", ssm_command_config="
      @ssm_command_config.inspect(io)
      io << ">"
    end
  end

  class CreateLaunchConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Launch configuration template post launch actions.
    member post_launch_actions : AWS::Mgn::PostLaunchActions, "postLaunchActions"

    # Enable map auto tagging.
    member enable_map_auto_tagging : ::Bool, "enableMapAutoTagging"

    # Launch configuration template map auto tagging MPE ID.
    member map_auto_tagging_mpe_id : ::String, "mapAutoTaggingMpeID"

    # Launch configuration template map auto tagging key.
    member map_auto_tagging_key : ::String, "mapAutoTaggingKey"

    # Request to associate tags during creation of a Launch Configuration
    # Template.
    member tags : ::Hash(::String, ::String), "tags"

    # Launch disposition.
    member launch_disposition : (AWS::Mgn::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Mgn::Converters::LaunchDisposition

    # Target instance type right-sizing method.
    member target_instance_type_right_sizing_method : (AWS::Mgn::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Mgn::Converters::TargetInstanceTypeRightSizingMethod

    # Copy private Ip.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Associate public Ip address.
    member associate_public_ip_address : ::Bool, "associatePublicIpAddress"

    # Copy tags.
    member copy_tags : ::Bool, "copyTags"

    member licensing : AWS::Mgn::Licensing, "licensing"

    # Launch configuration template boot mode.
    member boot_mode : (AWS::Mgn::BootMode | ::String), "bootMode", converter: AWS::Mgn::Converters::BootMode

    # Small volume maximum size.
    member small_volume_max_size : ::Int64, "smallVolumeMaxSize"

    # Small volume config.
    member small_volume_conf : AWS::Mgn::LaunchTemplateDiskConf, "smallVolumeConf"

    # Large volume config.
    member large_volume_conf : AWS::Mgn::LaunchTemplateDiskConf, "largeVolumeConf"

    # Enable parameters encryption.
    member enable_parameters_encryption : ::Bool, "enableParametersEncryption"

    # Parameters encryption key.
    member parameters_encryption_key : ::String, "parametersEncryptionKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " post_launch_actions="
      @post_launch_actions.inspect(io)
      io << ", enable_map_auto_tagging="
      @enable_map_auto_tagging.inspect(io)
      io << ", map_auto_tagging_mpe_id="
      @map_auto_tagging_mpe_id.inspect(io)
      io << ", map_auto_tagging_key="
      @map_auto_tagging_key.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", launch_disposition="
      @launch_disposition.inspect(io)
      io << ", target_instance_type_right_sizing_method="
      @target_instance_type_right_sizing_method.inspect(io)
      io << ", copy_private_ip="
      @copy_private_ip.inspect(io)
      io << ", associate_public_ip_address="
      @associate_public_ip_address.inspect(io)
      io << ", copy_tags="
      @copy_tags.inspect(io)
      io << ", licensing="
      @licensing.inspect(io)
      io << ", boot_mode="
      @boot_mode.inspect(io)
      io << ", small_volume_max_size="
      @small_volume_max_size.inspect(io)
      io << ", small_volume_conf="
      @small_volume_conf.inspect(io)
      io << ", large_volume_conf="
      @large_volume_conf.inspect(io)
      io << ", enable_parameters_encryption="
      @enable_parameters_encryption.inspect(io)
      io << ", parameters_encryption_key="
      @parameters_encryption_key.inspect(io)
      io << ">"
    end
  end

  class CreateNetworkMigrationDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the network migration definition.
    member name : ::String, "name", required: true

    # A description of the network migration definition.
    member description : ::String, "description"

    # A list of source configurations for the network migration.
    member source_configurations : ::Array(AWS::Mgn::SourceConfiguration), "sourceConfigurations"

    # Specifies the type of the definition. `MIGRATION` migrates an existing
    # network. `NEW_NETWORK` designs a new network. If you omit this value,
    # the definition type is `MIGRATION`.
    member definition_type : (AWS::Mgn::DefinitionType | ::String), "definitionType", converter: AWS::Mgn::Converters::DefinitionType

    # **Required.**
    # The S3 configuration for storing the target network artifacts.
    member target_s3_configuration : AWS::Mgn::TargetS3Configuration, "targetS3Configuration", required: true

    # **Required.**
    # The target network configuration including topology and CIDR ranges.
    member target_network : AWS::Mgn::TargetNetwork, "targetNetwork", required: true

    # The target deployment configuration for the migrated network.
    member target_deployment : (AWS::Mgn::TargetDeployment | ::String), "targetDeployment", converter: AWS::Mgn::Converters::TargetDeployment

    # Specifies whether to create new target VPCs or use existing ones. Set
    # to `CREATE_NEW` to provision new target VPCs as part of the migration,
    # or `USE_EXISTING` to migrate into existing VPCs in the target account.
    member vpc_provisioning_strategy : (AWS::Mgn::VpcProvisioningStrategy | ::String), "vpcProvisioningStrategy", converter: AWS::Mgn::Converters::VpcProvisioningStrategy

    # A list of CIDR mappings that map original source CIDR ranges to
    # updated target CIDR ranges. CIDR mappings can be provided only when
    # `vpcProvisioningStrategy` is set to `USE_EXISTING`.
    member cidr_mappings : ::Array(AWS::Mgn::CidrMapping), "cidrMappings"

    # Tags to assign to the network migration definition.
    member tags : ::Hash(::String, ::String), "tags"

    # Scope tags for the network migration definition to control access and
    # organization.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", source_configurations="
      @source_configurations.inspect(io)
      io << ", definition_type="
      @definition_type.inspect(io)
      io << ", target_s3_configuration="
      @target_s3_configuration.inspect(io)
      io << ", target_network="
      @target_network.inspect(io)
      io << ", target_deployment="
      @target_deployment.inspect(io)
      io << ", vpc_provisioning_strategy="
      @vpc_provisioning_strategy.inspect(io)
      io << ", cidr_mappings="
      @cidr_mappings.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An operation that creates a new construct in the segment.
  class CreateOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name for the new construct.
    member name : ::String, "name"

    # Whether the new construct is excluded from the migration.
    member excluded : ::Bool, "excluded"

    # The properties of the new construct, using their native value types.
    member properties : ::Hash(::String, ::AWS::Document), "properties"

    # The initial construct-type-specific behavioral configuration for the
    # new construct.
    member configuration : AWS::Mgn::OperationConfigurationUnion::Type, "configuration", converter: AWS::Mgn::OperationConfigurationUnion

    define_shape_methods
  end

  class CreateRemoteSourceActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source action.
    member name : ::String, "name", required: true

    # A description of the source action.
    member description : ::String, "description"

    # **Required.**
    # AWS Systems Manager Parameter Store parameter name.
    member ssm_parameter_name : ::String, "ssmParameterName", required: true

    # The maximum time, in seconds, that the script can run on each source
    # server.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # The operating system of the source servers that the script runs on.
    # Set to `linux` or `windows` to run the script only on source servers
    # with that operating system, or `all` to run it on both.
    member operating_system : ::String, "operatingSystem"

    # Tags to assign to the source action.
    member tags : ::Hash(::String, ::String), "tags"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", ssm_parameter_name="
      @ssm_parameter_name.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class CreateRemoteSourceActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the source action.
    member remote_source_action_id : ::String, "remoteSourceActionID"

    # The Amazon Resource Name (ARN) of the source action.
    member arn : ::String, "arn"

    # The name of the source action.
    member name : ::String, "name"

    # A description of the source action.
    member description : ::String, "description"

    # AWS Systems Manager Parameter Store parameter name.
    member ssm_parameter_name : ::String, "ssmParameterName"

    # The maximum time, in seconds, that the script can run on each source
    # server.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # The operating system of the source servers that the script runs on.
    # Absent when the script runs on both Linux and Windows.
    member operating_system : ::String, "operatingSystem"

    # Tags assigned to the source action.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " remote_source_action_id="
      @remote_source_action_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", ssm_parameter_name="
      @ssm_parameter_name.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateReplicationConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to configure the Staging Area subnet ID during Replication
    # Settings template creation.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId", required: true

    # **Required.**
    # Request to associate the default Application Migration Service
    # Security group with the Replication Settings template.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup", required: true

    # **Required.**
    # Request to configure the Replication Server Security group ID during
    # Replication Settings template creation.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs", required: true

    # **Required.**
    # Request to configure the Replication Server instance type during
    # Replication Settings template creation.
    member replication_server_instance_type : ::String, "replicationServerInstanceType", required: true

    # **Required.**
    # Request to use Dedicated Replication Servers during Replication
    # Settings template creation.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer", required: true

    # **Required.**
    # Request to configure the default large staging disk EBS volume type
    # during Replication Settings template creation.
    member default_large_staging_disk_type : (AWS::Mgn::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Mgn::Converters::ReplicationConfigurationDefaultLargeStagingDiskType, required: true

    # **Required.**
    # Request to configure EBS encryption during Replication Settings
    # template creation.
    member ebs_encryption : (AWS::Mgn::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Mgn::Converters::ReplicationConfigurationEbsEncryption, required: true

    # **Required.**
    # Request to configure bandwidth throttling during Replication Settings
    # template creation.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling", required: true

    # **Required.**
    # Request to configure data plane routing during Replication Settings
    # template creation.
    member data_plane_routing : (AWS::Mgn::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Mgn::Converters::ReplicationConfigurationDataPlaneRouting, required: true

    # **Required.**
    # Request to create Public IP during Replication Settings template
    # creation.
    member create_public_ip : ::Bool, "createPublicIP", required: true

    # **Required.**
    # Request to configure Staging Area tags during Replication Settings
    # template creation.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags", required: true

    # Request to configure an EBS encryption key during Replication Settings
    # template creation.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Request to use Fips Endpoint during Replication Settings template
    # creation.
    member use_fips_endpoint : ::Bool, "useFipsEndpoint"

    # Request to configure tags during Replication Settings template
    # creation.
    member tags : ::Hash(::String, ::String), "tags"

    # Request to configure the internet protocol to IPv4 or IPv6.
    member internet_protocol : (AWS::Mgn::InternetProtocol | ::String), "internetProtocol", converter: AWS::Mgn::Converters::InternetProtocol

    # Request to store snapshot on local zone during Replication Settings
    # template creation.
    member store_snapshot_on_local_zone : ::Bool, "storeSnapshotOnLocalZone"

    # Request to set the location of replication snapshots when the staging
    # area subnet is on an AWS Outpost during Replication Settings template
    # creation. Set to `OUTPOST` to keep replication snapshots on the
    # Outpost, or `REGION` to store them in the AWS Region. Required when
    # the staging area subnet is on an Outpost, and not allowed otherwise.
    member outpost_snapshot_location : (AWS::Mgn::OutpostSnapshotLocation | ::String), "outpostSnapshotLocation", converter: AWS::Mgn::Converters::OutpostSnapshotLocation

    # Request to configure storage during Replication Settings template
    # creation.
    member storage_configuration : AWS::Mgn::StorageConfiguration, "storageConfiguration"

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
      io << ", bandwidth_throttling="
      @bandwidth_throttling.inspect(io)
      io << ", data_plane_routing="
      @data_plane_routing.inspect(io)
      io << ", create_public_ip="
      @create_public_ip.inspect(io)
      io << ", staging_area_tags="
      io << "[REDACTED]"
      io << ", ebs_encryption_key_arn="
      @ebs_encryption_key_arn.inspect(io)
      io << ", use_fips_endpoint="
      @use_fips_endpoint.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ", store_snapshot_on_local_zone="
      @store_snapshot_on_local_zone.inspect(io)
      io << ", outpost_snapshot_location="
      @outpost_snapshot_location.inspect(io)
      io << ", storage_configuration="
      @storage_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateWaveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Wave name.
    member name : ::String, "name", required: true

    # Wave description.
    member description : ::String, "description"

    # Wave tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  # Error in data replication.
  class DataReplicationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error in data replication.
    member error : (AWS::Mgn::DataReplicationErrorString | ::String), "error", converter: AWS::Mgn::Converters::DataReplicationErrorString

    # Error in data replication.
    member raw_error : ::String, "rawError"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::DataReplicationErrorString, DataReplicationErrorString,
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
    {UnsupportedVmConfiguration, "UNSUPPORTED_VM_CONFIGURATION", ""},
    {LastSnapshotJobFailed, "LAST_SNAPSHOT_JOB_FAILED", ""},
    {FailedToSetupFsxProxy, "FAILED_TO_SETUP_FSX_PROXY", ""},
    {FailedToCreateFsxSnapshot, "FAILED_TO_CREATE_FSX_SNAPSHOT", ""},
  )

  # Request data replication info.
  class DataReplicationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Request to query data replication lag duration.
    member lag_duration : ::String, "lagDuration"

    # Request to query the time when data replication will be complete.
    member eta_date_time : ::String, "etaDateTime"

    # Request to query disks replicated.
    member replicated_disks : ::Array(AWS::Mgn::DataReplicationInfoReplicatedDisk), "replicatedDisks"

    # Request to query the data replication state.
    member data_replication_state : (AWS::Mgn::DataReplicationState | ::String), "dataReplicationState", converter: AWS::Mgn::Converters::DataReplicationState

    # Request to query whether data replication has been initiated.
    member data_replication_initiation : AWS::Mgn::DataReplicationInitiation, "dataReplicationInitiation"

    # Error in obtaining data replication info.
    member data_replication_error : AWS::Mgn::DataReplicationError, "dataReplicationError"

    # Request to query data replication last snapshot time.
    member last_snapshot_date_time : ::String, "lastSnapshotDateTime"

    # Replication server instance ID.
    member replicator_id : ::String, "replicatorId"

    # The ARN of the AWS Outpost that hosts the staging area, when the
    # staging area subnet is on an Outpost.
    member staging_outpost_arn : ::String, "stagingOutpostArn"

    define_shape_methods
  end

  # Request to query disks replicated.
  class DataReplicationInfoReplicatedDisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Request to query device name.
    member device_name : ::String, "deviceName"

    # Request to query total amount of data replicated in bytes.
    member total_storage_bytes : ::Int64, "totalStorageBytes", default: 0_i64

    # Request to query amount of data replicated in bytes.
    member replicated_storage_bytes : ::Int64, "replicatedStorageBytes", default: 0_i64

    # Request to query amount of data rescanned in bytes.
    member rescanned_storage_bytes : ::Int64, "rescannedStorageBytes", default: 0_i64

    # Request to query data replication backlog size in bytes.
    member backlogged_storage_bytes : ::Int64, "backloggedStorageBytes", default: 0_i64

    define_shape_methods
  end

  # Data replication initiation.
  class DataReplicationInitiation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Request to query data initiation start date and time.
    member start_date_time : ::String, "startDateTime"

    # Request to query next data initiation date and time.
    member next_attempt_date_time : ::String, "nextAttemptDateTime"

    # Request to query data initiation steps.
    member steps : ::Array(AWS::Mgn::DataReplicationInitiationStep), "steps"

    define_shape_methods
  end

  # Data replication initiation step.
  class DataReplicationInitiationStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Request to query data initiation step name.
    member name : (AWS::Mgn::DataReplicationInitiationStepName | ::String), "name", converter: AWS::Mgn::Converters::DataReplicationInitiationStepName

    # Request to query data initiation status.
    member status : (AWS::Mgn::DataReplicationInitiationStepStatus | ::String), "status", converter: AWS::Mgn::Converters::DataReplicationInitiationStepStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::DataReplicationInitiationStepName, DataReplicationInitiationStepName,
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
    {SetupFsxProxy, "SETUP_FSX_PROXY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::DataReplicationInitiationStepStatus, DataReplicationInitiationStepStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::DataReplicationState, DataReplicationState,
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
    {PendingSnapshotShipping, "PENDING_SNAPSHOT_SHIPPING", ""},
    {ShippingSnapshot, "SHIPPING_SNAPSHOT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::DefinitionType, DefinitionType,
    {Migration, "MIGRATION", ""},
    {NewNetwork, "NEW_NETWORK", ""},
  )

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Application ID.
    member application_id : ::String, "applicationID", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Delete Connector request connector ID.
    member connector_id : ::String, "connectorID", required: true

    define_shape_methods
  end

  class DeleteJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to delete Job from service by Job ID.
    member job_id : ::String, "jobID", required: true

    # Request to delete Job from service by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class DeleteJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLaunchConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of resource to be deleted.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID", required: true

    define_shape_methods
  end

  class DeleteLaunchConfigurationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNetworkMigrationDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration definition to delete.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    define_shape_methods
  end

  class DeleteNetworkMigrationDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::DeleteOnTermination, DeleteOnTermination,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # An operation that deletes a construct from the mapping.
  class DeleteOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeleteRemoteSourceActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the source action to delete.
    member remote_source_action_id : ::String, "remoteSourceActionID", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class DeleteRemoteSourceActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteReplicationConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to delete Replication Configuration Template from service by
    # Replication Configuration Template ID.
    member replication_configuration_template_id : ::String, "replicationConfigurationTemplateID", required: true

    define_shape_methods
  end

  class DeleteReplicationConfigurationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to delete Source Server from service by Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Request to delete Source Server from service by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class DeleteSourceServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVcenterClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of resource to be deleted.
    member vcenter_client_id : ::String, "vcenterClientID", required: true

    define_shape_methods
  end

  class DeleteWaveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Wave ID.
    member wave_id : ::String, "waveID", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class DeleteWaveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeJobLogItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to describe Job log job ID.
    member job_id : ::String, "jobID", required: true

    # Request to describe Job log item maximum results.
    member max_results : ::Int32, "maxResults"

    # Request to describe Job log next token.
    member next_token : ::String, "nextToken"

    # Request to describe Job log Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class DescribeJobLogItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Request to describe Job log response items.
    member items : ::Array(AWS::Mgn::JobLog), "items"

    # Request to describe Job log response next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Request to describe Job log filters.
    member filters : AWS::Mgn::DescribeJobsRequestFilters, "filters"

    # Request to describe job log items by max results.
    member max_results : ::Int32, "maxResults"

    # Request to describe job log items by next token.
    member next_token : ::String, "nextToken"

    # Request to describe job log items by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Request to describe Job log filters.
  class DescribeJobsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Request to describe Job log filters by job ID.
    member job_i_ds : ::Array(::String), "jobIDs"

    # Request to describe Job log filters by date.
    member from_date : ::String, "fromDate"

    # Request to describe job log items by last date.
    member to_date : ::String, "toDate"

    define_shape_methods
  end

  class DescribeJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Request to describe Job log items.
    member items : ::Array(AWS::Mgn::Job), "items"

    # Request to describe Job response by next token.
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

    # Next pagination token returned from
    # DescribeLaunchConfigurationTemplates.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeLaunchConfigurationTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of items returned by DescribeLaunchConfigurationTemplates.
    member items : ::Array(AWS::Mgn::LaunchConfigurationTemplate), "items"

    # Next pagination token returned from
    # DescribeLaunchConfigurationTemplates.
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

  class DescribeReplicationConfigurationTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Request to describe Replication Configuration template by template
    # IDs.
    member replication_configuration_template_i_ds : ::Array(::String), "replicationConfigurationTemplateIDs"

    # Request to describe Replication Configuration template by max results.
    member max_results : ::Int32, "maxResults"

    # Request to describe Replication Configuration template by next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeReplicationConfigurationTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Request to describe Replication Configuration template by items.
    member items : ::Array(AWS::Mgn::ReplicationConfigurationTemplate), "items"

    # Request to describe Replication Configuration template by next token.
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

    # Request to filter Source Servers list.
    member filters : AWS::Mgn::DescribeSourceServersRequestFilters, "filters"

    # Request to filter Source Servers list by maximum results.
    member max_results : ::Int32, "maxResults"

    # Request to filter Source Servers list by next token.
    member next_token : ::String, "nextToken"

    # Request to filter Source Servers list by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Request to filter Source Servers list.
  class DescribeSourceServersRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Request to filter Source Servers list by Source Server ID.
    member source_server_i_ds : ::Array(::String), "sourceServerIDs"

    # Request to filter Source Servers list by archived.
    member is_archived : ::Bool, "isArchived"

    # Request to filter Source Servers list by replication type.
    member replication_types : ::Array((AWS::Mgn::ReplicationType | ::String)), "replicationTypes", converter: ::JSON::ArrayConverter(AWS::Mgn::Converters::ReplicationType)

    # Request to filter Source Servers list by life cycle states.
    member life_cycle_states : ::Array((AWS::Mgn::LifeCycleState | ::String)), "lifeCycleStates", converter: ::JSON::ArrayConverter(AWS::Mgn::Converters::LifeCycleState)

    # Request to filter Source Servers list by application IDs.
    member application_i_ds : ::Array(::String), "applicationIDs"

    define_shape_methods
  end

  class DescribeSourceServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of returned Source Servers.
    member items : ::Array(AWS::Mgn::SourceServer), "items"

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

  class DescribeVcenterClientsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum results to be returned in DescribeVcenterClients.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next pagination token to be provided for DescribeVcenterClients.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class DescribeVcenterClientsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of items returned by DescribeVcenterClients.
    member items : ::Array(AWS::Mgn::VcenterClient), "items"

    # Next pagination token returned from DescribeVcenterClients.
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

  class DisassociateApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Wave ID.
    member wave_id : ::String, "waveID", required: true

    # **Required.**
    # Application IDs list.
    member application_i_ds : ::Array(::String), "applicationIDs", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class DisassociateApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateSourceServersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Application ID.
    member application_id : ::String, "applicationID", required: true

    # **Required.**
    # Source server IDs list.
    member source_server_i_ds : ::Array(::String), "sourceServerIDs", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class DisassociateSourceServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisconnectFromServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to disconnect Source Server from service by Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Request to disconnect Source Server from service by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # The disk identifier.
  class Disk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The disk or device name.
    member device_name : ::String, "deviceName"

    # The amount of storage on the disk in bytes.
    member bytes : ::Int64, "bytes", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::EncryptionAlgorithm, EncryptionAlgorithm,
    {Sha256, "SHA256", ""},
  )

  # S3 configuration for the source import file to be enriched.
  class EnrichmentSourceS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the S3 bucket containing the source import file.
    member s3_bucket : ::String, "s3Bucket", required: true

    # **Required.**
    # The AWS account ID of the S3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner", required: true

    # **Required.**
    # The S3 key (path) for the source import file.
    member s3_key : ::String, "s3Key", required: true

    define_shape_methods
  end

  # S3 configuration for storing the enriched import file.
  class EnrichmentTargetS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the S3 bucket where the enriched import file will be
    # stored.
    member s3_bucket : ::String, "s3Bucket", required: true

    # **Required.**
    # The AWS account ID of the target S3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner", required: true

    # **Required.**
    # The S3 key (path) where the enriched import file will be stored.
    member s3_key : ::String, "s3Key", required: true

    define_shape_methods
  end

  # Error details.
  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error details message.
    member message : ::String, "message"

    # Error details code.
    member code : ::String, "code"

    # Error details resourceId.
    member resource_id : ::String, "resourceId"

    # Error details resourceType.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ExecutionStage, ExecutionStage,
    {Mapping, "MAPPING", ""},
    {CodeGeneration, "CODE_GENERATION", ""},
    {Deploy, "DEPLOY", ""},
    {DeployedStacksDeletion, "DEPLOYED_STACKS_DELETION", ""},
    {Analyze, "ANALYZE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ExecutionStageActivity, ExecutionStageActivity,
    {Mapping, "MAPPING", ""},
    {MappingUpdate, "MAPPING_UPDATE", ""},
    {CodeGeneration, "CODE_GENERATION", ""},
    {Deploy, "DEPLOY", ""},
    {DeployedStacksDeletion, "DEPLOYED_STACKS_DELETION", ""},
    {Analyze, "ANALYZE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ExecutionStatus, ExecutionStatus,
    {Pending, "PENDING", ""},
    {Started, "STARTED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Export errors data.
  class ExportErrorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Export errors data raw error.
    member raw_error : ::String, "rawError"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ExportStatus, ExportStatus,
    {Pending, "PENDING", ""},
    {Started, "STARTED", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # Export task.
  class ExportTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Export task id.
    member export_id : ::String, "exportID"

    # ExportTask arn.
    member arn : ::String, "arn"

    # Export task s3 bucket.
    member s3_bucket : ::String, "s3Bucket"

    # Export task s3 key.
    member s3_key : ::String, "s3Key"

    # Export task s3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    # Export task creation datetime.
    member creation_date_time : ::String, "creationDateTime"

    # Export task end datetime.
    member end_date_time : ::String, "endDateTime"

    # Export task status.
    member status : (AWS::Mgn::ExportStatus | ::String), "status", converter: AWS::Mgn::Converters::ExportStatus

    # Export task progress percentage.
    member progress_percentage : ::Float32, "progressPercentage", converter: AWS::JSON::Float32Converter

    # Export task summary.
    member summary : AWS::Mgn::ExportTaskSummary, "summary"

    # Export task tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " export_id="
      @export_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", s3_bucket="
      @s3_bucket.inspect(io)
      io << ", s3_key="
      @s3_key.inspect(io)
      io << ", s3_bucket_owner="
      @s3_bucket_owner.inspect(io)
      io << ", creation_date_time="
      @creation_date_time.inspect(io)
      io << ", end_date_time="
      @end_date_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", progress_percentage="
      @progress_percentage.inspect(io)
      io << ", summary="
      @summary.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Export task error.
  class ExportTaskError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Export task error datetime.
    member error_date_time : ::String, "errorDateTime"

    # Export task error data.
    member error_data : AWS::Mgn::ExportErrorData, "errorData"

    define_shape_methods
  end

  # Export task summary.
  class ExportTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Export task summary servers count.
    member servers_count : ::Int64, "serversCount", default: 0_i64

    # Export task summary applications count.
    member applications_count : ::Int64, "applicationsCount", default: 0_i64

    # Export task summary waves count.
    member waves_count : ::Int64, "wavesCount", default: 0_i64

    define_shape_methods
  end

  class FinalizeCutoverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to finalize Cutover by Source Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Request to finalize Cutover by Source Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::FirstBoot, FirstBoot,
    {Waiting, "WAITING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Unknown, "UNKNOWN", ""},
    {Stopped, "STOPPED", ""},
  )

  # FSx for ONTAP storage configuration.
  class FsxOntapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # FSx ONTAP configuration storage virtual machine ID.
    member storage_virtual_machine_id : ::String, "storageVirtualMachineId", required: true

    # **Required.**
    # FSx ONTAP configuration credentials secret ARN.
    member credentials_secret_arn : ::String, "credentialsSecretArn", required: true

    define_shape_methods
  end

  class GetLaunchConfigurationDefaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to get the launch configuration defaults by Source Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Request to get the launch configuration defaults by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class GetLaunchConfigurationDefaultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source Server ID of the launch configuration defaults.
    member source_server_id : ::String, "sourceServerID"

    # Disks up to this size, in GiB, use the small volume configuration, and
    # larger disks use the large one. `0` means every disk uses the large
    # one.
    member small_volume_max_size : ::Int64, "smallVolumeMaxSize", default: 0_i64

    # Volume configuration for disks up to `smallVolumeMaxSize`. Omitted
    # when none of its fields is set.
    member small_volume_configuration : AWS::Mgn::SourceServerVolumeConfiguration, "smallVolumeConfiguration"

    # Volume configuration for disks larger than `smallVolumeMaxSize`.
    # Omitted when none of its fields is set.
    member large_volume_configuration : AWS::Mgn::SourceServerVolumeConfiguration, "largeVolumeConfiguration"

    define_shape_methods
  end

  class GetLaunchConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to get Launch Configuration information by Source Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Request to get Launch Configuration information by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class GetNetworkMigrationDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration definition to retrieve.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    define_shape_methods
  end

  class GetNetworkMigrationMapperSegmentConstructRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the mapper segment.
    member segment_id : ::String, "segmentID", required: true

    # **Required.**
    # The unique identifier of the construct within the segment.
    member construct_id : ::String, "constructID", required: true

    define_shape_methods
  end

  class GetNetworkMigrationMapperSegmentConstructResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The construct metadata including type, name, and configuration.
    member construct : AWS::Mgn::NetworkMigrationMapperSegmentConstruct, "construct"

    define_shape_methods
  end

  class GetReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to get Replication Configuration by Source Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Request to get Replication Configuration by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Identification hints.
  class IdentificationHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # FQDN address identification hint.
    member fqdn : ::String, "fqdn"

    # Hostname identification hint.
    member hostname : ::String, "hostname"

    # vmWare UUID identification hint.
    member vm_ware_uuid : ::String, "vmWareUuid"

    # AWS Instance ID identification hint.
    member aws_instance_id : ::String, "awsInstanceID"

    # vCenter VM path identification hint.
    member vm_path : ::String, "vmPath"

    define_shape_methods
  end

  # Import error data.
  class ImportErrorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Import error data source server ID.
    member source_server_id : ::String, "sourceServerID"

    # Import error data application ID.
    member application_id : ::String, "applicationID"

    # Import error data wave id.
    member wave_id : ::String, "waveID"

    # Import error data ec2 LaunchTemplate ID.
    member ec2_launch_template_id : ::String, "ec2LaunchTemplateID"

    # Import error data row number.
    member row_number : ::Int64, "rowNumber", default: 0_i64

    # Import error data raw error.
    member raw_error : ::String, "rawError"

    # Import error data source account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ImportErrorType, ImportErrorType,
    {ValidationError, "VALIDATION_ERROR", ""},
    {ProcessingError, "PROCESSING_ERROR", ""},
  )

  # Details about an import file enrichment job.
  class ImportFileEnrichment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the import file enrichment job.
    member job_id : ::String, "jobID"

    # The timestamp when the enrichment job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the enrichment job completed or failed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the import file enrichment job.
    member status : (AWS::Mgn::ImportFileEnrichmentStatus | ::String), "status", converter: AWS::Mgn::Converters::ImportFileEnrichmentStatus

    # Detailed status information about the enrichment job.
    member status_details : ::String, "statusDetails"

    # The checksum of the enriched file for integrity verification.
    member checksum : AWS::Mgn::Checksum, "checksum"

    # The target S3 configuration for the enriched import file.
    member s3_bucket_target : AWS::Mgn::EnrichmentTargetS3Configuration, "s3BucketTarget"

    define_shape_methods
  end

  # The status of an import file enrichment job. Can be PENDING, STARTED,
  # FAILED, SUCCEEDED, or SUCCEEDED_WITH_WARNINGS.
  ::AWS::Core.define_aws_enum(::AWS::Mgn::ImportFileEnrichmentStatus, ImportFileEnrichmentStatus,
    {Pending, "PENDING", ""},
    {Started, "STARTED", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {SucceededWithWarnings, "SUCCEEDED_WITH_WARNINGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ImportStatus, ImportStatus,
    {Pending, "PENDING", ""},
    {Started, "STARTED", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # Import task.
  class ImportTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Import task id.
    member import_id : ::String, "importID"

    # ImportTask arn.
    member arn : ::String, "arn"

    # Import task s3 bucket source.
    member s3_bucket_source : AWS::Mgn::S3BucketSource, "s3BucketSource"

    # Import task creation datetime.
    member creation_date_time : ::String, "creationDateTime"

    # Import task end datetime.
    member end_date_time : ::String, "endDateTime"

    # Import task status.
    member status : (AWS::Mgn::ImportStatus | ::String), "status", converter: AWS::Mgn::Converters::ImportStatus

    # Import task progress percentage.
    member progress_percentage : ::Float32, "progressPercentage", converter: AWS::JSON::Float32Converter

    # Import task summary.
    member summary : AWS::Mgn::ImportTaskSummary, "summary"

    # Import task tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_id="
      @import_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", s3_bucket_source="
      @s3_bucket_source.inspect(io)
      io << ", creation_date_time="
      @creation_date_time.inspect(io)
      io << ", end_date_time="
      @end_date_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", progress_percentage="
      @progress_percentage.inspect(io)
      io << ", summary="
      @summary.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Import task error.
  class ImportTaskError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Import task error datetime.
    member error_date_time : ::String, "errorDateTime"

    # Import task error type.
    member error_type : (AWS::Mgn::ImportErrorType | ::String), "errorType", converter: AWS::Mgn::Converters::ImportErrorType

    # Import task error data.
    member error_data : AWS::Mgn::ImportErrorData, "errorData"

    define_shape_methods
  end

  # Import task summary.
  class ImportTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Import task summary waves.
    member waves : AWS::Mgn::ImportTaskSummaryWaves, "waves"

    # Import task summary applications.
    member applications : AWS::Mgn::ImportTaskSummaryApplications, "applications"

    # Import task summary servers.
    member servers : AWS::Mgn::ImportTaskSummaryServers, "servers"

    define_shape_methods
  end

  # Import task summary applications.
  class ImportTaskSummaryApplications
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Import task summary applications created count.
    member created_count : ::Int64, "createdCount", default: 0_i64

    # Import task summary applications modified count.
    member modified_count : ::Int64, "modifiedCount", default: 0_i64

    define_shape_methods
  end

  # Import task summary servers.
  class ImportTaskSummaryServers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Import task summary servers created count.
    member created_count : ::Int64, "createdCount", default: 0_i64

    # Import task summary servers modified count.
    member modified_count : ::Int64, "modifiedCount", default: 0_i64

    define_shape_methods
  end

  # Import task summary waves.
  class ImportTaskSummaryWaves
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Import task summary waves created count.
    member created_count : ::Int64, "createdCount", default: 0_i64

    # Import task summary waves modified count.
    member modified_count : ::Int64, "modifiedCount", default: 0_i64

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

  ::AWS::Core.define_aws_enum(::AWS::Mgn::InitiatedBy, InitiatedBy,
    {StartTest, "START_TEST", ""},
    {StartCutover, "START_CUTOVER", ""},
    {Diagnostic, "DIAGNOSTIC", ""},
    {Terminate, "TERMINATE", ""},
  )

  # The level that a network migration insight applies to: the run, a
  # segment, or a construct.
  ::AWS::Core.define_aws_enum(::AWS::Mgn::InsightLevel, InsightLevel,
    {Run, "RUN", ""},
    {Segment, "SEGMENT", ""},
    {Construct, "CONSTRUCT", ""},
  )

  # The content of a network migration insight.
  class InsightMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A stable identifier for the kind of insight.
    member code : ::String, "code"

    # The human-readable insight message.
    member message : ::String, "message"

    # The topic that the insight relates to.
    member topic : ::String, "topic"

    define_shape_methods
  end

  # The job type or API name that produced a network migration insight.
  ::AWS::Core.define_aws_enum(::AWS::Mgn::InsightProducerName, InsightProducerName,
    {Mapping, "MAPPING", ""},
    {MappingUpdate, "MAPPING_UPDATE", ""},
    {CodeGeneration, "CODE_GENERATION", ""},
    {Deploy, "DEPLOY", ""},
    {DeployedStacksDeletion, "DEPLOYED_STACKS_DELETION", ""},
    {Analyze, "ANALYZE", ""},
  )

  # Whether a network migration insight was produced by a job or by an API
  # request.
  ::AWS::Core.define_aws_enum(::AWS::Mgn::InsightProducerType, InsightProducerType,
    {Job, "JOB", ""},
    {Api, "API", ""},
  )

  # The type of a network migration insight.
  ::AWS::Core.define_aws_enum(::AWS::Mgn::InsightType, InsightType,
    {IntentGap, "INTENT_GAP", ""},
    {Warning, "WARNING", ""},
    {Question, "QUESTION", ""},
    {Info, "INFO", ""},
    {Error, "ERROR", ""},
    {Context, "CONTEXT", ""},
    {Excluded, "EXCLUDED", ""},
    {BehaviorChange, "BEHAVIOR_CHANGE", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The server encountered an unexpected condition that prevented it from
    # fulfilling the request. The request will be retried again after x
    # seconds.
    member retry_after_seconds : ::Int64, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The server encountered an unexpected condition that prevented it from
  # fulfilling the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::InternetProtocol, InternetProtocol,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
  )

  # The strategy for assigning IP addresses during the enrichment process.
  # STATIC assigns fixed IP addresses, while DYNAMIC allows for dynamic IP
  # allocation.
  ::AWS::Core.define_aws_enum(::AWS::Mgn::IpAssignmentStrategy, IpAssignmentStrategy,
    {Static, "STATIC", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  # Job.
  class Job
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Job ID.
    member job_id : ::String, "jobID", required: true

    # the ARN of the specific Job.
    member arn : ::String, "arn"

    # Job type.
    member type_ : (AWS::Mgn::JobType | ::String), "type", converter: AWS::Mgn::Converters::JobType

    # Job initiated by field.
    member initiated_by : (AWS::Mgn::InitiatedBy | ::String), "initiatedBy", converter: AWS::Mgn::Converters::InitiatedBy

    # Job creation time.
    member creation_date_time : ::String, "creationDateTime"

    # Job end time.
    member end_date_time : ::String, "endDateTime"

    # Job status.
    member status : (AWS::Mgn::JobStatus | ::String), "status", converter: AWS::Mgn::Converters::JobStatus

    # Servers participating in a specific Job.
    member participating_servers : ::Array(AWS::Mgn::ParticipatingServer), "participatingServers"

    # Tags associated with specific Job.
    member tags : ::Hash(::String, ::String), "tags"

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
      io << ">"
    end
  end

  # Job log.
  class JobLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Job log event date and time.
    member log_date_time : ::String, "logDateTime"

    # Job log event.
    member event : (AWS::Mgn::JobLogEvent | ::String), "event", converter: AWS::Mgn::Converters::JobLogEvent

    # Job event data
    member event_data : AWS::Mgn::JobLogEventData, "eventData"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::JobLogEvent, JobLogEvent,
    {JobStart, "JOB_START", ""},
    {ServerSkipped, "SERVER_SKIPPED", ""},
    {CleanupStart, "CLEANUP_START", ""},
    {CleanupEnd, "CLEANUP_END", ""},
    {CleanupFail, "CLEANUP_FAIL", ""},
    {SnapshotStart, "SNAPSHOT_START", ""},
    {SnapshotEnd, "SNAPSHOT_END", ""},
    {SnapshotFail, "SNAPSHOT_FAIL", ""},
    {UsingPreviousSnapshot, "USING_PREVIOUS_SNAPSHOT", ""},
    {ConversionStart, "CONVERSION_START", ""},
    {ConversionEnd, "CONVERSION_END", ""},
    {ConversionFail, "CONVERSION_FAIL", ""},
    {LaunchStart, "LAUNCH_START", ""},
    {LaunchFailed, "LAUNCH_FAILED", ""},
    {JobCancel, "JOB_CANCEL", ""},
    {JobEnd, "JOB_END", ""},
  )

  # Job log data
  class JobLogEventData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Job Event Source Server ID.
    member source_server_id : ::String, "sourceServerID"

    # Job Event conversion Server ID.
    member conversion_server_id : ::String, "conversionServerID"

    # Job Event Target instance ID.
    member target_instance_id : ::String, "targetInstanceID"

    # Job error.
    member raw_error : ::String, "rawError"

    # Retries for this operation.
    member attempt_count : ::Int32, "attemptCount"

    # The maximum number of retries that will be attempted if this operation
    # failed.
    member max_attempts_count : ::Int32, "maxAttemptsCount"

    define_shape_methods
  end

  # Launch Status of the Job Post Launch Actions.
  class JobPostLaunchActionsLaunchStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # AWS Systems Manager's Document of the Job Post Launch Actions.
    member ssm_document : AWS::Mgn::SsmDocument, "ssmDocument"

    # AWS Systems Manager Document type.
    member ssm_document_type : (AWS::Mgn::SsmDocumentType | ::String), "ssmDocumentType", converter: AWS::Mgn::Converters::SsmDocumentType

    # AWS Systems Manager Document's execution ID of the Job Post Launch
    # Actions.
    member execution_id : ::String, "executionID"

    # AWS Systems Manager Document's execution status.
    member execution_status : (AWS::Mgn::PostLaunchActionExecutionStatus | ::String), "executionStatus", converter: AWS::Mgn::Converters::PostLaunchActionExecutionStatus

    # AWS Systems Manager Document's failure reason.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::JobStatus, JobStatus,
    {Pending, "PENDING", ""},
    {Started, "STARTED", ""},
    {Completed, "COMPLETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::JobType, JobType,
    {Launch, "LAUNCH", ""},
    {Terminate, "TERMINATE", ""},
  )

  # Last known check performed on a launched instance.
  class LastKnownCheck
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Last known check type.
    member type_ : (AWS::Mgn::LastKnownCheckType | ::String), "type", converter: AWS::Mgn::Converters::LastKnownCheckType

    # Last known check name.
    member name : ::String, "name"

    # Last known check status.
    member status : (AWS::Mgn::LastKnownCheckStatus | ::String), "status", converter: AWS::Mgn::Converters::LastKnownCheckStatus

    # Last known check error.
    member error : ::String, "error"

    # Last known check timestamp.
    member checked_at : ::Time, "checkedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::LastKnownCheckStatus, LastKnownCheckStatus,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Pending, "PENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::LastKnownCheckType, LastKnownCheckType,
    {Ec2, "EC2", ""},
    {FSx, "FSx", ""},
  )

  class LaunchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Launch configuration Source Server ID.
    member source_server_id : ::String, "sourceServerID"

    # Launch configuration name.
    member name : ::String, "name"

    # Launch configuration EC2 Launch template ID.
    member ec2_launch_template_id : ::String, "ec2LaunchTemplateID"

    # Launch disposition for launch configuration.
    member launch_disposition : (AWS::Mgn::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Mgn::Converters::LaunchDisposition

    # Launch configuration Target instance type right sizing method.
    member target_instance_type_right_sizing_method : (AWS::Mgn::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Mgn::Converters::TargetInstanceTypeRightSizingMethod

    # Copy Private IP during Launch Configuration.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Copy Tags during Launch Configuration.
    member copy_tags : ::Bool, "copyTags"

    # Launch configuration OS licensing.
    member licensing : AWS::Mgn::Licensing, "licensing"

    # Launch configuration boot mode.
    member boot_mode : (AWS::Mgn::BootMode | ::String), "bootMode", converter: AWS::Mgn::Converters::BootMode

    member post_launch_actions : AWS::Mgn::PostLaunchActions, "postLaunchActions"

    # Enable map auto tagging.
    member enable_map_auto_tagging : ::Bool, "enableMapAutoTagging"

    # Map auto tagging MPE ID.
    member map_auto_tagging_mpe_id : ::String, "mapAutoTaggingMpeID"

    # Map auto tagging key.
    member map_auto_tagging_key : ::String, "mapAutoTaggingKey"

    define_shape_methods
  end

  class LaunchConfigurationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the Launch Configuration Template.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID", required: true

    # ARN of the Launch Configuration Template.
    member arn : ::String, "arn"

    # Post Launch Actions of the Launch Configuration Template.
    member post_launch_actions : AWS::Mgn::PostLaunchActions, "postLaunchActions"

    # Enable map auto tagging.
    member enable_map_auto_tagging : ::Bool, "enableMapAutoTagging"

    # Launch configuration template map auto tagging MPE ID.
    member map_auto_tagging_mpe_id : ::String, "mapAutoTaggingMpeID"

    # Launch configuration template map auto tagging key.
    member map_auto_tagging_key : ::String, "mapAutoTaggingKey"

    # Tags of the Launch Configuration Template.
    member tags : ::Hash(::String, ::String), "tags"

    # EC2 launch template ID.
    member ec2_launch_template_id : ::String, "ec2LaunchTemplateID"

    # Launch disposition.
    member launch_disposition : (AWS::Mgn::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Mgn::Converters::LaunchDisposition

    # Target instance type right-sizing method.
    member target_instance_type_right_sizing_method : (AWS::Mgn::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Mgn::Converters::TargetInstanceTypeRightSizingMethod

    # Copy private Ip.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Associate public Ip address.
    member associate_public_ip_address : ::Bool, "associatePublicIpAddress"

    # Copy tags.
    member copy_tags : ::Bool, "copyTags"

    member licensing : AWS::Mgn::Licensing, "licensing"

    # Launch configuration template boot mode.
    member boot_mode : (AWS::Mgn::BootMode | ::String), "bootMode", converter: AWS::Mgn::Converters::BootMode

    # Small volume maximum size.
    member small_volume_max_size : ::Int64, "smallVolumeMaxSize", default: 0_i64

    # Small volume config.
    member small_volume_conf : AWS::Mgn::LaunchTemplateDiskConf, "smallVolumeConf"

    # Large volume config.
    member large_volume_conf : AWS::Mgn::LaunchTemplateDiskConf, "largeVolumeConf"

    # Enable parameters encryption.
    member enable_parameters_encryption : ::Bool, "enableParametersEncryption"

    # Parameters encryption key.
    member parameters_encryption_key : ::String, "parametersEncryptionKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " launch_configuration_template_id="
      @launch_configuration_template_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", post_launch_actions="
      @post_launch_actions.inspect(io)
      io << ", enable_map_auto_tagging="
      @enable_map_auto_tagging.inspect(io)
      io << ", map_auto_tagging_mpe_id="
      @map_auto_tagging_mpe_id.inspect(io)
      io << ", map_auto_tagging_key="
      @map_auto_tagging_key.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", ec2_launch_template_id="
      @ec2_launch_template_id.inspect(io)
      io << ", launch_disposition="
      @launch_disposition.inspect(io)
      io << ", target_instance_type_right_sizing_method="
      @target_instance_type_right_sizing_method.inspect(io)
      io << ", copy_private_ip="
      @copy_private_ip.inspect(io)
      io << ", associate_public_ip_address="
      @associate_public_ip_address.inspect(io)
      io << ", copy_tags="
      @copy_tags.inspect(io)
      io << ", licensing="
      @licensing.inspect(io)
      io << ", boot_mode="
      @boot_mode.inspect(io)
      io << ", small_volume_max_size="
      @small_volume_max_size.inspect(io)
      io << ", small_volume_conf="
      @small_volume_conf.inspect(io)
      io << ", large_volume_conf="
      @large_volume_conf.inspect(io)
      io << ", enable_parameters_encryption="
      @enable_parameters_encryption.inspect(io)
      io << ", parameters_encryption_key="
      @parameters_encryption_key.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::LaunchDisposition, LaunchDisposition,
    {Stopped, "STOPPED", ""},
    {Started, "STARTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::LaunchStatus, LaunchStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Launched, "LAUNCHED", ""},
    {Failed, "FAILED", ""},
    {Terminated, "TERMINATED", ""},
  )

  # Launch template disk configuration.
  class LaunchTemplateDiskConf
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Launch template disk volume type configuration.
    member volume_type : (AWS::Mgn::VolumeType | ::String), "volumeType", converter: AWS::Mgn::Converters::VolumeType

    # Launch template disk iops configuration.
    member iops : ::Int64, "iops"

    # Launch template disk throughput configuration.
    member throughput : ::Int64, "throughput"

    # Launch template disk volume initialization rate configuration.
    member volume_initialization_rate : ::Int64, "volumeInitializationRate"

    # Launch template disk delete on termination configuration.
    member delete_on_termination : ::Bool, "deleteOnTermination"

    define_shape_methods
  end

  # Launched instance.
  class LaunchedInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Launched instance EC2 ID.
    member ec2_instance_id : ::String, "ec2InstanceID"

    # Launched instance Job ID.
    member job_id : ::String, "jobID"

    # Launched instance first boot.
    member first_boot : (AWS::Mgn::FirstBoot | ::String), "firstBoot", converter: AWS::Mgn::Converters::FirstBoot

    # Launched instance last known checks.
    member last_known_checks : ::Array(AWS::Mgn::LastKnownCheck), "lastKnownChecks"

    # Launched instance last known FSx checks status.
    member last_known_fsx_checks_status : (AWS::Mgn::LastKnownCheckStatus | ::String), "lastKnownFsxChecksStatus", converter: AWS::Mgn::Converters::LastKnownCheckStatus

    define_shape_methods
  end

  # Configure Licensing.
  class Licensing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configure BYOL OS licensing.
    member os_byol : ::Bool, "osByol"

    define_shape_methods
  end

  # Lifecycle.
  class LifeCycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lifecycle added to service date and time.
    member added_to_service_date_time : ::String, "addedToServiceDateTime"

    # Lifecycle replication initiation date and time.
    member first_byte_date_time : ::String, "firstByteDateTime"

    # Lifecycle elapsed time and duration.
    member elapsed_replication_duration : ::String, "elapsedReplicationDuration"

    # Lifecycle last seen date and time.
    member last_seen_by_service_date_time : ::String, "lastSeenByServiceDateTime"

    # Lifecycle last Test.
    member last_test : AWS::Mgn::LifeCycleLastTest, "lastTest"

    # Lifecycle last Cutover.
    member last_cutover : AWS::Mgn::LifeCycleLastCutover, "lastCutover"

    # Lifecycle state.
    member state : (AWS::Mgn::LifeCycleState | ::String), "state", converter: AWS::Mgn::Converters::LifeCycleState

    define_shape_methods
  end

  # Lifecycle last Cutover .
  class LifeCycleLastCutover
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lifecycle last Cutover initiated.
    member initiated : AWS::Mgn::LifeCycleLastCutoverInitiated, "initiated"

    # Lifecycle last Cutover reverted.
    member reverted : AWS::Mgn::LifeCycleLastCutoverReverted, "reverted"

    # Lifecycle Cutover finalized date and time.
    member finalized : AWS::Mgn::LifeCycleLastCutoverFinalized, "finalized"

    define_shape_methods
  end

  # Lifecycle Cutover finalized
  class LifeCycleLastCutoverFinalized
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lifecycle Cutover finalized date and time.
    member api_call_date_time : ::String, "apiCallDateTime"

    define_shape_methods
  end

  # Lifecycle last Cutover initiated.
  class LifeCycleLastCutoverInitiated
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member api_call_date_time : ::String, "apiCallDateTime"

    # Lifecycle last Cutover initiated by Job ID.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  # Lifecycle last Cutover reverted.
  class LifeCycleLastCutoverReverted
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lifecycle last Cutover reverted API call date time.
    member api_call_date_time : ::String, "apiCallDateTime"

    define_shape_methods
  end

  # Lifecycle last Test.
  class LifeCycleLastTest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lifecycle last Test initiated.
    member initiated : AWS::Mgn::LifeCycleLastTestInitiated, "initiated"

    # Lifecycle last Test reverted.
    member reverted : AWS::Mgn::LifeCycleLastTestReverted, "reverted"

    # Lifecycle last Test finalized.
    member finalized : AWS::Mgn::LifeCycleLastTestFinalized, "finalized"

    define_shape_methods
  end

  # Lifecycle last Test finalized.
  class LifeCycleLastTestFinalized
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lifecycle Test finalized API call date and time.
    member api_call_date_time : ::String, "apiCallDateTime"

    define_shape_methods
  end

  # Lifecycle last Test initiated.
  class LifeCycleLastTestInitiated
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lifecycle last Test initiated API call date and time.
    member api_call_date_time : ::String, "apiCallDateTime"

    # Lifecycle last Test initiated Job ID.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  # Lifecycle last Test reverted.
  class LifeCycleLastTestReverted
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lifecycle last Test reverted API call date and time.
    member api_call_date_time : ::String, "apiCallDateTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::LifeCycleState, LifeCycleState,
    {Stopped, "STOPPED", ""},
    {NotReady, "NOT_READY", ""},
    {ReadyForTest, "READY_FOR_TEST", ""},
    {Testing, "TESTING", ""},
    {ReadyForCutover, "READY_FOR_CUTOVER", ""},
    {CuttingOver, "CUTTING_OVER", ""},
    {Cutover, "CUTOVER", ""},
    {Disconnected, "DISCONNECTED", ""},
    {Discovered, "DISCOVERED", ""},
    {PendingInstallation, "PENDING_INSTALLATION", ""},
  )

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Applications list filters.
    member filters : AWS::Mgn::ListApplicationsRequestFilters, "filters"

    # Maximum results to return when listing applications.
    member max_results : ::Int32, "maxResults"

    # Request next token.
    member next_token : ::String, "nextToken"

    # Applications list Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Applications list filters.
  class ListApplicationsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter applications list by application ID.
    member application_i_ds : ::Array(::String), "applicationIDs"

    # Filter applications list by archival status.
    member is_archived : ::Bool, "isArchived"

    # Filter applications list by wave ID.
    member wave_i_ds : ::Array(::String), "waveIDs"

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Applications list.
    member items : ::Array(AWS::Mgn::Application), "items"

    # Response next token.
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

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List Connectors Request filters.
    member filters : AWS::Mgn::ListConnectorsRequestFilters, "filters"

    # List Connectors Request max results.
    member max_results : ::Int32, "maxResults"

    # List Connectors Request next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List Connectors Request Filters.
  class ListConnectorsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List Connectors Request Filters connector IDs.
    member connector_i_ds : ::Array(::String), "connectorIDs"

    define_shape_methods
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List connectors response items.
    member items : ::Array(AWS::Mgn::Connector), "items"

    # List connectors response next token.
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

  # List export errors request.
  class ListExportErrorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List export errors request export id.
    member export_id : ::String, "exportID", required: true

    # List export errors request max results.
    member max_results : ::Int32, "maxResults"

    # List export errors request next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List export errors response.
  class ListExportErrorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List export errors response items.
    member items : ::Array(AWS::Mgn::ExportTaskError), "items"

    # List export errors response next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List export request.
  class ListExportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member filters : AWS::Mgn::ListExportsRequestFilters, "filters"

    # List export request max results.
    member max_results : ::Int32, "maxResults"

    # List export request next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List exports request filters.
  class ListExportsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List exports request filters export ids.
    member export_i_ds : ::Array(::String), "exportIDs"

    define_shape_methods
  end

  # List export response.
  class ListExportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List export response items.
    member items : ::Array(AWS::Mgn::ExportTask), "items"

    # List export response next token.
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

  # List import errors request.
  class ListImportErrorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List import errors request import id.
    member import_id : ::String, "importID", required: true

    # List import errors request max results.
    member max_results : ::Int32, "maxResults"

    # List import errors request next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List imports errors response.
  class ListImportErrorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List imports errors response items.
    member items : ::Array(AWS::Mgn::ImportTaskError), "items"

    # List imports errors response next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing import file enrichment jobs.
  class ListImportFileEnrichmentsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of job IDs to filter by.
    member job_i_ds : ::Array(::String), "jobIDs"

    define_shape_methods
  end

  class ListImportFileEnrichmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters to apply when listing import file enrichment jobs.
    member filters : AWS::Mgn::ListImportFileEnrichmentsFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImportFileEnrichmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of import file enrichment jobs.
    member items : ::Array(AWS::Mgn::ImportFileEnrichment), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List imports request.
  class ListImportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List imports request filters.
    member filters : AWS::Mgn::ListImportsRequestFilters, "filters"

    # List imports request max results.
    member max_results : ::Int32, "maxResults"

    # List imports request next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List imports request filters.
  class ListImportsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List imports request filters import IDs.
    member import_i_ds : ::Array(::String), "importIDs"

    define_shape_methods
  end

  # List import response.
  class ListImportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List import response items.
    member items : ::Array(AWS::Mgn::ImportTask), "items"

    # List import response next token.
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

  # List managed accounts request.
  class ListManagedAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List managed accounts request max results.
    member max_results : ::Int32, "maxResults"

    # List managed accounts request next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List managed accounts response.
  class ListManagedAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List managed accounts response items.
    member items : ::Array(AWS::Mgn::ManagedAccount), "items", required: true

    # List managed accounts response next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing network migration analysis jobs.
  class ListNetworkMigrationAnalysesFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of job IDs to filter by.
    member job_i_ds : ::Array(::String), "jobIDs"

    define_shape_methods
  end

  class ListNetworkMigrationAnalysesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution to list
    # analyses for.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing analysis jobs.
    member filters : AWS::Mgn::ListNetworkMigrationAnalysesFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationAnalysesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of network migration analysis job details.
    member items : ::Array(AWS::Mgn::NetworkMigrationAnalysisJobDetails), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing network migration analysis results.
  class ListNetworkMigrationAnalysisResultsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of VPC IDs to filter results by.
    member vpc_i_ds : ::Array(::String), "vpcIDs"

    define_shape_methods
  end

  class ListNetworkMigrationAnalysisResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing analysis results, such as VPC IDs.
    member filters : AWS::Mgn::ListNetworkMigrationAnalysisResultsFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationAnalysisResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of network migration analysis results.
    member items : ::Array(AWS::Mgn::NetworkMigrationAnalysisResult), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing code generation segments.
  class ListNetworkMigrationCodeGenerationSegmentsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of segment IDs to filter by.
    member segment_i_ds : ::Array(::String), "segmentIDs"

    define_shape_methods
  end

  class ListNetworkMigrationCodeGenerationSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing code generation segments.
    member filters : AWS::Mgn::ListNetworkMigrationCodeGenerationSegmentsFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationCodeGenerationSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of network migration code generation segments.
    member items : ::Array(AWS::Mgn::NetworkMigrationCodeGenerationSegment), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing code generation jobs.
  class ListNetworkMigrationCodeGenerationsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of job IDs to filter by.
    member job_i_ds : ::Array(::String), "jobIDs"

    define_shape_methods
  end

  class ListNetworkMigrationCodeGenerationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing code generation jobs.
    member filters : AWS::Mgn::ListNetworkMigrationCodeGenerationsFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationCodeGenerationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of network migration code generation job details.
    member items : ::Array(AWS::Mgn::NetworkMigrationCodeGenerationJobDetails), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters to apply when listing network migration definitions.
    member filters : AWS::Mgn::ListNetworkMigrationDefinitionsRequestFilters, "filters"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # Filters for listing network migration definitions.
  class ListNetworkMigrationDefinitionsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of definition IDs to filter by.
    member network_migration_definition_i_ds : ::Array(::String), "networkMigrationDefinitionIDs"

    define_shape_methods
  end

  class ListNetworkMigrationDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of network migration definition summaries.
    member items : ::Array(AWS::Mgn::NetworkMigrationDefinitionSummary), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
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

  class ListNetworkMigrationDeployedStacksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationDeployedStacksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of deployed stack details including status and resources.
    member items : ::Array(AWS::Mgn::NetworkMigrationDeployedStackDetails), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing deployer jobs.
  class ListNetworkMigrationDeployerJobFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of job IDs to filter by.
    member job_i_ds : ::Array(::String), "jobIDs"

    define_shape_methods
  end

  class ListNetworkMigrationDeployerJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of deployer job details.
    member items : ::Array(AWS::Mgn::NetworkMigrationDeployerJobDetails), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing deployment jobs.
    member filters : AWS::Mgn::ListNetworkMigrationDeployerJobFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing network migration executions.
  class ListNetworkMigrationExecutionRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of execution IDs to filter by.
    member network_migration_execution_i_ds : ::Array(::String), "networkMigrationExecutionIDs"

    # A list of execution statuses to filter by.
    member network_migration_execution_statuses : ::Array((AWS::Mgn::ExecutionStatus | ::String)), "networkMigrationExecutionStatuses", converter: ::JSON::ArrayConverter(AWS::Mgn::Converters::ExecutionStatus)

    define_shape_methods
  end

  class ListNetworkMigrationExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration definition to list
    # executions for.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing executions, such as status or execution
    # ID.
    member filters : AWS::Mgn::ListNetworkMigrationExecutionRequestFilters, "filters"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListNetworkMigrationExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of network migration execution details.
    member items : ::Array(AWS::Mgn::NetworkMigrationExecution), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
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

  # Filters for listing network migration insights.
  class ListNetworkMigrationInsightsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The insight types to include in the results.
    member insight_types : ::Array((AWS::Mgn::InsightType | ::String)), "insightTypes", converter: ::JSON::ArrayConverter(AWS::Mgn::Converters::InsightType)

    define_shape_methods
  end

  class ListNetworkMigrationInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # The unique identifier of the network migration execution to narrow the
    # results to.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The identifier of the job or API request to narrow the results to.
    member producer_id : ::String, "producerID"

    # The unique identifier of the segment to narrow the results to.
    member segment_id : ::String, "segmentID"

    # The unique identifier of the construct to narrow the results to.
    member construct_id : ::String, "constructID"

    # Filters to apply when listing insights.
    member filters : AWS::Mgn::ListNetworkMigrationInsightsFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of network migration insights.
    member items : ::Array(AWS::Mgn::NetworkMigrationInsight), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing mapper segment constructs.
  class ListNetworkMigrationMapperSegmentConstructsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of construct IDs to filter by.
    member construct_i_ds : ::Array(::String), "constructIDs"

    # A list of construct types to filter by.
    member construct_types : ::Array(::String), "constructTypes"

    define_shape_methods
  end

  class ListNetworkMigrationMapperSegmentConstructsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # **Required.**
    # The unique identifier of the segment to list constructs for.
    member segment_id : ::String, "segmentID", required: true

    # Filters to apply when listing constructs, such as construct type or
    # ID.
    member filters : AWS::Mgn::ListNetworkMigrationMapperSegmentConstructsFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # Whether to return construct properties using their native value types.
    member include_enriched_properties : ::Bool, "includeEnrichedProperties"

    # Whether to return construct-type-specific behavioral configuration.
    member include_configuration : ::Bool, "includeConfiguration"

    define_shape_methods
  end

  class ListNetworkMigrationMapperSegmentConstructsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of mapper segment constructs.
    member items : ::Array(AWS::Mgn::NetworkMigrationMapperSegmentConstruct), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing mapper segments.
  class ListNetworkMigrationMapperSegmentsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of segment IDs to filter by.
    member segment_i_ds : ::Array(::String), "segmentIDs"

    define_shape_methods
  end

  class ListNetworkMigrationMapperSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing segments.
    member filters : AWS::Mgn::ListNetworkMigrationMapperSegmentsFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationMapperSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of mapper segments.
    member items : ::Array(AWS::Mgn::NetworkMigrationMapperSegment), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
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

  # Filters for listing mapping update jobs.
  class ListNetworkMigrationMappingUpdatesFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of job IDs to filter by.
    member job_i_ds : ::Array(::String), "jobIDs"

    define_shape_methods
  end

  class ListNetworkMigrationMappingUpdatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing mapping update jobs.
    member filters : AWS::Mgn::ListNetworkMigrationMappingUpdatesFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationMappingUpdatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of mapping update job details.
    member items : ::Array(AWS::Mgn::NetworkMigrationMappingUpdateJobDetails), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filters for listing network migration mapping jobs.
  class ListNetworkMigrationMappingsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of job IDs to filter by.
    member job_i_ds : ::Array(::String), "jobIDs"

    define_shape_methods
  end

  class ListNetworkMigrationMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # Filters to apply when listing mapping jobs.
    member filters : AWS::Mgn::ListNetworkMigrationMappingsFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworkMigrationMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of network migration mapping job details.
    member items : ::Array(AWS::Mgn::NetworkMigrationMappingJobDetails), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRemoteSourceActionInvocationResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the source server to list invocation results
    # for.
    member source_server_id : ::String, "sourceServerID", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class ListRemoteSourceActionInvocationResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of source action invocation results.
    member items : ::Array(AWS::Mgn::RemoteSourceActionInvocationResult), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRemoteSourceActionInvocationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the job to list invocations for.
    member remote_source_action_job_id : ::String, "remoteSourceActionJobID", required: true

    # Filters to apply when listing invocations, such as source server or
    # status.
    member filters : AWS::Mgn::ListRemoteSourceActionInvocationsRequestFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Filters for listing source action invocations.
  class ListRemoteSourceActionInvocationsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of source server ARNs to filter by.
    member source_server_arns : ::Array(::String), "sourceServerArns"

    # A list of source action ARNs to filter by.
    member remote_source_action_arns : ::Array(::String), "remoteSourceActionArns"

    # A list of invocation statuses to filter by.
    member statuses : ::Array((AWS::Mgn::RemoteSourceActionInvocationStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::Mgn::Converters::RemoteSourceActionInvocationStatus)

    define_shape_methods
  end

  class ListRemoteSourceActionInvocationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of source action invocations.
    member items : ::Array(AWS::Mgn::RemoteSourceActionInvocation), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRemoteSourceActionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters to apply when listing source action jobs.
    member filters : AWS::Mgn::ListRemoteSourceActionJobsRequestFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Filters for listing source action jobs.
  class ListRemoteSourceActionJobsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of job IDs to filter by.
    member remote_source_action_job_i_ds : ::Array(::String), "remoteSourceActionJobIDs"

    define_shape_methods
  end

  class ListRemoteSourceActionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of source action jobs.
    member items : ::Array(AWS::Mgn::RemoteSourceActionJob), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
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

  class ListRemoteSourceActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters to apply when listing source actions.
    member filters : AWS::Mgn::ListRemoteSourceActionsRequestFilters, "filters"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Filters for listing source actions.
  class ListRemoteSourceActionsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of source action IDs to filter by.
    member remote_source_action_i_ds : ::Array(::String), "remoteSourceActionIDs"

    define_shape_methods
  end

  class ListRemoteSourceActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of source actions.
    member items : ::Array(AWS::Mgn::RemoteSourceAction), "items"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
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

  class ListSourceServerActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Source server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Filters to apply when listing source server post migration custom
    # actions.
    member filters : AWS::Mgn::SourceServerActionsRequestFilters, "filters"

    # Maximum amount of items to return when listing source server post
    # migration custom actions.
    member max_results : ::Int32, "maxResults"

    # Next token to use when listing source server post migration custom
    # actions.
    member next_token : ::String, "nextToken"

    # Account ID to return when listing source server post migration custom
    # actions.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class ListSourceServerActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of source server post migration custom actions.
    member items : ::Array(AWS::Mgn::SourceServerActionDocument), "items"

    # Next token returned when listing source server post migration custom
    # actions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List tags for resource request by ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List tags for resource response.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTemplateActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Launch configuration template ID.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID", required: true

    # Filters to apply when listing template post migration custom actions.
    member filters : AWS::Mgn::TemplateActionsRequestFilters, "filters"

    # Maximum amount of items to return when listing template post migration
    # custom actions.
    member max_results : ::Int32, "maxResults"

    # Next token to use when listing template post migration custom actions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTemplateActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of template post migration custom actions.
    member items : ::Array(AWS::Mgn::TemplateActionDocument), "items"

    # Next token returned when listing template post migration custom
    # actions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWavesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Waves list filters.
    member filters : AWS::Mgn::ListWavesRequestFilters, "filters"

    # Maximum results to return when listing waves.
    member max_results : ::Int32, "maxResults"

    # Request next token.
    member next_token : ::String, "nextToken"

    # Request account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Waves list filters.
  class ListWavesRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter waves list by wave ID.
    member wave_i_ds : ::Array(::String), "waveIDs"

    # Filter waves list by archival status.
    member is_archived : ::Bool, "isArchived"

    define_shape_methods
  end

  class ListWavesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Waves list.
    member items : ::Array(AWS::Mgn::Wave), "items"

    # Response next token.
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

  # Managed account.
  class ManagedAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Managed account, account ID.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  class MarkAsArchivedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Mark as archived by Source Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Mark as archived by Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # A construct reference specifying the source segment and construct to
  # merge.
  class MergeConstruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The segment ID of the construct to merge.
    member segment_id : ::String, "segmentID"

    # The construct ID to merge.
    member construct_id : ::String, "constructID"

    define_shape_methods
  end

  # An operation that merges constructs from different segments into the
  # target construct.
  class MergeOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of constructs to merge into the target.
    member merge_constructs : ::Array(AWS::Mgn::MergeConstruct), "mergeConstructs"

    define_shape_methods
  end

  # Network interface.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Network interface Mac address.
    member mac_address : ::String, "macAddress"

    # Network interface IPs.
    member ips : ::Array(::String), "ips"

    # Network interface primary IP.
    member is_primary : ::Bool, "isPrimary"

    define_shape_methods
  end

  # Details about a network migration analysis job.
  class NetworkMigrationAnalysisJobDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the analysis job.
    member job_id : ::String, "jobID"

    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The timestamp when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the job completed or failed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the analysis job.
    member status : (AWS::Mgn::NetworkMigrationJobStatus | ::String), "status", converter: AWS::Mgn::Converters::NetworkMigrationJobStatus

    # Detailed status information about the job.
    member status_details : ::String, "statusDetails"

    define_shape_methods
  end

  # The result of a network migration analysis operation.
  class NetworkMigrationAnalysisResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the analysis job that generated this result.
    member job_id : ::String, "jobID"

    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The type of analyzer that generated this result.
    member analyzer_type : (AWS::Mgn::AnalyzerType | ::String), "analyzerType", converter: AWS::Mgn::Converters::AnalyzerType

    # The source resource that was analyzed.
    member source : AWS::Mgn::NetworkMigrationAnalysisResultSource, "source"

    # The target resource in the analysis.
    member target : AWS::Mgn::NetworkMigrationAnalysisResultTarget, "target"

    # The status of the analysis result.
    member status : (AWS::Mgn::NetworkMigrationAnalysisResultStatus | ::String), "status", converter: AWS::Mgn::Converters::NetworkMigrationAnalysisResultStatus

    # The detailed analysis findings and recommendations.
    member analysis_result : ::String, "analysisResult"

    define_shape_methods
  end

  # The source resource information for an analysis result.
  class NetworkMigrationAnalysisResultSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The VPC ID of the source resource.
    member vpc_id : ::String, "vpcID"

    # The subnet ID of the source resource.
    member subnet_id : ::String, "subnetID"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::NetworkMigrationAnalysisResultStatus, NetworkMigrationAnalysisResultStatus,
    {Pending, "PENDING", ""},
    {Started, "STARTED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # The target resource information for an analysis result.
  class NetworkMigrationAnalysisResultTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The VPC ID of the target resource.
    member vpc_id : ::String, "vpcID"

    # The subnet ID of the target resource.
    member subnet_id : ::String, "subnetID"

    define_shape_methods
  end

  # An artifact generated during code generation, such as a CloudFormation
  # template or Terraform file.
  class NetworkMigrationCodeGenerationArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the artifact.
    member artifact_id : ::String, "artifactID"

    # The type of the generated artifact.
    member artifact_type : (AWS::Mgn::NetworkMigrationCodeGenerationArtifactType | ::String), "artifactType", converter: AWS::Mgn::Converters::NetworkMigrationCodeGenerationArtifactType

    # The sub-type of the artifact for further classification.
    member artifact_sub_type : (AWS::Mgn::NetworkMigrationCodeGenerationArtifactSubType | ::String), "artifactSubType", converter: AWS::Mgn::Converters::NetworkMigrationCodeGenerationArtifactSubType

    # The logical identifier for the artifact.
    member logical_id : ::String, "logicalID"

    # The S3 location where the artifact is stored.
    member output_s3_configuration : AWS::Mgn::S3Configuration, "outputS3Configuration"

    # The checksum of the artifact for integrity verification.
    member checksum : AWS::Mgn::Checksum, "checksum"

    # The timestamp when the artifact was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::NetworkMigrationCodeGenerationArtifactSubType, NetworkMigrationCodeGenerationArtifactSubType,
    {Application, "APPLICATION", ""},
    {NestedStack, "NESTED_STACK", ""},
    {Stack, "STACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::NetworkMigrationCodeGenerationArtifactType, NetworkMigrationCodeGenerationArtifactType,
    {CdkTypescript, "CDK_TYPESCRIPT", ""},
    {CloudformationTemplate, "CLOUDFORMATION_TEMPLATE", ""},
    {CdktfTypescript, "CDKTF_TYPESCRIPT", ""},
    {TerraformConfiguration, "TERRAFORM_CONFIGURATION", ""},
    {CdkL2Typescript, "CDK_L2_TYPESCRIPT", ""},
  )

  # Details about a network migration code generation job.
  class NetworkMigrationCodeGenerationJobDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the code generation job.
    member job_id : ::String, "jobID"

    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The timestamp when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the job completed or failed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the code generation job.
    member status : (AWS::Mgn::NetworkMigrationJobStatus | ::String), "status", converter: AWS::Mgn::Converters::NetworkMigrationJobStatus

    # Detailed status information about the job.
    member status_details : ::String, "statusDetails"

    # A map of output format types to their status details.
    member code_generation_output_format_status_details_map : ::Hash((AWS::Mgn::CodeGenerationOutputFormatType | ::String), AWS::Mgn::CodeGenerationOutputFormatStatusDetails), "codeGenerationOutputFormatStatusDetailsMap", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Mgn::CodeGenerationOutputFormatType, AWS::JSON::IdentityConverter(AWS::Mgn::CodeGenerationOutputFormatStatusDetails))

    define_shape_methods
  end

  # A segment of generated code representing a logical grouping of
  # infrastructure resources.
  class NetworkMigrationCodeGenerationSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the code generation job.
    member job_id : ::String, "jobID"

    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The unique identifier of the segment.
    member segment_id : ::String, "segmentID"

    # The type of the segment.
    member segment_type : (AWS::Mgn::NetworkMigrationCodeGenerationSegmentType | ::String), "segmentType", converter: AWS::Mgn::Converters::NetworkMigrationCodeGenerationSegmentType

    # The logical identifier for the segment.
    member logical_id : ::String, "logicalID"

    # The ID of the mapper segment that this code generation segment was
    # created from.
    member mapper_segment_id : ::String, "mapperSegmentID"

    # A list of artifacts generated for this segment.
    member artifacts : ::Array(AWS::Mgn::NetworkMigrationCodeGenerationArtifact), "artifacts"

    # A list of other segments that this segment depends on or references.
    member referenced_segments : ::Array(::String), "referencedSegments"

    # The timestamp when the segment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::NetworkMigrationCodeGenerationSegmentType, NetworkMigrationCodeGenerationSegmentType,
    {Workload, "WORKLOAD", ""},
    {Appliance, "APPLIANCE", ""},
    {Network, "NETWORK", ""},
  )

  class NetworkMigrationDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the network migration definition.
    member arn : ::String, "arn"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The name of the network migration definition.
    member name : ::String, "name"

    # A description of the network migration definition.
    member description : ::String, "description"

    # A list of source configurations for the network migration.
    member source_configurations : ::Array(AWS::Mgn::SourceConfiguration), "sourceConfigurations"

    # Specifies the type of the definition. `MIGRATION` migrates an existing
    # network. `NEW_NETWORK` designs a new network.
    member definition_type : (AWS::Mgn::DefinitionType | ::String), "definitionType", converter: AWS::Mgn::Converters::DefinitionType

    # The S3 configuration for storing the target network artifacts.
    member target_s3_configuration : AWS::Mgn::TargetS3Configuration, "targetS3Configuration"

    # The target network configuration including topology and CIDR ranges.
    member target_network : AWS::Mgn::TargetNetwork, "targetNetwork"

    # The target deployment configuration for the migrated network.
    member target_deployment : (AWS::Mgn::TargetDeployment | ::String), "targetDeployment", converter: AWS::Mgn::Converters::TargetDeployment

    # Indicates whether the migration creates new target VPCs or uses
    # existing ones. `CREATE_NEW` provisions new target VPCs; `USE_EXISTING`
    # migrates into existing VPCs in the target account.
    member vpc_provisioning_strategy : (AWS::Mgn::VpcProvisioningStrategy | ::String), "vpcProvisioningStrategy", converter: AWS::Mgn::Converters::VpcProvisioningStrategy

    # A list of CIDR mappings that map original source CIDR ranges to
    # updated target CIDR ranges. CIDR mappings apply only when
    # `vpcProvisioningStrategy` is set to `USE_EXISTING`.
    member cidr_mappings : ::Array(AWS::Mgn::CidrMapping), "cidrMappings"

    # The timestamp when the network migration definition was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the network migration definition was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Tags assigned to the network migration definition.
    member tags : ::Hash(::String, ::String), "tags"

    # Scope tags for the network migration definition.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", network_migration_definition_id="
      @network_migration_definition_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", source_configurations="
      @source_configurations.inspect(io)
      io << ", definition_type="
      @definition_type.inspect(io)
      io << ", target_s3_configuration="
      @target_s3_configuration.inspect(io)
      io << ", target_network="
      @target_network.inspect(io)
      io << ", target_deployment="
      @target_deployment.inspect(io)
      io << ", vpc_provisioning_strategy="
      @vpc_provisioning_strategy.inspect(io)
      io << ", cidr_mappings="
      @cidr_mappings.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of a network migration definition.
  class NetworkMigrationDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The name of the network migration definition.
    member name : ::String, "name"

    # The source environment configuration.
    member source_environment : (AWS::Mgn::SourceEnvironment | ::String), "sourceEnvironment", converter: AWS::Mgn::Converters::SourceEnvironment

    # The Amazon Resource Name (ARN) of the network migration definition.
    member arn : ::String, "arn"

    # Tags assigned to the network migration definition.
    member tags : ::Hash(::String, ::String), "tags"

    # Scope tags for the network migration definition.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    # The type of the network migration definition.
    member definition_type : (AWS::Mgn::DefinitionType | ::String), "definitionType", converter: AWS::Mgn::Converters::DefinitionType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_migration_definition_id="
      @network_migration_definition_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", source_environment="
      @source_environment.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ", definition_type="
      @definition_type.inspect(io)
      io << ">"
    end
  end

  # Details about a CloudFormation stack that has been deployed as part of
  # the network migration.
  class NetworkMigrationDeployedStackDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the deployed stack.
    member status : (AWS::Mgn::NetworkMigrationDeployedStackStatus | ::String), "status", converter: AWS::Mgn::Converters::NetworkMigrationDeployedStackStatus

    # The physical ID of the CloudFormation stack.
    member stack_physical_id : ::String, "stackPhysicalID"

    # The logical ID of the stack.
    member stack_logical_id : ::String, "stackLogicalID"

    # The ID of the segment that this stack was deployed for.
    member segment_id : ::String, "segmentID"

    # The target AWS account where the stack was deployed.
    member target_account : ::String, "targetAccount"

    # A list of resources that failed to deploy.
    member failed_resources : ::Array(AWS::Mgn::NetworkMigrationFailedResourceDetails), "failedResources"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::NetworkMigrationDeployedStackStatus, NetworkMigrationDeployedStackStatus,
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {CreateStarted, "CREATE_STARTED", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteStarted, "DELETE_STARTED", ""},
  )

  # Details about a network migration deployer job.
  class NetworkMigrationDeployerJobDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deployer job.
    member job_id : ::String, "jobID"

    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The timestamp when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the job completed or failed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the deployer job.
    member status : (AWS::Mgn::NetworkMigrationJobStatus | ::String), "status", converter: AWS::Mgn::Converters::NetworkMigrationJobStatus

    # Detailed status information about the job.
    member status_details : ::String, "statusDetails"

    define_shape_methods
  end

  # Details about a network migration execution instance.
  class NetworkMigrationExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the network migration definition used by this
    # execution.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The unique identifier of the execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The current status of the execution.
    member status : (AWS::Mgn::ExecutionStatus | ::String), "status", converter: AWS::Mgn::Converters::ExecutionStatus

    # The current stage of the execution in the migration workflow.
    member stage : (AWS::Mgn::ExecutionStage | ::String), "stage", converter: AWS::Mgn::Converters::ExecutionStage

    # The current activity being performed in the execution.
    member activity : (AWS::Mgn::ExecutionStageActivity | ::String), "activity", converter: AWS::Mgn::Converters::ExecutionStageActivity

    # The timestamp when the execution was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the execution was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Tags assigned to the execution.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_migration_definition_id="
      @network_migration_definition_id.inspect(io)
      io << ", network_migration_execution_id="
      @network_migration_execution_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", activity="
      @activity.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a resource that failed to deploy.
  class NetworkMigrationFailedResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical ID of the failed resource.
    member logical_id : ::String, "logicalID"

    # The status of the failed resource.
    member status : (AWS::Mgn::NetworkMigrationFailedResourceStatus | ::String), "status", converter: AWS::Mgn::Converters::NetworkMigrationFailedResourceStatus

    # The reason why the resource failed.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::NetworkMigrationFailedResourceStatus, NetworkMigrationFailedResourceStatus,
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # An insight produced during a network migration, such as a warning,
  # decision, question, or other context beyond the migrated output.
  class NetworkMigrationInsight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the network migration definition the insight
    # belongs to.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The unique identifier of the network migration execution the insight
    # belongs to.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The identifier of the job or API request that produced the insight.
    member producer_id : ::String, "producerID"

    # Whether the insight was produced by a job or by an API request.
    member producer_type : (AWS::Mgn::InsightProducerType | ::String), "producerType", converter: AWS::Mgn::Converters::InsightProducerType

    # The job type or API name that produced the insight.
    member producer_name : (AWS::Mgn::InsightProducerName | ::String), "producerName", converter: AWS::Mgn::Converters::InsightProducerName

    # The unique identifier of the segment the insight relates to; absent
    # for run-level insights.
    member segment_id : ::String, "segmentID"

    # The unique identifier of the construct the insight relates to; absent
    # for run-level and segment-level insights.
    member construct_id : ::String, "constructID"

    # The unique identifier of the insight.
    member insight_id : ::String, "insightID"

    # The level that the insight applies to: the run, a segment, or a
    # construct.
    member insight_level : (AWS::Mgn::InsightLevel | ::String), "insightLevel", converter: AWS::Mgn::Converters::InsightLevel

    # The type of the insight.
    member insight_type : (AWS::Mgn::InsightType | ::String), "insightType", converter: AWS::Mgn::Converters::InsightType

    # The content of the insight.
    member insight_message : AWS::Mgn::InsightMessage, "insightMessage"

    # The timestamp when the insight was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::NetworkMigrationJobStatus, NetworkMigrationJobStatus,
    {Pending, "PENDING", ""},
    {Started, "STARTED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  class NetworkMigrationMapperSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the job that created this segment.
    member job_id : ::String, "jobID"

    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The unique identifier of the segment.
    member segment_id : ::String, "segmentID"

    # The category of the network migration segment. A segment groups the
    # network constructs (such as VPCs, subnets, and security groups) that
    # are migrated together. Valid values: `WORKLOAD`, `APPLIANCE`.
    member segment_type : (AWS::Mgn::NetworkMigrationMapperSegmentType | ::String), "segmentType", converter: AWS::Mgn::Converters::NetworkMigrationMapperSegmentType

    # The name of the segment.
    member name : ::String, "name"

    # A description of the segment.
    member description : ::String, "description"

    # The logical identifier for the segment in the infrastructure code.
    member logical_id : ::String, "logicalID"

    # The checksum of the segment data for integrity verification.
    member checksum : AWS::Mgn::Checksum, "checksum"

    # The S3 location where segment artifacts are stored.
    member output_s3_configuration : AWS::Mgn::S3Configuration, "outputS3Configuration"

    # The timestamp when the segment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the segment was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Scope tags for the segment.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    # The target AWS account where this segment will be deployed.
    member target_account : ::String, "targetAccount"

    # A list of other segments that this segment depends on or references.
    member referenced_segments : ::Array(::String), "referencedSegments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", network_migration_execution_id="
      @network_migration_execution_id.inspect(io)
      io << ", network_migration_definition_id="
      @network_migration_definition_id.inspect(io)
      io << ", segment_id="
      @segment_id.inspect(io)
      io << ", segment_type="
      @segment_type.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", logical_id="
      @logical_id.inspect(io)
      io << ", checksum="
      @checksum.inspect(io)
      io << ", output_s3_configuration="
      @output_s3_configuration.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ", target_account="
      @target_account.inspect(io)
      io << ", referenced_segments="
      @referenced_segments.inspect(io)
      io << ">"
    end
  end

  # Represents a construct within a mapper segment. A construct is an
  # individual infrastructure component such as a VPC, subnet, security
  # group, route table, or other network resource that is part of the
  # network migration.
  class NetworkMigrationMapperSegmentConstruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the construct.
    member construct_id : ::String, "constructID"

    # The type of the construct, such as VPC, subnet, security group, or
    # route table.
    member construct_type : ::String, "constructType"

    # The name of the construct.
    member name : ::String, "name"

    # A description of the construct.
    member description : ::String, "description"

    # The logical identifier for the construct in the infrastructure code.
    member logical_id : ::String, "logicalID"

    # Whether this construct is excluded from the migration.
    member excluded : ::Bool, "excluded"

    # The timestamp when the construct was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the construct was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The properties and configuration of the construct.
    member properties : ::Hash(::String, ::String), "properties"

    # The construct properties using their native value types. Returned by
    # Get, and by List when includeEnrichedProperties is true.
    member enriched_properties : ::Hash(::String, ::AWS::Document), "enrichedProperties"

    # The construct-type-specific behavioral configuration. Returned by Get,
    # and by List when includeConfiguration is true.
    member configuration : AWS::Mgn::OperationConfigurationUnion::Type, "configuration", converter: AWS::Mgn::OperationConfigurationUnion

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::NetworkMigrationMapperSegmentType, NetworkMigrationMapperSegmentType,
    {Workload, "WORKLOAD", ""},
    {Appliance, "APPLIANCE", ""},
  )

  # Details about a network migration mapping job.
  class NetworkMigrationMappingJobDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the mapping job.
    member job_id : ::String, "jobID"

    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The timestamp when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the job completed or failed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the mapping job.
    member status : (AWS::Mgn::NetworkMigrationJobStatus | ::String), "status", converter: AWS::Mgn::Converters::NetworkMigrationJobStatus

    # Detailed status information about the job.
    member status_details : ::String, "statusDetails"

    define_shape_methods
  end

  # Details about a network migration mapping update job.
  class NetworkMigrationMappingUpdateJobDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the mapping update job.
    member job_id : ::String, "jobID"

    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID"

    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID"

    # The timestamp when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the job completed or failed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the mapping update job.
    member status : (AWS::Mgn::NetworkMigrationJobStatus | ::String), "status", converter: AWS::Mgn::Converters::NetworkMigrationJobStatus

    # Detailed status information about the job.
    member status_details : ::String, "statusDetails"

    define_shape_methods
  end

  # Operating System.
  class OS
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # OS full string.
    member full_string : ::String, "fullString"

    define_shape_methods
  end

  # Construct-type-specific behavioral configuration. The variant provided
  # must match the construct type.
  module OperationConfigurationUnion
    module Readers
      define_variant_readers(
        {as_security_group, Variants::SecurityGroup, AWS::Mgn::SecurityGroupConfiguration},
        {as_security_group_rule, Variants::SecurityGroupRule, AWS::Mgn::SecurityGroupRuleConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Behavioral configuration for a security group construct.
      class SecurityGroup
        getter value : AWS::Mgn::SecurityGroupConfiguration

        def initialize(@value : AWS::Mgn::SecurityGroupConfiguration)
        end

        include Readers
        override_variant_reader(as_security_group, AWS::Mgn::SecurityGroupConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::SecurityGroupConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Behavioral configuration for a security group rule construct.
      class SecurityGroupRule
        getter value : AWS::Mgn::SecurityGroupRuleConfiguration

        def initialize(@value : AWS::Mgn::SecurityGroupRuleConfiguration)
        end

        include Readers
        override_variant_reader(as_security_group_rule, AWS::Mgn::SecurityGroupRuleConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::SecurityGroupRuleConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SecurityGroup | Variants::SecurityGroupRule | Unknown

    define_variant_factories(
      {security_group, SecurityGroup, AWS::Mgn::SecurityGroupConfiguration},
      {security_group_rule, SecurityGroupRule, AWS::Mgn::SecurityGroupRuleConfiguration},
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
                 when "securityGroup"     then Variants::SecurityGroup.new(pull)
                 when "securityGroupRule" then Variants::SecurityGroupRule.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OperationConfigurationUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OperationConfigurationUnion",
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
              in Variants::SecurityGroup     then "securityGroup"
              in Variants::SecurityGroupRule then "securityGroupRule"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Mgn::OperationConfigurationUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::Mgn::OperationConfigurationUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Mgn::OperationConfigurationUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Mgn::OperationConfigurationUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Mgn::OperationConfigurationUnion.to_json(__v, json) } }
        end
      end
    end
  end

  # A union type representing the operation to perform on a construct during a
  # mapping update.
  module OperationUnion
    module Readers
      define_variant_readers(
        {as_merge, Variants::Merge, AWS::Mgn::MergeOperation},
        {as_split, Variants::Split, AWS::Mgn::SplitOperation},
        {as_delete, Variants::Delete, AWS::Mgn::DeleteOperation},
        {as_update, Variants::Update, AWS::Mgn::UpdateOperation},
        {as_update_v2, Variants::UpdateV2, AWS::Mgn::UpdateOperationV2},
        {as_create, Variants::Create, AWS::Mgn::CreateOperation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A merge operation to combine constructs from different segments.
      class Merge
        getter value : AWS::Mgn::MergeOperation

        def initialize(@value : AWS::Mgn::MergeOperation)
        end

        include Readers
        override_variant_reader(as_merge, AWS::Mgn::MergeOperation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::MergeOperation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A split operation to divide a construct into multiple constructs with
      # specified CIDR blocks.
      class Split
        getter value : AWS::Mgn::SplitOperation

        def initialize(@value : AWS::Mgn::SplitOperation)
        end

        include Readers
        override_variant_reader(as_split, AWS::Mgn::SplitOperation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::SplitOperation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A delete operation to remove a construct from the mapping.
      class Delete
        getter value : AWS::Mgn::DeleteOperation

        def initialize(@value : AWS::Mgn::DeleteOperation)
        end

        include Readers
        override_variant_reader(as_delete, AWS::Mgn::DeleteOperation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::DeleteOperation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An update operation to modify construct properties.
      class Update
        getter value : AWS::Mgn::UpdateOperation

        def initialize(@value : AWS::Mgn::UpdateOperation)
        end

        include Readers
        override_variant_reader(as_update, AWS::Mgn::UpdateOperation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::UpdateOperation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An update operation that modifies a construct using native property
      # value types and behavioral configuration, with partial updates and
      # property removal.
      class UpdateV2
        getter value : AWS::Mgn::UpdateOperationV2

        def initialize(@value : AWS::Mgn::UpdateOperationV2)
        end

        include Readers
        override_variant_reader(as_update_v2, AWS::Mgn::UpdateOperationV2)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::UpdateOperationV2.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A create operation that adds a new construct to the segment,
      # identified by the constructLogicalID on the parent construct entry.
      class Create
        getter value : AWS::Mgn::CreateOperation

        def initialize(@value : AWS::Mgn::CreateOperation)
        end

        include Readers
        override_variant_reader(as_create, AWS::Mgn::CreateOperation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::CreateOperation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Merge | Variants::Split | Variants::Delete | Variants::Update | Variants::UpdateV2 | Variants::Create | Unknown

    define_variant_factories(
      {merge, Merge, AWS::Mgn::MergeOperation},
      {split, Split, AWS::Mgn::SplitOperation},
      {delete, Delete, AWS::Mgn::DeleteOperation},
      {update, Update, AWS::Mgn::UpdateOperation},
      {update_v2, UpdateV2, AWS::Mgn::UpdateOperationV2},
      {create, Create, AWS::Mgn::CreateOperation},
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
                 when "merge"    then Variants::Merge.new(pull)
                 when "split"    then Variants::Split.new(pull)
                 when "delete"   then Variants::Delete.new(pull)
                 when "update"   then Variants::Update.new(pull)
                 when "updateV2" then Variants::UpdateV2.new(pull)
                 when "create"   then Variants::Create.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OperationUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OperationUnion",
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
              in Variants::Merge    then "merge"
              in Variants::Split    then "split"
              in Variants::Delete   then "delete"
              in Variants::Update   then "update"
              in Variants::UpdateV2 then "updateV2"
              in Variants::Create   then "create"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Mgn::OperationUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::Mgn::OperationUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Mgn::OperationUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Mgn::OperationUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Mgn::OperationUnion.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::OutpostSnapshotLocation, OutpostSnapshotLocation,
    {Outpost, "OUTPOST", ""},
    {Region, "REGION", ""},
  )

  # Server participating in Job.
  class ParticipatingServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Participating server Source Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Participating server launch status.
    member launch_status : (AWS::Mgn::LaunchStatus | ::String), "launchStatus", converter: AWS::Mgn::Converters::LaunchStatus

    # Participating server's launched ec2 instance ID.
    member launched_ec2_instance_id : ::String, "launchedEc2InstanceID"

    # Participating server's Post Launch Actions Status.
    member post_launch_actions_status : AWS::Mgn::PostLaunchActionsStatus, "postLaunchActionsStatus"

    define_shape_methods
  end

  class PauseReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Pause Replication Request source server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Pause Replication Request account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::PostLaunchActionExecutionStatus, PostLaunchActionExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Post Launch Actions to be executed on the Test or Cutover instance.
  class PostLaunchActions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Deployment type in which AWS Systems Manager Documents will be
    # executed.
    member deployment : (AWS::Mgn::PostLaunchActionsDeploymentType | ::String), "deployment", converter: AWS::Mgn::Converters::PostLaunchActionsDeploymentType

    # AWS Systems Manager Command's logs S3 log bucket.
    member s3_log_bucket : ::String, "s3LogBucket"

    # AWS Systems Manager Command's logs S3 output key prefix.
    member s3_output_key_prefix : ::String, "s3OutputKeyPrefix"

    # AWS Systems Manager Command's CloudWatch log group name.
    member cloud_watch_log_group_name : ::String, "cloudWatchLogGroupName"

    # AWS Systems Manager Documents.
    member ssm_documents : ::Array(AWS::Mgn::SsmDocument), "ssmDocuments"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::PostLaunchActionsDeploymentType, PostLaunchActionsDeploymentType,
    {TestAndCutover, "TEST_AND_CUTOVER", ""},
    {CutoverOnly, "CUTOVER_ONLY", ""},
    {TestOnly, "TEST_ONLY", ""},
  )

  # Status of the Post Launch Actions running on the Test or Cutover
  # instance.
  class PostLaunchActionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Time where the AWS Systems Manager was detected as running on the Test
    # or Cutover instance.
    member ssm_agent_discovery_datetime : ::String, "ssmAgentDiscoveryDatetime"

    # List of Post Launch Action status.
    member post_launch_actions_launch_status_list : ::Array(AWS::Mgn::JobPostLaunchActionsLaunchStatus), "postLaunchActionsLaunchStatusList"

    define_shape_methods
  end

  class PutSourceServerActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Source server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # **Required.**
    # Source server post migration custom action name.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Source server post migration custom action document identifier.
    member document_identifier : ::String, "documentIdentifier", required: true

    # **Required.**
    # Source server post migration custom action order.
    member order : ::Int32, "order", required: true

    # **Required.**
    # Source server post migration custom action ID.
    member action_id : ::String, "actionID", required: true

    # Source server post migration custom action document version.
    member document_version : ::String, "documentVersion"

    # Source server post migration custom action active status.
    member active : ::Bool, "active"

    # Source server post migration custom action timeout in seconds.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # Source server post migration custom action must succeed for cutover.
    member must_succeed_for_cutover : ::Bool, "mustSucceedForCutover"

    # Source server post migration custom action parameters.
    member parameters : ::Hash(::String, ::Array(AWS::Mgn::SsmParameterStoreParameter)), "parameters"

    # Source server post migration custom action external parameters.
    member external_parameters : ::Hash(::String, AWS::Mgn::SsmExternalParameter::Type), "externalParameters", converter: AWS::Mgn::SsmExternalParameter::JSONHashValueConverter

    # Source server post migration custom action description.
    member description : ::String, "description"

    # Source server post migration custom action category.
    member category : (AWS::Mgn::ActionCategory | ::String), "category", converter: AWS::Mgn::Converters::ActionCategory

    # Source server post migration custom account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class PutTemplateActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Launch configuration template ID.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID", required: true

    # **Required.**
    # Template post migration custom action name.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Template post migration custom action document identifier.
    member document_identifier : ::String, "documentIdentifier", required: true

    # **Required.**
    # Template post migration custom action order.
    member order : ::Int32, "order", required: true

    # **Required.**
    # Template post migration custom action ID.
    member action_id : ::String, "actionID", required: true

    # Template post migration custom action document version.
    member document_version : ::String, "documentVersion"

    # Template post migration custom action active status.
    member active : ::Bool, "active"

    # Template post migration custom action timeout in seconds.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # Template post migration custom action must succeed for cutover.
    member must_succeed_for_cutover : ::Bool, "mustSucceedForCutover"

    # Template post migration custom action parameters.
    member parameters : ::Hash(::String, ::Array(AWS::Mgn::SsmParameterStoreParameter)), "parameters"

    # Operating system eligible for this template post migration custom
    # action.
    member operating_system : ::String, "operatingSystem"

    # Template post migration custom action external parameters.
    member external_parameters : ::Hash(::String, AWS::Mgn::SsmExternalParameter::Type), "externalParameters", converter: AWS::Mgn::SsmExternalParameter::JSONHashValueConverter

    # Template post migration custom action description.
    member description : ::String, "description"

    # Template post migration custom action category.
    member category : (AWS::Mgn::ActionCategory | ::String), "category", converter: AWS::Mgn::Converters::ActionCategory

    define_shape_methods
  end

  # A source action, which references a script in AWS Systems Manager
  # Parameter Store that Application Migration Service runs on source
  # servers through a connector.
  class RemoteSourceAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the source action.
    member remote_source_action_id : ::String, "remoteSourceActionID"

    # The Amazon Resource Name (ARN) of the source action.
    member arn : ::String, "arn"

    # The name of the source action.
    member name : ::String, "name"

    # A description of the source action.
    member description : ::String, "description"

    # AWS Systems Manager Parameter Store parameter name.
    member ssm_parameter_name : ::String, "ssmParameterName"

    # The maximum time, in seconds, that the script can run on each source
    # server.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # The operating system of the source servers that the script runs on.
    # Absent when the script runs on both Linux and Windows.
    member operating_system : ::String, "operatingSystem"

    # Tags assigned to the source action.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " remote_source_action_id="
      @remote_source_action_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", ssm_parameter_name="
      @ssm_parameter_name.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The run of a source action on one source server as part of a job.
  class RemoteSourceActionInvocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the source server.
    member source_server_arn : ::String, "sourceServerArn"

    # The ARN of the source action.
    member remote_source_action_arn : ::String, "remoteSourceActionArn"

    # The ID of the AWS Systems Manager command that runs the source action
    # on the connector.
    member ssm_command_invocation_id : ::String, "ssmCommandInvocationID"

    # The current status of the invocation.
    member status : (AWS::Mgn::RemoteSourceActionInvocationStatus | ::String), "status", converter: AWS::Mgn::Converters::RemoteSourceActionInvocationStatus

    # The timestamp when the command started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the command finished.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The latest invocation result of a source action on a source server.
  class RemoteSourceActionInvocationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the source action.
    member remote_source_action_id : ::String, "remoteSourceActionID"

    # The ID of the account that owns the connector that ran the source
    # action.
    member connector_owner_account_id : ::String, "connectorOwnerAccountID"

    # The status of the latest invocation.
    member status : (AWS::Mgn::RemoteSourceActionInvocationStatus | ::String), "status", converter: AWS::Mgn::Converters::RemoteSourceActionInvocationStatus

    # The timestamp when the command started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the command finished.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The status of a source action invocation. Can be PENDING, IN_PROGRESS,
  # DELAYED, SUCCESS, CANCELLED, TIMED_OUT, FAILED, CANCELLING, or STALLED.
  ::AWS::Core.define_aws_enum(::AWS::Mgn::RemoteSourceActionInvocationStatus, RemoteSourceActionInvocationStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Delayed, "DELAYED", ""},
    {Success, "SUCCESS", ""},
    {Cancelled, "CANCELLED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Stalled, "STALLED", ""},
  )

  # A job that runs a source action on source servers through a connector.
  class RemoteSourceActionJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the job.
    member remote_source_action_job_id : ::String, "remoteSourceActionJobID"

    # The Amazon Resource Name (ARN) of the job.
    member arn : ::String, "arn"

    # The current status of the job.
    member status : (AWS::Mgn::RemoteSourceActionJobStatus | ::String), "status", converter: AWS::Mgn::Converters::RemoteSourceActionJobStatus

    # The ARNs of the source servers that the job runs on.
    member source_server_arns : ::Array(::String), "sourceServerArns"

    # The ARNs of the source actions that the job runs.
    member remote_source_action_arns : ::Array(::String), "remoteSourceActionArns"

    # The ARN of the connector that runs the job.
    member connector_arn : ::String, "connectorArn"

    # The timestamp when the job started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the job completed or failed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason the job failed.
    member status_reason : ::String, "statusReason"

    # Tags assigned to the job.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " remote_source_action_job_id="
      @remote_source_action_job_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", source_server_arns="
      @source_server_arns.inspect(io)
      io << ", remote_source_action_arns="
      @remote_source_action_arns.inspect(io)
      io << ", connector_arn="
      @connector_arn.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The status of a source action job. Can be PENDING, RUNNING, COMPLETED,
  # FAILED, or STALLED.
  ::AWS::Core.define_aws_enum(::AWS::Mgn::RemoteSourceActionJobStatus, RemoteSourceActionJobStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Stalled, "STALLED", ""},
  )

  class RemoveSourceServerActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Source server ID of the post migration custom action to remove.
    member source_server_id : ::String, "sourceServerID", required: true

    # **Required.**
    # Source server post migration custom action ID to remove.
    member action_id : ::String, "actionID", required: true

    # Source server post migration account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class RemoveSourceServerActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RemoveTemplateActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Launch configuration template ID of the post migration custom action
    # to remove.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID", required: true

    # **Required.**
    # Template post migration custom action ID to remove.
    member action_id : ::String, "actionID", required: true

    define_shape_methods
  end

  class RemoveTemplateActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ReplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Replication Configuration Source Server ID.
    member source_server_id : ::String, "sourceServerID"

    # Replication Configuration name.
    member name : ::String, "name"

    # Replication Configuration Staging Area subnet ID.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId"

    # Replication Configuration associate default Application Migration
    # Service Security Group.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # Replication Configuration Replication Server Security Group IDs.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs"

    # Replication Configuration Replication Server instance type.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Replication Configuration use Dedicated Replication Server.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # Replication Configuration use default large Staging Disks.
    member default_large_staging_disk_type : (AWS::Mgn::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Mgn::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # Replication Configuration replicated disks.
    member replicated_disks : ::Array(AWS::Mgn::ReplicationConfigurationReplicatedDisk), "replicatedDisks"

    # Replication Configuration EBS encryption.
    member ebs_encryption : (AWS::Mgn::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Mgn::Converters::ReplicationConfigurationEbsEncryption

    # Replication Configuration EBS encryption key ARN.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Replication Configuration set bandwidth throttling.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling", default: 0_i64

    # Replication Configuration data plane routing.
    member data_plane_routing : (AWS::Mgn::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Mgn::Converters::ReplicationConfigurationDataPlaneRouting

    # Replication Configuration create Public IP.
    member create_public_ip : ::Bool, "createPublicIP"

    # Replication Configuration Staging Area tags.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags"

    # Replication Configuration use Fips Endpoint.
    member use_fips_endpoint : ::Bool, "useFipsEndpoint"

    # Replication Configuration internet protocol.
    member internet_protocol : (AWS::Mgn::InternetProtocol | ::String), "internetProtocol", converter: AWS::Mgn::Converters::InternetProtocol

    # Replication Configuration store snapshot on local zone.
    member store_snapshot_on_local_zone : ::Bool, "storeSnapshotOnLocalZone"

    # Indicates the location of replication snapshots when the staging area
    # subnet is on an AWS Outpost. `OUTPOST` keeps replication snapshots on
    # the Outpost, and `REGION` stores them in the AWS Region.
    member outpost_snapshot_location : (AWS::Mgn::OutpostSnapshotLocation | ::String), "outpostSnapshotLocation", converter: AWS::Mgn::Converters::OutpostSnapshotLocation

    # Replication Configuration storage configuration.
    member storage_configuration : AWS::Mgn::StorageConfiguration, "storageConfiguration"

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
      io << ", use_fips_endpoint="
      @use_fips_endpoint.inspect(io)
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ", store_snapshot_on_local_zone="
      @store_snapshot_on_local_zone.inspect(io)
      io << ", outpost_snapshot_location="
      @outpost_snapshot_location.inspect(io)
      io << ", storage_configuration="
      @storage_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ReplicationConfigurationDataPlaneRouting, ReplicationConfigurationDataPlaneRouting,
    {PrivateIp, "PRIVATE_IP", ""},
    {PublicIp, "PUBLIC_IP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ReplicationConfigurationDefaultLargeStagingDiskType, ReplicationConfigurationDefaultLargeStagingDiskType,
    {Gp2, "GP2", ""},
    {St1, "ST1", ""},
    {Gp3, "GP3", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ReplicationConfigurationEbsEncryption, ReplicationConfigurationEbsEncryption,
    {Default, "DEFAULT", ""},
    {Custom, "CUSTOM", ""},
  )

  # Replication Configuration replicated disk.
  class ReplicationConfigurationReplicatedDisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Replication Configuration replicated disk device name.
    member device_name : ::String, "deviceName"

    # Replication Configuration replicated disk boot disk.
    member is_boot_disk : ::Bool, "isBootDisk"

    # Replication Configuration replicated disk staging disk type.
    member staging_disk_type : (AWS::Mgn::ReplicationConfigurationReplicatedDiskStagingDiskType | ::String), "stagingDiskType", converter: AWS::Mgn::Converters::ReplicationConfigurationReplicatedDiskStagingDiskType

    # Replication Configuration replicated disk IOPs.
    member iops : ::Int64, "iops", default: 0_i64

    # Replication Configuration replicated disk throughput.
    member throughput : ::Int64, "throughput", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ReplicationConfigurationReplicatedDiskStagingDiskType, ReplicationConfigurationReplicatedDiskStagingDiskType,
    {Auto, "AUTO", ""},
    {Gp2, "GP2", ""},
    {Io1, "IO1", ""},
    {Sc1, "SC1", ""},
    {St1, "ST1", ""},
    {Standard, "STANDARD", ""},
    {Gp3, "GP3", ""},
    {Io2, "IO2", ""},
    {FsxOntap, "FSX_ONTAP", ""},
  )

  class ReplicationConfigurationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Replication Configuration template ID.
    member replication_configuration_template_id : ::String, "replicationConfigurationTemplateID", required: true

    # Replication Configuration template ARN.
    member arn : ::String, "arn"

    # Replication Configuration template Staging Area subnet ID.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId"

    # Replication Configuration template associate default Application
    # Migration Service Security group.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # Replication Configuration template server Security Groups IDs.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs"

    # Replication Configuration template server instance type.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Replication Configuration template use Dedicated Replication Server.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # Replication Configuration template use default large Staging Disk
    # type.
    member default_large_staging_disk_type : (AWS::Mgn::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Mgn::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # Replication Configuration template EBS encryption.
    member ebs_encryption : (AWS::Mgn::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Mgn::Converters::ReplicationConfigurationEbsEncryption

    # Replication Configuration template EBS encryption key ARN.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Replication Configuration template bandwidth throttling.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling", default: 0_i64

    # Replication Configuration template data plane routing.
    member data_plane_routing : (AWS::Mgn::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Mgn::Converters::ReplicationConfigurationDataPlaneRouting

    # Replication Configuration template create Public IP.
    member create_public_ip : ::Bool, "createPublicIP"

    # Replication Configuration template Staging Area Tags.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags"

    # Replication Configuration template use Fips Endpoint.
    member use_fips_endpoint : ::Bool, "useFipsEndpoint"

    # Replication Configuration template Tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Replication Configuration template internet protocol.
    member internet_protocol : (AWS::Mgn::InternetProtocol | ::String), "internetProtocol", converter: AWS::Mgn::Converters::InternetProtocol

    # Replication Configuration template store snapshot on local zone.
    member store_snapshot_on_local_zone : ::Bool, "storeSnapshotOnLocalZone"

    # Indicates the location of replication snapshots in the Replication
    # Configuration template when the staging area subnet is on an AWS
    # Outpost. `OUTPOST` keeps replication snapshots on the Outpost, and
    # `REGION` stores them in the AWS Region.
    member outpost_snapshot_location : (AWS::Mgn::OutpostSnapshotLocation | ::String), "outpostSnapshotLocation", converter: AWS::Mgn::Converters::OutpostSnapshotLocation

    # Replication Configuration template storage configuration.
    member storage_configuration : AWS::Mgn::StorageConfiguration, "storageConfiguration"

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
      io << ", use_fips_endpoint="
      @use_fips_endpoint.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ", store_snapshot_on_local_zone="
      @store_snapshot_on_local_zone.inspect(io)
      io << ", outpost_snapshot_location="
      @outpost_snapshot_location.inspect(io)
      io << ", storage_configuration="
      @storage_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ReplicationType, ReplicationType,
    {AgentBased, "AGENT_BASED", ""},
    {SnapshotShipping, "SNAPSHOT_SHIPPING", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    # Resource ID not found error.
    member resource_id : ::String, "resourceId"

    # Resource type not found error.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Resource not found exception.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class ResumeReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resume Replication Request source server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Resume Replication Request account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class RetryDataReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Retry data replication for Source Server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Retry data replication for Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # S3 bucket source.
  class S3BucketSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 bucket source s3 bucket.
    member s3_bucket : ::String, "s3Bucket", required: true

    # **Required.**
    # S3 bucket source s3 key.
    member s3_key : ::String, "s3Key", required: true

    # S3 bucket source s3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    define_shape_methods
  end

  # Configuration for an S3 location.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the S3 bucket.
    member s3_bucket : ::String, "s3Bucket"

    # The AWS account ID of the S3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    # The S3 key (path) for the object.
    member s3_key : ::String, "s3Key"

    define_shape_methods
  end

  # The associations that bind a security group to source machines before
  # they are provisioned.
  class SecurityGroupAssociations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIDR ranges associated with the security group. A provided list
    # replaces the stored list; an empty list clears it, and omitting the
    # field leaves it unchanged.
    member cidrs : ::Array(::String), "cidrs"

    # The UUIDs of the source machines associated with the security group.
    member vm_uui_ds : ::Array(::String), "vmUUIDs"

    # The user-provided identifiers of the source machines associated with
    # the security group.
    member user_provided_i_ds : ::Array(::String), "userProvidedIDs"

    define_shape_methods
  end

  # Behavioral configuration for a security group construct.
  class SecurityGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIDR ranges and machine identifiers that associate source machines
    # with the security group. Each list provided replaces the stored list
    # rather than merging into it.
    member associations : AWS::Mgn::SecurityGroupAssociations, "associations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::SecurityGroupMappingStrategy, SecurityGroupMappingStrategy,
    {Map, "MAP", ""},
    {Skip, "SKIP", ""},
    {MapDhcp, "MAP_DHCP", ""},
  )

  # Behavioral configuration for a security group rule construct.
  class SecurityGroupRuleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether automatic conversion of CIDR-based sources and destinations to
    # security group references applies to this rule.
    member enable_referencing : ::Bool, "enableReferencing"

    define_shape_methods
  end

  # An operation that creates a segment.
  class SegmentCreateOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new segment.
    member name : ::String, "name", required: true

    # A description of the new segment.
    member description : ::String, "description"

    # The target AWS account for the new segment.
    member target_account : ::String, "targetAccount"

    # Scope tags for the new segment.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", target_account="
      @target_account.inspect(io)
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An operation that deletes a segment from the mapping.
  class SegmentDeleteOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Specifies the operation to perform on a segment during a mapping update.
  # Specify one of a create, update, or delete operation.
  module SegmentOperation
    module Readers
      define_variant_readers(
        {as_create, Variants::Create, AWS::Mgn::SegmentCreateOperation},
        {as_update, Variants::Update, AWS::Mgn::SegmentUpdateOperation},
        {as_delete, Variants::Delete, AWS::Mgn::SegmentDeleteOperation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A create operation to add a new segment.
      class Create
        getter value : AWS::Mgn::SegmentCreateOperation

        def initialize(@value : AWS::Mgn::SegmentCreateOperation)
        end

        include Readers
        override_variant_reader(as_create, AWS::Mgn::SegmentCreateOperation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::SegmentCreateOperation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An update operation to modify segment properties.
      class Update
        getter value : AWS::Mgn::SegmentUpdateOperation

        def initialize(@value : AWS::Mgn::SegmentUpdateOperation)
        end

        include Readers
        override_variant_reader(as_update, AWS::Mgn::SegmentUpdateOperation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::SegmentUpdateOperation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A delete operation to remove a segment from the mapping.
      class Delete
        getter value : AWS::Mgn::SegmentDeleteOperation

        def initialize(@value : AWS::Mgn::SegmentDeleteOperation)
        end

        include Readers
        override_variant_reader(as_delete, AWS::Mgn::SegmentDeleteOperation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Mgn::SegmentDeleteOperation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Create | Variants::Update | Variants::Delete | Unknown

    define_variant_factories(
      {create, Create, AWS::Mgn::SegmentCreateOperation},
      {update, Update, AWS::Mgn::SegmentUpdateOperation},
      {delete, Delete, AWS::Mgn::SegmentDeleteOperation},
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
                 when "create" then Variants::Create.new(pull)
                 when "update" then Variants::Update.new(pull)
                 when "delete" then Variants::Delete.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SegmentOperation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SegmentOperation",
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
              in Variants::Create then "create"
              in Variants::Update then "update"
              in Variants::Delete then "delete"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Mgn::SegmentOperation::Unknown"))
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
        pull.read_array { arr << ::AWS::Mgn::SegmentOperation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Mgn::SegmentOperation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Mgn::SegmentOperation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Mgn::SegmentOperation.to_json(__v, json) } }
        end
      end
    end
  end

  # An operation that updates the properties of a segment.
  class SegmentUpdateOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated name for the segment.
    member name : ::String, "name"

    # The updated description for the segment.
    member description : ::String, "description"

    # The updated target AWS account for the segment.
    member target_account : ::String, "targetAccount"

    # The updated scope tags for the segment.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", target_account="
      @target_account.inspect(io)
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    # Exceeded the service quota resource ID.
    member resource_id : ::String, "resourceId"

    # Exceeded the service quota resource type.
    member resource_type : ::String, "resourceType"

    # Exceeded the service quota service code.
    member service_code : ::String, "serviceCode"

    # Exceeded the service quota code.
    member quota_code : ::String, "quotaCode"

    # Exceeded the service quota value.
    member quota_value : ::Int32, "quotaValue"

    define_shape_methods
  end

  # The request could not be completed because it exceeded the service
  # quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for a migration source environment.
  class SourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source environment type.
    member source_environment : (AWS::Mgn::SourceEnvironment | ::String), "sourceEnvironment", converter: AWS::Mgn::Converters::SourceEnvironment, required: true

    # **Required.**
    # The S3 configuration for the source data.
    member source_s3_configuration : AWS::Mgn::SourceS3Configuration, "sourceS3Configuration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::SourceEnvironment, SourceEnvironment,
    {Nsx, "NSX", ""},
    {Vsphere, "VSPHERE", ""},
    {FortigateFirewall, "FORTIGATE_FIREWALL", ""},
    {PaloAltoFirewall, "PALO_ALTO_FIREWALL", ""},
    {CiscoAci, "CISCO_ACI", ""},
    {LogicalModel, "LOGICAL_MODEL", ""},
    {ModelizeIt, "MODELIZE_IT", ""},
    {AwsDiscoveryCollector, "AWS_DISCOVERY_COLLECTOR", ""},
    {MigrationPlanningArtifacts, "MIGRATION_PLANNING_ARTIFACTS", ""},
    {F5Bigip, "F5_BIGIP", ""},
  )

  # Source server properties.
  class SourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source server last update date and time.
    member last_updated_date_time : ::String, "lastUpdatedDateTime"

    # Source server recommended instance type.
    member recommended_instance_type : ::String, "recommendedInstanceType"

    # Source server identification hints.
    member identification_hints : AWS::Mgn::IdentificationHints, "identificationHints"

    # Source server network interfaces.
    member network_interfaces : ::Array(AWS::Mgn::NetworkInterface), "networkInterfaces"

    # Source Server disks.
    member disks : ::Array(AWS::Mgn::Disk), "disks"

    # Source Server CPUs.
    member cpus : ::Array(AWS::Mgn::CPU), "cpus"

    # Source server RAM in bytes.
    member ram_bytes : ::Int64, "ramBytes", default: 0_i64

    # Source server OS.
    member os : AWS::Mgn::OS, "os"

    define_shape_methods
  end

  # S3 configuration for source network data.
  class SourceS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the S3 bucket containing source data.
    member s3_bucket : ::String, "s3Bucket", required: true

    # **Required.**
    # The AWS account ID of the S3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner", required: true

    # **Required.**
    # The S3 key (path) for the source data.
    member s3_key : ::String, "s3Key", required: true

    define_shape_methods
  end

  class SourceServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source server ID.
    member source_server_id : ::String, "sourceServerID"

    # Source server ARN.
    member arn : ::String, "arn"

    # Source server archived status.
    member is_archived : ::Bool, "isArchived"

    # Source server Tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Source server launched instance.
    member launched_instance : AWS::Mgn::LaunchedInstance, "launchedInstance"

    # Source server data replication info.
    member data_replication_info : AWS::Mgn::DataReplicationInfo, "dataReplicationInfo"

    # Source server lifecycle state.
    member life_cycle : AWS::Mgn::LifeCycle, "lifeCycle"

    # Source server properties.
    member source_properties : AWS::Mgn::SourceProperties, "sourceProperties"

    # Source server replication type.
    member replication_type : (AWS::Mgn::ReplicationType | ::String), "replicationType", converter: AWS::Mgn::Converters::ReplicationType

    # Source server vCenter client id.
    member vcenter_client_id : ::String, "vcenterClientID"

    # Source server application ID.
    member application_id : ::String, "applicationID"

    # Source server user provided ID.
    member user_provided_id : ::String, "userProvidedID"

    # Source server fqdn for action framework.
    member fqdn_for_action_framework : ::String, "fqdnForActionFramework"

    # Source Server connector action.
    member connector_action : AWS::Mgn::SourceServerConnectorAction, "connectorAction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server_id="
      @source_server_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", is_archived="
      @is_archived.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", launched_instance="
      @launched_instance.inspect(io)
      io << ", data_replication_info="
      @data_replication_info.inspect(io)
      io << ", life_cycle="
      @life_cycle.inspect(io)
      io << ", source_properties="
      @source_properties.inspect(io)
      io << ", replication_type="
      @replication_type.inspect(io)
      io << ", vcenter_client_id="
      @vcenter_client_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", user_provided_id="
      @user_provided_id.inspect(io)
      io << ", fqdn_for_action_framework="
      @fqdn_for_action_framework.inspect(io)
      io << ", connector_action="
      @connector_action.inspect(io)
      io << ">"
    end
  end

  class SourceServerActionDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source server post migration custom action ID.
    member action_id : ::String, "actionID"

    # Source server post migration custom action name.
    member action_name : ::String, "actionName"

    # Source server post migration custom action document identifier.
    member document_identifier : ::String, "documentIdentifier"

    # Source server post migration custom action order.
    member order : ::Int32, "order"

    # Source server post migration custom action document version.
    member document_version : ::String, "documentVersion"

    # Source server post migration custom action active status.
    member active : ::Bool, "active"

    # Source server post migration custom action timeout in seconds.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # Source server post migration custom action must succeed for cutover.
    member must_succeed_for_cutover : ::Bool, "mustSucceedForCutover"

    # Source server post migration custom action parameters.
    member parameters : ::Hash(::String, ::Array(AWS::Mgn::SsmParameterStoreParameter)), "parameters"

    # Source server post migration custom action external parameters.
    member external_parameters : ::Hash(::String, AWS::Mgn::SsmExternalParameter::Type), "externalParameters", converter: AWS::Mgn::SsmExternalParameter::JSONHashValueConverter

    # Source server post migration custom action description.
    member description : ::String, "description"

    # Source server post migration custom action category.
    member category : (AWS::Mgn::ActionCategory | ::String), "category", converter: AWS::Mgn::Converters::ActionCategory

    define_shape_methods
  end

  # Source server post migration custom action filters.
  class SourceServerActionsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Action IDs to filter source server post migration custom actions by.
    member action_i_ds : ::Array(::String), "actionIDs"

    define_shape_methods
  end

  # Source Server connector action.
  class SourceServerConnectorAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Source Server connector action credentials secret arn.
    member credentials_secret_arn : ::String, "credentialsSecretArn"

    # Source Server connector action connector arn.
    member connector_arn : ::String, "connectorArn"

    define_shape_methods
  end

  # Contains the Amazon Elastic Block Store (Amazon EBS) volume
  # configuration for the disk mappings created later in the source server's
  # Amazon Elastic Compute Cloud (Amazon EC2) launch template. Fields that
  # aren't set get the service's default values.
  class SourceServerVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # EBS volume type.
    member volume_type : (AWS::Mgn::VolumeType | ::String), "volumeType", converter: AWS::Mgn::Converters::VolumeType

    # Provisioned IOPS, for io1, io2, io2a, gp3 and gp3a volumes.
    member iops : ::Int64, "iops"

    # Throughput in MiB/s, for gp3 and gp3a volumes only.
    member throughput : ::Int64, "throughput"

    # Provisioned rate for volume initialization, in MiB/s.
    member volume_initialization_rate : ::Int64, "volumeInitializationRate"

    # Specifies whether the volume is deleted when the launched instance
    # terminates.
    member delete_on_termination : (AWS::Mgn::DeleteOnTermination | ::String), "deleteOnTermination", converter: AWS::Mgn::Converters::DeleteOnTermination

    define_shape_methods
  end

  # A split target specifying the CIDR block for the new construct.
  class SplitConstruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIDR block for the split construct.
    member cidr_block : ::String, "cidrBlock"

    define_shape_methods
  end

  # An operation that splits a construct into multiple constructs with
  # different CIDR blocks.
  class SplitOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of split targets with their CIDR blocks.
    member split_constructs : ::Array(AWS::Mgn::SplitConstruct), "splitConstructs"

    define_shape_methods
  end

  # AWS Systems Manager Document.
  class SsmDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # User-friendly name for the AWS Systems Manager Document.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # AWS Systems Manager Document name or full ARN.
    member ssm_document_name : ::String, "ssmDocumentName", required: true

    # AWS Systems Manager Document timeout seconds.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # If true, Cutover will not be enabled if the document has failed.
    member must_succeed_for_cutover : ::Bool, "mustSucceedForCutover"

    # AWS Systems Manager Document parameters.
    member parameters : ::Hash(::String, ::Array(AWS::Mgn::SsmParameterStoreParameter)), "parameters"

    # AWS Systems Manager Document external parameters.
    member external_parameters : ::Hash(::String, AWS::Mgn::SsmExternalParameter::Type), "externalParameters", converter: AWS::Mgn::SsmExternalParameter::JSONHashValueConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::SsmDocumentType, SsmDocumentType,
    {Automation, "AUTOMATION", ""},
    {Command, "COMMAND", ""},
  )

  # AWS Systems Manager Document external parameter.
  module SsmExternalParameter
    module Readers
      define_variant_readers(
        {as_dynamic_path, Variants::DynamicPath, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # AWS Systems Manager Document external parameters dynamic path.
      class DynamicPath
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_dynamic_path, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DynamicPath | Unknown

    define_variant_factories(
      {dynamic_path, DynamicPath, ::String},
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
                 when "dynamicPath" then Variants::DynamicPath.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SsmExternalParameter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SsmExternalParameter",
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
              in Variants::DynamicPath then "dynamicPath"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Mgn::SsmExternalParameter::Unknown"))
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
        pull.read_array { arr << ::AWS::Mgn::SsmExternalParameter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Mgn::SsmExternalParameter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Mgn::SsmExternalParameter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Mgn::SsmExternalParameter.to_json(__v, json) } }
        end
      end
    end
  end

  # AWS Systems Manager Parameter Store parameter.
  class SsmParameterStoreParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # AWS Systems Manager Parameter Store parameter type.
    member parameter_type : (AWS::Mgn::SsmParameterStoreParameterType | ::String), "parameterType", converter: AWS::Mgn::Converters::SsmParameterStoreParameterType, required: true

    # **Required.**
    # AWS Systems Manager Parameter Store parameter name.
    member parameter_name : ::String, "parameterName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::SsmParameterStoreParameterType, SsmParameterStoreParameterType,
    {String, "STRING", ""},
    {SecureString, "SECURE_STRING", ""},
  )

  class StartCutoverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Start Cutover by Source Server IDs.
    member source_server_i_ds : ::Array(::String), "sourceServerIDs", required: true

    # Start Cutover by Tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Start Cutover by Account IDs
    member account_id : ::String, "accountID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server_i_ds="
      @source_server_i_ds.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class StartCutoverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Start Cutover Job response.
    member job : AWS::Mgn::Job, "job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Start export request.
  class StartExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Start export request s3 bucket.
    member s3_bucket : ::String, "s3Bucket", required: true

    # **Required.**
    # Start export request s3key.
    member s3_key : ::String, "s3Key", required: true

    # Start export request s3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    # Start export request tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_bucket="
      @s3_bucket.inspect(io)
      io << ", s3_key="
      @s3_key.inspect(io)
      io << ", s3_bucket_owner="
      @s3_bucket_owner.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Start export response.
  class StartExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Start export response export task.
    member export_task : AWS::Mgn::ExportTask, "exportTask"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " export_task="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartImportFileEnrichmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The S3 configuration specifying the source location of the import file
    # to be enriched.
    member s3_bucket_source : AWS::Mgn::EnrichmentSourceS3Configuration, "s3BucketSource", required: true

    # **Required.**
    # The S3 configuration specifying the target location where the enriched
    # import file will be stored.
    member s3_bucket_target : AWS::Mgn::EnrichmentTargetS3Configuration, "s3BucketTarget", required: true

    # The IP assignment strategy to use when enriching the import file. Can
    # be STATIC or DYNAMIC.
    member ip_assignment_strategy : (AWS::Mgn::IpAssignmentStrategy | ::String), "ipAssignmentStrategy", converter: AWS::Mgn::Converters::IpAssignmentStrategy

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartImportFileEnrichmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the import file enrichment job that was
    # started.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  # Start import request.
  class StartImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Start import request s3 bucket source.
    member s3_bucket_source : AWS::Mgn::S3BucketSource, "s3BucketSource", required: true

    # Start import request client token.
    member client_token : ::String, "clientToken"

    # Start import request tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_bucket_source="
      @s3_bucket_source.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Start import response.
  class StartImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Start import response import task.
    member import_task : AWS::Mgn::ImportTask, "importTask"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_task="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartNetworkMigrationAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution to analyze.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    define_shape_methods
  end

  class StartNetworkMigrationAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the analysis job that was started.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  class StartNetworkMigrationCodeGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # The output format types for code generation, such as CloudFormation or
    # Terraform.
    member code_generation_output_format_types : ::Array((AWS::Mgn::CodeGenerationOutputFormatType | ::String)), "codeGenerationOutputFormatTypes", converter: ::JSON::ArrayConverter(AWS::Mgn::Converters::CodeGenerationOutputFormatType)

    define_shape_methods
  end

  class StartNetworkMigrationCodeGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the code generation job that was started.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  class StartNetworkMigrationDeployerJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deployer job that was started.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  class StartNetworkMigrationDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    define_shape_methods
  end

  class StartNetworkMigrationMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # The security group mapping strategy to use.
    member security_group_mapping_strategy : (AWS::Mgn::SecurityGroupMappingStrategy | ::String), "securityGroupMappingStrategy", converter: AWS::Mgn::Converters::SecurityGroupMappingStrategy

    define_shape_methods
  end

  class StartNetworkMigrationMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the mapping job that was started.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  # A construct update to apply during a mapping update operation.
  class StartNetworkMigrationMappingUpdateConstruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the construct.
    member construct_type : ::String, "constructType", required: true

    # The ID of the segment containing the construct.
    member segment_id : ::String, "segmentID"

    # The identifier of a segment created in the same request that this
    # construct belongs to. Use it instead of `segmentID` for a new segment.
    member segment_logical_id : ::String, "segmentLogicalID"

    # The ID of the construct to update.
    member construct_id : ::String, "constructID"

    # The logical identifier for a construct created by a create operation;
    # other operations identify the construct by constructID. Other entries
    # in the same request can reference the new construct as {"Ref":
    # "<constructLogicalID>"}.
    member construct_logical_id : ::String, "constructLogicalID"

    # The operation to perform on the construct.
    member operation : AWS::Mgn::OperationUnion::Type, "operation", converter: AWS::Mgn::OperationUnion

    define_shape_methods
  end

  class StartNetworkMigrationMappingUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # A list of construct updates to apply.
    member constructs : ::Array(AWS::Mgn::StartNetworkMigrationMappingUpdateConstruct), "constructs"

    # A list of segment updates to apply.
    member segments : ::Array(AWS::Mgn::StartNetworkMigrationMappingUpdateSegment), "segments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_migration_execution_id="
      @network_migration_execution_id.inspect(io)
      io << ", network_migration_definition_id="
      @network_migration_definition_id.inspect(io)
      io << ", constructs="
      @constructs.inspect(io)
      io << ", segments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartNetworkMigrationMappingUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the mapping update job that was started.
    member job_id : ::String, "jobID"

    define_shape_methods
  end

  # A segment update to apply during a mapping update operation.
  class StartNetworkMigrationMappingUpdateSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the segment to update.
    member segment_id : ::String, "segmentID"

    # An identifier that you choose for a segment created by this request.
    # You can use it in other constructs in the same request to refer to the
    # new segment.
    member segment_logical_id : ::String, "segmentLogicalID"

    # The operation to perform on the segment.
    member operation : AWS::Mgn::SegmentOperation::Type, "operation", converter: AWS::Mgn::SegmentOperation

    # The updated target AWS account for the segment.
    member target_account : ::String, "targetAccount"

    # The updated scope tags for the segment.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " segment_id="
      @segment_id.inspect(io)
      io << ", segment_logical_id="
      @segment_logical_id.inspect(io)
      io << ", operation="
      io << "[REDACTED]"
      io << ", target_account="
      @target_account.inspect(io)
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartRemoteSourceActionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARNs of the source actions to run.
    member remote_source_action_arns : ::Array(::String), "remoteSourceActionArns", required: true

    # **Required.**
    # The ARN of the connector that runs the source actions.
    member connector_arn : ::String, "connectorArn", required: true

    # **Required.**
    # The ARNs of the source servers to run the source actions on.
    member source_server_arns : ::Array(::String), "sourceServerArns", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # Tags to assign to the job.
    member tags : ::Hash(::String, ::String), "tags"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " remote_source_action_arns="
      @remote_source_action_arns.inspect(io)
      io << ", connector_arn="
      @connector_arn.inspect(io)
      io << ", source_server_arns="
      @source_server_arns.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class StartRemoteSourceActionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job that was started.
    member remote_source_action_job : AWS::Mgn::RemoteSourceActionJob, "remoteSourceActionJob"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " remote_source_action_job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of source server on which to start replication.
    member source_server_id : ::String, "sourceServerID", required: true

    # Account ID on which to start replication.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class StartTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Start Test for Source Server IDs.
    member source_server_i_ds : ::Array(::String), "sourceServerIDs", required: true

    # Start Test by Tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Start Test for Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server_i_ds="
      @source_server_i_ds.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class StartTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Start Test Job response.
    member job : AWS::Mgn::Job, "job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Stop Replication Request source server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Stop Replication Request account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  # Storage configuration for replication.
  class StorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Storage configuration storage type.
    member storage_type : (AWS::Mgn::StorageType | ::String), "storageType", converter: AWS::Mgn::Converters::StorageType, required: true

    # Storage configuration FSx ONTAP configuration.
    member fsx_ontap_configuration : AWS::Mgn::FsxOntapConfiguration, "fsxOntapConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::StorageType, StorageType,
    {Ebs, "EBS", ""},
    {FsxOntap, "FSX_ONTAP", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Tag resource by ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tag resource by Tags.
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

  ::AWS::Core.define_aws_enum(::AWS::Mgn::TargetDeployment, TargetDeployment,
    {SingleAccount, "SINGLE_ACCOUNT", ""},
    {MultiAccount, "MULTI_ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::TargetInstanceTypeRightSizingMethod, TargetInstanceTypeRightSizingMethod,
    {None, "NONE", ""},
    {Basic, "BASIC", ""},
  )

  # Configuration for the target network topology and addressing.
  class TargetNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The network topology type for the target environment.
    member topology : (AWS::Mgn::TargetNetworkTopology | ::String), "topology", converter: AWS::Mgn::Converters::TargetNetworkTopology, required: true

    # The CIDR block for inbound traffic in the target network.
    member inbound_cidr : ::String, "inboundCidr"

    # The CIDR block for outbound traffic in the target network.
    member outbound_cidr : ::String, "outboundCidr"

    # The CIDR block for inspection traffic in the target network.
    member inspection_cidr : ::String, "inspectionCidr"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::TargetNetworkTopology, TargetNetworkTopology,
    {IsolatedVpc, "ISOLATED_VPC", ""},
    {HubAndSpoke, "HUB_AND_SPOKE", ""},
  )

  # Updated configuration for the target network topology and addressing.
  class TargetNetworkUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated network topology type.
    member topology : (AWS::Mgn::TargetNetworkTopology | ::String), "topology", converter: AWS::Mgn::Converters::TargetNetworkTopology

    # The updated CIDR block for inbound traffic.
    member inbound_cidr : ::String, "inboundCidr"

    # The updated CIDR block for outbound traffic.
    member outbound_cidr : ::String, "outboundCidr"

    # The updated CIDR block for inspection traffic.
    member inspection_cidr : ::String, "inspectionCidr"

    define_shape_methods
  end

  # S3 configuration for storing target network artifacts.
  class TargetS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the S3 bucket for target artifacts.
    member s3_bucket : ::String, "s3Bucket", required: true

    # **Required.**
    # The AWS account ID of the S3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner", required: true

    define_shape_methods
  end

  # Updated S3 configuration for storing target network artifacts.
  class TargetS3ConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated name of the S3 bucket.
    member s3_bucket : ::String, "s3Bucket"

    # The updated AWS account ID of the S3 bucket owner.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    define_shape_methods
  end

  class TemplateActionDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Template post migration custom action ID.
    member action_id : ::String, "actionID"

    # Template post migration custom action name.
    member action_name : ::String, "actionName"

    # Template post migration custom action document identifier.
    member document_identifier : ::String, "documentIdentifier"

    # Template post migration custom action order.
    member order : ::Int32, "order"

    # Template post migration custom action document version.
    member document_version : ::String, "documentVersion"

    # Template post migration custom action active status.
    member active : ::Bool, "active"

    # Template post migration custom action timeout in seconds.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # Template post migration custom action must succeed for cutover.
    member must_succeed_for_cutover : ::Bool, "mustSucceedForCutover"

    # Template post migration custom action parameters.
    member parameters : ::Hash(::String, ::Array(AWS::Mgn::SsmParameterStoreParameter)), "parameters"

    # Operating system eligible for this template post migration custom
    # action.
    member operating_system : ::String, "operatingSystem"

    # Template post migration custom action external parameters.
    member external_parameters : ::Hash(::String, AWS::Mgn::SsmExternalParameter::Type), "externalParameters", converter: AWS::Mgn::SsmExternalParameter::JSONHashValueConverter

    # Template post migration custom action description.
    member description : ::String, "description"

    # Template post migration custom action category.
    member category : (AWS::Mgn::ActionCategory | ::String), "category", converter: AWS::Mgn::Converters::ActionCategory

    define_shape_methods
  end

  # Template post migration custom action filters.
  class TemplateActionsRequestFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Action IDs to filter template post migration custom actions by.
    member action_i_ds : ::Array(::String), "actionIDs"

    define_shape_methods
  end

  class TerminateTargetInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Terminate Target instance by Source Server IDs.
    member source_server_i_ds : ::Array(::String), "sourceServerIDs", required: true

    # Terminate Target instance by Tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Terminate Target instance by Account ID
    member account_id : ::String, "accountID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_server_i_ds="
      @source_server_i_ds.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class TerminateTargetInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Terminate Target instance Job response.
    member job : AWS::Mgn::Job, "job"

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

    # Reached throttling quota exception service code.
    member service_code : ::String, "serviceCode"

    # Reached throttling quota exception.
    member quota_code : ::String, "quotaCode"

    # Reached throttling quota exception will retry after x seconds.
    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Reached throttling quota exception.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UnarchiveApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Application ID.
    member application_id : ::String, "applicationID", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class UnarchiveWaveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Wave ID.
    member wave_id : ::String, "waveID", required: true

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  struct UninitializedAccountExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # Uninitialized account exception.
  class UninitializedAccountException < ServiceError
    json_error UninitializedAccountExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Untag resource by ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Untag resource by Keys.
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

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Application ID.
    member application_id : ::String, "applicationID", required: true

    # Application name.
    member name : ::String, "name"

    # Application description.
    member description : ::String, "description"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class UpdateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Update Connector request connector ID.
    member connector_id : ::String, "connectorID", required: true

    # Update Connector request name.
    member name : ::String, "name"

    # Update Connector request SSM command config.
    member ssm_command_config : AWS::Mgn::ConnectorSsmCommandConfig, "ssmCommandConfig"

    define_shape_methods
  end

  class UpdateLaunchConfigurationDefaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request to update the launch configuration defaults by Source Server
    # ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Request to update the launch configuration defaults by Account ID.
    member account_id : ::String, "accountID"

    # Disks up to this size, in GiB, use the small volume configuration, and
    # larger disks use the large one. `0` means every disk uses the large
    # one. If you omit it, the current value is kept.
    member small_volume_max_size : ::Int64, "smallVolumeMaxSize"

    # Volume configuration for disks up to `smallVolumeMaxSize`. If you omit
    # it, the current one is kept. If you send it, it replaces the current
    # one: fields you omit are cleared, and an empty configuration, `{}`,
    # clears all of them.
    member small_volume_configuration : AWS::Mgn::SourceServerVolumeConfiguration, "smallVolumeConfiguration"

    # Volume configuration for disks larger than `smallVolumeMaxSize`. If
    # you omit it, the current one is kept. If you send it, it replaces the
    # current one: fields you omit are cleared, and an empty configuration,
    # `{}`, clears all of them.
    member large_volume_configuration : AWS::Mgn::SourceServerVolumeConfiguration, "largeVolumeConfiguration"

    define_shape_methods
  end

  class UpdateLaunchConfigurationDefaultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source Server ID of the launch configuration defaults.
    member source_server_id : ::String, "sourceServerID"

    # Disks up to this size, in GiB, use the small volume configuration, and
    # larger disks use the large one. `0` means every disk uses the large
    # one.
    member small_volume_max_size : ::Int64, "smallVolumeMaxSize", default: 0_i64

    # Volume configuration for disks up to `smallVolumeMaxSize`. Omitted
    # when none of its fields is set.
    member small_volume_configuration : AWS::Mgn::SourceServerVolumeConfiguration, "smallVolumeConfiguration"

    # Volume configuration for disks larger than `smallVolumeMaxSize`.
    # Omitted when none of its fields is set.
    member large_volume_configuration : AWS::Mgn::SourceServerVolumeConfiguration, "largeVolumeConfiguration"

    define_shape_methods
  end

  class UpdateLaunchConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Update Launch configuration by Source Server ID request.
    member source_server_id : ::String, "sourceServerID", required: true

    # Update Launch configuration name request.
    member name : ::String, "name"

    # Update Launch configuration launch disposition request.
    member launch_disposition : (AWS::Mgn::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Mgn::Converters::LaunchDisposition

    # Update Launch configuration Target instance right sizing request.
    member target_instance_type_right_sizing_method : (AWS::Mgn::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Mgn::Converters::TargetInstanceTypeRightSizingMethod

    # Update Launch configuration copy Private IP request.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Update Launch configuration copy Tags request.
    member copy_tags : ::Bool, "copyTags"

    # Update Launch configuration licensing request.
    member licensing : AWS::Mgn::Licensing, "licensing"

    # Update Launch configuration boot mode request.
    member boot_mode : (AWS::Mgn::BootMode | ::String), "bootMode", converter: AWS::Mgn::Converters::BootMode

    member post_launch_actions : AWS::Mgn::PostLaunchActions, "postLaunchActions"

    # Enable map auto tagging.
    member enable_map_auto_tagging : ::Bool, "enableMapAutoTagging"

    # Launch configuration map auto tagging MPE ID.
    member map_auto_tagging_mpe_id : ::String, "mapAutoTaggingMpeID"

    # Launch configuration map auto tagging key.
    member map_auto_tagging_key : ::String, "mapAutoTaggingKey"

    # Update Launch configuration Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class UpdateLaunchConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Launch Configuration Template ID.
    member launch_configuration_template_id : ::String, "launchConfigurationTemplateID", required: true

    # Post Launch Action to execute on the Test or Cutover instance.
    member post_launch_actions : AWS::Mgn::PostLaunchActions, "postLaunchActions"

    # Enable map auto tagging.
    member enable_map_auto_tagging : ::Bool, "enableMapAutoTagging"

    # Launch configuration template map auto tagging MPE ID.
    member map_auto_tagging_mpe_id : ::String, "mapAutoTaggingMpeID"

    # Launch configuration template map auto tagging key.
    member map_auto_tagging_key : ::String, "mapAutoTaggingKey"

    # Launch disposition.
    member launch_disposition : (AWS::Mgn::LaunchDisposition | ::String), "launchDisposition", converter: AWS::Mgn::Converters::LaunchDisposition

    # Target instance type right-sizing method.
    member target_instance_type_right_sizing_method : (AWS::Mgn::TargetInstanceTypeRightSizingMethod | ::String), "targetInstanceTypeRightSizingMethod", converter: AWS::Mgn::Converters::TargetInstanceTypeRightSizingMethod

    # Copy private Ip.
    member copy_private_ip : ::Bool, "copyPrivateIp"

    # Associate public Ip address.
    member associate_public_ip_address : ::Bool, "associatePublicIpAddress"

    # Copy tags.
    member copy_tags : ::Bool, "copyTags"

    member licensing : AWS::Mgn::Licensing, "licensing"

    # Launch configuration template boot mode.
    member boot_mode : (AWS::Mgn::BootMode | ::String), "bootMode", converter: AWS::Mgn::Converters::BootMode

    # Small volume maximum size.
    member small_volume_max_size : ::Int64, "smallVolumeMaxSize"

    # Small volume config.
    member small_volume_conf : AWS::Mgn::LaunchTemplateDiskConf, "smallVolumeConf"

    # Large volume config.
    member large_volume_conf : AWS::Mgn::LaunchTemplateDiskConf, "largeVolumeConf"

    # Enable parameters encryption.
    member enable_parameters_encryption : ::Bool, "enableParametersEncryption"

    # Parameters encryption key.
    member parameters_encryption_key : ::String, "parametersEncryptionKey"

    define_shape_methods
  end

  class UpdateNetworkMigrationDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration definition to update.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # The updated name of the network migration definition.
    member name : ::String, "name"

    # The updated description of the network migration definition.
    member description : ::String, "description"

    # The updated list of source configurations.
    member source_configurations : ::Array(AWS::Mgn::SourceConfiguration), "sourceConfigurations"

    # The updated S3 configuration for storing the target network artifacts.
    member target_s3_configuration : AWS::Mgn::TargetS3ConfigurationUpdate, "targetS3Configuration"

    # The updated target network configuration.
    member target_network : AWS::Mgn::TargetNetworkUpdate, "targetNetwork"

    # The updated target deployment configuration.
    member target_deployment : (AWS::Mgn::TargetDeployment | ::String), "targetDeployment", converter: AWS::Mgn::Converters::TargetDeployment

    # Updates whether the migration creates new target VPCs or uses existing
    # ones. Set to `USE_EXISTING` to migrate into existing VPCs in the
    # target account, or to `CREATE_NEW` to provision new target VPCs.
    member vpc_provisioning_strategy : (AWS::Mgn::VpcProvisioningStrategy | ::String), "vpcProvisioningStrategy", converter: AWS::Mgn::Converters::VpcProvisioningStrategy

    # The updated list of CIDR mappings that map original source CIDR ranges
    # to updated target CIDR ranges. CIDR mappings can be provided only when
    # `vpcProvisioningStrategy` is set to `USE_EXISTING`.
    member cidr_mappings : ::Array(AWS::Mgn::CidrMapping), "cidrMappings"

    # The updated scope tags for the network migration definition.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    # The updated type of the network migration definition.
    member definition_type : (AWS::Mgn::DefinitionType | ::String), "definitionType", converter: AWS::Mgn::Converters::DefinitionType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_migration_definition_id="
      @network_migration_definition_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", source_configurations="
      @source_configurations.inspect(io)
      io << ", target_s3_configuration="
      @target_s3_configuration.inspect(io)
      io << ", target_network="
      @target_network.inspect(io)
      io << ", target_deployment="
      @target_deployment.inspect(io)
      io << ", vpc_provisioning_strategy="
      @vpc_provisioning_strategy.inspect(io)
      io << ", cidr_mappings="
      @cidr_mappings.inspect(io)
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ", definition_type="
      @definition_type.inspect(io)
      io << ">"
    end
  end

  class UpdateNetworkMigrationMapperSegmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network migration definition.
    member network_migration_definition_id : ::String, "networkMigrationDefinitionID", required: true

    # **Required.**
    # The unique identifier of the network migration execution.
    member network_migration_execution_id : ::String, "networkMigrationExecutionID", required: true

    # **Required.**
    # The unique identifier of the segment to update.
    member segment_id : ::String, "segmentID", required: true

    # The updated scope tags for the segment.
    member scope_tags : ::Hash(::String, ::String), "scopeTags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_migration_definition_id="
      @network_migration_definition_id.inspect(io)
      io << ", network_migration_execution_id="
      @network_migration_execution_id.inspect(io)
      io << ", segment_id="
      @segment_id.inspect(io)
      io << ", scope_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An operation that updates the properties of a construct.
  class UpdateOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated name for the construct.
    member name : ::String, "name"

    # Whether to exclude this construct from the migration.
    member excluded : ::Bool, "excluded"

    # The properties to update on the construct.
    member properties : ::Hash(::String, ::String), "properties"

    define_shape_methods
  end

  # An operation that updates a construct using native property value types
  # and construct-type-specific behavioral configuration.
  class UpdateOperationV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated name for the construct.
    member name : ::String, "name"

    # Whether to exclude this construct from the migration.
    member excluded : ::Bool, "excluded"

    # The properties to set or overwrite on the construct, using their
    # native value types; omitted keys are unchanged.
    member properties : ::Hash(::String, ::AWS::Document), "properties"

    # The property keys to remove from the construct.
    member properties_to_delete : ::Array(::String), "propertiesToDelete"

    # Construct-type-specific behavioral configuration to apply, such as
    # security group associations or security group rule referencing.
    member configuration : AWS::Mgn::OperationConfigurationUnion::Type, "configuration", converter: AWS::Mgn::OperationConfigurationUnion

    define_shape_methods
  end

  class UpdateRemoteSourceActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the source action to update.
    member remote_source_action_id : ::String, "remoteSourceActionID", required: true

    # The updated name of the source action.
    member name : ::String, "name"

    # The updated description of the source action.
    member description : ::String, "description"

    # AWS Systems Manager Parameter Store parameter name.
    member ssm_parameter_name : ::String, "ssmParameterName"

    # The updated maximum time, in seconds, that the script can run on each
    # source server.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # The updated operating system of the source servers that the script
    # runs on. Set to `linux` or `windows` to run the script only on source
    # servers with that operating system, or `all` to run it on both.
    member operating_system : ::String, "operatingSystem"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class UpdateRemoteSourceActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the source action.
    member remote_source_action_id : ::String, "remoteSourceActionID"

    # The Amazon Resource Name (ARN) of the source action.
    member arn : ::String, "arn"

    # The name of the source action.
    member name : ::String, "name"

    # A description of the source action.
    member description : ::String, "description"

    # AWS Systems Manager Parameter Store parameter name.
    member ssm_parameter_name : ::String, "ssmParameterName"

    # The maximum time, in seconds, that the script can run on each source
    # server.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # The operating system of the source servers that the script runs on.
    # Absent when the script runs on both Linux and Windows.
    member operating_system : ::String, "operatingSystem"

    # Tags assigned to the source action.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " remote_source_action_id="
      @remote_source_action_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", ssm_parameter_name="
      @ssm_parameter_name.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Update replication configuration Source Server ID request.
    member source_server_id : ::String, "sourceServerID", required: true

    # Update replication configuration name request.
    member name : ::String, "name"

    # Update replication configuration Staging Area subnet request.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId"

    # Update replication configuration associate default Application
    # Migration Service Security group request.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # Update replication configuration Replication Server Security Groups
    # IDs request.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs"

    # Update replication configuration Replication Server instance type
    # request.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Update replication configuration use dedicated Replication Server
    # request.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # Update replication configuration use default large Staging Disk type
    # request.
    member default_large_staging_disk_type : (AWS::Mgn::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Mgn::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # Update replication configuration replicated disks request.
    member replicated_disks : ::Array(AWS::Mgn::ReplicationConfigurationReplicatedDisk), "replicatedDisks"

    # Update replication configuration EBS encryption request.
    member ebs_encryption : (AWS::Mgn::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Mgn::Converters::ReplicationConfigurationEbsEncryption

    # Update replication configuration EBS encryption key ARN request.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Update replication configuration bandwidth throttling request.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling"

    # Update replication configuration data plane routing request.
    member data_plane_routing : (AWS::Mgn::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Mgn::Converters::ReplicationConfigurationDataPlaneRouting

    # Update replication configuration create Public IP request.
    member create_public_ip : ::Bool, "createPublicIP"

    # Update replication configuration Staging Area Tags request.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags"

    # Update replication configuration use Fips Endpoint.
    member use_fips_endpoint : ::Bool, "useFipsEndpoint"

    # Update replication configuration Account ID request.
    member account_id : ::String, "accountID"

    # Update replication configuration internet protocol.
    member internet_protocol : (AWS::Mgn::InternetProtocol | ::String), "internetProtocol", converter: AWS::Mgn::Converters::InternetProtocol

    # Update replication configuration store snapshot on local zone.
    member store_snapshot_on_local_zone : ::Bool, "storeSnapshotOnLocalZone"

    # Updates the location of replication snapshots when the staging area
    # subnet is on an AWS Outpost. Set to `OUTPOST` to keep replication
    # snapshots on the Outpost, or `REGION` to store them in the AWS Region.
    # Required when the staging area subnet is on an Outpost, and not
    # allowed otherwise.
    member outpost_snapshot_location : (AWS::Mgn::OutpostSnapshotLocation | ::String), "outpostSnapshotLocation", converter: AWS::Mgn::Converters::OutpostSnapshotLocation

    # Update replication configuration storage configuration.
    member storage_configuration : AWS::Mgn::StorageConfiguration, "storageConfiguration"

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
      io << ", use_fips_endpoint="
      @use_fips_endpoint.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ", store_snapshot_on_local_zone="
      @store_snapshot_on_local_zone.inspect(io)
      io << ", outpost_snapshot_location="
      @outpost_snapshot_location.inspect(io)
      io << ", storage_configuration="
      @storage_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateReplicationConfigurationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Update replication configuration template template ID request.
    member replication_configuration_template_id : ::String, "replicationConfigurationTemplateID", required: true

    # Update replication configuration template ARN request.
    member arn : ::String, "arn"

    # Update replication configuration template Staging Area subnet ID
    # request.
    member staging_area_subnet_id : ::String, "stagingAreaSubnetId"

    # Update replication configuration template associate default
    # Application Migration Service Security group request.
    member associate_default_security_group : ::Bool, "associateDefaultSecurityGroup"

    # Update replication configuration template Replication Server Security
    # groups IDs request.
    member replication_servers_security_groups_i_ds : ::Array(::String), "replicationServersSecurityGroupsIDs"

    # Update replication configuration template Replication Server instance
    # type request.
    member replication_server_instance_type : ::String, "replicationServerInstanceType"

    # Update replication configuration template use dedicated Replication
    # Server request.
    member use_dedicated_replication_server : ::Bool, "useDedicatedReplicationServer"

    # Update replication configuration template use default large Staging
    # Disk type request.
    member default_large_staging_disk_type : (AWS::Mgn::ReplicationConfigurationDefaultLargeStagingDiskType | ::String), "defaultLargeStagingDiskType", converter: AWS::Mgn::Converters::ReplicationConfigurationDefaultLargeStagingDiskType

    # Update replication configuration template EBS encryption request.
    member ebs_encryption : (AWS::Mgn::ReplicationConfigurationEbsEncryption | ::String), "ebsEncryption", converter: AWS::Mgn::Converters::ReplicationConfigurationEbsEncryption

    # Update replication configuration template EBS encryption key ARN
    # request.
    member ebs_encryption_key_arn : ::String, "ebsEncryptionKeyArn"

    # Update replication configuration template bandwidth throttling
    # request.
    member bandwidth_throttling : ::Int64, "bandwidthThrottling"

    # Update replication configuration template data plane routing request.
    member data_plane_routing : (AWS::Mgn::ReplicationConfigurationDataPlaneRouting | ::String), "dataPlaneRouting", converter: AWS::Mgn::Converters::ReplicationConfigurationDataPlaneRouting

    # Update replication configuration template create Public IP request.
    member create_public_ip : ::Bool, "createPublicIP"

    # Update replication configuration template Staging Area Tags request.
    member staging_area_tags : ::Hash(::String, ::String), "stagingAreaTags"

    # Update replication configuration template use Fips Endpoint request.
    member use_fips_endpoint : ::Bool, "useFipsEndpoint"

    # Update replication configuration template internet protocol request.
    member internet_protocol : (AWS::Mgn::InternetProtocol | ::String), "internetProtocol", converter: AWS::Mgn::Converters::InternetProtocol

    # Update replication configuration template store snapshot on local zone
    # request.
    member store_snapshot_on_local_zone : ::Bool, "storeSnapshotOnLocalZone"

    # Updates the location of replication snapshots in the Replication
    # Configuration template when the staging area subnet is on an AWS
    # Outpost. Set to `OUTPOST` to keep replication snapshots on the
    # Outpost, or `REGION` to store them in the AWS Region. Required when
    # the staging area subnet is on an Outpost, and not allowed otherwise.
    member outpost_snapshot_location : (AWS::Mgn::OutpostSnapshotLocation | ::String), "outpostSnapshotLocation", converter: AWS::Mgn::Converters::OutpostSnapshotLocation

    # Update replication configuration template storage configuration
    # request.
    member storage_configuration : AWS::Mgn::StorageConfiguration, "storageConfiguration"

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
      io << ", use_fips_endpoint="
      @use_fips_endpoint.inspect(io)
      io << ", internet_protocol="
      @internet_protocol.inspect(io)
      io << ", store_snapshot_on_local_zone="
      @store_snapshot_on_local_zone.inspect(io)
      io << ", outpost_snapshot_location="
      @outpost_snapshot_location.inspect(io)
      io << ", storage_configuration="
      @storage_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateSourceServerReplicationTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of source server on which to update replication type.
    member source_server_id : ::String, "sourceServerID", required: true

    # **Required.**
    # Replication type to which to update source server.
    member replication_type : (AWS::Mgn::ReplicationType | ::String), "replicationType", converter: AWS::Mgn::Converters::ReplicationType, required: true

    # Account ID on which to update replication type.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  class UpdateSourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Update Source Server request account ID.
    member account_id : ::String, "accountID"

    # **Required.**
    # Update Source Server request source server ID.
    member source_server_id : ::String, "sourceServerID", required: true

    # Update Source Server request connector action.
    member connector_action : AWS::Mgn::SourceServerConnectorAction, "connectorAction"

    # Update Source Server request user provided ID.
    member user_provided_id : ::String, "userProvidedID"

    # Update Source Server request FQDN for action framework.
    member fqdn_for_action_framework : ::String, "fqdnForActionFramework"

    # Update Source Server request platform operating system.
    member platform : ::String, "platform"

    define_shape_methods
  end

  class UpdateWaveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Wave ID.
    member wave_id : ::String, "waveID", required: true

    # Wave name.
    member name : ::String, "name"

    # Wave description.
    member description : ::String, "description"

    # Account ID.
    member account_id : ::String, "accountID"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    # Validate exception reason.
    member reason : (AWS::Mgn::ValidationExceptionReason | ::String), "reason", converter: AWS::Mgn::Converters::ValidationExceptionReason

    # Validate exception field list.
    member field_list : ::Array(AWS::Mgn::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # Validate exception.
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

  ::AWS::Core.define_aws_enum(::AWS::Mgn::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  # vCenter client.
  class VcenterClient
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of vCenter client.
    member vcenter_client_id : ::String, "vcenterClientID"

    # Arn of vCenter client.
    member arn : ::String, "arn"

    # Hostname of vCenter client .
    member hostname : ::String, "hostname"

    # Vcenter UUID of vCenter client.
    member vcenter_uuid : ::String, "vcenterUUID"

    # Datacenter name of vCenter client.
    member datacenter_name : ::String, "datacenterName"

    # Last seen time of vCenter client.
    member last_seen_datetime : ::String, "lastSeenDatetime"

    # Tags for Source Server of vCenter client.
    member source_server_tags : ::Hash(::String, ::String), "sourceServerTags"

    # Tags for vCenter client.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vcenter_client_id="
      @vcenter_client_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", hostname="
      @hostname.inspect(io)
      io << ", vcenter_uuid="
      @vcenter_uuid.inspect(io)
      io << ", datacenter_name="
      @datacenter_name.inspect(io)
      io << ", last_seen_datetime="
      @last_seen_datetime.inspect(io)
      io << ", source_server_tags="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::VolumeType, VolumeType,
    {Io1, "io1", ""},
    {Io2, "io2", ""},
    {Gp3, "gp3", ""},
    {Gp2, "gp2", ""},
    {St1, "st1", ""},
    {Sc1, "sc1", ""},
    {Standard, "standard", ""},
    {Gp3a, "gp3a", ""},
    {Io2a, "io2a", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::VpcProvisioningStrategy, VpcProvisioningStrategy,
    {CreateNew, "CREATE_NEW", ""},
    {UseExisting, "USE_EXISTING", ""},
  )

  class Wave
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Wave ID.
    member wave_id : ::String, "waveID"

    # Wave ARN.
    member arn : ::String, "arn"

    # Wave name.
    member name : ::String, "name"

    # Wave description.
    member description : ::String, "description"

    # Wave archival status.
    member is_archived : ::Bool, "isArchived"

    # Wave aggregated status.
    member wave_aggregated_status : AWS::Mgn::WaveAggregatedStatus, "waveAggregatedStatus"

    # Wave creation dateTime.
    member creation_date_time : ::String, "creationDateTime"

    # Wave last modified dateTime.
    member last_modified_date_time : ::String, "lastModifiedDateTime"

    # Wave tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " wave_id="
      @wave_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", is_archived="
      @is_archived.inspect(io)
      io << ", wave_aggregated_status="
      @wave_aggregated_status.inspect(io)
      io << ", creation_date_time="
      @creation_date_time.inspect(io)
      io << ", last_modified_date_time="
      @last_modified_date_time.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Wave aggregated status.
  class WaveAggregatedStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Wave aggregated status last update dateTime.
    member last_update_date_time : ::String, "lastUpdateDateTime"

    # DateTime marking when the first source server in the wave started
    # replication.
    member replication_started_date_time : ::String, "replicationStartedDateTime"

    # Wave aggregated status health status.
    member health_status : (AWS::Mgn::WaveHealthStatus | ::String), "healthStatus", converter: AWS::Mgn::Converters::WaveHealthStatus

    # Wave aggregated status progress status.
    member progress_status : (AWS::Mgn::WaveProgressStatus | ::String), "progressStatus", converter: AWS::Mgn::Converters::WaveProgressStatus

    # Wave aggregated status total applications amount.
    member total_applications : ::Int64, "totalApplications", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Mgn::WaveHealthStatus, WaveHealthStatus,
    {Healthy, "HEALTHY", ""},
    {Lagging, "LAGGING", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Mgn::WaveProgressStatus, WaveProgressStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
  )
end
