require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KafkaConnect
  # The details of the Apache Kafka cluster to which the connector is
  # connected.
  class ApacheKafkaCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bootstrap servers of the cluster.
    member bootstrap_servers : ::String, "bootstrapServers", required: true

    # **Required.**
    # Details of an Amazon VPC which has network connectivity to the Apache
    # Kafka cluster.
    member vpc : AWS::KafkaConnect::Vpc, "vpc", required: true

    define_shape_methods
  end

  # The description of the Apache Kafka cluster to which the connector is
  # connected.
  class ApacheKafkaClusterDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bootstrap servers of the cluster.
    member bootstrap_servers : ::String, "bootstrapServers"

    # Details of an Amazon VPC which has network connectivity to the Apache
    # Kafka cluster.
    member vpc : AWS::KafkaConnect::VpcDescription, "vpc"

    define_shape_methods
  end

  # Specifies how the connector scales.
  class AutoScaling
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of workers allocated to the connector.
    member max_worker_count : ::Int32, "maxWorkerCount", default: 0, required: true

    # **Required.**
    # The number of microcontroller units (MCUs) allocated to each connector
    # worker. The valid values are 1,2,4,8.
    member mcu_count : ::Int32, "mcuCount", default: 0, required: true

    # **Required.**
    # The minimum number of workers allocated to the connector.
    member min_worker_count : ::Int32, "minWorkerCount", default: 0, required: true

    # The scale-in policy for the connector.
    member scale_in_policy : AWS::KafkaConnect::ScaleInPolicy, "scaleInPolicy"

    # The scale-out policy for the connector.
    member scale_out_policy : AWS::KafkaConnect::ScaleOutPolicy, "scaleOutPolicy"

    # The maximum number of tasks allocated to the connector during
    # autoscaling operations. Must be at least equal to maxWorkerCount.
    member max_autoscaling_task_count : ::Int32, "maxAutoscalingTaskCount", default: 0

    define_shape_methods
  end

  # Information about the auto scaling parameters for the connector.
  class AutoScalingDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of workers allocated to the connector.
    member max_worker_count : ::Int32, "maxWorkerCount", default: 0

    # The number of microcontroller units (MCUs) allocated to each connector
    # worker. The valid values are 1,2,4,8.
    member mcu_count : ::Int32, "mcuCount", default: 0

    # The minimum number of workers allocated to the connector.
    member min_worker_count : ::Int32, "minWorkerCount", default: 0

    # The scale-in policy for the connector.
    member scale_in_policy : AWS::KafkaConnect::ScaleInPolicyDescription, "scaleInPolicy"

    # The scale-out policy for the connector.
    member scale_out_policy : AWS::KafkaConnect::ScaleOutPolicyDescription, "scaleOutPolicy"

    # The maximum number of tasks allocated to the connector during
    # autoscaling operations. Must be at least equal to maxWorkerCount.
    member max_autoscaling_task_count : ::Int32, "maxAutoscalingTaskCount", default: 0

    define_shape_methods
  end

  # The updates to the auto scaling parameters for the connector.
  class AutoScalingUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target maximum number of workers allocated to the connector.
    member max_worker_count : ::Int32, "maxWorkerCount", default: 0, required: true

    # **Required.**
    # The target number of microcontroller units (MCUs) allocated to each
    # connector worker. The valid values are 1,2,4,8.
    member mcu_count : ::Int32, "mcuCount", default: 0, required: true

    # **Required.**
    # The target minimum number of workers allocated to the connector.
    member min_worker_count : ::Int32, "minWorkerCount", default: 0, required: true

    # **Required.**
    # The target scale-in policy for the connector.
    member scale_in_policy : AWS::KafkaConnect::ScaleInPolicyUpdate, "scaleInPolicy", required: true

    # **Required.**
    # The target scale-out policy for the connector.
    member scale_out_policy : AWS::KafkaConnect::ScaleOutPolicyUpdate, "scaleOutPolicy", required: true

    # The maximum number of tasks allocated to the connector during
    # autoscaling operations. Must be at least equal to maxWorkerCount.
    member max_autoscaling_task_count : ::Int32, "maxAutoscalingTaskCount", default: 0

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # HTTP Status Code 400: Bad request due to incorrect input. Correct your
  # request and then retry it.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Information about the capacity of the connector, whether it is auto
  # scaled or provisioned.
  class Capacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Information about the auto scaling parameters for the connector.
    member auto_scaling : AWS::KafkaConnect::AutoScaling, "autoScaling"

    # Details about a fixed capacity allocated to a connector.
    member provisioned_capacity : AWS::KafkaConnect::ProvisionedCapacity, "provisionedCapacity"

    define_shape_methods
  end

  # A description of the connector's capacity.
  class CapacityDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the connector's auto scaling capacity.
    member auto_scaling : AWS::KafkaConnect::AutoScalingDescription, "autoScaling"

    # Describes a connector's provisioned capacity.
    member provisioned_capacity : AWS::KafkaConnect::ProvisionedCapacityDescription, "provisionedCapacity"

    define_shape_methods
  end

  # The target capacity for the connector. The capacity can be auto scaled
  # or provisioned.
  class CapacityUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target auto scaling setting.
    member auto_scaling : AWS::KafkaConnect::AutoScalingUpdate, "autoScaling"

    # The target settings for provisioned capacity.
    member provisioned_capacity : AWS::KafkaConnect::ProvisionedCapacityUpdate, "provisionedCapacity"

    define_shape_methods
  end

  # The settings for delivering connector logs to Amazon CloudWatch Logs.
  class CloudWatchLogsLogDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether log delivery to Amazon CloudWatch Logs is enabled.
    member enabled : ::Bool, "enabled", default: false, required: true

    # The name of the CloudWatch log group that is the destination for log
    # delivery.
    member log_group : ::String, "logGroup"

    define_shape_methods
  end

  # A description of the log delivery settings.
  class CloudWatchLogsLogDeliveryDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether log delivery to Amazon CloudWatch Logs is enabled.
    member enabled : ::Bool, "enabled", default: false

    # The name of the CloudWatch log group that is the destination for log
    # delivery.
    member log_group : ::String, "logGroup"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # HTTP Status Code 409: Conflict. A resource with this name already
  # exists. Retry your request with another name.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::ConnectorOperationState, ConnectorOperationState,
    {Pending, "PENDING", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackFailed, "ROLLBACK_FAILED", ""},
    {RollbackComplete, "ROLLBACK_COMPLETE", ""},
    {PauseComplete, "PAUSE_COMPLETE", ""},
    {PauseFailed, "PAUSE_FAILED", ""},
    {ResumeComplete, "RESUME_COMPLETE", ""},
    {ResumeFailed, "RESUME_FAILED", ""},
    {PauseInProgress, "PAUSE_IN_PROGRESS", ""},
    {ResumeInProgress, "RESUME_IN_PROGRESS", ""},
    {RestartInProgress, "RESTART_IN_PROGRESS", ""},
    {RestartComplete, "RESTART_COMPLETE", ""},
    {RestartFailed, "RESTART_FAILED", ""},
  )

  # Details of a step that is involved in a connector's operation.
  class ConnectorOperationStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The step type of the operation.
    member step_type : (AWS::KafkaConnect::ConnectorOperationStepType | ::String), "stepType", converter: AWS::KafkaConnect::Converters::ConnectorOperationStepType

    # The step state of the operation.
    member step_state : (AWS::KafkaConnect::ConnectorOperationStepState | ::String), "stepState", converter: AWS::KafkaConnect::Converters::ConnectorOperationStepState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::ConnectorOperationStepState, ConnectorOperationStepState,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::ConnectorOperationStepType, ConnectorOperationStepType,
    {InitializeUpdate, "INITIALIZE_UPDATE", ""},
    {FinalizeUpdate, "FINALIZE_UPDATE", ""},
    {UpdateWorkerSetting, "UPDATE_WORKER_SETTING", ""},
    {UpdateConnectorConfiguration, "UPDATE_CONNECTOR_CONFIGURATION", ""},
    {ValidateUpdate, "VALIDATE_UPDATE", ""},
  )

  # Summary of a connector operation.
  class ConnectorOperationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector operation.
    member connector_operation_arn : ::String, "connectorOperationArn"

    # The type of connector operation performed.
    member connector_operation_type : (AWS::KafkaConnect::ConnectorOperationType | ::String), "connectorOperationType", converter: AWS::KafkaConnect::Converters::ConnectorOperationType

    # The state of the connector operation.
    member connector_operation_state : (AWS::KafkaConnect::ConnectorOperationState | ::String), "connectorOperationState", converter: AWS::KafkaConnect::Converters::ConnectorOperationState

    # The time when operation was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The time when operation ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::ConnectorOperationType, ConnectorOperationType,
    {UpdateWorkerSetting, "UPDATE_WORKER_SETTING", ""},
    {UpdateConnectorConfiguration, "UPDATE_CONNECTOR_CONFIGURATION", ""},
    {IsolateConnector, "ISOLATE_CONNECTOR", ""},
    {RestoreConnector, "RESTORE_CONNECTOR", ""},
    {RestartConnector, "RESTART_CONNECTOR", ""},
    {PauseConnector, "PAUSE_CONNECTOR", ""},
    {ResumeConnector, "RESUME_CONNECTOR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::ConnectorState, ConnectorState,
    {Running, "RUNNING", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Paused, "PAUSED", ""},
    {Restarting, "RESTARTING", ""},
    {Pausing, "PAUSING", ""},
    {Resuming, "RESUMING", ""},
  )

  # Summary of a connector.
  class ConnectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connector's compute capacity settings.
    member capacity : AWS::KafkaConnect::CapacityDescription, "capacity"

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "connectorArn"

    # The description of the connector.
    member connector_description : ::String, "connectorDescription"

    # The name of the connector.
    member connector_name : ::String, "connectorName"

    # The state of the connector.
    member connector_state : (AWS::KafkaConnect::ConnectorState | ::String), "connectorState", converter: AWS::KafkaConnect::Converters::ConnectorState

    # The time that the connector was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current version of the connector.
    member current_version : ::String, "currentVersion"

    # The details of the Apache Kafka cluster to which the connector is
    # connected.
    member kafka_cluster : AWS::KafkaConnect::KafkaClusterDescription, "kafkaCluster"

    # The type of client authentication used to connect to the Apache Kafka
    # cluster. The value is NONE when no client authentication is used.
    member kafka_cluster_client_authentication : AWS::KafkaConnect::KafkaClusterClientAuthenticationDescription, "kafkaClusterClientAuthentication"

    # Details of encryption in transit to the Apache Kafka cluster.
    member kafka_cluster_encryption_in_transit : AWS::KafkaConnect::KafkaClusterEncryptionInTransitDescription, "kafkaClusterEncryptionInTransit"

    # The version of Kafka Connect. It has to be compatible with both the
    # Apache Kafka cluster's version and the plugins.
    member kafka_connect_version : ::String, "kafkaConnectVersion"

    # The settings for delivering connector logs to Amazon CloudWatch Logs.
    member log_delivery : AWS::KafkaConnect::LogDeliveryDescription, "logDelivery"

    # The network type of the connector. It gives connectors connectivity to
    # either IPv4 (IPV4) or IPv4 and IPv6 (DUAL) destinations. Defaults to
    # IPV4.
    member network_type : (AWS::KafkaConnect::NetworkType | ::String), "networkType", converter: AWS::KafkaConnect::Converters::NetworkType

    # Specifies which plugins were used for this connector.
    member plugins : ::Array(AWS::KafkaConnect::PluginDescription), "plugins"

    # The Amazon Resource Name (ARN) of the IAM role used by the connector
    # to access Amazon Web Services resources.
    member service_execution_role_arn : ::String, "serviceExecutionRoleArn"

    # The worker configurations that are in use with the connector.
    member worker_configuration : AWS::KafkaConnect::WorkerConfigurationDescription, "workerConfiguration"

    define_shape_methods
  end

  class CreateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the capacity allocated to the connector. Exactly one
    # of the two properties must be specified.
    member capacity : AWS::KafkaConnect::Capacity, "capacity", required: true

    # **Required.**
    # A map of keys to values that represent the configuration for the
    # connector.
    member connector_configuration : ::Hash(::String, ::String), "connectorConfiguration", required: true

    # A summary description of the connector.
    member connector_description : ::String, "connectorDescription"

    # **Required.**
    # The name of the connector.
    member connector_name : ::String, "connectorName", required: true

    # **Required.**
    # Specifies which Apache Kafka cluster to connect to.
    member kafka_cluster : AWS::KafkaConnect::KafkaCluster, "kafkaCluster", required: true

    # **Required.**
    # Details of the client authentication used by the Apache Kafka cluster.
    member kafka_cluster_client_authentication : AWS::KafkaConnect::KafkaClusterClientAuthentication, "kafkaClusterClientAuthentication", required: true

    # **Required.**
    # Details of encryption in transit to the Apache Kafka cluster.
    member kafka_cluster_encryption_in_transit : AWS::KafkaConnect::KafkaClusterEncryptionInTransit, "kafkaClusterEncryptionInTransit", required: true

    # **Required.**
    # The version of Kafka Connect. It has to be compatible with both the
    # Apache Kafka cluster's version and the plugins.
    member kafka_connect_version : ::String, "kafkaConnectVersion", required: true

    # Details about log delivery.
    member log_delivery : AWS::KafkaConnect::LogDelivery, "logDelivery"

    # The network type of the connector. It gives connectors connectivity to
    # either IPv4 (IPV4) or IPv4 and IPv6 (DUAL) destinations. Defaults to
    # IPV4.
    member network_type : (AWS::KafkaConnect::NetworkType | ::String), "networkType", converter: AWS::KafkaConnect::Converters::NetworkType

    # **Required.**
    # **Important:**
    #
    # Amazon MSK Connect does not currently support specifying multiple
    # plugins as a list. To use more than one plugin for your connector, you
    # can create a single custom plugin using a ZIP file that bundles
    # multiple plugins together.
    #
    # Specifies which plugin to use for the connector. You must specify a
    # single-element list containing one `customPlugin` object.
    member plugins : ::Array(AWS::KafkaConnect::Plugin), "plugins", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role used by the connector
    # to access the Amazon Web Services resources that it needs. The types
    # of resources depends on the logic of the connector. For example, a
    # connector that has Amazon S3 as a destination must have permissions
    # that allow it to write to the S3 destination bucket.
    member service_execution_role_arn : ::String, "serviceExecutionRoleArn", required: true

    # Specifies which worker configuration to use with the connector.
    member worker_configuration : AWS::KafkaConnect::WorkerConfiguration, "workerConfiguration"

    # The tags you want to attach to the connector.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capacity="
      @capacity.inspect(io)
      io << ", connector_configuration="
      io << "[REDACTED]"
      io << ", connector_description="
      @connector_description.inspect(io)
      io << ", connector_name="
      @connector_name.inspect(io)
      io << ", kafka_cluster="
      @kafka_cluster.inspect(io)
      io << ", kafka_cluster_client_authentication="
      @kafka_cluster_client_authentication.inspect(io)
      io << ", kafka_cluster_encryption_in_transit="
      @kafka_cluster_encryption_in_transit.inspect(io)
      io << ", kafka_connect_version="
      @kafka_connect_version.inspect(io)
      io << ", log_delivery="
      @log_delivery.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ", plugins="
      @plugins.inspect(io)
      io << ", service_execution_role_arn="
      @service_execution_role_arn.inspect(io)
      io << ", worker_configuration="
      @worker_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that Amazon assigned to the connector.
    member connector_arn : ::String, "connectorArn"

    # The name of the connector.
    member connector_name : ::String, "connectorName"

    # The state of the connector.
    member connector_state : (AWS::KafkaConnect::ConnectorState | ::String), "connectorState", converter: AWS::KafkaConnect::Converters::ConnectorState

    define_shape_methods
  end

  class CreateCustomPluginRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the plugin file.
    member content_type : (AWS::KafkaConnect::CustomPluginContentType | ::String), "contentType", converter: AWS::KafkaConnect::Converters::CustomPluginContentType, required: true

    # A summary description of the custom plugin.
    member description : ::String, "description"

    # **Required.**
    # Information about the location of a custom plugin.
    member location : AWS::KafkaConnect::CustomPluginLocation, "location", required: true

    # **Required.**
    # The name of the custom plugin.
    member name : ::String, "name", required: true

    # The tags you want to attach to the custom plugin.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateCustomPluginResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that Amazon assigned to the custom
    # plugin.
    member custom_plugin_arn : ::String, "customPluginArn"

    # The state of the custom plugin.
    member custom_plugin_state : (AWS::KafkaConnect::CustomPluginState | ::String), "customPluginState", converter: AWS::KafkaConnect::Converters::CustomPluginState

    # The name of the custom plugin.
    member name : ::String, "name"

    # The revision of the custom plugin.
    member revision : ::Int64, "revision", default: 0_i64

    define_shape_methods
  end

  class CreateWorkerConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A summary description of the worker configuration.
    member description : ::String, "description"

    # **Required.**
    # The name of the worker configuration.
    member name : ::String, "name", required: true

    # **Required.**
    # Base64 encoded contents of connect-distributed.properties file.
    member properties_file_content : ::String, "propertiesFileContent", required: true

    # The tags you want to attach to the worker configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      @description.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", properties_file_content="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateWorkerConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that the worker configuration was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The latest revision of the worker configuration.
    member latest_revision : AWS::KafkaConnect::WorkerConfigurationRevisionSummary, "latestRevision"

    # The name of the worker configuration.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) that Amazon assigned to the worker
    # configuration.
    member worker_configuration_arn : ::String, "workerConfigurationArn"

    # The state of the worker configuration.
    member worker_configuration_state : (AWS::KafkaConnect::WorkerConfigurationState | ::String), "workerConfigurationState", converter: AWS::KafkaConnect::Converters::WorkerConfigurationState

    define_shape_methods
  end

  # A plugin is an Amazon Web Services resource that contains the code that
  # defines a connector's logic.
  class CustomPlugin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom plugin.
    member custom_plugin_arn : ::String, "customPluginArn", required: true

    # **Required.**
    # The revision of the custom plugin.
    member revision : ::Int64, "revision", default: 0_i64, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::CustomPluginContentType, CustomPluginContentType,
    {Jar, "JAR", ""},
    {Zip, "ZIP", ""},
  )

  # Details about a custom plugin.
  class CustomPluginDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom plugin.
    member custom_plugin_arn : ::String, "customPluginArn"

    # The revision of the custom plugin.
    member revision : ::Int64, "revision", default: 0_i64

    define_shape_methods
  end

  # Details about a custom plugin file.
  class CustomPluginFileDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The hex-encoded MD5 checksum of the custom plugin file. You can use it
    # to validate the file.
    member file_md5 : ::String, "fileMd5"

    # The size in bytes of the custom plugin file. You can use it to
    # validate the file.
    member file_size : ::Int64, "fileSize", default: 0_i64

    define_shape_methods
  end

  # Information about the location of a custom plugin.
  class CustomPluginLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 bucket Amazon Resource Name (ARN), file key, and object version
    # of the plugin file stored in Amazon S3.
    member s3_location : AWS::KafkaConnect::S3Location, "s3Location", required: true

    define_shape_methods
  end

  # Information about the location of a custom plugin.
  class CustomPluginLocationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 bucket Amazon Resource Name (ARN), file key, and object version
    # of the plugin file stored in Amazon S3.
    member s3_location : AWS::KafkaConnect::S3LocationDescription, "s3Location"

    define_shape_methods
  end

  # Details about the revision of a custom plugin.
  class CustomPluginRevisionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of the plugin file.
    member content_type : (AWS::KafkaConnect::CustomPluginContentType | ::String), "contentType", converter: AWS::KafkaConnect::Converters::CustomPluginContentType

    # The time that the custom plugin was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The description of the custom plugin.
    member description : ::String, "description"

    # Details about the custom plugin file.
    member file_description : AWS::KafkaConnect::CustomPluginFileDescription, "fileDescription"

    # Information about the location of the custom plugin.
    member location : AWS::KafkaConnect::CustomPluginLocationDescription, "location"

    # The revision of the custom plugin.
    member revision : ::Int64, "revision", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::CustomPluginState, CustomPluginState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # A summary of the custom plugin.
  class CustomPluginSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that the custom plugin was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the custom plugin.
    member custom_plugin_arn : ::String, "customPluginArn"

    # The state of the custom plugin.
    member custom_plugin_state : (AWS::KafkaConnect::CustomPluginState | ::String), "customPluginState", converter: AWS::KafkaConnect::Converters::CustomPluginState

    # A description of the custom plugin.
    member description : ::String, "description"

    # The latest revision of the custom plugin.
    member latest_revision : AWS::KafkaConnect::CustomPluginRevisionSummary, "latestRevision"

    # The name of the custom plugin.
    member name : ::String, "name"

    define_shape_methods
  end

  # Details about a custom plugin to use when you update a connector via
  # `UpdateConnector`.
  class CustomPluginUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom plugin.
    member custom_plugin_arn : ::String, "customPluginArn", required: true

    # **Required.**
    # The revision of the custom plugin.
    member revision : ::Int64, "revision", required: true

    define_shape_methods
  end

  class DeleteConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that you want to
    # delete.
    member connector_arn : ::String, "connectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "connectorArn"}

    # The current version of the connector that you want to delete.
    member current_version : ::String, "currentVersion", ignore_serialize: true, http: {location: :query, wire: "currentVersion"}

    define_shape_methods
  end

  class DeleteConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector that you requested to
    # delete.
    member connector_arn : ::String, "connectorArn"

    # The state of the connector that you requested to delete.
    member connector_state : (AWS::KafkaConnect::ConnectorState | ::String), "connectorState", converter: AWS::KafkaConnect::Converters::ConnectorState

    define_shape_methods
  end

  class DeleteCustomPluginRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom plugin that you want to
    # delete.
    member custom_plugin_arn : ::String, "customPluginArn", ignore_serialize: true, required: true, http: {location: :label, wire: "customPluginArn"}

    define_shape_methods
  end

  class DeleteCustomPluginResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom plugin that you requested
    # to delete.
    member custom_plugin_arn : ::String, "customPluginArn"

    # The state of the custom plugin.
    member custom_plugin_state : (AWS::KafkaConnect::CustomPluginState | ::String), "customPluginState", converter: AWS::KafkaConnect::Converters::CustomPluginState

    define_shape_methods
  end

  class DeleteWorkerConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the worker configuration that you
    # want to delete.
    member worker_configuration_arn : ::String, "workerConfigurationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "workerConfigurationArn"}

    define_shape_methods
  end

  class DeleteWorkerConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the worker configuration that you
    # requested to delete.
    member worker_configuration_arn : ::String, "workerConfigurationArn"

    # The state of the worker configuration.
    member worker_configuration_state : (AWS::KafkaConnect::WorkerConfigurationState | ::String), "workerConfigurationState", converter: AWS::KafkaConnect::Converters::WorkerConfigurationState

    define_shape_methods
  end

  class DescribeConnectorOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the connector operation to be described.
    member connector_operation_arn : ::String, "connectorOperationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "connectorOperationArn"}

    define_shape_methods
  end

  class DescribeConnectorOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "connectorArn"

    # The Amazon Resource Name (ARN) of the connector operation.
    member connector_operation_arn : ::String, "connectorOperationArn"

    # The state of the connector operation.
    member connector_operation_state : (AWS::KafkaConnect::ConnectorOperationState | ::String), "connectorOperationState", converter: AWS::KafkaConnect::Converters::ConnectorOperationState

    # The type of connector operation performed.
    member connector_operation_type : (AWS::KafkaConnect::ConnectorOperationType | ::String), "connectorOperationType", converter: AWS::KafkaConnect::Converters::ConnectorOperationType

    # The array of operation steps taken.
    member operation_steps : ::Array(AWS::KafkaConnect::ConnectorOperationStep), "operationSteps"

    # The origin worker setting.
    member origin_worker_setting : AWS::KafkaConnect::WorkerSetting, "originWorkerSetting"

    # The origin connector configuration.
    member origin_connector_configuration : ::Hash(::String, ::String), "originConnectorConfiguration"

    # The target worker setting.
    member target_worker_setting : AWS::KafkaConnect::WorkerSetting, "targetWorkerSetting"

    # The target connector configuration.
    member target_connector_configuration : ::Hash(::String, ::String), "targetConnectorConfiguration"

    member error_info : AWS::KafkaConnect::StateDescription, "errorInfo"

    # The time when the operation was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The time when the operation ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_arn="
      @connector_arn.inspect(io)
      io << ", connector_operation_arn="
      @connector_operation_arn.inspect(io)
      io << ", connector_operation_state="
      @connector_operation_state.inspect(io)
      io << ", connector_operation_type="
      @connector_operation_type.inspect(io)
      io << ", operation_steps="
      @operation_steps.inspect(io)
      io << ", origin_worker_setting="
      @origin_worker_setting.inspect(io)
      io << ", origin_connector_configuration="
      io << "[REDACTED]"
      io << ", target_worker_setting="
      @target_worker_setting.inspect(io)
      io << ", target_connector_configuration="
      io << "[REDACTED]"
      io << ", error_info="
      @error_info.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ">"
    end
  end

  class DescribeConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that you want to
    # describe.
    member connector_arn : ::String, "connectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "connectorArn"}

    define_shape_methods
  end

  class DescribeConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the capacity of the connector, whether it is auto
    # scaled or provisioned.
    member capacity : AWS::KafkaConnect::CapacityDescription, "capacity"

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "connectorArn"

    # A map of keys to values that represent the configuration for the
    # connector.
    member connector_configuration : ::Hash(::String, ::String), "connectorConfiguration"

    # A summary description of the connector.
    member connector_description : ::String, "connectorDescription"

    # The name of the connector.
    member connector_name : ::String, "connectorName"

    # The state of the connector.
    member connector_state : (AWS::KafkaConnect::ConnectorState | ::String), "connectorState", converter: AWS::KafkaConnect::Converters::ConnectorState

    # The time the connector was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current version of the connector.
    member current_version : ::String, "currentVersion"

    # The Apache Kafka cluster that the connector is connected to.
    member kafka_cluster : AWS::KafkaConnect::KafkaClusterDescription, "kafkaCluster"

    # The type of client authentication used to connect to the Apache Kafka
    # cluster. The value is NONE when no client authentication is used.
    member kafka_cluster_client_authentication : AWS::KafkaConnect::KafkaClusterClientAuthenticationDescription, "kafkaClusterClientAuthentication"

    # Details of encryption in transit to the Apache Kafka cluster.
    member kafka_cluster_encryption_in_transit : AWS::KafkaConnect::KafkaClusterEncryptionInTransitDescription, "kafkaClusterEncryptionInTransit"

    # The version of Kafka Connect. It has to be compatible with both the
    # Apache Kafka cluster's version and the plugins.
    member kafka_connect_version : ::String, "kafkaConnectVersion"

    # Details about delivering logs to Amazon CloudWatch Logs.
    member log_delivery : AWS::KafkaConnect::LogDeliveryDescription, "logDelivery"

    # The network type of the connector. It gives connectors connectivity to
    # either IPv4 (IPV4) or IPv4 and IPv6 (DUAL) destinations. Defaults to
    # IPV4.
    member network_type : (AWS::KafkaConnect::NetworkType | ::String), "networkType", converter: AWS::KafkaConnect::Converters::NetworkType

    # Specifies which plugins were used for this connector.
    member plugins : ::Array(AWS::KafkaConnect::PluginDescription), "plugins"

    # The Amazon Resource Name (ARN) of the IAM role used by the connector
    # to access Amazon Web Services resources.
    member service_execution_role_arn : ::String, "serviceExecutionRoleArn"

    # Specifies which worker configuration was used for the connector.
    member worker_configuration : AWS::KafkaConnect::WorkerConfigurationDescription, "workerConfiguration"

    # Details about the state of a connector.
    member state_description : AWS::KafkaConnect::StateDescription, "stateDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capacity="
      @capacity.inspect(io)
      io << ", connector_arn="
      @connector_arn.inspect(io)
      io << ", connector_configuration="
      io << "[REDACTED]"
      io << ", connector_description="
      @connector_description.inspect(io)
      io << ", connector_name="
      @connector_name.inspect(io)
      io << ", connector_state="
      @connector_state.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", current_version="
      @current_version.inspect(io)
      io << ", kafka_cluster="
      @kafka_cluster.inspect(io)
      io << ", kafka_cluster_client_authentication="
      @kafka_cluster_client_authentication.inspect(io)
      io << ", kafka_cluster_encryption_in_transit="
      @kafka_cluster_encryption_in_transit.inspect(io)
      io << ", kafka_connect_version="
      @kafka_connect_version.inspect(io)
      io << ", log_delivery="
      @log_delivery.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ", plugins="
      @plugins.inspect(io)
      io << ", service_execution_role_arn="
      @service_execution_role_arn.inspect(io)
      io << ", worker_configuration="
      @worker_configuration.inspect(io)
      io << ", state_description="
      @state_description.inspect(io)
      io << ">"
    end
  end

  class DescribeCustomPluginRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Returns information about a custom plugin.
    member custom_plugin_arn : ::String, "customPluginArn", ignore_serialize: true, required: true, http: {location: :label, wire: "customPluginArn"}

    define_shape_methods
  end

  class DescribeCustomPluginResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that the custom plugin was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the custom plugin.
    member custom_plugin_arn : ::String, "customPluginArn"

    # The state of the custom plugin.
    member custom_plugin_state : (AWS::KafkaConnect::CustomPluginState | ::String), "customPluginState", converter: AWS::KafkaConnect::Converters::CustomPluginState

    # The description of the custom plugin.
    member description : ::String, "description"

    # The latest successfully created revision of the custom plugin. If
    # there are no successfully created revisions, this field will be
    # absent.
    member latest_revision : AWS::KafkaConnect::CustomPluginRevisionSummary, "latestRevision"

    # The name of the custom plugin.
    member name : ::String, "name"

    # Details about the state of a custom plugin.
    member state_description : AWS::KafkaConnect::StateDescription, "stateDescription"

    define_shape_methods
  end

  class DescribeWorkerConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the worker configuration that you
    # want to get information about.
    member worker_configuration_arn : ::String, "workerConfigurationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "workerConfigurationArn"}

    define_shape_methods
  end

  class DescribeWorkerConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that the worker configuration was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The description of the worker configuration.
    member description : ::String, "description"

    # The latest revision of the custom configuration.
    member latest_revision : AWS::KafkaConnect::WorkerConfigurationRevisionDescription, "latestRevision"

    # The name of the worker configuration.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the custom configuration.
    member worker_configuration_arn : ::String, "workerConfigurationArn"

    # The state of the worker configuration.
    member worker_configuration_state : (AWS::KafkaConnect::WorkerConfigurationState | ::String), "workerConfigurationState", converter: AWS::KafkaConnect::Converters::WorkerConfigurationState

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creation_time="
      @creation_time.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", latest_revision="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", worker_configuration_arn="
      @worker_configuration_arn.inspect(io)
      io << ", worker_configuration_state="
      @worker_configuration_state.inspect(io)
      io << ">"
    end
  end

  # The settings for delivering logs to Amazon Kinesis Data Firehose.
  class FirehoseLogDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether connector logs get delivered to Amazon Kinesis Data
    # Firehose.
    member enabled : ::Bool, "enabled", default: false, required: true

    # The name of the Kinesis Data Firehose delivery stream that is the
    # destination for log delivery.
    member delivery_stream : ::String, "deliveryStream"

    define_shape_methods
  end

  # A description of the settings for delivering logs to Amazon Kinesis Data
  # Firehose.
  class FirehoseLogDeliveryDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Kinesis Data Firehose delivery stream that is the
    # destination for log delivery.
    member delivery_stream : ::String, "deliveryStream"

    # Specifies whether connector logs get delivered to Amazon Kinesis Data
    # Firehose.
    member enabled : ::Bool, "enabled", default: false

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # HTTP Status Code 403: Access forbidden. Correct your credentials and
  # then retry your request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # HTTP Status Code 500: Unexpected internal server error. Retrying your
  # request might resolve the issue.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  # The details of the Apache Kafka cluster to which the connector is
  # connected.
  class KafkaCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Apache Kafka cluster to which the connector is connected.
    member apache_kafka_cluster : AWS::KafkaConnect::ApacheKafkaCluster, "apacheKafkaCluster", required: true

    define_shape_methods
  end

  # The client authentication information used in order to authenticate with
  # the Apache Kafka cluster.
  class KafkaClusterClientAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of client authentication used to connect to the Apache Kafka
    # cluster. Value NONE means that no client authentication is used.
    member authentication_type : (AWS::KafkaConnect::KafkaClusterClientAuthenticationType | ::String), "authenticationType", converter: AWS::KafkaConnect::Converters::KafkaClusterClientAuthenticationType, required: true

    define_shape_methods
  end

  # The client authentication information used in order to authenticate with
  # the Apache Kafka cluster.
  class KafkaClusterClientAuthenticationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of client authentication used to connect to the Apache Kafka
    # cluster. Value NONE means that no client authentication is used.
    member authentication_type : (AWS::KafkaConnect::KafkaClusterClientAuthenticationType | ::String), "authenticationType", converter: AWS::KafkaConnect::Converters::KafkaClusterClientAuthenticationType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::KafkaClusterClientAuthenticationType, KafkaClusterClientAuthenticationType,
    {None, "NONE", ""},
    {Iam, "IAM", ""},
  )

  # Details of how to connect to the Apache Kafka cluster.
  class KafkaClusterDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Apache Kafka cluster to which the connector is connected.
    member apache_kafka_cluster : AWS::KafkaConnect::ApacheKafkaClusterDescription, "apacheKafkaCluster"

    define_shape_methods
  end

  # Details of encryption in transit to the Apache Kafka cluster.
  class KafkaClusterEncryptionInTransit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of encryption in transit to the Apache Kafka cluster.
    member encryption_type : (AWS::KafkaConnect::KafkaClusterEncryptionInTransitType | ::String), "encryptionType", converter: AWS::KafkaConnect::Converters::KafkaClusterEncryptionInTransitType, required: true

    define_shape_methods
  end

  # The description of the encryption in transit to the Apache Kafka
  # cluster.
  class KafkaClusterEncryptionInTransitDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of encryption in transit to the Apache Kafka cluster.
    member encryption_type : (AWS::KafkaConnect::KafkaClusterEncryptionInTransitType | ::String), "encryptionType", converter: AWS::KafkaConnect::Converters::KafkaClusterEncryptionInTransitType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::KafkaClusterEncryptionInTransitType, KafkaClusterEncryptionInTransitType,
    {Plaintext, "PLAINTEXT", ""},
    {Tls, "TLS", ""},
  )

  class ListConnectorOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector for which to list
    # operations.
    member connector_arn : ::String, "connectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "connectorArn"}

    # Maximum number of connector operations to fetch in one get request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response is truncated, it includes a NextToken. Send this
    # NextToken in a subsequent request to continue listing from where it
    # left off.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListConnectorOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of connector operation descriptions.
    member connector_operations : ::Array(AWS::KafkaConnect::ConnectorOperationSummary), "connectorOperations"

    # If the response is truncated, it includes a NextToken. Send this
    # NextToken in a subsequent request to continue listing from where it
    # left off.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name prefix that you want to use to search for and list
    # connectors.
    member connector_name_prefix : ::String, "connectorNamePrefix", ignore_serialize: true, http: {location: :query, wire: "connectorNamePrefix"}

    # The maximum number of connectors to list in one response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response of a ListConnectors operation is truncated, it will
    # include a NextToken. Send this NextToken in a subsequent request to
    # continue listing from where the previous operation left off.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of connector descriptions.
    member connectors : ::Array(AWS::KafkaConnect::ConnectorSummary), "connectors"

    # If the response of a ListConnectors operation is truncated, it will
    # include a NextToken. Send this NextToken in a subsequent request to
    # continue listing from where it left off.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomPluginsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of custom plugins to list in one response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response of a ListCustomPlugins operation is truncated, it will
    # include a NextToken. Send this NextToken in a subsequent request to
    # continue listing from where the previous operation left off.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Lists custom plugin names that start with the specified text string.
    member name_prefix : ::String, "namePrefix", ignore_serialize: true, http: {location: :query, wire: "namePrefix"}

    define_shape_methods
  end

  class ListCustomPluginsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of custom plugin descriptions.
    member custom_plugins : ::Array(AWS::KafkaConnect::CustomPluginSummary), "customPlugins"

    # If the response of a ListCustomPlugins operation is truncated, it will
    # include a NextToken. Send this NextToken in a subsequent request to
    # continue listing from where the previous operation left off.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # list all attached tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the tags attached to the specified resource in the corresponding
    # request.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListWorkerConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of worker configurations to list in one response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response of a ListWorkerConfigurations operation is truncated,
    # it will include a NextToken. Send this NextToken in a subsequent
    # request to continue listing from where the previous operation left
    # off.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Lists worker configuration names that start with the specified text
    # string.
    member name_prefix : ::String, "namePrefix", ignore_serialize: true, http: {location: :query, wire: "namePrefix"}

    define_shape_methods
  end

  class ListWorkerConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response of a ListWorkerConfigurations operation is truncated,
    # it will include a NextToken. Send this NextToken in a subsequent
    # request to continue listing from where the previous operation left
    # off.
    member next_token : ::String, "nextToken"

    # An array of worker configuration descriptions.
    member worker_configurations : ::Array(AWS::KafkaConnect::WorkerConfigurationSummary), "workerConfigurations"

    define_shape_methods
  end

  # Details about log delivery.
  class LogDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workers can send worker logs to different destination types. This
    # configuration specifies the details of these destinations.
    member worker_log_delivery : AWS::KafkaConnect::WorkerLogDelivery, "workerLogDelivery", required: true

    define_shape_methods
  end

  # The description of the log delivery settings.
  class LogDeliveryDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The workers can send worker logs to different destination types. This
    # configuration specifies the details of these destinations.
    member worker_log_delivery : AWS::KafkaConnect::WorkerLogDeliveryDescription, "workerLogDelivery"

    define_shape_methods
  end

  # The network type of a connector.
  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::NetworkType, NetworkType,
    {Ipv4, "IPV4", ""},
    {Dual, "DUAL", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # HTTP Status Code 404: Resource not found due to incorrect input. Correct
  # your request and then retry it.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  class PauseConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that you want to
    # pause.
    member connector_arn : ::String, "connectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "connectorArn"}

    define_shape_methods
  end

  class PauseConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "connectorArn"

    # The Amazon Resource Name (ARN) of the connector operation created to
    # perform the pause.
    member connector_operation_arn : ::String, "connectorOperationArn"

    define_shape_methods
  end

  # A plugin is an Amazon Web Services resource that contains the code that
  # defines your connector logic.
  class Plugin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Details about a custom plugin.
    member custom_plugin : AWS::KafkaConnect::CustomPlugin, "customPlugin", required: true

    define_shape_methods
  end

  # The description of the plugin.
  class PluginDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about a custom plugin.
    member custom_plugin : AWS::KafkaConnect::CustomPluginDescription, "customPlugin"

    define_shape_methods
  end

  # A custom plugin to use when you update a connector via
  # `UpdateConnector`.
  class PluginUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom plugin to use for the connector.
    member custom_plugin : AWS::KafkaConnect::CustomPluginUpdate, "customPlugin", required: true

    define_shape_methods
  end

  # Details about a connector's provisioned capacity.
  class ProvisionedCapacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of microcontroller units (MCUs) allocated to each connector
    # worker. The valid values are 1,2,4,8.
    member mcu_count : ::Int32, "mcuCount", default: 0, required: true

    # **Required.**
    # The number of workers that are allocated to the connector.
    member worker_count : ::Int32, "workerCount", default: 0, required: true

    define_shape_methods
  end

  # The description of a connector's provisioned capacity.
  class ProvisionedCapacityDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of microcontroller units (MCUs) allocated to each connector
    # worker. The valid values are 1,2,4,8.
    member mcu_count : ::Int32, "mcuCount", default: 0

    # The number of workers that are allocated to the connector.
    member worker_count : ::Int32, "workerCount", default: 0

    define_shape_methods
  end

  # An update to a connector's fixed capacity.
  class ProvisionedCapacityUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of microcontroller units (MCUs) allocated to each connector
    # worker. The valid values are 1,2,4,8.
    member mcu_count : ::Int32, "mcuCount", default: 0, required: true

    # **Required.**
    # The number of workers that are allocated to the connector.
    member worker_count : ::Int32, "workerCount", default: 0, required: true

    define_shape_methods
  end

  class RestartConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that you want to
    # restart.
    member connector_arn : ::String, "connectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "connectorArn"}

    # Specifies whether to restart only the connector's failed tasks. If
    # `true`, the operation restarts only the tasks that are currently in a
    # failed state, and healthy tasks continue running. If `false` or not
    # specified, the operation restarts the connector and all of its tasks.
    member only_failed_tasks : ::Bool, "onlyFailedTasks", ignore_serialize: true, http: {location: :query, wire: "onlyFailedTasks"}

    define_shape_methods
  end

  class RestartConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "connectorArn"

    # The Amazon Resource Name (ARN) of the connector operation created to
    # perform the restart.
    member connector_operation_arn : ::String, "connectorOperationArn"

    define_shape_methods
  end

  class ResumeConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that you want to
    # resume.
    member connector_arn : ::String, "connectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "connectorArn"}

    define_shape_methods
  end

  class ResumeConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "connectorArn"

    # The Amazon Resource Name (ARN) of the connector operation created to
    # perform the resume.
    member connector_operation_arn : ::String, "connectorOperationArn"

    define_shape_methods
  end

  # The location of an object in Amazon S3.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of an S3 bucket.
    member bucket_arn : ::String, "bucketArn", required: true

    # **Required.**
    # The file key for an object in an S3 bucket.
    member file_key : ::String, "fileKey", required: true

    # The version of an object in an S3 bucket.
    member object_version : ::String, "objectVersion"

    define_shape_methods
  end

  # The description of the location of an object in Amazon S3.
  class S3LocationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an S3 bucket.
    member bucket_arn : ::String, "bucketArn"

    # The file key for an object in an S3 bucket.
    member file_key : ::String, "fileKey"

    # The version of an object in an S3 bucket.
    member object_version : ::String, "objectVersion"

    define_shape_methods
  end

  # Details about delivering logs to Amazon S3.
  class S3LogDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether connector logs get sent to the specified Amazon S3
    # destination.
    member enabled : ::Bool, "enabled", default: false, required: true

    # The name of the S3 bucket that is the destination for log delivery.
    member bucket : ::String, "bucket"

    # The S3 prefix that is the destination for log delivery.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # The description of the details about delivering logs to Amazon S3.
  class S3LogDeliveryDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the S3 bucket that is the destination for log delivery.
    member bucket : ::String, "bucket"

    # Specifies whether connector logs get sent to the specified Amazon S3
    # destination.
    member enabled : ::Bool, "enabled", default: false

    # The S3 prefix that is the destination for log delivery.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # The scale-in policy for the connector.
  class ScaleInPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the CPU utilization percentage threshold at which you want
    # connector scale in to be triggered.
    member cpu_utilization_percentage : ::Int32, "cpuUtilizationPercentage", default: 0, required: true

    define_shape_methods
  end

  # The description of the scale-in policy for the connector.
  class ScaleInPolicyDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the CPU utilization percentage threshold at which you want
    # connector scale in to be triggered.
    member cpu_utilization_percentage : ::Int32, "cpuUtilizationPercentage", default: 0

    define_shape_methods
  end

  # An update to the connector's scale-in policy.
  class ScaleInPolicyUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target CPU utilization percentage threshold at which you want
    # connector scale in to be triggered.
    member cpu_utilization_percentage : ::Int32, "cpuUtilizationPercentage", default: 0, required: true

    define_shape_methods
  end

  # The scale-out policy for the connector.
  class ScaleOutPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CPU utilization percentage threshold at which you want connector
    # scale out to be triggered.
    member cpu_utilization_percentage : ::Int32, "cpuUtilizationPercentage", default: 0, required: true

    define_shape_methods
  end

  # The description of the scale-out policy for the connector.
  class ScaleOutPolicyDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CPU utilization percentage threshold at which you want connector
    # scale out to be triggered.
    member cpu_utilization_percentage : ::Int32, "cpuUtilizationPercentage", default: 0

    define_shape_methods
  end

  # An update to the connector's scale-out policy.
  class ScaleOutPolicyUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target CPU utilization percentage threshold at which you want
    # connector scale out to be triggered.
    member cpu_utilization_percentage : ::Int32, "cpuUtilizationPercentage", default: 0, required: true

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # HTTP Status Code 503: Service Unavailable. Retrying your request in some
  # time might resolve the issue.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Details about the state of a resource.
  class StateDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A code that describes the state of a resource.
    member code : ::String, "code"

    # A message that describes the state of a resource.
    member message : ::String, "message"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which you want to
    # attach tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags that you want to attach to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # HTTP Status Code 429: Limit exceeded. Resource limit reached.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # HTTP Status Code 401: Unauthorized request. The provided credentials
  # couldn't be validated.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which you want to
    # remove tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags that you want to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target capacity.
    member capacity : AWS::KafkaConnect::CapacityUpdate, "capacity"

    # A map of keys to values that represent the configuration for the
    # connector.
    member connector_configuration : ::Hash(::String, ::String), "connectorConfiguration"

    # Specifies whether the update bypasses connector-level and task-level
    # health checks. If `true`, the update skips the health checks. The
    # update stays in effect even if the connector or its tasks are
    # unhealthy, and Amazon MSK Connect doesn't roll it back. If `false` or
    # not specified, the health checks run. If they fail, MSK Connect
    # automatically rolls the connector back to its previous configuration,
    # and the update doesn't take effect. To update a connector that is in
    # the `PAUSED` state, you must set this parameter to `true`.
    member skip_health_validation : ::Bool, "skipHealthValidation"

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that you want to
    # update.
    member connector_arn : ::String, "connectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "connectorArn"}

    # **Required.**
    # The current version of the connector that you want to update.
    member current_version : ::String, "currentVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "currentVersion"}

    # **Important:**
    #
    # Amazon MSK Connect does not currently support specifying multiple
    # plugins as a list. To use more than one plugin for your connector, you
    # can create a single custom plugin using a ZIP file that bundles
    # multiple plugins together.
    #
    # Specifies which plugin to use for the connector. You must specify a
    # single-element list containing one `customPlugin` object. If you don't
    # specify this parameter, the connector keeps its current plugin.
    member plugins : ::Array(AWS::KafkaConnect::PluginUpdate), "plugins"

    # The worker configuration to use with the connector. Specify the Amazon
    # Resource Name (ARN) and the revision of the worker configuration. You
    # can't specify both `workerConfiguration` and
    # `useDefaultWorkerConfiguration` in the same request. If you specify
    # neither parameter, the connector keeps its current worker
    # configuration.
    member worker_configuration : AWS::KafkaConnect::WorkerConfigurationUpdate, "workerConfiguration"

    # Specifies whether to switch the connector to the default worker
    # configuration that Amazon MSK Connect provides. If `true`, the
    # connector stops using its custom worker configuration and uses the
    # default worker configuration instead. If `false` or not specified, the
    # connector keeps its current worker configuration. You can't specify
    # both `useDefaultWorkerConfiguration` and `workerConfiguration` in the
    # same request.
    member use_default_worker_configuration : ::Bool, "useDefaultWorkerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capacity="
      @capacity.inspect(io)
      io << ", connector_configuration="
      io << "[REDACTED]"
      io << ", skip_health_validation="
      @skip_health_validation.inspect(io)
      io << ", connector_arn="
      @connector_arn.inspect(io)
      io << ", current_version="
      @current_version.inspect(io)
      io << ", plugins="
      @plugins.inspect(io)
      io << ", worker_configuration="
      @worker_configuration.inspect(io)
      io << ", use_default_worker_configuration="
      @use_default_worker_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "connectorArn"

    # The state of the connector.
    member connector_state : (AWS::KafkaConnect::ConnectorState | ::String), "connectorState", converter: AWS::KafkaConnect::Converters::ConnectorState

    # The Amazon Resource Name (ARN) of the connector operation.
    member connector_operation_arn : ::String, "connectorOperationArn"

    define_shape_methods
  end

  # Information about the VPC in which the connector resides.
  class Vpc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subnets for the connector.
    member subnets : ::Array(::String), "subnets", required: true

    # The security groups for the connector.
    member security_groups : ::Array(::String), "securityGroups"

    define_shape_methods
  end

  # The description of the VPC in which the connector resides.
  class VpcDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The security groups for the connector.
    member security_groups : ::Array(::String), "securityGroups"

    # The subnets for the connector.
    member subnets : ::Array(::String), "subnets"

    define_shape_methods
  end

  # The configuration of the workers, which are the processes that run the
  # connector logic.
  class WorkerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The revision of the worker configuration.
    member revision : ::Int64, "revision", default: 0_i64, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the worker configuration.
    member worker_configuration_arn : ::String, "workerConfigurationArn", required: true

    define_shape_methods
  end

  # The description of the worker configuration.
  class WorkerConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The revision of the worker configuration.
    member revision : ::Int64, "revision", default: 0_i64

    # The Amazon Resource Name (ARN) of the worker configuration.
    member worker_configuration_arn : ::String, "workerConfigurationArn"

    define_shape_methods
  end

  # The description of the worker configuration revision.
  class WorkerConfigurationRevisionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that the worker configuration was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The description of the worker configuration revision.
    member description : ::String, "description"

    # Base64 encoded contents of the connect-distributed.properties file.
    member properties_file_content : ::String, "propertiesFileContent"

    # The description of a revision of the worker configuration.
    member revision : ::Int64, "revision", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creation_time="
      @creation_time.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", properties_file_content="
      io << "[REDACTED]"
      io << ", revision="
      @revision.inspect(io)
      io << ">"
    end
  end

  # The summary of a worker configuration revision.
  class WorkerConfigurationRevisionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that a worker configuration revision was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The description of a worker configuration revision.
    member description : ::String, "description"

    # The revision of a worker configuration.
    member revision : ::Int64, "revision", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KafkaConnect::WorkerConfigurationState, WorkerConfigurationState,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # The summary of a worker configuration.
  class WorkerConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that a worker configuration was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The description of a worker configuration.
    member description : ::String, "description"

    # The latest revision of a worker configuration.
    member latest_revision : AWS::KafkaConnect::WorkerConfigurationRevisionSummary, "latestRevision"

    # The name of the worker configuration.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the worker configuration.
    member worker_configuration_arn : ::String, "workerConfigurationArn"

    # The state of the worker configuration.
    member worker_configuration_state : (AWS::KafkaConnect::WorkerConfigurationState | ::String), "workerConfigurationState", converter: AWS::KafkaConnect::Converters::WorkerConfigurationState

    define_shape_methods
  end

  # The worker configuration to use when you update a connector via
  # `UpdateConnector`.
  class WorkerConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The revision of the worker configuration.
    member revision : ::Int64, "revision", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the worker configuration.
    member worker_configuration_arn : ::String, "workerConfigurationArn", required: true

    define_shape_methods
  end

  # Workers can send worker logs to different destination types. This
  # configuration specifies the details of these destinations.
  class WorkerLogDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details about delivering logs to Amazon CloudWatch Logs.
    member cloud_watch_logs : AWS::KafkaConnect::CloudWatchLogsLogDelivery, "cloudWatchLogs"

    # Details about delivering logs to Amazon Kinesis Data Firehose.
    member firehose : AWS::KafkaConnect::FirehoseLogDelivery, "firehose"

    # Details about delivering logs to Amazon S3.
    member s3 : AWS::KafkaConnect::S3LogDelivery, "s3"

    define_shape_methods
  end

  # Workers can send worker logs to different destination types. This
  # configuration specifies the details of these destinations.
  class WorkerLogDeliveryDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about delivering logs to Amazon CloudWatch Logs.
    member cloud_watch_logs : AWS::KafkaConnect::CloudWatchLogsLogDeliveryDescription, "cloudWatchLogs"

    # Details about delivering logs to Amazon Kinesis Data Firehose.
    member firehose : AWS::KafkaConnect::FirehoseLogDeliveryDescription, "firehose"

    # Details about delivering logs to Amazon S3.
    member s3 : AWS::KafkaConnect::S3LogDeliveryDescription, "s3"

    define_shape_methods
  end

  # Details about worker setting of a connector
  class WorkerSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the compute capacity settings of the connector.
    member capacity : AWS::KafkaConnect::CapacityDescription, "capacity"

    # Specifies which plugins the connector uses.
    member plugins : ::Array(AWS::KafkaConnect::PluginDescription), "plugins"

    # Specifies which worker configuration the connector uses.
    member worker_configuration : AWS::KafkaConnect::WorkerConfigurationDescription, "workerConfiguration"

    # Specifies whether the connector uses the default worker configuration
    # instead of a custom worker configuration.
    member use_default_worker_configuration : ::Bool, "useDefaultWorkerConfiguration", default: false

    define_shape_methods
  end
end
