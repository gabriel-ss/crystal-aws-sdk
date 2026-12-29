require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MQ
  # Action required for a broker.
  class ActionRequired
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code you can use to find instructions on the action required to
    # resolve your broker issue.
    member action_required_code : ::String, "actionRequiredCode"

    # Information about the action required to resolve your broker issue.
    member action_required_info : ::String, "actionRequiredInfo"

    define_shape_methods
  end

  # Optional. The authentication strategy used to secure the broker. The
  # default is SIMPLE.
  ::AWS::Core.define_aws_enum(::AWS::MQ::AuthenticationStrategy, AuthenticationStrategy,
    {Simple, "SIMPLE", ""},
    {Ldap, "LDAP", ""},
    {ConfigManaged, "CONFIG_MANAGED", ""},
  )

  # Name of the availability zone.
  class AvailabilityZone
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Id for the availability zone.
    member name : ::String, "name"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute which caused the error.
    member error_attribute : ::String, "errorAttribute"

    # The explanation of the error.
    member message : ::String, "message"

    # The list of resource share errors.
    member resource_share_errors : ::Array(AWS::MQ::ResourceShareError), "resourceShareErrors"

    define_shape_methods
  end

  # Returns information about an error.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Types of broker engines.
  class BrokerEngineType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The broker's engine type.
    member engine_type : (AWS::MQ::EngineType | ::String), "engineType", converter: AWS::MQ::Converters::EngineType

    # The list of engine versions.
    member engine_versions : ::Array(AWS::MQ::EngineVersion), "engineVersions"

    define_shape_methods
  end

  # Returns information about all brokers.
  class BrokerInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The brokers web console URL.
    member console_url : ::String, "consoleURL"

    # The broker's wire-level protocol endpoints.
    member endpoints : ::Array(::String), "endpoints"

    # The IP address of the Elastic Network Interface (ENI) attached to the
    # broker. Does not apply to RabbitMQ brokers.
    member ip_address : ::String, "ipAddress"

    define_shape_methods
  end

  # Option for host instance type.
  class BrokerInstanceOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of available az.
    member availability_zones : ::Array(AWS::MQ::AvailabilityZone), "availabilityZones"

    # The broker's engine type.
    member engine_type : (AWS::MQ::EngineType | ::String), "engineType", converter: AWS::MQ::Converters::EngineType

    # The broker's instance type.
    member host_instance_type : ::String, "hostInstanceType"

    # The broker's storage type.
    member storage_type : (AWS::MQ::BrokerStorageType | ::String), "storageType", converter: AWS::MQ::Converters::BrokerStorageType

    # The list of supported deployment modes.
    member supported_deployment_modes : ::Array((AWS::MQ::DeploymentMode | ::String)), "supportedDeploymentModes", converter: ::JSON::ArrayConverter(AWS::MQ::Converters::DeploymentMode)

    # The list of supported engine versions.
    member supported_engine_versions : ::Array(::String), "supportedEngineVersions"

    define_shape_methods
  end

  # The broker's status.
  ::AWS::Core.define_aws_enum(::AWS::MQ::BrokerState, BrokerState,
    {CreationInProgress, "CREATION_IN_PROGRESS", ""},
    {CreationFailed, "CREATION_FAILED", ""},
    {DeletionInProgress, "DELETION_IN_PROGRESS", ""},
    {Running, "RUNNING", ""},
    {RebootInProgress, "REBOOT_IN_PROGRESS", ""},
    {CriticalActionRequired, "CRITICAL_ACTION_REQUIRED", ""},
    {Replica, "REPLICA", ""},
  )

  # The broker's storage type.
  #
  # **Important:**
  #
  # EFS is not supported for RabbitMQ engine type.
  ::AWS::Core.define_aws_enum(::AWS::MQ::BrokerStorageType, BrokerStorageType,
    {Ebs, "EBS", ""},
    {Efs, "EFS", ""},
  )

  # Returns information about all brokers.
  class BrokerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The broker's Amazon Resource Name (ARN).
    member broker_arn : ::String, "brokerArn"

    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "brokerId"

    # The broker's name. This value is unique in your Amazon Web Services
    # account, 1-50 characters long, and containing only letters, numbers,
    # dashes, and underscores, and must not contain white spaces, brackets,
    # wildcard characters, or special characters.
    member broker_name : ::String, "brokerName"

    # The broker's status.
    member broker_state : (AWS::MQ::BrokerState | ::String), "brokerState", converter: AWS::MQ::Converters::BrokerState

    # The time when the broker was created.
    member created : ::Time, "created", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # The broker's deployment mode.
    member deployment_mode : (AWS::MQ::DeploymentMode | ::String), "deploymentMode", converter: AWS::MQ::Converters::DeploymentMode, required: true

    # **Required.**
    # The type of broker engine.
    member engine_type : (AWS::MQ::EngineType | ::String), "engineType", converter: AWS::MQ::Converters::EngineType, required: true

    # The broker's instance type.
    member host_instance_type : ::String, "hostInstanceType"

    define_shape_methods
  end

  # The type of change pending for the ActiveMQ user.
  ::AWS::Core.define_aws_enum(::AWS::MQ::ChangeType, ChangeType,
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  # Returns information about all configurations.
  class Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Required. The ARN of the configuration.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Optional. The authentication strategy associated with the
    # configuration. The default is SIMPLE.
    member authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "authenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy, required: true

    # **Required.**
    # Required. The date and time of the configuration revision.
    member created : ::Time, "created", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Required. The description of the configuration.
    member description : ::String, "description", required: true

    # **Required.**
    # Required. The type of broker engine. Currently, Amazon MQ supports
    # ACTIVEMQ and RABBITMQ.
    member engine_type : (AWS::MQ::EngineType | ::String), "engineType", converter: AWS::MQ::Converters::EngineType, required: true

    # **Required.**
    # The broker engine version. Defaults to the latest available version
    # for the specified broker engine type. For a list of supported engine
    # versions, see the [ActiveMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/activemq-version-management.html)
    # and the [RabbitMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/rabbitmq-version-management.html)
    # sections in the Amazon MQ Developer Guide.
    member engine_version : ::String, "engineVersion", required: true

    # **Required.**
    # Required. The unique ID that Amazon MQ generates for the
    # configuration.
    member id : ::String, "id", required: true

    # **Required.**
    # Required. The latest revision of the configuration.
    member latest_revision : AWS::MQ::ConfigurationRevision, "latestRevision", required: true

    # **Required.**
    # Required. The name of the configuration. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 1-150 characters long.
    member name : ::String, "name", required: true

    # The list of all tags associated with this configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A list of information about the configuration.
  class ConfigurationId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The unique ID that Amazon MQ generates for the
    # configuration.
    member id : ::String, "id", required: true

    # The revision number of the configuration.
    member revision : ::Int32, "revision"

    define_shape_methods
  end

  # Returns information about the specified configuration revision.
  class ConfigurationRevision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Required. The date and time of the configuration revision.
    member created : ::Time, "created", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the configuration revision.
    member description : ::String, "description"

    # **Required.**
    # Required. The revision number of the configuration.
    member revision : ::Int32, "revision", required: true

    define_shape_methods
  end

  # Broker configuration information
  class Configurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The broker's current configuration.
    member current : AWS::MQ::ConfigurationId, "current"

    # The history of configurations applied to the broker.
    member history : ::Array(AWS::MQ::ConfigurationId), "history"

    # The broker's pending configuration.
    member pending : AWS::MQ::ConfigurationId, "pending"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute which caused the error.
    member error_attribute : ::String, "errorAttribute"

    # The explanation of the error.
    member message : ::String, "message"

    # The list of resource share errors.
    member resource_share_errors : ::Array(AWS::MQ::ResourceShareError), "resourceShareErrors"

    define_shape_methods
  end

  # Returns information about an error.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Creates a broker using the specified properties.
  class CreateBrokerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional. The authentication strategy used to secure the broker. The
    # default is SIMPLE.
    member authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "authenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy

    # Enables automatic upgrades to new patch versions for brokers as new
    # versions are released and supported by Amazon MQ. Automatic upgrades
    # occur during the scheduled maintenance window or after a manual broker
    # reboot. Set to true by default, if no value is specified.
    #
    # **Note:**
    #
    # Must be set to true for ActiveMQ brokers version 5.18 and above and
    # for RabbitMQ brokers version 3.13 and above.
    member auto_minor_version_upgrade : ::Bool, "autoMinorVersionUpgrade"

    # **Required.**
    # Required. The broker's name. This value must be unique in your Amazon
    # Web Services account, 1-50 characters long, must contain only letters,
    # numbers, dashes, and underscores, and must not contain white spaces,
    # brackets, wildcard characters, or special characters.
    #
    # **Important:**
    #
    # Do not add personally identifiable information (PII) or other
    # confidential or sensitive information in broker names. Broker names
    # are accessible to other Amazon Web Services services, including
    # CloudWatch Logs. Broker names are not intended to be used for private
    # or sensitive data.
    member broker_name : ::String, "brokerName", required: true

    # A list of information about the configuration.
    member configuration : AWS::MQ::ConfigurationId, "configuration"

    # The unique ID that the requester receives for the created broker.
    # Amazon MQ passes your ID with the API action.
    #
    # **Note:**
    #
    # We recommend using a Universally Unique Identifier (UUID) for the
    # creatorRequestId. You may omit the creatorRequestId if your
    # application doesn't require idempotency.
    member creator_request_id : ::String, "creatorRequestId"

    # **Required.**
    # Required. The broker's deployment mode.
    member deployment_mode : (AWS::MQ::DeploymentMode | ::String), "deploymentMode", converter: AWS::MQ::Converters::DeploymentMode, required: true

    # Encryption options for the broker.
    member encryption_options : AWS::MQ::EncryptionOptions, "encryptionOptions"

    # **Required.**
    # Required. The type of broker engine. Currently, Amazon MQ supports
    # ACTIVEMQ and RABBITMQ.
    member engine_type : (AWS::MQ::EngineType | ::String), "engineType", converter: AWS::MQ::Converters::EngineType, required: true

    # The broker engine version. Defaults to the latest available version
    # for the specified broker engine type. For more information, see the
    # [ActiveMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/activemq-version-management.html)
    # and the [RabbitMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/rabbitmq-version-management.html)
    # sections in the Amazon MQ Developer Guide.
    member engine_version : ::String, "engineVersion"

    # **Required.**
    # Required. The broker's instance type.
    member host_instance_type : ::String, "hostInstanceType", required: true

    # Optional. The metadata of the LDAP server used to authenticate and
    # authorize connections to the broker. Does not apply to RabbitMQ
    # brokers.
    member ldap_server_metadata : AWS::MQ::LdapServerMetadataInput, "ldapServerMetadata"

    # Enables Amazon CloudWatch logging for brokers.
    member logs : AWS::MQ::Logs, "logs"

    # The parameters that determine the WeeklyStartTime.
    member maintenance_window_start_time : AWS::MQ::WeeklyStartTime, "maintenanceWindowStartTime"

    # **Required.**
    # Enables connections from applications outside of the VPC that hosts
    # the broker's subnets. Set to false by default, if no value is
    # provided.
    member publicly_accessible : ::Bool, "publiclyAccessible", required: true

    # The list of rules (1 minimum, 125 maximum) that authorize connections
    # to brokers.
    member security_groups : ::Array(::String), "securityGroups"

    # The broker's storage size in GB.
    member storage_size : ::Int32, "storageSize"

    # The broker's storage type.
    member storage_type : (AWS::MQ::BrokerStorageType | ::String), "storageType", converter: AWS::MQ::Converters::BrokerStorageType

    # The list of groups that define which subnets and IP ranges the broker
    # can use from different Availability Zones. If you specify more than
    # one subnet, the subnets must be in different Availability Zones.
    # Amazon MQ will not be able to create VPC endpoints for your broker
    # with multiple subnets in the same Availability Zone. A SINGLE_INSTANCE
    # deployment requires one subnet (for example, the default subnet). An
    # ACTIVE_STANDBY_MULTI_AZ Amazon MQ for ActiveMQ deployment requires two
    # subnets. A CLUSTER_MULTI_AZ Amazon MQ for RabbitMQ deployment has no
    # subnet requirements when deployed with public accessibility.
    # Deployment without public accessibility requires at least one subnet.
    #
    # **Important:**
    #
    # If you specify subnets in a [shared
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-sharing.html)
    # for a RabbitMQ broker, the associated VPC to which the specified
    # subnets belong must be owned by your Amazon Web Services account.
    # Amazon MQ will not be able to create VPC endpoints in VPCs that are
    # not owned by your Amazon Web Services account.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Create tags when creating the broker.
    member tags : ::Hash(::String, ::String), "tags"

    # The list of broker users (persons or applications) who can access
    # queues and topics. For Amazon MQ for RabbitMQ brokers, an
    # administrative user is required if using simple authentication and
    # authorization. For brokers using OAuth2, this user is optional. When
    # provided, one and only one administrative user is accepted and created
    # when a broker is first provisioned. All subsequent broker users are
    # created by making RabbitMQ API calls directly to brokers or via the
    # RabbitMQ web console.
    member users : ::Array(AWS::MQ::User), "users"

    # Defines whether this broker is a part of a data replication pair.
    member data_replication_mode : (AWS::MQ::DataReplicationMode | ::String), "dataReplicationMode", converter: AWS::MQ::Converters::DataReplicationMode

    # The Amazon Resource Name (ARN) of the primary broker that is used to
    # replicate data from in a data replication pair, and is applied to the
    # replica broker. Must be set when dataReplicationMode is set to CRDR.
    member data_replication_primary_broker_arn : ::String, "dataReplicationPrimaryBrokerArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateBrokerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The broker's Amazon Resource Name (ARN).
    member broker_arn : ::String, "brokerArn"

    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "brokerId"

    define_shape_methods
  end

  # Creates a new configuration for the specified configuration name. Amazon
  # MQ uses the default configuration (the engine type and version).
  class CreateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional. The authentication strategy associated with the
    # configuration. The default is SIMPLE.
    member authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "authenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy

    # **Required.**
    # Required. The type of broker engine. Currently, Amazon MQ supports
    # ACTIVEMQ and RABBITMQ.
    member engine_type : (AWS::MQ::EngineType | ::String), "engineType", converter: AWS::MQ::Converters::EngineType, required: true

    # The broker engine version. Defaults to the latest available version
    # for the specified broker engine type. For more information, see the
    # [ActiveMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/activemq-version-management.html)
    # and the [RabbitMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/rabbitmq-version-management.html)
    # sections in the Amazon MQ Developer Guide.
    member engine_version : ::String, "engineVersion"

    # **Required.**
    # Required. The name of the configuration. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 1-150 characters long.
    member name : ::String, "name", required: true

    # Create tags when creating the configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Required. The Amazon Resource Name (ARN) of the configuration.
    member arn : ::String, "arn"

    # Optional. The authentication strategy associated with the
    # configuration. The default is SIMPLE.
    member authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "authenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy

    # Required. The date and time of the configuration.
    member created : ::Time, "created", converter: AWS::JSON::DateTimeStringConverter

    # Required. The unique ID that Amazon MQ generates for the
    # configuration.
    member id : ::String, "id"

    # The latest revision of the configuration.
    member latest_revision : AWS::MQ::ConfigurationRevision, "latestRevision"

    # Required. The name of the configuration. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 1-150 characters long.
    member name : ::String, "name"

    define_shape_methods
  end

  # A map of the key-value pairs for the resource tag.
  class CreateTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # The key-value pair for the resource tag.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Creates a new ActiveMQ user.
  class CreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    # Enables access to the ActiveMQ Web Console for the ActiveMQ user.
    member console_access : ::Bool, "consoleAccess"

    # The list of groups (20 maximum) to which the ActiveMQ user belongs.
    # This value can contain only alphanumeric characters, dashes, periods,
    # underscores, and tildes (- . _ ~). This value must be 2-100 characters
    # long.
    member groups : ::Array(::String), "groups"

    # **Required.**
    # Required. The password of the user. This value must be at least 12
    # characters long, must contain at least 4 unique characters, and must
    # not contain commas, colons, or equal signs (,:=).
    member password : ::String, "password", required: true

    # **Required.**
    # The username of the ActiveMQ user. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 2-100 characters long.
    member username : ::String, "Username", ignore_serialize: true, required: true, http: {location: :label, wire: "Username"}

    # Defines if this user is intended for CRDR replication purposes.
    member replication_user : ::Bool, "replicationUser"

    define_shape_methods
  end

  class CreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies a broker in a data replication pair.
  class DataReplicationCounterpart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Required. The unique broker id generated by Amazon MQ.
    member broker_id : ::String, "brokerId", required: true

    # **Required.**
    # Required. The region of the broker.
    member region : ::String, "region", required: true

    define_shape_methods
  end

  # The replication details of the data replication-enabled broker. Only
  # returned if dataReplicationMode or pendingDataReplicationMode is set to
  # CRDR.
  class DataReplicationMetadataOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the replica/primary broker. Only returned if this broker is
    # currently set as a primary or replica in the broker's
    # dataReplicationRole property.
    member data_replication_counterpart : AWS::MQ::DataReplicationCounterpart, "dataReplicationCounterpart"

    # **Required.**
    # Defines the role of this broker in a data replication pair. When a
    # replica broker is promoted to primary, this role is interchanged.
    member data_replication_role : ::String, "dataReplicationRole", required: true

    define_shape_methods
  end

  # Specifies whether a broker is a part of a data replication pair.
  ::AWS::Core.define_aws_enum(::AWS::MQ::DataReplicationMode, DataReplicationMode,
    {None, "NONE", ""},
    {Crdr, "CRDR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MQ::DayOfWeek, DayOfWeek,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  class DeleteBrokerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    define_shape_methods
  end

  class DeleteBrokerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "brokerId"

    define_shape_methods
  end

  class DeleteConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the configuration.
    member configuration_id : ::String, "ConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationId"}

    define_shape_methods
  end

  class DeleteConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID that Amazon MQ generates for the configuration.
    member configuration_id : ::String, "configurationId"

    define_shape_methods
  end

  class DeleteTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # An array of tag keys to delete
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class DeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    # **Required.**
    # The username of the ActiveMQ user. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 2-100 characters long.
    member username : ::String, "Username", ignore_serialize: true, required: true, http: {location: :label, wire: "Username"}

    define_shape_methods
  end

  class DeleteUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The broker's deployment mode.
  ::AWS::Core.define_aws_enum(::AWS::MQ::DeploymentMode, DeploymentMode,
    {SingleInstance, "SINGLE_INSTANCE", ""},
    {ActiveStandbyMultiAz, "ACTIVE_STANDBY_MULTI_AZ", ""},
    {ClusterMultiAz, "CLUSTER_MULTI_AZ", ""},
  )

  class DescribeBrokerEngineTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter response by engine type.
    member engine_type : ::String, "EngineType", ignore_serialize: true, http: {location: :query, wire: "engineType"}

    # The maximum number of brokers that Amazon MQ can return per page (20
    # by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class DescribeBrokerEngineTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of available engine types and versions.
    member broker_engine_types : ::Array(AWS::MQ::BrokerEngineType), "brokerEngineTypes"

    # Required. The maximum number of engine types that can be returned per
    # page (20 by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "maxResults"

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeBrokerInstanceOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter response by engine type.
    member engine_type : ::String, "EngineType", ignore_serialize: true, http: {location: :query, wire: "engineType"}

    # Filter response by host instance type.
    member host_instance_type : ::String, "HostInstanceType", ignore_serialize: true, http: {location: :query, wire: "hostInstanceType"}

    # The maximum number of brokers that Amazon MQ can return per page (20
    # by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filter response by storage type.
    member storage_type : ::String, "StorageType", ignore_serialize: true, http: {location: :query, wire: "storageType"}

    define_shape_methods
  end

  class DescribeBrokerInstanceOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of available broker instance options.
    member broker_instance_options : ::Array(AWS::MQ::BrokerInstanceOption), "brokerInstanceOptions"

    # Required. The maximum number of instance options that can be returned
    # per page (20 by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "maxResults"

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeBrokerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    define_shape_methods
  end

  class DescribeBrokerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Actions required for a broker.
    member actions_required : ::Array(AWS::MQ::ActionRequired), "actionsRequired"

    # The authentication strategy used to secure the broker. The default is
    # SIMPLE.
    member authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "authenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy

    # Enables automatic upgrades to new patch versions for brokers as new
    # versions are released and supported by Amazon MQ. Automatic upgrades
    # occur during the scheduled maintenance window or after a manual broker
    # reboot.
    member auto_minor_version_upgrade : ::Bool, "autoMinorVersionUpgrade"

    # The broker's Amazon Resource Name (ARN).
    member broker_arn : ::String, "brokerArn"

    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "brokerId"

    # A list of information about allocated brokers.
    member broker_instances : ::Array(AWS::MQ::BrokerInstance), "brokerInstances"

    # The broker's name. This value must be unique in your Amazon Web
    # Services account account, 1-50 characters long, must contain only
    # letters, numbers, dashes, and underscores, and must not contain white
    # spaces, brackets, wildcard characters, or special characters.
    member broker_name : ::String, "brokerName"

    # The broker's status.
    member broker_state : (AWS::MQ::BrokerState | ::String), "brokerState", converter: AWS::MQ::Converters::BrokerState

    # The list of all revisions for the specified configuration.
    member configurations : AWS::MQ::Configurations, "configurations"

    # The time when the broker was created.
    member created : ::Time, "created", converter: AWS::JSON::DateTimeStringConverter

    # The broker's deployment mode.
    member deployment_mode : (AWS::MQ::DeploymentMode | ::String), "deploymentMode", converter: AWS::MQ::Converters::DeploymentMode

    # Encryption options for the broker.
    member encryption_options : AWS::MQ::EncryptionOptions, "encryptionOptions"

    # The type of broker engine. Currently, Amazon MQ supports ACTIVEMQ and
    # RABBITMQ.
    member engine_type : (AWS::MQ::EngineType | ::String), "engineType", converter: AWS::MQ::Converters::EngineType

    # The broker engine version. For more information, see the [ActiveMQ
    # version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/activemq-version-management.html)
    # and the [RabbitMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/rabbitmq-version-management.html)
    # sections in the Amazon MQ Developer Guide.
    member engine_version : ::String, "engineVersion"

    # The broker's instance type.
    member host_instance_type : ::String, "hostInstanceType"

    # The metadata of the LDAP server used to authenticate and authorize
    # connections to the broker.
    member ldap_server_metadata : AWS::MQ::LdapServerMetadataOutput, "ldapServerMetadata"

    # The list of information about logs currently enabled and pending to be
    # deployed for the specified broker.
    member logs : AWS::MQ::LogsSummary, "logs"

    # The parameters that determine the WeeklyStartTime.
    member maintenance_window_start_time : AWS::MQ::WeeklyStartTime, "maintenanceWindowStartTime"

    # The authentication strategy that will be applied when the broker is
    # rebooted. The default is SIMPLE.
    member pending_authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "pendingAuthenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy

    # The broker engine version to upgrade to. For more information, see the
    # [ActiveMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/activemq-version-management.html)
    # and the [RabbitMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/rabbitmq-version-management.html)
    # sections in the Amazon MQ Developer Guide.
    member pending_engine_version : ::String, "pendingEngineVersion"

    # The broker's host instance type to upgrade to. For a list of supported
    # instance types, see [Broker instance
    # types](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/broker.html#broker-instance-types).
    member pending_host_instance_type : ::String, "pendingHostInstanceType"

    # The metadata of the LDAP server that will be used to authenticate and
    # authorize connections to the broker after it is rebooted.
    member pending_ldap_server_metadata : AWS::MQ::LdapServerMetadataOutput, "pendingLdapServerMetadata"

    # The list of pending security groups to authorize connections to
    # brokers.
    member pending_security_groups : ::Array(::String), "pendingSecurityGroups"

    # The pending storage size in GB, to be applied on the next broker
    # restart.
    member pending_storage_size : ::Int32, "pendingStorageSize"

    # Enables connections from applications outside of the VPC that hosts
    # the broker's subnets.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The list of rules (1 minimum, 125 maximum) that authorize connections
    # to brokers.
    member security_groups : ::Array(::String), "securityGroups"

    # The broker's storage size in GB.
    member storage_size : ::Int32, "storageSize"

    # The broker's storage type.
    member storage_type : (AWS::MQ::BrokerStorageType | ::String), "storageType", converter: AWS::MQ::Converters::BrokerStorageType

    # The list of groups that define which subnets and IP ranges the broker
    # can use from different Availability Zones.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The list of all tags associated with this broker.
    member tags : ::Hash(::String, ::String), "tags"

    # The list of all broker usernames for the specified broker.
    member users : ::Array(AWS::MQ::UserSummary), "users"

    # The replication details of the data replication-enabled broker. Only
    # returned if dataReplicationMode is set to CRDR.
    member data_replication_metadata : AWS::MQ::DataReplicationMetadataOutput, "dataReplicationMetadata"

    # Describes whether this broker is a part of a data replication pair.
    member data_replication_mode : (AWS::MQ::DataReplicationMode | ::String), "dataReplicationMode", converter: AWS::MQ::Converters::DataReplicationMode

    # The pending replication details of the data replication-enabled
    # broker. Only returned if pendingDataReplicationMode is set to CRDR.
    member pending_data_replication_metadata : AWS::MQ::DataReplicationMetadataOutput, "pendingDataReplicationMetadata"

    # Describes whether this broker will be a part of a data replication
    # pair after reboot.
    member pending_data_replication_mode : (AWS::MQ::DataReplicationMode | ::String), "pendingDataReplicationMode", converter: AWS::MQ::Converters::DataReplicationMode

    define_shape_methods
  end

  class DescribeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the configuration.
    member configuration_id : ::String, "ConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationId"}

    define_shape_methods
  end

  class DescribeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Required. The ARN of the configuration.
    member arn : ::String, "arn"

    # Optional. The authentication strategy associated with the
    # configuration. The default is SIMPLE.
    member authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "authenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy

    # Required. The date and time of the configuration revision.
    member created : ::Time, "created", converter: AWS::JSON::DateTimeStringConverter

    # Required. The description of the configuration.
    member description : ::String, "description"

    # Required. The type of broker engine. Currently, Amazon MQ supports
    # ACTIVEMQ and RABBITMQ.
    member engine_type : (AWS::MQ::EngineType | ::String), "engineType", converter: AWS::MQ::Converters::EngineType

    # The broker engine version. Defaults to the latest available version
    # for the specified broker engine type. For a list of supported engine
    # versions, see the [ActiveMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/activemq-version-management.html)
    # and the [RabbitMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/rabbitmq-version-management.html)
    # sections in the Amazon MQ Developer Guide.
    member engine_version : ::String, "engineVersion"

    # Required. The unique ID that Amazon MQ generates for the
    # configuration.
    member id : ::String, "id"

    # Required. The latest revision of the configuration.
    member latest_revision : AWS::MQ::ConfigurationRevision, "latestRevision"

    # Required. The name of the configuration. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 1-150 characters long.
    member name : ::String, "name"

    # The list of all tags associated with this configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribeConfigurationRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the configuration.
    member configuration_id : ::String, "ConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationId"}

    # **Required.**
    # The revision of the configuration.
    member configuration_revision : ::String, "ConfigurationRevision", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationRevision"}

    define_shape_methods
  end

  class DescribeConfigurationRevisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Required. The unique ID that Amazon MQ generates for the
    # configuration.
    member configuration_id : ::String, "configurationId"

    # Required. The date and time of the configuration.
    member created : ::Time, "created", converter: AWS::JSON::DateTimeStringConverter

    # Amazon MQ for ActiveMQ: the base64-encoded XML configuration. Amazon
    # MQ for RabbitMQ: base64-encoded Cuttlefish.
    member data : ::String, "data"

    # The description of the configuration.
    member description : ::String, "description"

    define_shape_methods
  end

  class DescribeSharedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    # The maximum number of resources that Amazon MQ can return per page (20
    # by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class DescribeSharedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "nextToken"

    # A list of resources shared to the broker.
    member shared_resources : ::Array(AWS::MQ::SharedResource), "sharedResources"

    define_shape_methods
  end

  class DescribeUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    # **Required.**
    # The username of the ActiveMQ user. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 2-100 characters long.
    member username : ::String, "Username", ignore_serialize: true, required: true, http: {location: :label, wire: "Username"}

    define_shape_methods
  end

  class DescribeUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Required. The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "brokerId"

    # Enables access to the the ActiveMQ Web Console for the ActiveMQ user.
    member console_access : ::Bool, "consoleAccess"

    # The list of groups (20 maximum) to which the ActiveMQ user belongs.
    # This value can contain only alphanumeric characters, dashes, periods,
    # underscores, and tildes (- . _ ~). This value must be 2-100 characters
    # long.
    member groups : ::Array(::String), "groups"

    # The status of the changes pending for the ActiveMQ user.
    member pending : AWS::MQ::UserPendingChanges, "pending"

    # Required. The username of the ActiveMQ user. This value can contain
    # only alphanumeric characters, dashes, periods, underscores, and tildes
    # (- . _ ~). This value must be 2-100 characters long.
    member username : ::String, "username"

    # Describes whether the user is intended for data replication
    member replication_user : ::Bool, "replicationUser"

    define_shape_methods
  end

  # Encryption options for the broker.
  class EncryptionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The customer master key (CMK) to use for the A KMS (KMS). This key is
    # used to encrypt your data at rest. If not provided, Amazon MQ will use
    # a default CMK to encrypt your data.
    member kms_key_id : ::String, "kmsKeyId"

    # **Required.**
    # Enables the use of an Amazon Web Services owned CMK using KMS (KMS).
    # Set to true by default, if no value is provided, for example, for
    # RabbitMQ brokers.
    member use_aws_owned_key : ::Bool, "useAwsOwnedKey", required: true

    define_shape_methods
  end

  # The type of broker engine. Amazon MQ supports ActiveMQ and RabbitMQ.
  ::AWS::Core.define_aws_enum(::AWS::MQ::EngineType, EngineType,
    {Activemq, "ACTIVEMQ", ""},
    {Rabbitmq, "RABBITMQ", ""},
  )

  # Id of the engine version.
  class EngineVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Id for the version.
    member name : ::String, "name"

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute which caused the error.
    member error_attribute : ::String, "errorAttribute"

    # The explanation of the error.
    member message : ::String, "message"

    # The list of resource share errors.
    member resource_share_errors : ::Array(AWS::MQ::ResourceShareError), "resourceShareErrors"

    define_shape_methods
  end

  # Returns information about an error.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute which caused the error.
    member error_attribute : ::String, "errorAttribute"

    # The explanation of the error.
    member message : ::String, "message"

    # The list of resource share errors.
    member resource_share_errors : ::Array(AWS::MQ::ResourceShareError), "resourceShareErrors"

    define_shape_methods
  end

  # Returns information about an error.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  # Optional. The metadata of the LDAP server used to authenticate and
  # authorize connections to the broker.
  #
  # **Important:**
  #
  # Does not apply to RabbitMQ brokers.
  class LdapServerMetadataInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the location of the LDAP server such as Directory Service
    # for Microsoft Active Directory. Optional failover server.
    member hosts : ::Array(::String), "hosts", required: true

    # **Required.**
    # The distinguished name of the node in the directory information tree
    # (DIT) to search for roles or groups. For example, ou=group, ou=corp,
    # dc=corp, dc=example, dc=com.
    member role_base : ::String, "roleBase", required: true

    # Specifies the LDAP attribute that identifies the group name attribute
    # in the object returned from the group membership query.
    member role_name : ::String, "roleName"

    # **Required.**
    # The LDAP search filter used to find roles within the roleBase. The
    # distinguished name of the user matched by userSearchMatching is
    # substituted into the {0} placeholder in the search filter. The
    # client's username is substituted into the {1} placeholder. For
    # example, if you set this option to (member=uid={1})for the user
    # janedoe, the search filter becomes (member=uid=janedoe) after string
    # substitution. It matches all role entries that have a member attribute
    # equal to uid=janedoe under the subtree selected by the roleBase.
    member role_search_matching : ::String, "roleSearchMatching", required: true

    # The directory search scope for the role. If set to true, scope is to
    # search the entire subtree.
    member role_search_subtree : ::Bool, "roleSearchSubtree"

    # **Required.**
    # Service account password. A service account is an account in your LDAP
    # server that has access to initiate a connection. For example,
    # cn=admin,dc=corp, dc=example, dc=com.
    member service_account_password : ::String, "serviceAccountPassword", required: true

    # **Required.**
    # Service account username. A service account is an account in your LDAP
    # server that has access to initiate a connection. For example,
    # cn=admin,dc=corp, dc=example, dc=com.
    member service_account_username : ::String, "serviceAccountUsername", required: true

    # **Required.**
    # Select a particular subtree of the directory information tree (DIT) to
    # search for user entries. The subtree is specified by a DN, which
    # specifies the base node of the subtree. For example, by setting this
    # option to ou=Users,ou=corp, dc=corp, dc=example, dc=com, the search
    # for user entries is restricted to the subtree beneath ou=Users,
    # ou=corp, dc=corp, dc=example, dc=com.
    member user_base : ::String, "userBase", required: true

    # Specifies the name of the LDAP attribute for the user group
    # membership.
    member user_role_name : ::String, "userRoleName"

    # **Required.**
    # The LDAP search filter used to find users within the userBase. The
    # client's username is substituted into the {0} placeholder in the
    # search filter. For example, if this option is set to (uid={0}) and the
    # received username is janedoe, the search filter becomes (uid=janedoe)
    # after string substitution. It will result in matching an entry like
    # uid=janedoe, ou=Users,ou=corp, dc=corp, dc=example, dc=com.
    member user_search_matching : ::String, "userSearchMatching", required: true

    # The directory search scope for the user. If set to true, scope is to
    # search the entire subtree.
    member user_search_subtree : ::Bool, "userSearchSubtree"

    define_shape_methods
  end

  # Optional. The metadata of the LDAP server used to authenticate and
  # authorize connections to the broker.
  class LdapServerMetadataOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the location of the LDAP server such as Directory Service
    # for Microsoft Active Directory. Optional failover server.
    member hosts : ::Array(::String), "hosts", required: true

    # **Required.**
    # The distinguished name of the node in the directory information tree
    # (DIT) to search for roles or groups. For example, ou=group, ou=corp,
    # dc=corp, dc=example, dc=com.
    member role_base : ::String, "roleBase", required: true

    # Specifies the LDAP attribute that identifies the group name attribute
    # in the object returned from the group membership query.
    member role_name : ::String, "roleName"

    # **Required.**
    # The LDAP search filter used to find roles within the roleBase. The
    # distinguished name of the user matched by userSearchMatching is
    # substituted into the {0} placeholder in the search filter. The
    # client's username is substituted into the {1} placeholder. For
    # example, if you set this option to (member=uid={1})for the user
    # janedoe, the search filter becomes (member=uid=janedoe) after string
    # substitution. It matches all role entries that have a member attribute
    # equal to uid=janedoe under the subtree selected by the roleBase.
    member role_search_matching : ::String, "roleSearchMatching", required: true

    # The directory search scope for the role. If set to true, scope is to
    # search the entire subtree.
    member role_search_subtree : ::Bool, "roleSearchSubtree"

    # **Required.**
    # Service account username. A service account is an account in your LDAP
    # server that has access to initiate a connection. For example,
    # cn=admin,dc=corp, dc=example, dc=com.
    member service_account_username : ::String, "serviceAccountUsername", required: true

    # **Required.**
    # Select a particular subtree of the directory information tree (DIT) to
    # search for user entries. The subtree is specified by a DN, which
    # specifies the base node of the subtree. For example, by setting this
    # option to ou=Users,ou=corp, dc=corp, dc=example, dc=com, the search
    # for user entries is restricted to the subtree beneath ou=Users,
    # ou=corp, dc=corp, dc=example, dc=com.
    member user_base : ::String, "userBase", required: true

    # Specifies the name of the LDAP attribute for the user group
    # membership.
    member user_role_name : ::String, "userRoleName"

    # **Required.**
    # The LDAP search filter used to find users within the userBase. The
    # client's username is substituted into the {0} placeholder in the
    # search filter. For example, if this option is set to (uid={0}) and the
    # received username is janedoe, the search filter becomes (uid=janedoe)
    # after string substitution. It will result in matching an entry like
    # uid=janedoe, ou=Users,ou=corp, dc=corp, dc=example, dc=com.
    member user_search_matching : ::String, "userSearchMatching", required: true

    # The directory search scope for the user. If set to true, scope is to
    # search the entire subtree.
    member user_search_subtree : ::Bool, "userSearchSubtree"

    define_shape_methods
  end

  class ListBrokersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of brokers that Amazon MQ can return per page (20
    # by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListBrokersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about all brokers.
    member broker_summaries : ::Array(AWS::MQ::BrokerSummary), "brokerSummaries"

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfigurationRevisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the configuration.
    member configuration_id : ::String, "ConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationId"}

    # The maximum number of brokers that Amazon MQ can return per page (20
    # by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListConfigurationRevisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID that Amazon MQ generates for the configuration.
    member configuration_id : ::String, "configurationId"

    # The maximum number of configuration revisions that can be returned per
    # page (20 by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "maxResults"

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "nextToken"

    # The list of all revisions for the specified configuration.
    member revisions : ::Array(AWS::MQ::ConfigurationRevision), "revisions"

    define_shape_methods
  end

  class ListConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of brokers that Amazon MQ can return per page (20
    # by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of all revisions for the specified configuration.
    member configurations : ::Array(AWS::MQ::Configuration), "configurations"

    # The maximum number of configurations that Amazon MQ can return per
    # page (20 by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "maxResults"

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value pair for the resource tag.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    # The maximum number of brokers that Amazon MQ can return per page (20
    # by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Required. The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "brokerId"

    # Required. The maximum number of ActiveMQ users that can be returned
    # per page (20 by default). This value must be an integer from 5 to 100.
    member max_results : ::Int32, "maxResults"

    # The token that specifies the next page of results Amazon MQ should
    # return. To request the first page, leave nextToken empty.
    member next_token : ::String, "nextToken"

    # Required. The list of all ActiveMQ usernames for the specified broker.
    # Does not apply to RabbitMQ brokers.
    member users : ::Array(AWS::MQ::UserSummary), "users"

    define_shape_methods
  end

  # The list of information about logs to be enabled for the specified
  # broker.
  class Logs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables audit logging. Every user management action made using JMX or
    # the ActiveMQ Web Console is logged. Does not apply to RabbitMQ
    # brokers.
    member audit : ::Bool, "audit"

    # Enables general logging.
    member general : ::Bool, "general"

    define_shape_methods
  end

  # The list of information about logs currently enabled and pending to be
  # deployed for the specified broker.
  class LogsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables audit logging. Every user management action made using JMX or
    # the ActiveMQ Web Console is logged.
    member audit : ::Bool, "audit"

    # The location of the CloudWatch Logs log group where audit logs are
    # sent.
    member audit_log_group : ::String, "auditLogGroup"

    # **Required.**
    # Enables general logging.
    member general : ::Bool, "general", required: true

    # **Required.**
    # The location of the CloudWatch Logs log group where general logs are
    # sent.
    member general_log_group : ::String, "generalLogGroup", required: true

    # The list of information about logs pending to be deployed for the
    # specified broker.
    member pending : AWS::MQ::PendingLogs, "pending"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute which caused the error.
    member error_attribute : ::String, "errorAttribute"

    # The explanation of the error.
    member message : ::String, "message"

    # The list of resource share errors.
    member resource_share_errors : ::Array(AWS::MQ::ResourceShareError), "resourceShareErrors"

    define_shape_methods
  end

  # Returns information about an error.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The list of information about logs to be enabled for the specified
  # broker.
  class PendingLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables audit logging. Every user management action made using JMX or
    # the ActiveMQ Web Console is logged.
    member audit : ::Bool, "audit"

    # Enables general logging.
    member general : ::Bool, "general"

    define_shape_methods
  end

  # The Promote mode requested.
  ::AWS::Core.define_aws_enum(::AWS::MQ::PromoteMode, PromoteMode,
    {Switchover, "SWITCHOVER", ""},
    {Failover, "FAILOVER", ""},
  )

  # Promotes a data replication replica broker to the primary broker role.
  class PromoteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    # **Required.**
    # The Promote mode requested. Note: Valid values for the parameter are
    # SWITCHOVER, FAILOVER.
    member mode : (AWS::MQ::PromoteMode | ::String), "mode", converter: AWS::MQ::Converters::PromoteMode, required: true

    define_shape_methods
  end

  class PromoteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "brokerId"

    define_shape_methods
  end

  class RebootBrokerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    define_shape_methods
  end

  class RebootBrokerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Returns info about the resource share error after updating the broker.
  class ResourceShareError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the resource share.
    member error_code : ::String, "errorCode"

    # The ARN of the resource share.
    member resource_share_arn : ::String, "resourceShareArn"

    # The status of the resource share.
    member status : ::String, "status"

    define_shape_methods
  end

  # Returns information about the configuration element or attribute that
  # was sanitized in the configuration.
  class SanitizationWarning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the configuration attribute that has been sanitized.
    member attribute_name : ::String, "attributeName"

    # The name of the configuration element that has been sanitized.
    member element_name : ::String, "elementName"

    # **Required.**
    # The reason for which the configuration elements or attributes were
    # sanitized.
    member reason : (AWS::MQ::SanitizationWarningReason | ::String), "reason", converter: AWS::MQ::Converters::SanitizationWarningReason, required: true

    define_shape_methods
  end

  # The reason for which the configuration elements or attributes were
  # sanitized.
  ::AWS::Core.define_aws_enum(::AWS::MQ::SanitizationWarningReason, SanitizationWarningReason,
    {DisallowedElementRemoved, "DISALLOWED_ELEMENT_REMOVED", ""},
    {DisallowedAttributeRemoved, "DISALLOWED_ATTRIBUTE_REMOVED", ""},
    {InvalidAttributeValueRemoved, "INVALID_ATTRIBUTE_VALUE_REMOVED", ""},
  )

  # Represents a resource that is shared with the broker, including its
  # type, ARN, and current status.
  class SharedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DNS names accessible by the broker.
    member dns_names : ::Array(::String), "dnsNames"

    # Information on the error encountered by the resource.
    member error : AWS::MQ::SharedResourceError, "error"

    # **Required.**
    # The ARN of the shared resource.
    member resource_arn : ::String, "resourceArn", required: true

    # The resource share ARNs to which the resource belongs.
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # **Required.**
    # The status of the shared resource.
    member status : (AWS::MQ::SharedResourceStatus | ::String), "status", converter: AWS::MQ::Converters::SharedResourceStatus, required: true

    # **Required.**
    # The type of shared resource.
    member type_ : (AWS::MQ::SharedResourceType | ::String), "type", converter: AWS::MQ::Converters::SharedResourceType, required: true

    define_shape_methods
  end

  # Information on the error encountered by the resource.
  class SharedResourceError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with the error.
    member code : (AWS::MQ::SharedResourceErrorCode | ::String), "code", converter: AWS::MQ::Converters::SharedResourceErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The error code associated with the error.
  ::AWS::Core.define_aws_enum(::AWS::MQ::SharedResourceErrorCode, SharedResourceErrorCode,
    {QuotaExceeded, "QUOTA_EXCEEDED", ""},
    {ShareNotFound, "SHARE_NOT_FOUND", ""},
    {InviteFailed, "INVITE_FAILED", ""},
    {SetupIncomplete, "SETUP_INCOMPLETE", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {AzMismatch, "AZ_MISMATCH", ""},
    {ResourceConfigurationNotFound, "RESOURCE_CONFIGURATION_NOT_FOUND", ""},
  )

  # The status of the shared resource.
  ::AWS::Core.define_aws_enum(::AWS::MQ::SharedResourceStatus, SharedResourceStatus,
    {Available, "AVAILABLE", ""},
    {SetupInProgress, "SETUP_IN_PROGRESS", ""},
    {DeletionInProgress, "DELETION_IN_PROGRESS", ""},
    {PendingCreate, "PENDING_CREATE", ""},
    {PendingDelete, "PENDING_DELETE", ""},
    {Error, "ERROR", ""},
  )

  # The type of shared resource.
  ::AWS::Core.define_aws_enum(::AWS::MQ::SharedResourceType, SharedResourceType,
    {ResourceShare, "RESOURCE_SHARE", ""},
    {Resource, "RESOURCE", ""},
  )

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute which caused the error.
    member error_attribute : ::String, "errorAttribute"

    # The explanation of the error.
    member message : ::String, "message"

    # The list of resource share errors.
    member resource_share_errors : ::Array(AWS::MQ::ResourceShareError), "resourceShareErrors"

    define_shape_methods
  end

  # Returns information about an error.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  # Updates the broker using the specified properties.
  class UpdateBrokerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional. The authentication strategy used to secure the broker. The
    # default is SIMPLE.
    member authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "authenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy

    # Enables automatic upgrades to new patch versions for brokers as new
    # versions are released and supported by Amazon MQ. Automatic upgrades
    # occur during the scheduled maintenance window or after a manual broker
    # reboot.
    #
    # **Note:**
    #
    # Must be set to true for ActiveMQ brokers version 5.18 and above and
    # for RabbitMQ brokers version 3.13 and above.
    member auto_minor_version_upgrade : ::Bool, "autoMinorVersionUpgrade"

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    # A list of information about the configuration.
    member configuration : AWS::MQ::ConfigurationId, "configuration"

    # The broker engine version. For more information, see the [ActiveMQ
    # version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/activemq-version-management.html)
    # and the [RabbitMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/rabbitmq-version-management.html)
    # sections in the Amazon MQ Developer Guide.
    #
    # **Note:**
    #
    # When upgrading to ActiveMQ version 5.18 and above or RabbitMQ version
    # 3.13 and above, you must have autoMinorVersionUpgrade set to true for
    # the broker.
    member engine_version : ::String, "engineVersion"

    # The broker's host instance type to upgrade to. For a list of supported
    # instance types, see [Broker instance
    # types](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/broker.html#broker-instance-types).
    member host_instance_type : ::String, "hostInstanceType"

    # Optional. The metadata of the LDAP server used to authenticate and
    # authorize connections to the broker. Does not apply to RabbitMQ
    # brokers.
    member ldap_server_metadata : AWS::MQ::LdapServerMetadataInput, "ldapServerMetadata"

    # Enables Amazon CloudWatch logging for brokers.
    member logs : AWS::MQ::Logs, "logs"

    # The parameters that determine the WeeklyStartTime.
    member maintenance_window_start_time : AWS::MQ::WeeklyStartTime, "maintenanceWindowStartTime"

    # The list of resource shares to update on the broker
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # The list of security groups (1 minimum, 5 maximum) that authorizes
    # connections to brokers.
    member security_groups : ::Array(::String), "securityGroups"

    # The broker's storage size in GB.
    member storage_size : ::Int32, "storageSize"

    # Defines whether this broker is a part of a data replication pair.
    member data_replication_mode : (AWS::MQ::DataReplicationMode | ::String), "dataReplicationMode", converter: AWS::MQ::Converters::DataReplicationMode

    define_shape_methods
  end

  class UpdateBrokerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Optional. The authentication strategy used to secure the broker. The
    # default is SIMPLE.
    member authentication_strategy : (AWS::MQ::AuthenticationStrategy | ::String), "authenticationStrategy", converter: AWS::MQ::Converters::AuthenticationStrategy

    # Enables automatic upgrades to new patch versions for brokers as new
    # versions are released and supported by Amazon MQ. Automatic upgrades
    # occur during the scheduled maintenance window or after a manual broker
    # reboot.
    member auto_minor_version_upgrade : ::Bool, "autoMinorVersionUpgrade"

    # Required. The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "brokerId"

    # The ID of the updated configuration.
    member configuration : AWS::MQ::ConfigurationId, "configuration"

    # The broker engine version to upgrade to. For more information, see the
    # [ActiveMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/activemq-version-management.html)
    # and the [RabbitMQ version
    # management](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/rabbitmq-version-management.html)
    # sections in the Amazon MQ Developer Guide.
    member engine_version : ::String, "engineVersion"

    # The broker's host instance type to upgrade to. For a list of supported
    # instance types, see [Broker instance
    # types](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/broker.html#broker-instance-types).
    member host_instance_type : ::String, "hostInstanceType"

    # Optional. The metadata of the LDAP server used to authenticate and
    # authorize connections to the broker. Does not apply to RabbitMQ
    # brokers.
    member ldap_server_metadata : AWS::MQ::LdapServerMetadataOutput, "ldapServerMetadata"

    # The list of information about logs to be enabled for the specified
    # broker.
    member logs : AWS::MQ::Logs, "logs"

    # The parameters that determine the WeeklyStartTime.
    member maintenance_window_start_time : AWS::MQ::WeeklyStartTime, "maintenanceWindowStartTime"

    # The pending broker's target list of resource shares
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # The list of security groups (1 minimum, 5 maximum) that authorizes
    # connections to brokers.
    member security_groups : ::Array(::String), "securityGroups"

    # The replication details of the data replication-enabled broker. Only
    # returned if dataReplicationMode is set to CRDR.
    member data_replication_metadata : AWS::MQ::DataReplicationMetadataOutput, "dataReplicationMetadata"

    # Describes whether this broker is a part of a data replication pair.
    member data_replication_mode : (AWS::MQ::DataReplicationMode | ::String), "dataReplicationMode", converter: AWS::MQ::Converters::DataReplicationMode

    # The pending replication details of the data replication-enabled
    # broker. Only returned if pendingDataReplicationMode is set to CRDR.
    member pending_data_replication_metadata : AWS::MQ::DataReplicationMetadataOutput, "pendingDataReplicationMetadata"

    # Describes whether this broker will be a part of a data replication
    # pair after reboot.
    member pending_data_replication_mode : (AWS::MQ::DataReplicationMode | ::String), "pendingDataReplicationMode", converter: AWS::MQ::Converters::DataReplicationMode

    # The broker's storage size in GB.
    member storage_size : ::Int32, "storageSize"

    define_shape_methods
  end

  # Updates the specified configuration.
  class UpdateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the configuration.
    member configuration_id : ::String, "ConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationId"}

    # **Required.**
    # Amazon MQ for Active MQ: The base64-encoded XML configuration. Amazon
    # MQ for RabbitMQ: the base64-encoded Cuttlefish configuration.
    member data : ::String, "data", required: true

    # The description of the configuration.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration.
    member arn : ::String, "arn"

    # Required. The date and time of the configuration.
    member created : ::Time, "created", converter: AWS::JSON::DateTimeStringConverter

    # The unique ID that Amazon MQ generates for the configuration.
    member id : ::String, "id"

    # The latest revision of the configuration.
    member latest_revision : AWS::MQ::ConfigurationRevision, "latestRevision"

    # The name of the configuration. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 1-150 characters long.
    member name : ::String, "name"

    # The list of the first 20 warnings about the configuration elements or
    # attributes that were sanitized.
    member warnings : ::Array(AWS::MQ::SanitizationWarning), "warnings"

    define_shape_methods
  end

  # Updates the information for an ActiveMQ user.
  class UpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID that Amazon MQ generates for the broker.
    member broker_id : ::String, "BrokerId", ignore_serialize: true, required: true, http: {location: :label, wire: "BrokerId"}

    # Enables access to the the ActiveMQ Web Console for the ActiveMQ user.
    member console_access : ::Bool, "consoleAccess"

    # The list of groups (20 maximum) to which the ActiveMQ user belongs.
    # This value can contain only alphanumeric characters, dashes, periods,
    # underscores, and tildes (- . _ ~). This value must be 2-100 characters
    # long.
    member groups : ::Array(::String), "groups"

    # The password of the user. This value must be at least 12 characters
    # long, must contain at least 4 unique characters, and must not contain
    # commas, colons, or equal signs (,:=).
    member password : ::String, "password"

    # **Required.**
    # The username of the ActiveMQ user. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 2-100 characters long.
    member username : ::String, "Username", ignore_serialize: true, required: true, http: {location: :label, wire: "Username"}

    # Defines whether the user is intended for data replication.
    member replication_user : ::Bool, "replicationUser"

    define_shape_methods
  end

  class UpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A user associated with the broker. For Amazon MQ for RabbitMQ brokers,
  # one and only one administrative user is accepted and created when a
  # broker is first provisioned. All subsequent broker users are created by
  # making RabbitMQ API calls directly to brokers or via the RabbitMQ web
  # console.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables access to the ActiveMQ Web Console for the ActiveMQ user. Does
    # not apply to RabbitMQ brokers.
    member console_access : ::Bool, "consoleAccess"

    # The list of groups (20 maximum) to which the ActiveMQ user belongs.
    # This value can contain only alphanumeric characters, dashes, periods,
    # underscores, and tildes (- . _ ~). This value must be 2-100 characters
    # long. Does not apply to RabbitMQ brokers.
    member groups : ::Array(::String), "groups"

    # **Required.**
    # Required. The password of the user. This value must be at least 12
    # characters long, must contain at least 4 unique characters, and must
    # not contain commas, colons, or equal signs (,:=).
    member password : ::String, "password", required: true

    # **Required.**
    # The username of the broker user. The following restrictions apply to
    # broker usernames:
    #
    # - For Amazon MQ for ActiveMQ brokers, this value can contain only
    #   alphanumeric characters, dashes, periods, underscores, and tildes (-
    #   . _ ~). This value must be 2-100 characters long.
    # - para>For Amazon MQ for RabbitMQ brokers, this value can contain only
    #   alphanumeric characters, dashes, periods, underscores (- . _). This
    #   value must not contain a tilde (~) character. Amazon MQ prohibts
    #   using guest as a valid usename. This value must be 2-100 characters
    #   long.
    #
    # **Important:**
    #
    # Do not add personally identifiable information (PII) or other
    # confidential or sensitive information in broker usernames. Broker
    # usernames are accessible to other Amazon Web Services services,
    # including CloudWatch Logs. Broker usernames are not intended to be
    # used for private or sensitive data.
    member username : ::String, "username", required: true

    # Defines if this user is intended for CRDR replication purposes.
    member replication_user : ::Bool, "replicationUser"

    define_shape_methods
  end

  # Returns information about the status of the changes pending for the
  # ActiveMQ user.
  class UserPendingChanges
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables access to the the ActiveMQ Web Console for the ActiveMQ user.
    member console_access : ::Bool, "consoleAccess"

    # The list of groups (20 maximum) to which the ActiveMQ user belongs.
    # This value can contain only alphanumeric characters, dashes, periods,
    # underscores, and tildes (- . _ ~). This value must be 2-100 characters
    # long.
    member groups : ::Array(::String), "groups"

    # **Required.**
    # Required. The type of change pending for the ActiveMQ user.
    member pending_change : (AWS::MQ::ChangeType | ::String), "pendingChange", converter: AWS::MQ::Converters::ChangeType, required: true

    define_shape_methods
  end

  # Returns a list of all broker users. Does not apply to RabbitMQ brokers.
  class UserSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of change pending for the broker user.
    member pending_change : (AWS::MQ::ChangeType | ::String), "pendingChange", converter: AWS::MQ::Converters::ChangeType

    # **Required.**
    # Required. The username of the broker user. This value can contain only
    # alphanumeric characters, dashes, periods, underscores, and tildes (- .
    # _ ~). This value must be 2-100 characters long.
    member username : ::String, "username", required: true

    define_shape_methods
  end

  # The scheduled time period relative to UTC during which Amazon MQ begins
  # to apply pending updates or patches to the broker.
  class WeeklyStartTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The day of the week.
    member day_of_week : (AWS::MQ::DayOfWeek | ::String), "dayOfWeek", converter: AWS::MQ::Converters::DayOfWeek, required: true

    # **Required.**
    # Required. The time, in 24-hour format.
    member time_of_day : ::String, "timeOfDay", required: true

    # The time zone, UTC by default, in either the Country/City format, or
    # the UTC offset format.
    member time_zone : ::String, "timeZone"

    define_shape_methods
  end
end
