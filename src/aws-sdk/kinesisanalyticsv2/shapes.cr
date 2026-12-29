require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KinesisAnalyticsV2
  class AddApplicationCloudWatchLoggingOptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Kinesis Data Analytics application name.
    member application_name : ::String, "ApplicationName", required: true

    # The version ID of the SQL-based Kinesis Data Analytics application.
    # You must provide the `CurrentApplicationVersionId` or the
    # `ConditionalToken`.You can retrieve the application version ID using
    # DescribeApplication. For better concurrency support, use the
    # `ConditionalToken` parameter instead of `CurrentApplicationVersionId`.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId"

    # **Required.**
    # Provides the Amazon CloudWatch log stream Amazon Resource Name (ARN).
    member cloud_watch_logging_option : AWS::KinesisAnalyticsV2::CloudWatchLoggingOption, "CloudWatchLoggingOption", required: true

    # A value you use to implement strong concurrency for application
    # updates. You must provide the `CurrentApplicationVersionId` or the
    # `ConditionalToken`. You get the application's current
    # `ConditionalToken` using DescribeApplication. For better concurrency
    # support, use the `ConditionalToken` parameter instead of
    # `CurrentApplicationVersionId`.
    member conditional_token : ::String, "ConditionalToken"

    define_shape_methods
  end

  class AddApplicationCloudWatchLoggingOptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application's ARN.
    member application_arn : ::String, "ApplicationARN"

    # The new version ID of the SQL-based Kinesis Data Analytics
    # application. Kinesis Data Analytics updates the `ApplicationVersionId`
    # each time you change the CloudWatch logging options.
    member application_version_id : ::Int64, "ApplicationVersionId"

    # The descriptions of the current CloudWatch logging options for the
    # SQL-based Kinesis Data Analytics application.
    member cloud_watch_logging_option_descriptions : ::Array(AWS::KinesisAnalyticsV2::CloudWatchLoggingOptionDescription), "CloudWatchLoggingOptionDescriptions"

    # The operation ID that can be used to track the request.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class AddApplicationInputProcessingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application to which you want to add the input
    # processing configuration.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The version of the application to which you want to add the input
    # processing configuration. You can use the DescribeApplication
    # operation to get the current application version. If the version
    # specified is not the current version, the
    # `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The ID of the input configuration to add the input processing
    # configuration to. You can get a list of the input IDs for an
    # application using the DescribeApplication operation.
    member input_id : ::String, "InputId", required: true

    # **Required.**
    # The InputProcessingConfiguration to add to the application.
    member input_processing_configuration : AWS::KinesisAnalyticsV2::InputProcessingConfiguration, "InputProcessingConfiguration", required: true

    define_shape_methods
  end

  class AddApplicationInputProcessingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationARN"

    # Provides the current application version.
    member application_version_id : ::Int64, "ApplicationVersionId"

    # The input ID that is associated with the application input. This is
    # the ID that Kinesis Data Analytics assigns to each input configuration
    # that you add to your application.
    member input_id : ::String, "InputId"

    # The description of the preprocessor that executes on records in this
    # input before the application's code is run.
    member input_processing_configuration_description : AWS::KinesisAnalyticsV2::InputProcessingConfigurationDescription, "InputProcessingConfigurationDescription"

    define_shape_methods
  end

  class AddApplicationInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your existing application to which you want to add the
    # streaming source.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The current version of your application. You must provide the
    # `ApplicationVersionID` or the `ConditionalToken`.You can use the
    # DescribeApplication operation to find the current application version.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The Input to add.
    member input : AWS::KinesisAnalyticsV2::Input, "Input", required: true

    define_shape_methods
  end

  class AddApplicationInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationARN"

    # Provides the current application version.
    member application_version_id : ::Int64, "ApplicationVersionId"

    # Describes the application input configuration.
    member input_descriptions : ::Array(AWS::KinesisAnalyticsV2::InputDescription), "InputDescriptions"

    define_shape_methods
  end

  class AddApplicationOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application to which you want to add the output
    # configuration.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The version of the application to which you want to add the output
    # configuration. You can use the DescribeApplication operation to get
    # the current application version. If the version specified is not the
    # current version, the `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # An array of objects, each describing one output configuration. In the
    # output configuration, you specify the name of an in-application
    # stream, a destination (that is, a Kinesis data stream, a Kinesis Data
    # Firehose delivery stream, or an Amazon Lambda function), and record
    # the formation to use when writing to the destination.
    member output : AWS::KinesisAnalyticsV2::Output, "Output", required: true

    define_shape_methods
  end

  class AddApplicationOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_arn : ::String, "ApplicationARN"

    # The updated application version ID. Kinesis Data Analytics increments
    # this ID when the application is updated.
    member application_version_id : ::Int64, "ApplicationVersionId"

    # Describes the application output configuration. For more information,
    # see [Configuring Application
    # Output](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-output.html).
    member output_descriptions : ::Array(AWS::KinesisAnalyticsV2::OutputDescription), "OutputDescriptions"

    define_shape_methods
  end

  class AddApplicationReferenceDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The version of the application for which you are adding the reference
    # data source. You can use the DescribeApplication operation to get the
    # current application version. If the version specified is not the
    # current version, the `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The reference data source can be an object in your Amazon S3 bucket.
    # Kinesis Data Analytics reads the object and copies the data into the
    # in-application table that is created. You provide an S3 bucket, object
    # key name, and the resulting in-application table that is created.
    member reference_data_source : AWS::KinesisAnalyticsV2::ReferenceDataSource, "ReferenceDataSource", required: true

    define_shape_methods
  end

  class AddApplicationReferenceDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_arn : ::String, "ApplicationARN"

    # The updated application version ID. Kinesis Data Analytics increments
    # this ID when the application is updated.
    member application_version_id : ::Int64, "ApplicationVersionId"

    # Describes reference data sources configured for the application.
    member reference_data_source_descriptions : ::Array(AWS::KinesisAnalyticsV2::ReferenceDataSourceDescription), "ReferenceDataSourceDescriptions"

    define_shape_methods
  end

  class AddApplicationVpcConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # The version of the application to which you want to add the VPC
    # configuration. You must provide the `CurrentApplicationVersionId` or
    # the `ConditionalToken`. You can use the DescribeApplication operation
    # to get the current application version. If the version specified is
    # not the current version, the `ConcurrentModificationException` is
    # returned. For better concurrency support, use the `ConditionalToken`
    # parameter instead of `CurrentApplicationVersionId`.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId"

    # **Required.**
    # Description of the VPC to add to the application.
    member vpc_configuration : AWS::KinesisAnalyticsV2::VpcConfiguration, "VpcConfiguration", required: true

    # A value you use to implement strong concurrency for application
    # updates. You must provide the `ApplicationVersionID` or the
    # `ConditionalToken`. You get the application's current
    # `ConditionalToken` using DescribeApplication. For better concurrency
    # support, use the `ConditionalToken` parameter instead of
    # `CurrentApplicationVersionId`.
    member conditional_token : ::String, "ConditionalToken"

    define_shape_methods
  end

  class AddApplicationVpcConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the application.
    member application_arn : ::String, "ApplicationARN"

    # Provides the current application version. Managed Service for Apache
    # Flink updates the ApplicationVersionId each time you update the
    # application.
    member application_version_id : ::Int64, "ApplicationVersionId"

    # The parameters of the new VPC configuration.
    member vpc_configuration_description : AWS::KinesisAnalyticsV2::VpcConfigurationDescription, "VpcConfigurationDescription"

    # The operation ID that can be used to track the request.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # Describes code configuration for an application.
  class ApplicationCodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the code content is in text or zip format.
    member code_content_type : (AWS::KinesisAnalyticsV2::CodeContentType | ::String), "CodeContentType", converter: AWS::KinesisAnalyticsV2::Converters::CodeContentType, required: true

    # The location and type of the application code.
    member code_content : AWS::KinesisAnalyticsV2::CodeContent, "CodeContent"

    define_shape_methods
  end

  # Describes code configuration for an application.
  class ApplicationCodeConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the code content is in text or zip format.
    member code_content_type : (AWS::KinesisAnalyticsV2::CodeContentType | ::String), "CodeContentType", converter: AWS::KinesisAnalyticsV2::Converters::CodeContentType, required: true

    # Describes details about the location and format of the application
    # code.
    member code_content_description : AWS::KinesisAnalyticsV2::CodeContentDescription, "CodeContentDescription"

    define_shape_methods
  end

  # Describes code configuration updates for an application. This is
  # supported for a Managed Service for Apache Flink application or a
  # SQL-based Kinesis Data Analytics application.
  class ApplicationCodeConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes updates to the code content type.
    member code_content_type_update : (AWS::KinesisAnalyticsV2::CodeContentType | ::String), "CodeContentTypeUpdate", converter: AWS::KinesisAnalyticsV2::Converters::CodeContentType

    # Describes updates to the code content of an application.
    member code_content_update : AWS::KinesisAnalyticsV2::CodeContentUpdate, "CodeContentUpdate"

    define_shape_methods
  end

  # Specifies the creation parameters for a Managed Service for Apache Flink
  # application.
  class ApplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The creation and update parameters for a SQL-based Kinesis Data
    # Analytics application.
    member sql_application_configuration : AWS::KinesisAnalyticsV2::SqlApplicationConfiguration, "SqlApplicationConfiguration"

    # The creation and update parameters for a Managed Service for Apache
    # Flink application.
    member flink_application_configuration : AWS::KinesisAnalyticsV2::FlinkApplicationConfiguration, "FlinkApplicationConfiguration"

    # Describes execution properties for a Managed Service for Apache Flink
    # application.
    member environment_properties : AWS::KinesisAnalyticsV2::EnvironmentProperties, "EnvironmentProperties"

    # The code location and type parameters for a Managed Service for Apache
    # Flink application.
    member application_code_configuration : AWS::KinesisAnalyticsV2::ApplicationCodeConfiguration, "ApplicationCodeConfiguration"

    # Describes whether snapshots are enabled for a Managed Service for
    # Apache Flink application.
    member application_snapshot_configuration : AWS::KinesisAnalyticsV2::ApplicationSnapshotConfiguration, "ApplicationSnapshotConfiguration"

    # Describes whether system rollbacks are enabled for a Managed Service
    # for Apache Flink application.
    member application_system_rollback_configuration : AWS::KinesisAnalyticsV2::ApplicationSystemRollbackConfiguration, "ApplicationSystemRollbackConfiguration"

    # The array of descriptions of VPC configurations available to the
    # application.
    member vpc_configurations : ::Array(AWS::KinesisAnalyticsV2::VpcConfiguration), "VpcConfigurations"

    # The configuration parameters for a Managed Service for Apache Flink
    # Studio notebook.
    member zeppelin_application_configuration : AWS::KinesisAnalyticsV2::ZeppelinApplicationConfiguration, "ZeppelinApplicationConfiguration"

    # The configuration to manage encryption at rest.
    member application_encryption_configuration : AWS::KinesisAnalyticsV2::ApplicationEncryptionConfiguration, "ApplicationEncryptionConfiguration"

    define_shape_methods
  end

  # Describes details about the application code and starting parameters for
  # a Managed Service for Apache Flink application.
  class ApplicationConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details about inputs, outputs, and reference data sources for a
    # SQL-based Kinesis Data Analytics application.
    member sql_application_configuration_description : AWS::KinesisAnalyticsV2::SqlApplicationConfigurationDescription, "SqlApplicationConfigurationDescription"

    # The details about the application code for a Managed Service for
    # Apache Flink application.
    member application_code_configuration_description : AWS::KinesisAnalyticsV2::ApplicationCodeConfigurationDescription, "ApplicationCodeConfigurationDescription"

    # The details about the starting properties for a Managed Service for
    # Apache Flink application.
    member run_configuration_description : AWS::KinesisAnalyticsV2::RunConfigurationDescription, "RunConfigurationDescription"

    # The details about a Managed Service for Apache Flink application.
    member flink_application_configuration_description : AWS::KinesisAnalyticsV2::FlinkApplicationConfigurationDescription, "FlinkApplicationConfigurationDescription"

    # Describes execution properties for a Managed Service for Apache Flink
    # application.
    member environment_property_descriptions : AWS::KinesisAnalyticsV2::EnvironmentPropertyDescriptions, "EnvironmentPropertyDescriptions"

    # Describes whether snapshots are enabled for a Managed Service for
    # Apache Flink application.
    member application_snapshot_configuration_description : AWS::KinesisAnalyticsV2::ApplicationSnapshotConfigurationDescription, "ApplicationSnapshotConfigurationDescription"

    # Describes whether system rollbacks are enabled for a Managed Service
    # for Apache Flink application.
    member application_system_rollback_configuration_description : AWS::KinesisAnalyticsV2::ApplicationSystemRollbackConfigurationDescription, "ApplicationSystemRollbackConfigurationDescription"

    # The array of descriptions of VPC configurations available to the
    # application.
    member vpc_configuration_descriptions : ::Array(AWS::KinesisAnalyticsV2::VpcConfigurationDescription), "VpcConfigurationDescriptions"

    # The configuration parameters for a Managed Service for Apache Flink
    # Studio notebook.
    member zeppelin_application_configuration_description : AWS::KinesisAnalyticsV2::ZeppelinApplicationConfigurationDescription, "ZeppelinApplicationConfigurationDescription"

    # Describes the encryption at rest configuration.
    member application_encryption_configuration_description : AWS::KinesisAnalyticsV2::ApplicationEncryptionConfigurationDescription, "ApplicationEncryptionConfigurationDescription"

    define_shape_methods
  end

  # Describes updates to an application's configuration.
  class ApplicationConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes updates to a SQL-based Kinesis Data Analytics application's
    # configuration.
    member sql_application_configuration_update : AWS::KinesisAnalyticsV2::SqlApplicationConfigurationUpdate, "SqlApplicationConfigurationUpdate"

    # Describes updates to an application's code configuration.
    member application_code_configuration_update : AWS::KinesisAnalyticsV2::ApplicationCodeConfigurationUpdate, "ApplicationCodeConfigurationUpdate"

    # Describes updates to a Managed Service for Apache Flink application's
    # configuration.
    member flink_application_configuration_update : AWS::KinesisAnalyticsV2::FlinkApplicationConfigurationUpdate, "FlinkApplicationConfigurationUpdate"

    # Describes updates to the environment properties for a Managed Service
    # for Apache Flink application.
    member environment_property_updates : AWS::KinesisAnalyticsV2::EnvironmentPropertyUpdates, "EnvironmentPropertyUpdates"

    # Describes whether snapshots are enabled for a Managed Service for
    # Apache Flink application.
    member application_snapshot_configuration_update : AWS::KinesisAnalyticsV2::ApplicationSnapshotConfigurationUpdate, "ApplicationSnapshotConfigurationUpdate"

    # Describes whether system rollbacks are enabled for a Managed Service
    # for Apache Flink application.
    member application_system_rollback_configuration_update : AWS::KinesisAnalyticsV2::ApplicationSystemRollbackConfigurationUpdate, "ApplicationSystemRollbackConfigurationUpdate"

    # Updates to the array of descriptions of VPC configurations available
    # to the application.
    member vpc_configuration_updates : ::Array(AWS::KinesisAnalyticsV2::VpcConfigurationUpdate), "VpcConfigurationUpdates"

    # Updates to the configuration of a Managed Service for Apache Flink
    # Studio notebook.
    member zeppelin_application_configuration_update : AWS::KinesisAnalyticsV2::ZeppelinApplicationConfigurationUpdate, "ZeppelinApplicationConfigurationUpdate"

    # Represents an update for encryption at rest configuration.
    member application_encryption_configuration_update : AWS::KinesisAnalyticsV2::ApplicationEncryptionConfigurationUpdate, "ApplicationEncryptionConfigurationUpdate"

    define_shape_methods
  end

  # Describes the application, including the application Amazon Resource
  # Name (ARN), status, latest version, and input and output configurations.
  class ApplicationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application.
    member application_arn : ::String, "ApplicationARN", required: true

    # **Required.**
    # The name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The runtime environment for the application.
    member runtime_environment : (AWS::KinesisAnalyticsV2::RuntimeEnvironment | ::String), "RuntimeEnvironment", converter: AWS::KinesisAnalyticsV2::Converters::RuntimeEnvironment, required: true

    # **Required.**
    # The status of the application.
    member application_status : (AWS::KinesisAnalyticsV2::ApplicationStatus | ::String), "ApplicationStatus", converter: AWS::KinesisAnalyticsV2::Converters::ApplicationStatus, required: true

    # **Required.**
    # Provides the current application version. Managed Service for Apache
    # Flink updates the `ApplicationVersionId` each time you update the
    # application.
    member application_version_id : ::Int64, "ApplicationVersionId", required: true

    # The description of the application.
    member application_description : ::String, "ApplicationDescription"

    # Specifies the IAM role that the application uses to access external
    # resources.
    member service_execution_role : ::String, "ServiceExecutionRole"

    # The current timestamp when the application was created.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current timestamp when the application was last updated.
    member last_update_timestamp : ::Time, "LastUpdateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Describes details about the application code and starting parameters
    # for a Managed Service for Apache Flink application.
    member application_configuration_description : AWS::KinesisAnalyticsV2::ApplicationConfigurationDescription, "ApplicationConfigurationDescription"

    # Describes the application Amazon CloudWatch logging options.
    member cloud_watch_logging_option_descriptions : ::Array(AWS::KinesisAnalyticsV2::CloudWatchLoggingOptionDescription), "CloudWatchLoggingOptionDescriptions"

    # The details of the maintenance configuration for the application.
    member application_maintenance_configuration_description : AWS::KinesisAnalyticsV2::ApplicationMaintenanceConfigurationDescription, "ApplicationMaintenanceConfigurationDescription"

    # The previous application version before the latest application update.
    # RollbackApplication reverts the application to this version.
    member application_version_updated_from : ::Int64, "ApplicationVersionUpdatedFrom"

    # If you reverted the application using RollbackApplication, the
    # application version when `RollbackApplication` was called.
    member application_version_rolled_back_from : ::Int64, "ApplicationVersionRolledBackFrom"

    # The timestamp that indicates when the application version was created.
    member application_version_create_timestamp : ::Time, "ApplicationVersionCreateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A value you use to implement strong concurrency for application
    # updates.
    member conditional_token : ::String, "ConditionalToken"

    # The version to which you want to roll back the application.
    member application_version_rolled_back_to : ::Int64, "ApplicationVersionRolledBackTo"

    # To create a Managed Service for Apache Flink Studio notebook, you must
    # set the mode to `INTERACTIVE`. However, for a Managed Service for
    # Apache Flink application, the mode is optional.
    member application_mode : (AWS::KinesisAnalyticsV2::ApplicationMode | ::String), "ApplicationMode", converter: AWS::KinesisAnalyticsV2::Converters::ApplicationMode

    define_shape_methods
  end

  # Specifies the configuration to manage encryption at rest.
  class ApplicationEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of key used for encryption at rest.
    member key_type : (AWS::KinesisAnalyticsV2::KeyType | ::String), "KeyType", converter: AWS::KinesisAnalyticsV2::Converters::KeyType, required: true

    # The key ARN, key ID, alias ARN, or alias name of the KMS key used for
    # encryption at rest.
    member key_id : ::String, "KeyId"

    define_shape_methods
  end

  # Describes the encryption at rest configuration.
  class ApplicationEncryptionConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of key used for encryption at rest.
    member key_type : (AWS::KinesisAnalyticsV2::KeyType | ::String), "KeyType", converter: AWS::KinesisAnalyticsV2::Converters::KeyType, required: true

    # The key ARN, key ID, alias ARN, or alias name of the KMS key used for
    # encryption at rest.
    member key_id : ::String, "KeyId"

    define_shape_methods
  end

  # Describes configuration updates to encryption at rest.
  class ApplicationEncryptionConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of key to be used for encryption at rest.
    member key_type_update : (AWS::KinesisAnalyticsV2::KeyType | ::String), "KeyTypeUpdate", converter: AWS::KinesisAnalyticsV2::Converters::KeyType, required: true

    # The key ARN, key ID, alias ARN, or alias name of the KMS key to be
    # used for encryption at rest.
    member key_id_update : ::String, "KeyIdUpdate"

    define_shape_methods
  end

  # The details of the maintenance configuration for the application.
  class ApplicationMaintenanceConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time for the maintenance window.
    member application_maintenance_window_start_time : ::String, "ApplicationMaintenanceWindowStartTime", required: true

    # **Required.**
    # The end time for the maintenance window.
    member application_maintenance_window_end_time : ::String, "ApplicationMaintenanceWindowEndTime", required: true

    define_shape_methods
  end

  # Describes the updated maintenance configuration for the application.
  class ApplicationMaintenanceConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated start time for the maintenance window.
    member application_maintenance_window_start_time_update : ::String, "ApplicationMaintenanceWindowStartTimeUpdate", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::ApplicationMode, ApplicationMode,
    {Streaming, "STREAMING", ""},
    {Interactive, "INTERACTIVE", ""},
  )

  # Describes the application operation that initiated a snapshot operation.
  # To get information about the application operation, use
  # `DescribeApplicationOperation`.
  class ApplicationOperationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member application_operation_id : ::String, "ApplicationOperationId"

    member application_name : ::String, "ApplicationName"

    define_shape_methods
  end

  # A description of the aplication operation that provides information
  # about the updates that were made to the application.
  class ApplicationOperationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member operation : ::String, "Operation"

    member operation_id : ::String, "OperationId"

    # The timestamp that indicates when the operation was created.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that indicates when the operation finished.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    member operation_status : (AWS::KinesisAnalyticsV2::OperationStatus | ::String), "OperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::OperationStatus

    define_shape_methods
  end

  # A description of the application operation that provides information
  # about the updates that were made to the application.
  class ApplicationOperationInfoDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member operation : ::String, "Operation", required: true

    # **Required.**
    # The timestamp that indicates when the operation was created.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp that indicates when the operation finished.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member operation_status : (AWS::KinesisAnalyticsV2::OperationStatus | ::String), "OperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::OperationStatus, required: true

    member application_version_change_details : AWS::KinesisAnalyticsV2::ApplicationVersionChangeDetails, "ApplicationVersionChangeDetails"

    member operation_failure_details : AWS::KinesisAnalyticsV2::OperationFailureDetails, "OperationFailureDetails"

    define_shape_methods
  end

  # Specifies the method and snapshot to use when restarting an application
  # using previously saved application state.
  class ApplicationRestoreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies how the application should be restored.
    member application_restore_type : (AWS::KinesisAnalyticsV2::ApplicationRestoreType | ::String), "ApplicationRestoreType", converter: AWS::KinesisAnalyticsV2::Converters::ApplicationRestoreType, required: true

    # The identifier of an existing snapshot of application state to use to
    # restart an application. The application uses this value if
    # `RESTORE_FROM_CUSTOM_SNAPSHOT` is specified for the
    # `ApplicationRestoreType`.
    member snapshot_name : ::String, "SnapshotName"

    # The identifier of an existing enhanced snapshot of application state
    # to use to restart an application. The application uses this value if
    # `RESTORE_FROM_CUSTOM_SNAPSHOT` is specified for the
    # `ApplicationRestoreType` and `SnapshotMode` is `ENHANCED_SNAPSHOTS`.
    member snapshot_arn : ::String, "SnapshotArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::ApplicationRestoreType, ApplicationRestoreType,
    {SkipRestoreFromSnapshot, "SKIP_RESTORE_FROM_SNAPSHOT", ""},
    {RestoreFromLatestSnapshot, "RESTORE_FROM_LATEST_SNAPSHOT", ""},
    {RestoreFromCustomSnapshot, "RESTORE_FROM_CUSTOM_SNAPSHOT", ""},
  )

  # Describes whether snapshots are enabled for a Managed Service for Apache
  # Flink application.
  class ApplicationSnapshotConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether snapshots are enabled for a Managed Service for
    # Apache Flink application.
    member snapshots_enabled : ::Bool, "SnapshotsEnabled", required: true

    # Specifies the snapshot mode for a Managed Service for Apache Flink
    # application. To use enhanced snapshots, specify `ENHANCED_SNAPSHOTS`.
    # If you don't specify this parameter, the application uses
    # `APPLICATION_SNAPSHOTS_LEGACY`. For more information, see [Enhanced
    # Snapshots](https://docs.aws.amazon.com/managed-flink/latest/java/how-snapshots.html).
    #
    # To use `ENHANCED_SNAPSHOTS`, the application must use Apache Flink
    # version 1.20 or later.
    member snapshot_mode : (AWS::KinesisAnalyticsV2::SnapshotMode | ::String), "SnapshotMode", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotMode

    define_shape_methods
  end

  # Describes whether snapshots are enabled for a Managed Service for Apache
  # Flink application.
  class ApplicationSnapshotConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether snapshots are enabled for a Managed Service for
    # Apache Flink application.
    member snapshots_enabled : ::Bool, "SnapshotsEnabled", required: true

    # Describes the snapshot mode of a Managed Service for Apache Flink
    # application.
    member snapshot_mode : (AWS::KinesisAnalyticsV2::SnapshotMode | ::String), "SnapshotMode", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotMode

    define_shape_methods
  end

  # Describes updates to whether snapshots are enabled for a Managed Service
  # for Apache Flink application.
  class ApplicationSnapshotConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes updates to whether snapshots are enabled for an application.
    member snapshots_enabled_update : ::Bool, "SnapshotsEnabledUpdate", required: true

    # Describes updates to the snapshot mode of a Managed Service for Apache
    # Flink application. You can update the snapshot mode from
    # `APPLICATION_SNAPSHOTS_LEGACY` to `ENHANCED_SNAPSHOTS`. You can't use
    # `UpdateApplication` to change the snapshot mode back to
    # `APPLICATION_SNAPSHOTS_LEGACY`.
    #
    # To return to `APPLICATION_SNAPSHOTS_LEGACY`, use
    # `RollbackApplication`. After you update an application that uses
    # `ENHANCED_SNAPSHOTS`, you can't roll it back to
    # `APPLICATION_SNAPSHOTS_LEGACY`.
    #
    # To use `ENHANCED_SNAPSHOTS`, the application must use Apache Flink
    # version 1.20 or later.
    member snapshot_mode_update : (AWS::KinesisAnalyticsV2::SnapshotMode | ::String), "SnapshotModeUpdate", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::ApplicationStatus, ApplicationStatus,
    {Deleting, "DELETING", ""},
    {Starting, "STARTING", ""},
    {Stopping, "STOPPING", ""},
    {Ready, "READY", ""},
    {Running, "RUNNING", ""},
    {Updating, "UPDATING", ""},
    {Autoscaling, "AUTOSCALING", ""},
    {ForceStopping, "FORCE_STOPPING", ""},
    {RollingBack, "ROLLING_BACK", ""},
    {Maintenance, "MAINTENANCE", ""},
    {RolledBack, "ROLLED_BACK", ""},
  )

  # Provides application summary information, including the application
  # Amazon Resource Name (ARN), name, and status.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The ARN of the application.
    member application_arn : ::String, "ApplicationARN", required: true

    # **Required.**
    # The status of the application.
    member application_status : (AWS::KinesisAnalyticsV2::ApplicationStatus | ::String), "ApplicationStatus", converter: AWS::KinesisAnalyticsV2::Converters::ApplicationStatus, required: true

    # **Required.**
    # Provides the current application version.
    member application_version_id : ::Int64, "ApplicationVersionId", required: true

    # **Required.**
    # The runtime environment for the application.
    member runtime_environment : (AWS::KinesisAnalyticsV2::RuntimeEnvironment | ::String), "RuntimeEnvironment", converter: AWS::KinesisAnalyticsV2::Converters::RuntimeEnvironment, required: true

    # For a Managed Service for Apache Flink application, the mode is
    # `STREAMING`. For a Managed Service for Apache Flink Studio notebook,
    # it is `INTERACTIVE`.
    member application_mode : (AWS::KinesisAnalyticsV2::ApplicationMode | ::String), "ApplicationMode", converter: AWS::KinesisAnalyticsV2::Converters::ApplicationMode

    define_shape_methods
  end

  # Describes the system rollback configuration for a Managed Service for
  # Apache Flink application.
  class ApplicationSystemRollbackConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether system rollbacks are enabled for a Managed Service
    # for Apache Flink application.
    member rollback_enabled : ::Bool, "RollbackEnabled", required: true

    define_shape_methods
  end

  # Describes the system rollback configuration for a Managed Service for
  # Apache Flink application.
  class ApplicationSystemRollbackConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether system rollbacks are enabled for a Managed Service
    # for Apache Flink application.
    member rollback_enabled : ::Bool, "RollbackEnabled", required: true

    define_shape_methods
  end

  # Describes the system rollback configuration for a Managed Service for
  # Apache Flink application.
  class ApplicationSystemRollbackConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether system rollbacks are enabled for a Managed Service
    # for Apache Flink application.
    member rollback_enabled_update : ::Bool, "RollbackEnabledUpdate", required: true

    define_shape_methods
  end

  # Contains information about the version changes that the operation
  # applied to the application.
  class ApplicationVersionChangeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new version that the application was updated to.
    member application_version_updated_from : ::Int64, "ApplicationVersionUpdatedFrom", required: true

    # **Required.**
    # The version that the operation execution applied to the applicartion.
    member application_version_updated_to : ::Int64, "ApplicationVersionUpdatedTo", required: true

    define_shape_methods
  end

  # The summary of the application version.
  class ApplicationVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the application version. Managed Service for Apache Flink
    # updates the `ApplicationVersionId` each time you update the
    # application.
    member application_version_id : ::Int64, "ApplicationVersionId", required: true

    # **Required.**
    # The status of the application.
    member application_status : (AWS::KinesisAnalyticsV2::ApplicationStatus | ::String), "ApplicationStatus", converter: AWS::KinesisAnalyticsV2::Converters::ApplicationStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::ArtifactType, ArtifactType,
    {Udf, "UDF", ""},
    {DependencyJar, "DEPENDENCY_JAR", ""},
  )

  # For a SQL-based Kinesis Data Analytics application, provides additional
  # mapping information when the record format uses delimiters, such as CSV.
  # For example, the following sample records use CSV format, where the
  # records use the *'\n'* as the row delimiter and a comma (",") as the
  # column delimiter:
  #
  # `"name1", "address1"`
  #
  # `"name2", "address2"`
  class CSVMappingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The row delimiter. For example, in a CSV format, *'\n'* is the typical
    # row delimiter.
    member record_row_delimiter : ::String, "RecordRowDelimiter", required: true

    # **Required.**
    # The column delimiter. For example, in a CSV format, a comma (",") is
    # the typical column delimiter.
    member record_column_delimiter : ::String, "RecordColumnDelimiter", required: true

    define_shape_methods
  end

  # The configuration parameters for the default Amazon Glue database. You
  # use this database for SQL queries that you write in a Managed Service
  # for Apache Flink Studio notebook.
  class CatalogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration parameters for the default Amazon Glue database. You
    # use this database for Apache Flink SQL queries and table API
    # transforms that you write in a Managed Service for Apache Flink Studio
    # notebook.
    member glue_data_catalog_configuration : AWS::KinesisAnalyticsV2::GlueDataCatalogConfiguration, "GlueDataCatalogConfiguration", required: true

    define_shape_methods
  end

  # The configuration parameters for the default Amazon Glue database. You
  # use this database for Apache Flink SQL queries and table API transforms
  # that you write in a Managed Service for Apache Flink Studio notebook.
  class CatalogConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration parameters for the default Amazon Glue database. You
    # use this database for SQL queries that you write in a Managed Service
    # for Apache Flink Studio notebook.
    member glue_data_catalog_configuration_description : AWS::KinesisAnalyticsV2::GlueDataCatalogConfigurationDescription, "GlueDataCatalogConfigurationDescription", required: true

    define_shape_methods
  end

  # Updates to the configuration parameters for the default Amazon Glue
  # database. You use this database for SQL queries that you write in a
  # Managed Service for Apache Flink Studio notebook.
  class CatalogConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Updates to the configuration parameters for the default Amazon Glue
    # database. You use this database for SQL queries that you write in a
    # Managed Service for Apache Flink Studio notebook.
    member glue_data_catalog_configuration_update : AWS::KinesisAnalyticsV2::GlueDataCatalogConfigurationUpdate, "GlueDataCatalogConfigurationUpdate", required: true

    define_shape_methods
  end

  # Describes an application's checkpointing configuration. Checkpointing is
  # the process of persisting application state for fault tolerance. For
  # more information, see [Checkpoints for Fault
  # Tolerance](https://nightlies.apache.org/flink/flink-docs-release-2.3/docs/dev/datastream/fault-tolerance/checkpointing/#enabling-and-configuring-checkpointing)
  # in the [Apache Flink
  # Documentation](https://nightlies.apache.org/flink/flink-docs-release-2.3/).
  class CheckpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether the application uses Managed Service for Apache
    # Flink' default checkpointing behavior. You must set this property to
    # `CUSTOM` in order to set the `CheckpointingEnabled`,
    # `CheckpointInterval`, or `MinPauseBetweenCheckpoints` parameters.
    #
    # **Note:**
    #
    # If this value is set to `DEFAULT`, the application will use the
    # following values, even if they are set to other values using APIs or
    # application code:
    #
    # - **CheckpointingEnabled:** true
    # - **CheckpointInterval:** 60000
    # - **MinPauseBetweenCheckpoints:** 5000
    member configuration_type : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationType", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType, required: true

    # Describes whether checkpointing is enabled for a Managed Service for
    # Apache Flink application.
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `CheckpointingEnabled` value of `true`, even if
    # this value is set to another value using this API or in application
    # code.
    member checkpointing_enabled : ::Bool, "CheckpointingEnabled"

    # Describes the interval in milliseconds between checkpoint operations.
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `CheckpointInterval` value of 60000, even if
    # this value is set to another value using this API or in application
    # code.
    member checkpoint_interval : ::Int64, "CheckpointInterval"

    # Describes the minimum time in milliseconds after a checkpoint
    # operation completes that a new checkpoint operation can start. If a
    # checkpoint operation takes longer than the `CheckpointInterval`, the
    # application otherwise performs continual checkpoint operations. For
    # more information, see [Tuning
    # Checkpointing](https://nightlies.apache.org/flink/flink-docs-release-2.3/docs/ops/state/large_state_tuning/#tuning-checkpointing)
    # in the [Apache Flink
    # Documentation](https://nightlies.apache.org/flink/flink-docs-release-2.3/).
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `MinPauseBetweenCheckpoints` value of 5000,
    # even if this value is set using this API or in application code.
    member min_pause_between_checkpoints : ::Int64, "MinPauseBetweenCheckpoints"

    define_shape_methods
  end

  # Describes checkpointing parameters for a Managed Service for Apache
  # Flink application.
  class CheckpointConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes whether the application uses the default checkpointing
    # behavior in Managed Service for Apache Flink.
    #
    # **Note:**
    #
    # If this value is set to `DEFAULT`, the application will use the
    # following values, even if they are set to other values using APIs or
    # application code:
    #
    # - **CheckpointingEnabled:** true
    # - **CheckpointInterval:** 60000
    # - **MinPauseBetweenCheckpoints:** 5000
    member configuration_type : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationType", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType

    # Describes whether checkpointing is enabled for a Managed Service for
    # Apache Flink application.
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `CheckpointingEnabled` value of `true`, even if
    # this value is set to another value using this API or in application
    # code.
    member checkpointing_enabled : ::Bool, "CheckpointingEnabled"

    # Describes the interval in milliseconds between checkpoint operations.
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `CheckpointInterval` value of 60000, even if
    # this value is set to another value using this API or in application
    # code.
    member checkpoint_interval : ::Int64, "CheckpointInterval"

    # Describes the minimum time in milliseconds after a checkpoint
    # operation completes that a new checkpoint operation can start.
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `MinPauseBetweenCheckpoints` value of 5000,
    # even if this value is set using this API or in application code.
    member min_pause_between_checkpoints : ::Int64, "MinPauseBetweenCheckpoints"

    define_shape_methods
  end

  # Describes updates to the checkpointing parameters for a Managed Service
  # for Apache Flink application.
  class CheckpointConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes updates to whether the application uses the default
    # checkpointing behavior of Managed Service for Apache Flink. You must
    # set this property to `CUSTOM` in order to set the
    # `CheckpointingEnabled`, `CheckpointInterval`, or
    # `MinPauseBetweenCheckpoints` parameters.
    #
    # **Note:**
    #
    # If this value is set to `DEFAULT`, the application will use the
    # following values, even if they are set to other values using APIs or
    # application code:
    #
    # - **CheckpointingEnabled:** true
    # - **CheckpointInterval:** 60000
    # - **MinPauseBetweenCheckpoints:** 5000
    member configuration_type_update : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationTypeUpdate", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType

    # Describes updates to whether checkpointing is enabled for an
    # application.
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `CheckpointingEnabled` value of `true`, even if
    # this value is set to another value using this API or in application
    # code.
    member checkpointing_enabled_update : ::Bool, "CheckpointingEnabledUpdate"

    # Describes updates to the interval in milliseconds between checkpoint
    # operations.
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `CheckpointInterval` value of 60000, even if
    # this value is set to another value using this API or in application
    # code.
    member checkpoint_interval_update : ::Int64, "CheckpointIntervalUpdate"

    # Describes updates to the minimum time in milliseconds after a
    # checkpoint operation completes that a new checkpoint operation can
    # start.
    #
    # **Note:**
    #
    # If `CheckpointConfiguration.ConfigurationType` is `DEFAULT`, the
    # application will use a `MinPauseBetweenCheckpoints` value of 5000,
    # even if this value is set using this API or in application code.
    member min_pause_between_checkpoints_update : ::Int64, "MinPauseBetweenCheckpointsUpdate"

    define_shape_methods
  end

  # Provides a description of Amazon CloudWatch logging options, including
  # the log stream Amazon Resource Name (ARN).
  class CloudWatchLoggingOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the CloudWatch log to receive application messages.
    member log_stream_arn : ::String, "LogStreamARN", required: true

    define_shape_methods
  end

  # Describes the Amazon CloudWatch logging option.
  class CloudWatchLoggingOptionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudWatch log to receive
    # application messages.
    member log_stream_arn : ::String, "LogStreamARN", required: true

    # The ID of the CloudWatch logging option description.
    member cloud_watch_logging_option_id : ::String, "CloudWatchLoggingOptionId"

    # The IAM ARN of the role to use to send application messages.
    #
    # **Note:**
    #
    # Provided for backward compatibility. Applications created with the
    # current API version have an application-level service execution role
    # rather than a resource-level role.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # Describes the Amazon CloudWatch logging option updates.
  class CloudWatchLoggingOptionUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the CloudWatch logging option to update
    member cloud_watch_logging_option_id : ::String, "CloudWatchLoggingOptionId", required: true

    # The Amazon Resource Name (ARN) of the CloudWatch log to receive
    # application messages.
    member log_stream_arn_update : ::String, "LogStreamARNUpdate"

    define_shape_methods
  end

  # Specifies either the application code, or the location of the
  # application code, for a Managed Service for Apache Flink application.
  class CodeContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text-format code for a Managed Service for Apache Flink
    # application.
    member text_content : ::String, "TextContent"

    # The zip-format code for a Managed Service for Apache Flink
    # application.
    member zip_file_content : ::Bytes, "ZipFileContent", converter: AWS::JSON::Base64Converter

    # Information about the Amazon S3 bucket that contains the application
    # code.
    member s3_content_location : AWS::KinesisAnalyticsV2::S3ContentLocation, "S3ContentLocation"

    define_shape_methods
  end

  # Describes details about the code of a Managed Service for Apache Flink
  # application.
  class CodeContentDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text-format code
    member text_content : ::String, "TextContent"

    # The checksum that can be used to validate zip-format code.
    member code_md5 : ::String, "CodeMD5"

    # The size in bytes of the application code. Can be used to validate
    # zip-format code.
    member code_size : ::Int64, "CodeSize"

    # The S3 bucket Amazon Resource Name (ARN), file key, and object version
    # of the application code stored in Amazon S3.
    member s3_application_code_location_description : AWS::KinesisAnalyticsV2::S3ApplicationCodeLocationDescription, "S3ApplicationCodeLocationDescription"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::CodeContentType, CodeContentType,
    {Plaintext, "PLAINTEXT", ""},
    {Zipfile, "ZIPFILE", ""},
  )

  # Describes an update to the code of an application. Not supported for
  # Apache Zeppelin.
  class CodeContentUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes an update to the text code for an application.
    member text_content_update : ::String, "TextContentUpdate"

    # Describes an update to the zipped code for an application.
    member zip_file_content_update : ::Bytes, "ZipFileContentUpdate", converter: AWS::JSON::Base64Converter

    # Describes an update to the location of code for an application.
    member s3_content_location_update : AWS::KinesisAnalyticsV2::S3ContentLocationUpdate, "S3ContentLocationUpdate"

    define_shape_methods
  end

  struct CodeValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The user-provided application code (query) is not valid. This can be a
  # simple syntax error.
  class CodeValidationException < ServiceError
    json_error CodeValidationExceptionPayload, message: message, message_key: "Message"
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception thrown as a result of concurrent modifications to an
  # application or snapshot. This error can be the result of attempting to
  # modify an application without using the current application ID.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::ConfigurationType, ConfigurationType,
    {Default, "DEFAULT", ""},
    {Custom, "CUSTOM", ""},
  )

  class CreateApplicationPresignedUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The type of the extension for which to create and return a URL.
    # Currently, the only valid extension URL type is `FLINK_DASHBOARD_URL`.
    member url_type : (AWS::KinesisAnalyticsV2::UrlType | ::String), "UrlType", converter: AWS::KinesisAnalyticsV2::Converters::UrlType, required: true

    # The duration in seconds for which the returned URL will be valid.
    member session_expiration_duration_in_seconds : ::Int64, "SessionExpirationDurationInSeconds"

    define_shape_methods
  end

  class CreateApplicationPresignedUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the extension.
    member authorized_url : ::String, "AuthorizedUrl"

    define_shape_methods
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your application (for example, `sample-app`).
    member application_name : ::String, "ApplicationName", required: true

    # A summary description of the application.
    member application_description : ::String, "ApplicationDescription"

    # **Required.**
    # The runtime environment for the application.
    member runtime_environment : (AWS::KinesisAnalyticsV2::RuntimeEnvironment | ::String), "RuntimeEnvironment", converter: AWS::KinesisAnalyticsV2::Converters::RuntimeEnvironment, required: true

    # **Required.**
    # The IAM role used by the application to access Kinesis data streams,
    # Kinesis Data Firehose delivery streams, Amazon S3 objects, and other
    # external resources.
    member service_execution_role : ::String, "ServiceExecutionRole", required: true

    # Use this parameter to configure the application.
    member application_configuration : AWS::KinesisAnalyticsV2::ApplicationConfiguration, "ApplicationConfiguration"

    # Use this parameter to configure an Amazon CloudWatch log stream to
    # monitor application configuration errors.
    member cloud_watch_logging_options : ::Array(AWS::KinesisAnalyticsV2::CloudWatchLoggingOption), "CloudWatchLoggingOptions"

    # A list of one or more tags to assign to the application. A tag is a
    # key-value pair that identifies an application. Note that the maximum
    # number of application tags includes system tags. The maximum number of
    # user-defined application tags is 50. For more information, see [Using
    # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/java/how-tagging.html).
    member tags : ::Array(AWS::KinesisAnalyticsV2::Tag), "Tags"

    # Use the `STREAMING` mode to create a Managed Service for Apache Flink
    # application. To create a Managed Service for Apache Flink Studio
    # notebook, use the `INTERACTIVE` mode.
    member application_mode : (AWS::KinesisAnalyticsV2::ApplicationMode | ::String), "ApplicationMode", converter: AWS::KinesisAnalyticsV2::Converters::ApplicationMode

    define_shape_methods
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # In response to your `CreateApplication` request, Managed Service for
    # Apache Flink returns a response with details of the application it
    # created.
    member application_detail : AWS::KinesisAnalyticsV2::ApplicationDetail, "ApplicationDetail", required: true

    define_shape_methods
  end

  class CreateApplicationSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an existing application
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # An identifier for the application snapshot.
    member snapshot_name : ::String, "SnapshotName", required: true

    define_shape_methods
  end

  class CreateApplicationSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The name of the enhanced snapshot. The name must be unique among the
    # snapshots in your account and Region. You can't reuse the name of an
    # existing snapshot, including a snapshot in the `FAILED` status, until
    # you delete that snapshot. Names that begin with `SYSTEMSNAPSHOT` are
    # reserved.
    member snapshot_name : ::String, "SnapshotName", required: true

    # A summary description of the snapshot.
    member snapshot_description : ::String, "SnapshotDescription"

    # A list of one or more tags to assign to the snapshot. A tag is a
    # key-value pair that identifies a snapshot. For more information, see
    # [Using
    # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/java/how-tagging.html).
    member tags : ::Array(AWS::KinesisAnalyticsV2::Tag), "Tags"

    define_shape_methods
  end

  class CreateSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the enhanced snapshot.
    member snapshot_arn : ::String, "SnapshotArn", required: true

    # **Required.**
    # The status of the snapshot. When Managed Service for Apache Flink
    # accepts the request, the status is `CREATING`.
    member snapshot_status : (AWS::KinesisAnalyticsV2::SnapshotStatus | ::String), "SnapshotStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotStatus, required: true

    # **Required.**
    # The ID of the snapshot operation. You can use this value with
    # `DescribeSnapshotOperation` to track the progress of the operation.
    member snapshot_operation_id : ::String, "SnapshotOperationId", required: true

    # **Required.**
    # The status of the snapshot operation.
    member snapshot_operation_status : (AWS::KinesisAnalyticsV2::SnapshotOperationStatus | ::String), "SnapshotOperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperationStatus, required: true

    define_shape_methods
  end

  # Specifies dependency JARs, as well as JAR files that contain
  # user-defined functions (UDF).
  class CustomArtifactConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # `UDF` stands for user-defined functions. This type of artifact must be
    # in an S3 bucket. A `DEPENDENCY_JAR` can be in either Maven or an S3
    # bucket.
    member artifact_type : (AWS::KinesisAnalyticsV2::ArtifactType | ::String), "ArtifactType", converter: AWS::KinesisAnalyticsV2::Converters::ArtifactType, required: true

    member s3_content_location : AWS::KinesisAnalyticsV2::S3ContentLocation, "S3ContentLocation"

    # The parameters required to fully specify a Maven reference.
    member maven_reference : AWS::KinesisAnalyticsV2::MavenReference, "MavenReference"

    define_shape_methods
  end

  # Specifies a dependency JAR or a JAR of user-defined functions.
  class CustomArtifactConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `UDF` stands for user-defined functions. This type of artifact must be
    # in an S3 bucket. A `DEPENDENCY_JAR` can be in either Maven or an S3
    # bucket.
    member artifact_type : (AWS::KinesisAnalyticsV2::ArtifactType | ::String), "ArtifactType", converter: AWS::KinesisAnalyticsV2::Converters::ArtifactType

    member s3_content_location_description : AWS::KinesisAnalyticsV2::S3ContentLocation, "S3ContentLocationDescription"

    # The parameters that are required to specify a Maven dependency.
    member maven_reference_description : AWS::KinesisAnalyticsV2::MavenReference, "MavenReferenceDescription"

    define_shape_methods
  end

  class DeleteApplicationCloudWatchLoggingOptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The application name.
    member application_name : ::String, "ApplicationName", required: true

    # The version ID of the application. You must provide the
    # `CurrentApplicationVersionId` or the `ConditionalToken`. You can
    # retrieve the application version ID using DescribeApplication. For
    # better concurrency support, use the `ConditionalToken` parameter
    # instead of `CurrentApplicationVersionId`.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId"

    # **Required.**
    # The `CloudWatchLoggingOptionId` of the Amazon CloudWatch logging
    # option to delete. You can get the `CloudWatchLoggingOptionId` by using
    # the DescribeApplication operation.
    member cloud_watch_logging_option_id : ::String, "CloudWatchLoggingOptionId", required: true

    # A value you use to implement strong concurrency for application
    # updates. You must provide the `CurrentApplicationVersionId` or the
    # `ConditionalToken`. You get the application's current
    # `ConditionalToken` using DescribeApplication. For better concurrency
    # support, use the `ConditionalToken` parameter instead of
    # `CurrentApplicationVersionId`.
    member conditional_token : ::String, "ConditionalToken"

    define_shape_methods
  end

  class DeleteApplicationCloudWatchLoggingOptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application's Amazon Resource Name (ARN).
    member application_arn : ::String, "ApplicationARN"

    # The version ID of the application. Kinesis Data Analytics updates the
    # `ApplicationVersionId` each time you change the CloudWatch logging
    # options.
    member application_version_id : ::Int64, "ApplicationVersionId"

    # The descriptions of the remaining CloudWatch logging options for the
    # application.
    member cloud_watch_logging_option_descriptions : ::Array(AWS::KinesisAnalyticsV2::CloudWatchLoggingOptionDescription), "CloudWatchLoggingOptionDescriptions"

    # The operation ID that can be used to track the request.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class DeleteApplicationInputProcessingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The application version. You can use the DescribeApplication operation
    # to get the current application version. If the version specified is
    # not the current version, the `ConcurrentModificationException` is
    # returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The ID of the input configuration from which to delete the input
    # processing configuration. You can get a list of the input IDs for an
    # application by using the DescribeApplication operation.
    member input_id : ::String, "InputId", required: true

    define_shape_methods
  end

  class DeleteApplicationInputProcessingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationARN"

    # The current application version ID.
    member application_version_id : ::Int64, "ApplicationVersionId"

    define_shape_methods
  end

  class DeleteApplicationOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The application name.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The application version. You can use the DescribeApplication operation
    # to get the current application version. If the version specified is
    # not the current version, the `ConcurrentModificationException` is
    # returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The ID of the configuration to delete. Each output configuration that
    # is added to the application (either when the application is created or
    # later) using the AddApplicationOutput operation has a unique ID. You
    # need to provide the ID to uniquely identify the output configuration
    # that you want to delete from the application configuration. You can
    # use the DescribeApplication operation to get the specific `OutputId`.
    member output_id : ::String, "OutputId", required: true

    define_shape_methods
  end

  class DeleteApplicationOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_arn : ::String, "ApplicationARN"

    # The current application version ID.
    member application_version_id : ::Int64, "ApplicationVersionId"

    define_shape_methods
  end

  class DeleteApplicationReferenceDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The current application version. You can use the DescribeApplication
    # operation to get the current application version. If the version
    # specified is not the current version, the
    # `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The ID of the reference data source. When you add a reference data
    # source to your application using the
    # AddApplicationReferenceDataSource, Kinesis Data Analytics assigns an
    # ID. You can use the DescribeApplication operation to get the reference
    # ID.
    member reference_id : ::String, "ReferenceId", required: true

    define_shape_methods
  end

  class DeleteApplicationReferenceDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_arn : ::String, "ApplicationARN"

    # The updated version ID of the application.
    member application_version_id : ::Int64, "ApplicationVersionId"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application to delete.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Use the `DescribeApplication` operation to get this value.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The identifier for the snapshot delete.
    member snapshot_name : ::String, "SnapshotName", required: true

    # **Required.**
    # The creation timestamp of the application snapshot to delete. You can
    # retrieve this value using DescribeApplicationSnapshot or
    # ListApplicationSnapshots.
    member snapshot_creation_timestamp : ::Time, "SnapshotCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteApplicationSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationVpcConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # The current application version ID. You must provide the
    # `CurrentApplicationVersionId` or the `ConditionalToken`. You can
    # retrieve the application version ID using DescribeApplication. For
    # better concurrency support, use the `ConditionalToken` parameter
    # instead of `CurrentApplicationVersionId`.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId"

    # **Required.**
    # The ID of the VPC configuration to delete.
    member vpc_configuration_id : ::String, "VpcConfigurationId", required: true

    # A value you use to implement strong concurrency for application
    # updates. You must provide the `CurrentApplicationVersionId` or the
    # `ConditionalToken`. You get the application's current
    # `ConditionalToken` using DescribeApplication. For better concurrency
    # support, use the `ConditionalToken` parameter instead of
    # `CurrentApplicationVersionId`.
    member conditional_token : ::String, "ConditionalToken"

    define_shape_methods
  end

  class DeleteApplicationVpcConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Managed Service for Apache Flink application.
    member application_arn : ::String, "ApplicationARN"

    # The updated version ID of the application.
    member application_version_id : ::Int64, "ApplicationVersionId"

    # The operation ID that can be used to track the request.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class DeleteSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enhanced snapshot to delete.
    member snapshot_name : ::String, "SnapshotName", required: true

    # **Required.**
    # The creation timestamp of the enhanced snapshot to delete. Use the
    # `DescribeSnapshot` operation to get this value.
    member snapshot_creation_timestamp : ::Time, "SnapshotCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the enhanced snapshot.
    member snapshot_arn : ::String, "SnapshotArn", required: true

    # **Required.**
    # The status of the snapshot. When Managed Service for Apache Flink
    # accepts the request, the status is `DELETING`. If a snapshot
    # operation, such as an export, uses the snapshot, the status stays
    # `DELETING` until that operation finishes and Managed Service for
    # Apache Flink deletes the snapshot.
    member snapshot_status : (AWS::KinesisAnalyticsV2::SnapshotStatus | ::String), "SnapshotStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotStatus, required: true

    # **Required.**
    # The ID of the snapshot operation. You can use this value with
    # `DescribeSnapshotOperation` to track the progress of the operation.
    member snapshot_operation_id : ::String, "SnapshotOperationId", required: true

    # **Required.**
    # The status of the snapshot operation.
    member snapshot_operation_status : (AWS::KinesisAnalyticsV2::SnapshotOperationStatus | ::String), "SnapshotOperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperationStatus, required: true

    define_shape_methods
  end

  # The information required to deploy a Managed Service for Apache Flink
  # Studio notebook as an application with durable state.
  class DeployAsApplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The description of an Amazon S3 object that contains the Amazon Data
    # Analytics application, including the Amazon Resource Name (ARN) of the
    # S3 bucket, the name of the Amazon S3 object that contains the data,
    # and the version number of the Amazon S3 object that contains the data.
    member s3_content_location : AWS::KinesisAnalyticsV2::S3ContentBaseLocation, "S3ContentLocation", required: true

    define_shape_methods
  end

  # The configuration information required to deploy an Amazon Data
  # Analytics Studio notebook as an application with durable state.
  class DeployAsApplicationConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location that holds the data required to specify an Amazon Data
    # Analytics application.
    member s3_content_location_description : AWS::KinesisAnalyticsV2::S3ContentBaseLocationDescription, "S3ContentLocationDescription", required: true

    define_shape_methods
  end

  # Updates to the configuration information required to deploy an Amazon
  # Data Analytics Studio notebook as an application with durable state.
  class DeployAsApplicationConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updates to the location that holds the data required to specify an
    # Amazon Data Analytics application.
    member s3_content_location_update : AWS::KinesisAnalyticsV2::S3ContentBaseLocationUpdate, "S3ContentLocationUpdate"

    define_shape_methods
  end

  # A request for information about a specific operation that was performed
  # on a Managed Service for Apache Flink application.
  class DescribeApplicationOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods
  end

  # Provides details of the operation that corresponds to the operation ID
  # on a Managed Service for Apache Flink application.
  class DescribeApplicationOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member application_operation_info_details : AWS::KinesisAnalyticsV2::ApplicationOperationInfoDetails, "ApplicationOperationInfoDetails"

    define_shape_methods
  end

  class DescribeApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # Displays verbose information about a Managed Service for Apache Flink
    # application, including the application's job plan.
    member include_additional_details : ::Bool, "IncludeAdditionalDetails"

    define_shape_methods
  end

  class DescribeApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides a description of the application, such as the application's
    # Amazon Resource Name (ARN), status, and latest version.
    member application_detail : AWS::KinesisAnalyticsV2::ApplicationDetail, "ApplicationDetail", required: true

    define_shape_methods
  end

  class DescribeApplicationSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The identifier of an application snapshot. You can retrieve this value
    # using ListApplicationSnapshots.
    member snapshot_name : ::String, "SnapshotName", required: true

    define_shape_methods
  end

  class DescribeApplicationSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object containing information about the application snapshot.
    member snapshot_details : AWS::KinesisAnalyticsV2::SnapshotDetails, "SnapshotDetails", required: true

    define_shape_methods
  end

  class DescribeApplicationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application for which you want to get the version
    # description.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The ID of the application version for which you want to get the
    # description.
    member application_version_id : ::Int64, "ApplicationVersionId", required: true

    define_shape_methods
  end

  class DescribeApplicationVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member application_version_detail : AWS::KinesisAnalyticsV2::ApplicationDetail, "ApplicationVersionDetail"

    define_shape_methods
  end

  class DescribeSnapshotOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enhanced snapshot.
    member snapshot_name : ::String, "SnapshotName", required: true

    # **Required.**
    # The ID of the snapshot operation. You can retrieve this value using
    # `ListSnapshotOperations`.
    member snapshot_operation_id : ::String, "SnapshotOperationId", required: true

    define_shape_methods
  end

  class DescribeSnapshotOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object containing information about the snapshot operation.
    member snapshot_operation_info_details : AWS::KinesisAnalyticsV2::SnapshotOperationInfoDetails, "SnapshotOperationInfoDetails", required: true

    define_shape_methods
  end

  class DescribeSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enhanced snapshot. You can retrieve this value using
    # `ListSnapshots`.
    member snapshot_name : ::String, "SnapshotName", required: true

    define_shape_methods
  end

  class DescribeSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object containing information about the enhanced snapshot.
    member snapshot_info_details : AWS::KinesisAnalyticsV2::SnapshotInfoDetails, "SnapshotInfoDetails", required: true

    define_shape_methods
  end

  # Describes the data format when records are written to the destination in
  # a SQL-based Kinesis Data Analytics application.
  class DestinationSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the format of the records on the output stream.
    member record_format_type : (AWS::KinesisAnalyticsV2::RecordFormatType | ::String), "RecordFormatType", converter: AWS::KinesisAnalyticsV2::Converters::RecordFormatType, required: true

    define_shape_methods
  end

  class DiscoverInputSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the streaming source.
    member resource_arn : ::String, "ResourceARN"

    # **Required.**
    # The ARN of the role that is used to access the streaming source.
    member service_execution_role : ::String, "ServiceExecutionRole", required: true

    # The point at which you want Kinesis Data Analytics to start reading
    # records from the specified streaming source for discovery purposes.
    member input_starting_position_configuration : AWS::KinesisAnalyticsV2::InputStartingPositionConfiguration, "InputStartingPositionConfiguration"

    # Specify this parameter to discover a schema from data in an Amazon S3
    # object.
    member s3_configuration : AWS::KinesisAnalyticsV2::S3Configuration, "S3Configuration"

    # The InputProcessingConfiguration to use to preprocess the records
    # before discovering the schema of the records.
    member input_processing_configuration : AWS::KinesisAnalyticsV2::InputProcessingConfiguration, "InputProcessingConfiguration"

    define_shape_methods
  end

  class DiscoverInputSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schema inferred from the streaming source. It identifies the
    # format of the data in the streaming source and how each data element
    # maps to corresponding columns in the in-application stream that you
    # can create.
    member input_schema : AWS::KinesisAnalyticsV2::SourceSchema, "InputSchema"

    # An array of elements, where each element corresponds to a row in a
    # stream record (a stream record can have more than one row).
    member parsed_input_records : ::Array(::Array(::String)), "ParsedInputRecords"

    # The stream data that was modified by the processor specified in the
    # `InputProcessingConfiguration` parameter.
    member processed_input_records : ::Array(::String), "ProcessedInputRecords"

    # The raw stream data that was sampled to infer the schema.
    member raw_input_records : ::Array(::String), "RawInputRecords"

    define_shape_methods
  end

  # Describes the encryption configuration of snapshot data for a snapshot
  # operation.
  class EncryptionConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of key used for encryption.
    member key_type : (AWS::KinesisAnalyticsV2::KeyType | ::String), "KeyType", converter: AWS::KinesisAnalyticsV2::Converters::KeyType, required: true

    # The KMS key used for encryption.
    member key_id : ::String, "KeyId"

    define_shape_methods
  end

  # Describes execution properties for a Managed Service for Apache Flink
  # application.
  class EnvironmentProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the execution property groups.
    member property_groups : ::Array(AWS::KinesisAnalyticsV2::PropertyGroup), "PropertyGroups", required: true

    define_shape_methods
  end

  # Describes the execution properties for an Apache Flink runtime.
  class EnvironmentPropertyDescriptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the execution property groups.
    member property_group_descriptions : ::Array(AWS::KinesisAnalyticsV2::PropertyGroup), "PropertyGroupDescriptions"

    define_shape_methods
  end

  # Describes updates to the execution property groups for a Managed Service
  # for Apache Flink application or a Studio notebook.
  class EnvironmentPropertyUpdates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes updates to the execution property groups.
    member property_groups : ::Array(AWS::KinesisAnalyticsV2::PropertyGroup), "PropertyGroups", required: true

    define_shape_methods
  end

  # A description of the error that caused an operation to fail.
  class ErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member error_string : ::String, "ErrorString"

    define_shape_methods
  end

  # Describes the destination of the exported snapshot data.
  class ExportDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the destination location. The only supported value is
    # `S3`.
    member destination_type : (AWS::KinesisAnalyticsV2::StorageLocationType | ::String), "DestinationType", converter: AWS::KinesisAnalyticsV2::Converters::StorageLocationType, required: true

    # **Required.**
    # The ARN of the IAM role that Managed Service for Apache Flink assumes
    # to write the snapshot data to the destination location. For
    # information about the permissions that this role requires, see [Import
    # and
    # export](https://docs.aws.amazon.com/managed-flink/latest/java/snapshots-import-export.html).
    member export_role_arn : ::String, "ExportRoleArn", required: true

    # **Required.**
    # The Amazon S3 bucket and key prefix to export the snapshot data to.
    # Managed Service for Apache Flink writes the data under a unique prefix
    # that it appends to the key prefix that you specify. After the export
    # completes, use `DescribeSnapshotOperation` to get the full prefix. The
    # bucket must be owned by your account and must be in the same Region as
    # the request.
    member destination_s3_prefix_location : AWS::KinesisAnalyticsV2::S3PrefixLocation, "DestinationS3PrefixLocation", required: true

    # The encryption configuration of the exported snapshot data. If you
    # don't specify this parameter, Managed Service for Apache Flink uses a
    # key of type `AWS_OWNED_KEY`. If you specify a KMS key, you must
    # specify the key ARN.
    member destination_encryption_configuration : AWS::KinesisAnalyticsV2::SnapshotEncryptionConfiguration, "DestinationEncryptionConfiguration"

    define_shape_methods
  end

  class ExportSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enhanced snapshot to export.
    member snapshot_name : ::String, "SnapshotName", required: true

    # **Required.**
    # Describes the location, IAM role, and encryption configuration of the
    # export destination.
    member export_destination_configuration : AWS::KinesisAnalyticsV2::ExportDestinationConfiguration, "ExportDestinationConfiguration", required: true

    define_shape_methods
  end

  class ExportSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the snapshot operation. You can use this value with
    # `DescribeSnapshotOperation` to track the progress of the export.
    member snapshot_operation_id : ::String, "SnapshotOperationId", required: true

    # **Required.**
    # The status of the snapshot operation.
    member snapshot_operation_status : (AWS::KinesisAnalyticsV2::SnapshotOperationStatus | ::String), "SnapshotOperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperationStatus, required: true

    define_shape_methods
  end

  # Describes configuration parameters for a Managed Service for Apache
  # Flink application or a Studio notebook.
  class FlinkApplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes an application's checkpointing configuration. Checkpointing
    # is the process of persisting application state for fault tolerance.
    # For more information, see [Checkpoints for Fault
    # Tolerance](https://nightlies.apache.org/flink/flink-docs-release-2.3/docs/dev/datastream/fault-tolerance/checkpointing/#enabling-and-configuring-checkpointing)
    # in the [Apache Flink
    # Documentation](https://nightlies.apache.org/flink/flink-docs-release-2.3/).
    member checkpoint_configuration : AWS::KinesisAnalyticsV2::CheckpointConfiguration, "CheckpointConfiguration"

    # Describes configuration parameters for Amazon CloudWatch logging for
    # an application.
    member monitoring_configuration : AWS::KinesisAnalyticsV2::MonitoringConfiguration, "MonitoringConfiguration"

    # Describes parameters for how an application executes multiple tasks
    # simultaneously.
    member parallelism_configuration : AWS::KinesisAnalyticsV2::ParallelismConfiguration, "ParallelismConfiguration"

    define_shape_methods
  end

  # Describes configuration parameters for a Managed Service for Apache
  # Flink application.
  class FlinkApplicationConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes an application's checkpointing configuration. Checkpointing
    # is the process of persisting application state for fault tolerance.
    member checkpoint_configuration_description : AWS::KinesisAnalyticsV2::CheckpointConfigurationDescription, "CheckpointConfigurationDescription"

    # Describes configuration parameters for Amazon CloudWatch logging for
    # an application.
    member monitoring_configuration_description : AWS::KinesisAnalyticsV2::MonitoringConfigurationDescription, "MonitoringConfigurationDescription"

    # Describes parameters for how an application executes multiple tasks
    # simultaneously.
    member parallelism_configuration_description : AWS::KinesisAnalyticsV2::ParallelismConfigurationDescription, "ParallelismConfigurationDescription"

    # The job plan for an application. For more information about the job
    # plan, see [Jobs and
    # Scheduling](https://nightlies.apache.org/flink/flink-docs-release-2.3/internals/job_scheduling.html)
    # in the [Apache Flink
    # Documentation](https://nightlies.apache.org/flink/flink-docs-release-2.3/).
    # To retrieve the job plan for the application, use the
    # DescribeApplicationRequest$IncludeAdditionalDetails parameter of the
    # DescribeApplication operation.
    member job_plan_description : ::String, "JobPlanDescription"

    define_shape_methods
  end

  # Describes updates to the configuration parameters for a Managed Service
  # for Apache Flink application.
  class FlinkApplicationConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes updates to an application's checkpointing configuration.
    # Checkpointing is the process of persisting application state for fault
    # tolerance.
    member checkpoint_configuration_update : AWS::KinesisAnalyticsV2::CheckpointConfigurationUpdate, "CheckpointConfigurationUpdate"

    # Describes updates to the configuration parameters for Amazon
    # CloudWatch logging for an application.
    member monitoring_configuration_update : AWS::KinesisAnalyticsV2::MonitoringConfigurationUpdate, "MonitoringConfigurationUpdate"

    # Describes updates to the parameters for how an application executes
    # multiple tasks simultaneously.
    member parallelism_configuration_update : AWS::KinesisAnalyticsV2::ParallelismConfigurationUpdate, "ParallelismConfigurationUpdate"

    define_shape_methods
  end

  # Describes the starting parameters for a Managed Service for Apache Flink
  # application.
  class FlinkRunConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When restoring from a snapshot, specifies whether the runtime is
    # allowed to skip a state that cannot be mapped to the new program. This
    # will happen if the program is updated between snapshots to remove
    # stateful parameters, and state data in the snapshot no longer
    # corresponds to valid application data. For more information, see
    # [Allowing Non-Restored
    # State](https://nightlies.apache.org/flink/flink-docs-release-2.3/docs/ops/state/savepoints/#allowing-non-restored-state)
    # in the [Apache Flink
    # documentation](https://nightlies.apache.org/flink/flink-docs-release-2.3/).
    #
    # **Note:**
    #
    # This value defaults to `false`. If you update your application without
    # specifying this parameter, `AllowNonRestoredState` will be set to
    # `false`, even if it was previously set to `true`.
    member allow_non_restored_state : ::Bool, "AllowNonRestoredState"

    define_shape_methods
  end

  # The configuration of the Glue Data Catalog that you use for Apache Flink
  # SQL queries and table API transforms that you write in an application.
  class GlueDataCatalogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the database.
    member database_arn : ::String, "DatabaseARN", required: true

    define_shape_methods
  end

  # The configuration of the Glue Data Catalog that you use for Apache Flink
  # SQL queries and table API transforms that you write in an application.
  class GlueDataCatalogConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the database.
    member database_arn : ::String, "DatabaseARN", required: true

    define_shape_methods
  end

  # Updates to the configuration of the Glue Data Catalog that you use for
  # SQL queries that you write in a Managed Service for Apache Flink Studio
  # notebook.
  class GlueDataCatalogConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated Amazon Resource Name (ARN) of the database.
    member database_arn_update : ::String, "DatabaseARNUpdate", required: true

    define_shape_methods
  end

  class ImportSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enhanced snapshot. The name must be unique among the
    # snapshots in your account and Region. You can't reuse the name of an
    # existing snapshot, including a snapshot in the `FAILED` status, until
    # you delete that snapshot. Names that begin with `SYSTEMSNAPSHOT` are
    # reserved.
    member snapshot_name : ::String, "SnapshotName", required: true

    # **Required.**
    # Describes the location, IAM role, and encryption configuration of the
    # savepoint data to import.
    member import_source_configuration : AWS::KinesisAnalyticsV2::ImportSourceConfiguration, "ImportSourceConfiguration", required: true

    # The encryption configuration of the imported snapshot. If you don't
    # specify this parameter, the snapshot is encrypted using a key of type
    # `AWS_OWNED_KEY`. If you specify a KMS key, you must specify the key
    # ARN.
    member destination_encryption_configuration : AWS::KinesisAnalyticsV2::SnapshotEncryptionConfiguration, "DestinationEncryptionConfiguration"

    # A summary description of the snapshot.
    member snapshot_description : ::String, "SnapshotDescription"

    # The format of the snapshot being imported.
    member snapshot_format : (AWS::KinesisAnalyticsV2::SnapshotFormat | ::String), "SnapshotFormat", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotFormat

    # A list of one or more tags to assign to the snapshot. A tag is a
    # key-value pair that identifies a snapshot. For more information, see
    # [Using
    # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/java/how-tagging.html).
    member tags : ::Array(AWS::KinesisAnalyticsV2::Tag), "Tags"

    define_shape_methods
  end

  class ImportSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the enhanced snapshot.
    member snapshot_arn : ::String, "SnapshotArn", required: true

    # **Required.**
    # The status of the snapshot. When Managed Service for Apache Flink
    # accepts the request, the status is `CREATING`.
    member snapshot_status : (AWS::KinesisAnalyticsV2::SnapshotStatus | ::String), "SnapshotStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotStatus, required: true

    # **Required.**
    # The ID of the snapshot operation. You can use this value with
    # `DescribeSnapshotOperation` to track the progress of the import.
    member snapshot_operation_id : ::String, "SnapshotOperationId", required: true

    # **Required.**
    # The status of the snapshot operation.
    member snapshot_operation_status : (AWS::KinesisAnalyticsV2::SnapshotOperationStatus | ::String), "SnapshotOperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperationStatus, required: true

    define_shape_methods
  end

  # Describes the source of the savepoint data to import.
  class ImportSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the source location. The only supported value is `S3`.
    member source_type : (AWS::KinesisAnalyticsV2::StorageLocationType | ::String), "SourceType", converter: AWS::KinesisAnalyticsV2::Converters::StorageLocationType, required: true

    # **Required.**
    # The ARN of the IAM role that Managed Service for Apache Flink assumes
    # to read the savepoint data from the source location. For information
    # about the permissions that this role requires, see [Import and
    # export](https://docs.aws.amazon.com/managed-flink/latest/java/snapshots-import-export.html).
    member import_role_arn : ::String, "ImportRoleArn", required: true

    # **Required.**
    # The Amazon S3 bucket and key prefix that contain the savepoint data to
    # import. The bucket must be owned by your account and must be in the
    # same Region as the request.
    member source_s3_prefix_location : AWS::KinesisAnalyticsV2::S3PrefixLocation, "SourceS3PrefixLocation", required: true

    # The encryption configuration of the savepoint data at the source
    # location. If you don't specify this parameter, Managed Service for
    # Apache Flink uses a key of type `AWS_OWNED_KEY`. If you specify a KMS
    # key, you must specify the key ARN.
    member source_encryption_configuration : AWS::KinesisAnalyticsV2::SnapshotEncryptionConfiguration, "SourceEncryptionConfiguration"

    define_shape_methods
  end

  # When you configure the application input for a SQL-based Kinesis Data
  # Analytics application, you specify the streaming source, the
  # in-application stream name that is created, and the mapping between the
  # two.
  class Input
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name prefix to use when creating an in-application stream. Suppose
    # that you specify a prefix "`MyInApplicationStream`." Kinesis Data
    # Analytics then creates one or more (as per the `InputParallelism`
    # count you specified) in-application streams with the names
    # "`MyInApplicationStream_001`," "`MyInApplicationStream_002`," and so
    # on.
    member name_prefix : ::String, "NamePrefix", required: true

    # **Required.**
    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns in the in-application
    # stream that is being created.
    #
    # Also used to describe the format of the reference data source.
    member input_schema : AWS::KinesisAnalyticsV2::SourceSchema, "InputSchema", required: true

    # The InputProcessingConfiguration for the input. An input processor
    # transforms records as they are received from the stream, before the
    # application's SQL code executes. Currently, the only input processing
    # configuration available is InputLambdaProcessor.
    member input_processing_configuration : AWS::KinesisAnalyticsV2::InputProcessingConfiguration, "InputProcessingConfiguration"

    # If the streaming source is an Amazon Kinesis data stream, identifies
    # the stream's Amazon Resource Name (ARN).
    member kinesis_streams_input : AWS::KinesisAnalyticsV2::KinesisStreamsInput, "KinesisStreamsInput"

    # If the streaming source is an Amazon Kinesis Data Firehose delivery
    # stream, identifies the delivery stream's ARN.
    member kinesis_firehose_input : AWS::KinesisAnalyticsV2::KinesisFirehoseInput, "KinesisFirehoseInput"

    # Describes the number of in-application streams to create.
    member input_parallelism : AWS::KinesisAnalyticsV2::InputParallelism, "InputParallelism"

    define_shape_methods
  end

  # Describes the application input configuration for a SQL-based Kinesis
  # Data Analytics application.
  class InputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The input ID that is associated with the application input. This is
    # the ID that Kinesis Data Analytics assigns to each input configuration
    # that you add to your application.
    member input_id : ::String, "InputId"

    # The in-application name prefix.
    member name_prefix : ::String, "NamePrefix"

    # Returns the in-application stream names that are mapped to the stream
    # source.
    member in_app_stream_names : ::Array(::String), "InAppStreamNames"

    # The description of the preprocessor that executes on records in this
    # input before the application's code is run.
    member input_processing_configuration_description : AWS::KinesisAnalyticsV2::InputProcessingConfigurationDescription, "InputProcessingConfigurationDescription"

    # If a Kinesis data stream is configured as a streaming source, provides
    # the Kinesis data stream's Amazon Resource Name (ARN).
    member kinesis_streams_input_description : AWS::KinesisAnalyticsV2::KinesisStreamsInputDescription, "KinesisStreamsInputDescription"

    # If a Kinesis Data Firehose delivery stream is configured as a
    # streaming source, provides the delivery stream's ARN.
    member kinesis_firehose_input_description : AWS::KinesisAnalyticsV2::KinesisFirehoseInputDescription, "KinesisFirehoseInputDescription"

    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns in the in-application
    # stream that is being created.
    member input_schema : AWS::KinesisAnalyticsV2::SourceSchema, "InputSchema"

    # Describes the configured parallelism (number of in-application streams
    # mapped to the streaming source).
    member input_parallelism : AWS::KinesisAnalyticsV2::InputParallelism, "InputParallelism"

    # The point at which the application is configured to read from the
    # input stream.
    member input_starting_position_configuration : AWS::KinesisAnalyticsV2::InputStartingPositionConfiguration, "InputStartingPositionConfiguration"

    define_shape_methods
  end

  # An object that contains the Amazon Resource Name (ARN) of the Amazon
  # Lambda function that is used to preprocess records in the stream in a
  # SQL-based Kinesis Data Analytics application.
  class InputLambdaProcessor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Lambda function that operates on records in the
    # stream.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: Amazon
    # Lambda](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, an object that
  # contains the Amazon Resource Name (ARN) of the Amazon Lambda function
  # that is used to preprocess records in the stream.
  class InputLambdaProcessorDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Lambda function that is used to preprocess the
    # records in the stream.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: Amazon
    # Lambda](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn : ::String, "ResourceARN", required: true

    # The ARN of the IAM role that is used to access the Amazon Lambda
    # function.
    #
    # **Note:**
    #
    # Provided for backward compatibility. Applications that are created
    # with the current API version have an application-level service
    # execution role rather than a resource-level role.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, represents an update
  # to the InputLambdaProcessor that is used to preprocess the records in
  # the stream.
  class InputLambdaProcessorUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the new Amazon Lambda function that
    # is used to preprocess the records in the stream.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: Amazon
    # Lambda](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn_update : ::String, "ResourceARNUpdate", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes the number
  # of in-application streams to create for a given streaming source.
  class InputParallelism
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of in-application streams to create.
    member count : ::Int32, "Count"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, provides updates to
  # the parallelism count.
  class InputParallelismUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of in-application streams to create for the specified
    # streaming source.
    member count_update : ::Int32, "CountUpdate", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes a
  # processor that is used to preprocess the records in the stream before
  # being processed by your application code. Currently, the only input
  # processor available is [Amazon
  # Lambda](https://docs.aws.amazon.com/lambda/).
  class InputProcessingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The InputLambdaProcessor that is used to preprocess the records in the
    # stream before being processed by your application code.
    member input_lambda_processor : AWS::KinesisAnalyticsV2::InputLambdaProcessor, "InputLambdaProcessor", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, provides the
  # configuration information about an input processor. Currently, the only
  # input processor available is [Amazon
  # Lambda](https://docs.aws.amazon.com/lambda/).
  class InputProcessingConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides configuration information about the associated
    # InputLambdaProcessorDescription
    member input_lambda_processor_description : AWS::KinesisAnalyticsV2::InputLambdaProcessorDescription, "InputLambdaProcessorDescription"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes updates to
  # an InputProcessingConfiguration.
  class InputProcessingConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides update information for an InputLambdaProcessor.
    member input_lambda_processor_update : AWS::KinesisAnalyticsV2::InputLambdaProcessorUpdate, "InputLambdaProcessorUpdate", required: true

    define_shape_methods
  end

  # Describes updates for an SQL-based Kinesis Data Analytics application's
  # input schema.
  class InputSchemaUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the format of the records on the streaming source.
    member record_format_update : AWS::KinesisAnalyticsV2::RecordFormat, "RecordFormatUpdate"

    # Specifies the encoding of the records in the streaming source; for
    # example, UTF-8.
    member record_encoding_update : ::String, "RecordEncodingUpdate"

    # A list of `RecordColumn` objects. Each object describes the mapping of
    # the streaming source element to the corresponding column in the
    # in-application stream.
    member record_column_updates : ::Array(AWS::KinesisAnalyticsV2::RecordColumn), "RecordColumnUpdates"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::InputStartingPosition, InputStartingPosition,
    {Now, "NOW", ""},
    {TrimHorizon, "TRIM_HORIZON", ""},
    {LastStoppedPoint, "LAST_STOPPED_POINT", ""},
  )

  # Describes the point at which the application reads from the streaming
  # source.
  class InputStartingPositionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The starting position on the stream.
    #
    # - `NOW` - Start reading just after the most recent record in the
    #   stream, and start at the request timestamp that the customer issued.
    # - `TRIM_HORIZON` - Start reading at the last untrimmed record in the
    #   stream, which is the oldest record available in the stream. This
    #   option is not available for an Amazon Kinesis Data Firehose delivery
    #   stream.
    # - `LAST_STOPPED_POINT` - Resume reading from where the application
    #   last stopped reading.
    member input_starting_position : (AWS::KinesisAnalyticsV2::InputStartingPosition | ::String), "InputStartingPosition", converter: AWS::KinesisAnalyticsV2::Converters::InputStartingPosition

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes updates to
  # a specific input configuration (identified by the `InputId` of an
  # application).
  class InputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input ID of the application input to be updated.
    member input_id : ::String, "InputId", required: true

    # The name prefix for in-application streams that Kinesis Data Analytics
    # creates for the specific streaming source.
    member name_prefix_update : ::String, "NamePrefixUpdate"

    # Describes updates to an InputProcessingConfiguration.
    member input_processing_configuration_update : AWS::KinesisAnalyticsV2::InputProcessingConfigurationUpdate, "InputProcessingConfigurationUpdate"

    # If a Kinesis data stream is the streaming source to be updated,
    # provides an updated stream Amazon Resource Name (ARN).
    member kinesis_streams_input_update : AWS::KinesisAnalyticsV2::KinesisStreamsInputUpdate, "KinesisStreamsInputUpdate"

    # If a Kinesis Data Firehose delivery stream is the streaming source to
    # be updated, provides an updated stream ARN.
    member kinesis_firehose_input_update : AWS::KinesisAnalyticsV2::KinesisFirehoseInputUpdate, "KinesisFirehoseInputUpdate"

    # Describes the data format on the streaming source, and how record
    # elements on the streaming source map to columns of the in-application
    # stream that is created.
    member input_schema_update : AWS::KinesisAnalyticsV2::InputSchemaUpdate, "InputSchemaUpdate"

    # Describes the parallelism updates (the number of in-application
    # streams Kinesis Data Analytics creates for the specific streaming
    # source).
    member input_parallelism_update : AWS::KinesisAnalyticsV2::InputParallelismUpdate, "InputParallelismUpdate"

    define_shape_methods
  end

  struct InvalidApplicationConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The user-provided application configuration is not valid.
  class InvalidApplicationConfigurationException < ServiceError
    json_error InvalidApplicationConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified input parameter value is not valid.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request JSON is not valid for the operation.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  # For a SQL-based Kinesis Data Analytics application, provides additional
  # mapping information when JSON is the record format on the streaming
  # source.
  class JSONMappingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the top-level parent that contains the records.
    member record_row_path : ::String, "RecordRowPath", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::KeyType, KeyType,
    {AwsOwnedKey, "AWS_OWNED_KEY", ""},
    {CustomerManagedKey, "CUSTOMER_MANAGED_KEY", ""},
  )

  # For a SQL-based Kinesis Data Analytics application, identifies a Kinesis
  # Data Firehose delivery stream as the streaming source. You provide the
  # delivery stream's Amazon Resource Name (ARN).
  class KinesisFirehoseInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the delivery stream.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  # Describes the Amazon Kinesis Data Firehose delivery stream that is
  # configured as the streaming source in the application input
  # configuration.
  class KinesisFirehoseInputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the delivery stream.
    member resource_arn : ::String, "ResourceARN", required: true

    # The ARN of the IAM role that Kinesis Data Analytics assumes to access
    # the stream.
    #
    # **Note:**
    #
    # Provided for backward compatibility. Applications that are created
    # with the current API version have an application-level service
    # execution role rather than a resource-level role.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, when updating
  # application input configuration, provides information about a Kinesis
  # Data Firehose delivery stream as the streaming source.
  class KinesisFirehoseInputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the input delivery stream to read.
    member resource_arn_update : ::String, "ResourceARNUpdate", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, when configuring
  # application output, identifies a Kinesis Data Firehose delivery stream
  # as the destination. You provide the stream Amazon Resource Name (ARN) of
  # the delivery stream.
  class KinesisFirehoseOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the destination delivery stream to write to.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application's output, describes
  # the Kinesis Data Firehose delivery stream that is configured as its
  # destination.
  class KinesisFirehoseOutputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the delivery stream.
    member resource_arn : ::String, "ResourceARN", required: true

    # The ARN of the IAM role that Kinesis Data Analytics can assume to
    # access the stream.
    #
    # **Note:**
    #
    # Provided for backward compatibility. Applications that are created
    # with the current API version have an application-level service
    # execution role rather than a resource-level role.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, when updating an
  # output configuration using the UpdateApplication operation, provides
  # information about a Kinesis Data Firehose delivery stream that is
  # configured as the destination.
  class KinesisFirehoseOutputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the delivery stream to write to.
    member resource_arn_update : ::String, "ResourceARNUpdate", required: true

    define_shape_methods
  end

  # Identifies a Kinesis data stream as the streaming source. You provide
  # the stream's Amazon Resource Name (ARN).
  class KinesisStreamsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the input Kinesis data stream to read.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes the
  # Kinesis data stream that is configured as the streaming source in the
  # application input configuration.
  class KinesisStreamsInputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Kinesis data stream.
    member resource_arn : ::String, "ResourceARN", required: true

    # The ARN of the IAM role that Kinesis Data Analytics can assume to
    # access the stream.
    #
    # **Note:**
    #
    # Provided for backward compatibility. Applications that are created
    # with the current API version have an application-level service
    # execution role rather than a resource-level role.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # When you update the input configuration for a SQL-based Kinesis Data
  # Analytics application, provides information about a Kinesis stream as
  # the streaming source.
  class KinesisStreamsInputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the input Kinesis data stream to
    # read.
    member resource_arn_update : ::String, "ResourceARNUpdate", required: true

    define_shape_methods
  end

  # When you configure a SQL-based Kinesis Data Analytics application's
  # output, identifies a Kinesis data stream as the destination. You provide
  # the stream Amazon Resource Name (ARN).
  class KinesisStreamsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the destination Kinesis data stream to write to.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  # For an SQL-based Kinesis Data Analytics application's output, describes
  # the Kinesis data stream that is configured as its destination.
  class KinesisStreamsOutputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Kinesis data stream.
    member resource_arn : ::String, "ResourceARN", required: true

    # The ARN of the IAM role that Kinesis Data Analytics can assume to
    # access the stream.
    #
    # **Note:**
    #
    # Provided for backward compatibility. Applications that are created
    # with the current API version have an application-level service
    # execution role rather than a resource-level role.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # When you update a SQL-based Kinesis Data Analytics application's output
  # configuration using the UpdateApplication operation, provides
  # information about a Kinesis data stream that is configured as the
  # destination.
  class KinesisStreamsOutputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Kinesis data stream where you
    # want to write the output.
    member resource_arn_update : ::String, "ResourceARNUpdate", required: true

    define_shape_methods
  end

  # When you configure a SQL-based Kinesis Data Analytics application's
  # output, identifies an Amazon Lambda function as the destination. You
  # provide the function Amazon Resource Name (ARN) of the Lambda function.
  class LambdaOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination Lambda function to
    # write to.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: Amazon
    # Lambda](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application's output, describes
  # the Amazon Lambda function that is configured as its destination.
  class LambdaOutputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination Lambda function.
    member resource_arn : ::String, "ResourceARN", required: true

    # The ARN of the IAM role that Kinesis Data Analytics can assume to
    # write to the destination function.
    #
    # **Note:**
    #
    # Provided for backward compatibility. Applications that are created
    # with the current API version have an application-level service
    # execution role rather than a resource-level role.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # When you update an SQL-based Kinesis Data Analytics application's output
  # configuration using the UpdateApplication operation, provides
  # information about an Amazon Lambda function that is configured as the
  # destination.
  class LambdaOutputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination Amazon Lambda
    # function.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: Amazon
    # Lambda](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn_update : ::String, "ResourceARNUpdate", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of allowed resources has been exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # A request for a list of operations performed on an application.
  class ListApplicationOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member application_name : ::String, "ApplicationName", required: true

    member limit : ::Int32, "Limit"

    member next_token : ::String, "NextToken"

    member operation : ::String, "Operation"

    member operation_status : (AWS::KinesisAnalyticsV2::OperationStatus | ::String), "OperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::OperationStatus

    define_shape_methods
  end

  # A response that returns a list of operations for an application.
  class ListApplicationOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member application_operation_info_list : ::Array(AWS::KinesisAnalyticsV2::ApplicationOperationInfo), "ApplicationOperationInfoList"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # The maximum number of application snapshots to list.
    member limit : ::Int32, "Limit"

    # Use this parameter if you receive a `NextToken` response in a previous
    # request that indicates that there is more output available. Set it to
    # the value of the previous call's `NextToken` response to indicate
    # where the output should continue from.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of objects containing information about the application
    # snapshots.
    member snapshot_summaries : ::Array(AWS::KinesisAnalyticsV2::SnapshotDetails), "SnapshotSummaries"

    # The token for the next set of results, or `null` if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application for which you want to list all versions.
    member application_name : ::String, "ApplicationName", required: true

    # The maximum number of versions to list in this invocation of the
    # operation.
    member limit : ::Int32, "Limit"

    # If a previous invocation of this operation returned a pagination
    # token, pass it into this value to retrieve the next set of results.
    # For more information about pagination, see [Using the Amazon Command
    # Line Interface's Pagination
    # Options](https://docs.aws.amazon.com/cli/latest/userguide/pagination.html).
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the application versions and the associated configuration
    # summaries. The list includes application versions that were rolled
    # back.
    #
    # To get the complete description of a specific application version,
    # invoke the DescribeApplicationVersion operation.
    member application_version_summaries : ::Array(AWS::KinesisAnalyticsV2::ApplicationVersionSummary), "ApplicationVersionSummaries"

    # The pagination token for the next set of results, or `null` if there
    # are no additional results. To retrieve the next set of items, pass
    # this token into a subsequent invocation of this operation. For more
    # information about pagination, see [Using the Amazon Command Line
    # Interface's Pagination
    # Options](https://docs.aws.amazon.com/cli/latest/userguide/pagination.html).
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of applications to list.
    member limit : ::Int32, "Limit"

    # If a previous command returned a pagination token, pass it into this
    # value to retrieve the next set of results. For more information about
    # pagination, see [Using the Amazon Command Line Interface's Pagination
    # Options](https://docs.aws.amazon.com/cli/latest/userguide/pagination.html).
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `ApplicationSummary` objects.
    member application_summaries : ::Array(AWS::KinesisAnalyticsV2::ApplicationSummary), "ApplicationSummaries", required: true

    # The pagination token for the next set of results, or `null` if there
    # are no additional results. Pass this token into a subsequent command
    # to retrieve the next set of items For more information about
    # pagination, see [Using the Amazon Command Line Interface's Pagination
    # Options](https://docs.aws.amazon.com/cli/latest/userguide/pagination.html).
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSnapshotOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enhanced snapshot.
    member snapshot_name : ::String, "SnapshotName", required: true

    # Use this parameter to list only the operations of the specified type.
    member snapshot_operation : (AWS::KinesisAnalyticsV2::SnapshotOperation | ::String), "SnapshotOperation", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperation

    # Use this parameter to list only the operations with the specified
    # status.
    member snapshot_operation_status : (AWS::KinesisAnalyticsV2::SnapshotOperationStatus | ::String), "SnapshotOperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperationStatus

    # The maximum number of snapshot operations to list.
    member limit : ::Int32, "Limit"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSnapshotOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `SnapshotOperationInfo` objects.
    member snapshot_operation_info_list : ::Array(AWS::KinesisAnalyticsV2::SnapshotOperationInfo), "SnapshotOperationInfoList", required: true

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member source_application_name : ::String, "SourceApplicationName"

    # Use this parameter to list only the snapshots with the specified
    # initiator.
    member snapshot_initiator : (AWS::KinesisAnalyticsV2::SnapshotInitiator | ::String), "SnapshotInitiator", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotInitiator

    # Use this parameter to list only the snapshots that were created by the
    # specified operation.
    member snapshot_initiator_operation : (AWS::KinesisAnalyticsV2::SnapshotInitiatorOperation | ::String), "SnapshotInitiatorOperation", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotInitiatorOperation

    # Use this parameter to list only the snapshots with the specified
    # status.
    member snapshot_status : (AWS::KinesisAnalyticsV2::SnapshotStatus | ::String), "SnapshotStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotStatus

    # The maximum number of snapshots to list.
    member limit : ::Int32, "Limit"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `SnapshotInfo` objects.
    member snapshot_info_list : ::Array(AWS::KinesisAnalyticsV2::SnapshotInfo), "SnapshotInfoList", required: true

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application for which to retrieve tags.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value tags assigned to the application.
    member tags : ::Array(AWS::KinesisAnalyticsV2::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::LogLevel, LogLevel,
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
    {Error, "ERROR", ""},
    {Debug, "DEBUG", ""},
  )

  # When you configure a SQL-based Kinesis Data Analytics application's
  # input at the time of creating or updating an application, provides
  # additional mapping information specific to the record format (such as
  # JSON, CSV, or record fields delimited by some delimiter) on the
  # streaming source.
  class MappingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides additional mapping information when JSON is the record format
    # on the streaming source.
    member json_mapping_parameters : AWS::KinesisAnalyticsV2::JSONMappingParameters, "JSONMappingParameters"

    # Provides additional mapping information when the record format uses
    # delimiters (for example, CSV).
    member csv_mapping_parameters : AWS::KinesisAnalyticsV2::CSVMappingParameters, "CSVMappingParameters"

    define_shape_methods
  end

  # The information required to specify a Maven reference. You can use Maven
  # references to specify dependency JAR files.
  class MavenReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The group ID of the Maven reference.
    member group_id : ::String, "GroupId", required: true

    # **Required.**
    # The artifact ID of the Maven reference.
    member artifact_id : ::String, "ArtifactId", required: true

    # **Required.**
    # The version of the Maven reference.
    member version : ::String, "Version", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::MetricsLevel, MetricsLevel,
    {Application, "APPLICATION", ""},
    {Task, "TASK", ""},
    {Operator, "OPERATOR", ""},
    {Parallelism, "PARALLELISM", ""},
  )

  # Describes configuration parameters for Amazon CloudWatch logging for an
  # application. For more information about CloudWatch logging, see
  # [Monitoring](https://docs.aws.amazon.com/kinesisanalytics/latest/java/monitoring-overview.html).
  class MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether to use the default CloudWatch logging configuration
    # for an application. You must set this property to `CUSTOM` in order to
    # set the `LogLevel` or `MetricsLevel` parameters.
    member configuration_type : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationType", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType, required: true

    # Describes the granularity of the CloudWatch Logs for an application.
    # The `Parallelism` level is not recommended for applications with a
    # Parallelism over 64 due to excessive costs.
    member metrics_level : (AWS::KinesisAnalyticsV2::MetricsLevel | ::String), "MetricsLevel", converter: AWS::KinesisAnalyticsV2::Converters::MetricsLevel

    # Describes the verbosity of the CloudWatch Logs for an application.
    member log_level : (AWS::KinesisAnalyticsV2::LogLevel | ::String), "LogLevel", converter: AWS::KinesisAnalyticsV2::Converters::LogLevel

    define_shape_methods
  end

  # Describes configuration parameters for CloudWatch logging for an
  # application.
  class MonitoringConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes whether to use the default CloudWatch logging configuration
    # for an application.
    member configuration_type : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationType", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType

    # Describes the granularity of the CloudWatch Logs for an application.
    member metrics_level : (AWS::KinesisAnalyticsV2::MetricsLevel | ::String), "MetricsLevel", converter: AWS::KinesisAnalyticsV2::Converters::MetricsLevel

    # Describes the verbosity of the CloudWatch Logs for an application.
    member log_level : (AWS::KinesisAnalyticsV2::LogLevel | ::String), "LogLevel", converter: AWS::KinesisAnalyticsV2::Converters::LogLevel

    define_shape_methods
  end

  # Describes updates to configuration parameters for Amazon CloudWatch
  # logging for an application.
  class MonitoringConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes updates to whether to use the default CloudWatch logging
    # configuration for an application. You must set this property to
    # `CUSTOM` in order to set the `LogLevel` or `MetricsLevel` parameters.
    member configuration_type_update : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationTypeUpdate", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType

    # Describes updates to the granularity of the CloudWatch Logs for an
    # application. The `Parallelism` level is not recommended for
    # applications with a Parallelism over 64 due to excessive costs.
    member metrics_level_update : (AWS::KinesisAnalyticsV2::MetricsLevel | ::String), "MetricsLevelUpdate", converter: AWS::KinesisAnalyticsV2::Converters::MetricsLevel

    # Describes updates to the verbosity of the CloudWatch Logs for an
    # application.
    member log_level_update : (AWS::KinesisAnalyticsV2::LogLevel | ::String), "LogLevelUpdate", converter: AWS::KinesisAnalyticsV2::Converters::LogLevel

    define_shape_methods
  end

  # Provides a description of the operation failure.
  class OperationFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rollback operation ID of the system-rollback operation that
    # executed due to failure in the current operation.
    member rollback_operation_id : ::String, "RollbackOperationId"

    member error_info : AWS::KinesisAnalyticsV2::ErrorInfo, "ErrorInfo"

    define_shape_methods
  end

  # The status of the operation.
  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::OperationStatus, OperationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Cancelled, "CANCELLED", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
  )

  # Describes a SQL-based Kinesis Data Analytics application's output
  # configuration, in which you identify an in-application stream and a
  # destination where you want the in-application stream data to be written.
  # The destination can be a Kinesis data stream or a Kinesis Data Firehose
  # delivery stream.
  class Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the in-application stream.
    member name : ::String, "Name", required: true

    # **Required.**
    # Describes the data format when records are written to the destination.
    member destination_schema : AWS::KinesisAnalyticsV2::DestinationSchema, "DestinationSchema", required: true

    # Identifies a Kinesis data stream as the destination.
    member kinesis_streams_output : AWS::KinesisAnalyticsV2::KinesisStreamsOutput, "KinesisStreamsOutput"

    # Identifies a Kinesis Data Firehose delivery stream as the destination.
    member kinesis_firehose_output : AWS::KinesisAnalyticsV2::KinesisFirehoseOutput, "KinesisFirehoseOutput"

    # Identifies an Amazon Lambda function as the destination.
    member lambda_output : AWS::KinesisAnalyticsV2::LambdaOutput, "LambdaOutput"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes the
  # application output configuration, which includes the in-application
  # stream name and the destination where the stream data is written. The
  # destination can be a Kinesis data stream or a Kinesis Data Firehose
  # delivery stream.
  class OutputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the output configuration.
    member output_id : ::String, "OutputId"

    # The name of the in-application stream that is configured as output.
    member name : ::String, "Name"

    # Describes the Kinesis data stream that is configured as the
    # destination where output is written.
    member kinesis_streams_output_description : AWS::KinesisAnalyticsV2::KinesisStreamsOutputDescription, "KinesisStreamsOutputDescription"

    # Describes the Kinesis Data Firehose delivery stream that is configured
    # as the destination where output is written.
    member kinesis_firehose_output_description : AWS::KinesisAnalyticsV2::KinesisFirehoseOutputDescription, "KinesisFirehoseOutputDescription"

    # Describes the Lambda function that is configured as the destination
    # where output is written.
    member lambda_output_description : AWS::KinesisAnalyticsV2::LambdaOutputDescription, "LambdaOutputDescription"

    # The data format used for writing data to the destination.
    member destination_schema : AWS::KinesisAnalyticsV2::DestinationSchema, "DestinationSchema"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes updates to
  # the output configuration identified by the `OutputId`.
  class OutputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifies the specific output configuration that you want to update.
    member output_id : ::String, "OutputId", required: true

    # If you want to specify a different in-application stream for this
    # output configuration, use this field to specify the new in-application
    # stream name.
    member name_update : ::String, "NameUpdate"

    # Describes a Kinesis data stream as the destination for the output.
    member kinesis_streams_output_update : AWS::KinesisAnalyticsV2::KinesisStreamsOutputUpdate, "KinesisStreamsOutputUpdate"

    # Describes a Kinesis Data Firehose delivery stream as the destination
    # for the output.
    member kinesis_firehose_output_update : AWS::KinesisAnalyticsV2::KinesisFirehoseOutputUpdate, "KinesisFirehoseOutputUpdate"

    # Describes an Amazon Lambda function as the destination for the output.
    member lambda_output_update : AWS::KinesisAnalyticsV2::LambdaOutputUpdate, "LambdaOutputUpdate"

    # Describes the data format when records are written to the destination.
    member destination_schema_update : AWS::KinesisAnalyticsV2::DestinationSchema, "DestinationSchemaUpdate"

    define_shape_methods
  end

  # Describes parameters for how a Managed Service for Apache Flink
  # application executes multiple tasks simultaneously. For more information
  # about parallelism, see [Parallel
  # Execution](https://nightlies.apache.org/flink/flink-docs-release-2.3/dev/parallel.html)
  # in the [Apache Flink
  # Documentation](https://nightlies.apache.org/flink/flink-docs-release-2.3/).
  class ParallelismConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether the application uses the default parallelism for the
    # Managed Service for Apache Flink service. You must set this property
    # to `CUSTOM` in order to change your application's
    # `AutoScalingEnabled`, `Parallelism`, or `ParallelismPerKPU`
    # properties.
    member configuration_type : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationType", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType, required: true

    # Describes the initial number of parallel tasks that a Managed Service
    # for Apache Flink application can perform. If `AutoScalingEnabled` is
    # set to True, Managed Service for Apache Flink increases the
    # `CurrentParallelism` value in response to application load. The
    # service can increase the `CurrentParallelism` value up to the maximum
    # parallelism, which is `ParalellismPerKPU` times the maximum KPUs for
    # the application. The maximum KPUs for an application is 64 by default,
    # and can be increased by requesting a limit increase. If application
    # load is reduced, the service can reduce the `CurrentParallelism` value
    # down to the `Parallelism` setting.
    member parallelism : ::Int32, "Parallelism"

    # Describes the number of parallel tasks that a Managed Service for
    # Apache Flink application can perform per Kinesis Processing Unit (KPU)
    # used by the application. For more information about KPUs, see [Amazon
    # Managed Service for Apache Flink
    # Pricing](http://aws.amazon.com/kinesis/data-analytics/pricing/).
    member parallelism_per_kpu : ::Int32, "ParallelismPerKPU"

    # Describes whether the Managed Service for Apache Flink service can
    # increase the parallelism of the application in response to increased
    # throughput.
    member auto_scaling_enabled : ::Bool, "AutoScalingEnabled"

    define_shape_methods
  end

  # Describes parameters for how a Managed Service for Apache Flink
  # application executes multiple tasks simultaneously.
  class ParallelismConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes whether the application uses the default parallelism for the
    # Managed Service for Apache Flink service.
    member configuration_type : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationType", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType

    # Describes the initial number of parallel tasks that a Managed Service
    # for Apache Flink application can perform. If `AutoScalingEnabled` is
    # set to True, then Managed Service for Apache Flink can increase the
    # `CurrentParallelism` value in response to application load. The
    # service can increase `CurrentParallelism` up to the maximum
    # parallelism, which is `ParalellismPerKPU` times the maximum KPUs for
    # the application. The maximum KPUs for an application is 64 by default,
    # and can be increased by requesting a limit increase. If application
    # load is reduced, the service can reduce the `CurrentParallelism` value
    # down to the `Parallelism` setting.
    member parallelism : ::Int32, "Parallelism"

    # Describes the number of parallel tasks that a Managed Service for
    # Apache Flink application can perform per Kinesis Processing Unit (KPU)
    # used by the application.
    member parallelism_per_kpu : ::Int32, "ParallelismPerKPU"

    # Describes the current number of parallel tasks that a Managed Service
    # for Apache Flink application can perform. If `AutoScalingEnabled` is
    # set to True, Managed Service for Apache Flink can increase this value
    # in response to application load. The service can increase this value
    # up to the maximum parallelism, which is `ParalellismPerKPU` times the
    # maximum KPUs for the application. The maximum KPUs for an application
    # is 32 by default, and can be increased by requesting a limit increase.
    # If application load is reduced, the service can reduce the
    # `CurrentParallelism` value down to the `Parallelism` setting.
    member current_parallelism : ::Int32, "CurrentParallelism"

    # Describes whether the Managed Service for Apache Flink service can
    # increase the parallelism of the application in response to increased
    # throughput.
    member auto_scaling_enabled : ::Bool, "AutoScalingEnabled"

    define_shape_methods
  end

  # Describes updates to parameters for how an application executes multiple
  # tasks simultaneously.
  class ParallelismConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes updates to whether the application uses the default
    # parallelism for the Managed Service for Apache Flink service, or if a
    # custom parallelism is used. You must set this property to `CUSTOM` in
    # order to change your application's `AutoScalingEnabled`,
    # `Parallelism`, or `ParallelismPerKPU` properties.
    member configuration_type_update : (AWS::KinesisAnalyticsV2::ConfigurationType | ::String), "ConfigurationTypeUpdate", converter: AWS::KinesisAnalyticsV2::Converters::ConfigurationType

    # Describes updates to the initial number of parallel tasks an
    # application can perform. If `AutoScalingEnabled` is set to True, then
    # Managed Service for Apache Flink can increase the `CurrentParallelism`
    # value in response to application load. The service can increase
    # `CurrentParallelism` up to the maximum parallelism, which is
    # `ParalellismPerKPU` times the maximum KPUs for the application. The
    # maximum KPUs for an application is 32 by default, and can be increased
    # by requesting a limit increase. If application load is reduced, the
    # service will reduce `CurrentParallelism` down to the `Parallelism`
    # setting.
    member parallelism_update : ::Int32, "ParallelismUpdate"

    # Describes updates to the number of parallel tasks an application can
    # perform per Kinesis Processing Unit (KPU) used by the application.
    member parallelism_per_kpu_update : ::Int32, "ParallelismPerKPUUpdate"

    # Describes updates to whether the Managed Service for Apache Flink
    # service can increase the parallelism of a Managed Service for Apache
    # Flink application in response to increased throughput.
    member auto_scaling_enabled_update : ::Bool, "AutoScalingEnabledUpdate"

    define_shape_methods
  end

  # Property key-value pairs passed into an application.
  class PropertyGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the key of an application execution property key-value pair.
    member property_group_id : ::String, "PropertyGroupId", required: true

    # **Required.**
    # Describes the value of an application execution property key-value
    # pair.
    member property_map : ::Hash(::String, ::String), "PropertyMap", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes the
  # mapping of each data element in the streaming source to the
  # corresponding column in the in-application stream.
  #
  # Also used to describe the format of the reference data source.
  class RecordColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the column that is created in the in-application input
    # stream or reference table.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of column created in the in-application input stream or
    # reference table.
    member sql_type : ::String, "SqlType", required: true

    # A reference to the data element in the streaming input or the
    # reference data source.
    member mapping : ::String, "Mapping"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes the record
  # format and relevant mapping information that should be applied to
  # schematize the records on the stream.
  class RecordFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of record format.
    member record_format_type : (AWS::KinesisAnalyticsV2::RecordFormatType | ::String), "RecordFormatType", converter: AWS::KinesisAnalyticsV2::Converters::RecordFormatType, required: true

    # When you configure application input at the time of creating or
    # updating an application, provides additional mapping information
    # specific to the record format (such as JSON, CSV, or record fields
    # delimited by some delimiter) on the streaming source.
    member mapping_parameters : AWS::KinesisAnalyticsV2::MappingParameters, "MappingParameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::RecordFormatType, RecordFormatType,
    {Json, "JSON", ""},
    {Csv, "CSV", ""},
  )

  # For a SQL-based Kinesis Data Analytics application, describes the
  # reference data source by providing the source information (Amazon S3
  # bucket name and object key name), the resulting in-application table
  # name that is created, and the necessary schema to map the data elements
  # in the Amazon S3 object to the in-application table.
  class ReferenceDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the in-application table to create.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns created in the
    # in-application stream.
    member reference_schema : AWS::KinesisAnalyticsV2::SourceSchema, "ReferenceSchema", required: true

    # Identifies the S3 bucket and object that contains the reference data.
    #
    # A SQL-based Kinesis Data Analytics application loads reference data
    # only once. If the data changes, you call the UpdateApplication
    # operation to trigger reloading of data into your application.
    member s3_reference_data_source : AWS::KinesisAnalyticsV2::S3ReferenceDataSource, "S3ReferenceDataSource"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes the
  # reference data source configured for an application.
  class ReferenceDataSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the reference data source. This is the ID that Kinesis Data
    # Analytics assigns when you add the reference data source to your
    # application using the CreateApplication or UpdateApplication
    # operation.
    member reference_id : ::String, "ReferenceId", required: true

    # **Required.**
    # The in-application table name created by the specific reference data
    # source configuration.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # Provides the Amazon S3 bucket name, the object key name that contains
    # the reference data.
    member s3_reference_data_source_description : AWS::KinesisAnalyticsV2::S3ReferenceDataSourceDescription, "S3ReferenceDataSourceDescription", required: true

    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns created in the
    # in-application stream.
    member reference_schema : AWS::KinesisAnalyticsV2::SourceSchema, "ReferenceSchema"

    define_shape_methods
  end

  # When you update a reference data source configuration for a SQL-based
  # Kinesis Data Analytics application, this object provides all the updated
  # values (such as the source bucket name and object key name), the
  # in-application table name that is created, and updated mapping
  # information that maps the data in the Amazon S3 object to the
  # in-application reference table that is created.
  class ReferenceDataSourceUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the reference data source that is being updated. You can use
    # the DescribeApplication operation to get this value.
    member reference_id : ::String, "ReferenceId", required: true

    # The in-application table name that is created by this update.
    member table_name_update : ::String, "TableNameUpdate"

    # Describes the S3 bucket name, object key name, and IAM role that
    # Kinesis Data Analytics can assume to read the Amazon S3 object on your
    # behalf and populate the in-application reference table.
    member s3_reference_data_source_update : AWS::KinesisAnalyticsV2::S3ReferenceDataSourceUpdate, "S3ReferenceDataSourceUpdate"

    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns created in the
    # in-application stream.
    member reference_schema_update : AWS::KinesisAnalyticsV2::SourceSchema, "ReferenceSchemaUpdate"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The application or snapshot is not available for this operation.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified application, snapshot, or snapshot operation can't be
  # found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceProvisionedThroughputExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Discovery failed to get a record from the streaming source because of
  # the Kinesis Streams `ProvisionedThroughputExceededException`. For more
  # information, see
  # [GetRecords](http://docs.aws.amazon.com/kinesis/latest/APIReference/API_GetRecords.html)
  # in the Amazon Kinesis Streams API Reference.
  class ResourceProvisionedThroughputExceededException < ServiceError
    json_error ResourceProvisionedThroughputExceededExceptionPayload, message: message, message_key: "Message"
  end

  class RollbackApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The current application version ID. You can retrieve the application
    # version ID using DescribeApplication.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    define_shape_methods
  end

  class RollbackApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member application_detail : AWS::KinesisAnalyticsV2::ApplicationDetail, "ApplicationDetail", required: true

    # The operation ID that can be used to track the request.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # Describes the starting parameters for an Managed Service for Apache
  # Flink application.
  class RunConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the starting parameters for a Managed Service for Apache
    # Flink application.
    member flink_run_configuration : AWS::KinesisAnalyticsV2::FlinkRunConfiguration, "FlinkRunConfiguration"

    # Describes the starting parameters for a SQL-based Kinesis Data
    # Analytics application application.
    member sql_run_configurations : ::Array(AWS::KinesisAnalyticsV2::SqlRunConfiguration), "SqlRunConfigurations"

    # Describes the restore behavior of a restarting application.
    member application_restore_configuration : AWS::KinesisAnalyticsV2::ApplicationRestoreConfiguration, "ApplicationRestoreConfiguration"

    define_shape_methods
  end

  # Describes the starting properties for a Managed Service for Apache Flink
  # application.
  class RunConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the restore behavior of a restarting application.
    member application_restore_configuration_description : AWS::KinesisAnalyticsV2::ApplicationRestoreConfiguration, "ApplicationRestoreConfigurationDescription"

    member flink_run_configuration_description : AWS::KinesisAnalyticsV2::FlinkRunConfiguration, "FlinkRunConfigurationDescription"

    define_shape_methods
  end

  # Describes the updates to the starting parameters for a Managed Service
  # for Apache Flink application.
  class RunConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the starting parameters for a Managed Service for Apache
    # Flink application.
    member flink_run_configuration : AWS::KinesisAnalyticsV2::FlinkRunConfiguration, "FlinkRunConfiguration"

    # Describes updates to the restore behavior of a restarting application.
    member application_restore_configuration : AWS::KinesisAnalyticsV2::ApplicationRestoreConfiguration, "ApplicationRestoreConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::RuntimeEnvironment, RuntimeEnvironment,
    {Sql10, "SQL-1_0", ""},
    {Flink16, "FLINK-1_6", ""},
    {Flink18, "FLINK-1_8", ""},
    {ZeppelinFlink10, "ZEPPELIN-FLINK-1_0", ""},
    {Flink111, "FLINK-1_11", ""},
    {Flink113, "FLINK-1_13", ""},
    {ZeppelinFlink20, "ZEPPELIN-FLINK-2_0", ""},
    {Flink115, "FLINK-1_15", ""},
    {ZeppelinFlink30, "ZEPPELIN-FLINK-3_0", ""},
    {Flink118, "FLINK-1_18", ""},
    {Flink119, "FLINK-1_19", ""},
    {Flink120, "FLINK-1_20", ""},
    {Flink22, "FLINK-2_2", ""},
    {Flink23, "FLINK-2_3", ""},
  )

  # Describes the location of an application's code stored in an S3 bucket.
  class S3ApplicationCodeLocationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the S3 bucket containing the
    # application code.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The file key for the object containing the application code.
    member file_key : ::String, "FileKey", required: true

    # The version of the object containing the application code.
    member object_version : ::String, "ObjectVersion"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, provides a
  # description of an Amazon S3 data source, including the Amazon Resource
  # Name (ARN) of the S3 bucket and the name of the Amazon S3 object that
  # contains the data.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the S3 bucket that contains the data.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The name of the object that contains the data.
    member file_key : ::String, "FileKey", required: true

    define_shape_methods
  end

  # The S3 bucket that holds the application information.
  class S3ContentBaseLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # The base path for the S3 bucket.
    member base_path : ::String, "BasePath"

    define_shape_methods
  end

  # The description of the S3 base location that holds the application.
  class S3ContentBaseLocationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # The base path for the S3 bucket.
    member base_path : ::String, "BasePath"

    define_shape_methods
  end

  # The information required to update the S3 base location that holds the
  # application.
  class S3ContentBaseLocationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn_update : ::String, "BucketARNUpdate"

    # The updated S3 bucket path.
    member base_path_update : ::String, "BasePathUpdate"

    define_shape_methods
  end

  # For a Managed Service for Apache Flink application provides a
  # description of an Amazon S3 object, including the Amazon Resource Name
  # (ARN) of the S3 bucket, the name of the Amazon S3 object that contains
  # the data, and the version number of the Amazon S3 object that contains
  # the data.
  class S3ContentLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the S3 bucket containing the
    # application code.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The file key for the object containing the application code.
    member file_key : ::String, "FileKey", required: true

    # The version of the object containing the application code.
    member object_version : ::String, "ObjectVersion"

    define_shape_methods
  end

  # Describes an update for the Amazon S3 code content location for an
  # application.
  class S3ContentLocationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new Amazon Resource Name (ARN) for the S3 bucket containing the
    # application code.
    member bucket_arn_update : ::String, "BucketARNUpdate"

    # The new file key for the object containing the application code.
    member file_key_update : ::String, "FileKeyUpdate"

    # The new version of the object containing the application code.
    member object_version_update : ::String, "ObjectVersionUpdate"

    define_shape_methods
  end

  # Specifies an Amazon S3 bucket and key prefix.
  class S3PrefixLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon S3 bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The key prefix in the Amazon S3 bucket.
    member key_prefix : ::String, "KeyPrefix", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, identifies the
  # Amazon S3 bucket and object that contains the reference data.
  #
  # A SQL-based Kinesis Data Analytics application loads reference data only
  # once. If the data changes, you call the UpdateApplication operation to
  # trigger reloading of data into your application.
  class S3ReferenceDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn : ::String, "BucketARN"

    # The object key name containing the reference data.
    member file_key : ::String, "FileKey"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, provides the bucket
  # name and object key name that stores the reference data.
  class S3ReferenceDataSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # Amazon S3 object key name.
    member file_key : ::String, "FileKey", required: true

    # The ARN of the IAM role that Kinesis Data Analytics can assume to read
    # the Amazon S3 object on your behalf to populate the in-application
    # reference table.
    #
    # **Note:**
    #
    # Provided for backward compatibility. Applications that are created
    # with the current API version have an application-level service
    # execution role rather than a resource-level role.
    member reference_role_arn : ::String, "ReferenceRoleARN"

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes the Amazon
  # S3 bucket name and object key name for an in-application reference
  # table.
  class S3ReferenceDataSourceUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn_update : ::String, "BucketARNUpdate"

    # The object key name.
    member file_key_update : ::String, "FileKeyUpdate"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service cannot complete the request.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  # Provides details about a snapshot of application state.
  class SnapshotDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the application snapshot.
    member snapshot_name : ::String, "SnapshotName", required: true

    # **Required.**
    # The status of the application snapshot.
    member snapshot_status : (AWS::KinesisAnalyticsV2::SnapshotStatus | ::String), "SnapshotStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotStatus, required: true

    # **Required.**
    # The current application version ID when the snapshot was created.
    member application_version_id : ::Int64, "ApplicationVersionId", required: true

    # The timestamp of the application snapshot.
    member snapshot_creation_timestamp : ::Time, "SnapshotCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The Flink Runtime for the application snapshot.
    member runtime_environment : (AWS::KinesisAnalyticsV2::RuntimeEnvironment | ::String), "RuntimeEnvironment", converter: AWS::KinesisAnalyticsV2::Converters::RuntimeEnvironment

    # Specifies the encryption settings of data at rest for the application
    # snapshot.
    member application_encryption_configuration_description : AWS::KinesisAnalyticsV2::ApplicationEncryptionConfigurationDescription, "ApplicationEncryptionConfigurationDescription"

    define_shape_methods
  end

  # Specifies the encryption configuration of snapshot data.
  class SnapshotEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of key used for encryption.
    member key_type : (AWS::KinesisAnalyticsV2::KeyType | ::String), "KeyType", converter: AWS::KinesisAnalyticsV2::Converters::KeyType, required: true

    # The KMS key used for encryption. `KeyId` is used only when `KeyType`
    # is `CUSTOMER_MANAGED_KEY`.
    member key_id : ::String, "KeyId"

    define_shape_methods
  end

  # A description of the error that caused a snapshot operation to fail.
  class SnapshotErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code that identifies the cause of the failure.
    member error_code : ::String, "ErrorCode"

    # An error message that is returned when an operation fails.
    member error_string : ::String, "ErrorString"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::SnapshotFormat, SnapshotFormat,
    {Canonical, "CANONICAL", ""},
  )

  # Provides summary information about an enhanced snapshot.
  class SnapshotInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enhanced snapshot.
    member snapshot_name : ::String, "SnapshotName", required: true

    # **Required.**
    # The ARN of the enhanced snapshot.
    member snapshot_arn : ::String, "SnapshotArn", required: true

    # **Required.**
    # The status of the enhanced snapshot.
    member snapshot_status : (AWS::KinesisAnalyticsV2::SnapshotStatus | ::String), "SnapshotStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotStatus, required: true

    # **Required.**
    # The timestamp that indicates when the snapshot was created.
    member snapshot_creation_timestamp : ::Time, "SnapshotCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Indicates who initiated the snapshot. `USER` indicates a snapshot that
    # you created or imported. `SYSTEM` indicates a snapshot that Managed
    # Service for Apache Flink created.
    member snapshot_initiator : (AWS::KinesisAnalyticsV2::SnapshotInitiator | ::String), "SnapshotInitiator", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotInitiator, required: true

    # **Required.**
    # The operation that created the snapshot.
    member snapshot_initiator_operation : (AWS::KinesisAnalyticsV2::SnapshotInitiatorOperation | ::String), "SnapshotInitiatorOperation", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotInitiatorOperation, required: true

    # **Required.**
    # The format of the snapshot.
    member snapshot_format : (AWS::KinesisAnalyticsV2::SnapshotFormat | ::String), "SnapshotFormat", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotFormat, required: true

    member source_application_name : ::String, "SourceApplicationName"

    define_shape_methods
  end

  # Provides details about an enhanced snapshot.
  class SnapshotInfoDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enhanced snapshot.
    member snapshot_name : ::String, "SnapshotName", required: true

    # **Required.**
    # The ARN of the enhanced snapshot.
    member snapshot_arn : ::String, "SnapshotArn", required: true

    # **Required.**
    # The status of the enhanced snapshot.
    member snapshot_status : (AWS::KinesisAnalyticsV2::SnapshotStatus | ::String), "SnapshotStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotStatus, required: true

    # **Required.**
    # The timestamp that indicates when the snapshot was created.
    member snapshot_creation_timestamp : ::Time, "SnapshotCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Indicates who initiated the snapshot. `USER` indicates a snapshot that
    # you created or imported. `SYSTEM` indicates a snapshot that Managed
    # Service for Apache Flink created.
    member snapshot_initiator : (AWS::KinesisAnalyticsV2::SnapshotInitiator | ::String), "SnapshotInitiator", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotInitiator, required: true

    # **Required.**
    # The operation that created the snapshot.
    member snapshot_initiator_operation : (AWS::KinesisAnalyticsV2::SnapshotInitiatorOperation | ::String), "SnapshotInitiatorOperation", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotInitiatorOperation, required: true

    # **Required.**
    # Describes the source of the snapshot.
    member snapshot_source_description : AWS::KinesisAnalyticsV2::SnapshotSourceDescription, "SnapshotSourceDescription", required: true

    # **Required.**
    # The format of the snapshot.
    member snapshot_format : (AWS::KinesisAnalyticsV2::SnapshotFormat | ::String), "SnapshotFormat", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotFormat, required: true

    # The summary description of the snapshot.
    member snapshot_description : ::String, "SnapshotDescription"

    # The Flink runtime of the application that the snapshot was created
    # from. This field is not present for imported snapshots.
    member runtime_environment : (AWS::KinesisAnalyticsV2::RuntimeEnvironment | ::String), "RuntimeEnvironment", converter: AWS::KinesisAnalyticsV2::Converters::RuntimeEnvironment

    # The size of the snapshot, in bytes. The value is `0` until the
    # snapshot status is `READY`.
    member snapshot_size_in_bytes : ::Int64, "SnapshotSizeInBytes", default: 0_i64

    # Describes the encryption settings of data at rest for the snapshot.
    member snapshot_encryption_configuration_description : AWS::KinesisAnalyticsV2::SnapshotEncryptionConfiguration, "SnapshotEncryptionConfigurationDescription"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::SnapshotInitiator, SnapshotInitiator,
    {User, "USER", ""},
    {System, "SYSTEM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::SnapshotInitiatorOperation, SnapshotInitiatorOperation,
    {CreateSnapshot, "CreateSnapshot", ""},
    {ImportSnapshot, "ImportSnapshot", ""},
    {SystemCreateSnapshot, "SystemCreateSnapshot", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::SnapshotMode, SnapshotMode,
    {ApplicationSnapshotsLegacy, "APPLICATION_SNAPSHOTS_LEGACY", ""},
    {EnhancedSnapshots, "ENHANCED_SNAPSHOTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::SnapshotOperation, SnapshotOperation,
    {CreateSnapshot, "CreateSnapshot", ""},
    {DeleteSnapshot, "DeleteSnapshot", ""},
    {ImportSnapshot, "ImportSnapshot", ""},
    {ExportSnapshot, "ExportSnapshot", ""},
    {SystemCreateSnapshot, "SystemCreateSnapshot", ""},
  )

  # Provides a description of the snapshot operation failure.
  class SnapshotOperationFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error that caused the snapshot operation to fail.
    member error_info : AWS::KinesisAnalyticsV2::SnapshotErrorInfo, "ErrorInfo"

    define_shape_methods
  end

  # Provides summary information about an operation that was performed on an
  # enhanced snapshot.
  class SnapshotOperationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the snapshot operation.
    member snapshot_operation_id : ::String, "SnapshotOperationId", required: true

    # **Required.**
    # The type of operation that was performed on the snapshot.
    member snapshot_operation : (AWS::KinesisAnalyticsV2::SnapshotOperation | ::String), "SnapshotOperation", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperation, required: true

    # **Required.**
    # The status of the snapshot operation.
    member snapshot_operation_status : (AWS::KinesisAnalyticsV2::SnapshotOperationStatus | ::String), "SnapshotOperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperationStatus, required: true

    # The timestamp that indicates when the operation was created.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that indicates when the operation finished. This field
    # is present only after the operation completes.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A description of a snapshot operation that provides information about
  # the operation that was performed on an enhanced snapshot.
  class SnapshotOperationInfoDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the snapshot operation.
    member snapshot_operation_id : ::String, "SnapshotOperationId", required: true

    # **Required.**
    # The type of operation that was performed on the snapshot.
    member snapshot_operation : (AWS::KinesisAnalyticsV2::SnapshotOperation | ::String), "SnapshotOperation", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperation, required: true

    # **Required.**
    # The status of the snapshot operation.
    member snapshot_operation_status : (AWS::KinesisAnalyticsV2::SnapshotOperationStatus | ::String), "SnapshotOperationStatus", converter: AWS::KinesisAnalyticsV2::Converters::SnapshotOperationStatus, required: true

    # **Required.**
    # The ARN of the enhanced snapshot.
    member snapshot_arn : ::String, "SnapshotArn", required: true

    # Describes the encryption configuration of the source data. This field
    # is present only for `ImportSnapshot` operation.
    member source_encryption_configuration_description : AWS::KinesisAnalyticsV2::EncryptionConfigurationDescription, "SourceEncryptionConfigurationDescription"

    # Describes the encryption configuration of the destination data. This
    # field is present only for `ImportSnapshot` and `ExportSnapshot`
    # operations.
    member destination_encryption_configuration_description : AWS::KinesisAnalyticsV2::EncryptionConfigurationDescription, "DestinationEncryptionConfigurationDescription"

    # Describes the location that the snapshot data was read from. This
    # field is present only for `ImportSnapshot` operations.
    member snapshot_source_location_description : AWS::KinesisAnalyticsV2::SnapshotOperationLocationDescription, "SnapshotSourceLocationDescription"

    # Describes the location that the snapshot data was written to. This
    # field is present only for `ExportSnapshot` operations, after the
    # operation completes.
    member snapshot_destination_location_description : AWS::KinesisAnalyticsV2::SnapshotOperationLocationDescription, "SnapshotDestinationLocationDescription"

    # Describes the application operation that initiated the snapshot
    # operation. This field is present only for `SystemCreateSnapshot`
    # operations.
    member application_operation_description : AWS::KinesisAnalyticsV2::ApplicationOperationDescription, "ApplicationOperationDescription"

    # The timestamp that indicates when the operation was created.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that indicates when the operation finished. This field
    # is present only after the operation completes.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Provides a description of the operation failure. This field is present
    # only if `SnapshotOperationStatus` is `FAILED`.
    member snapshot_operation_failure_details : AWS::KinesisAnalyticsV2::SnapshotOperationFailureDetails, "SnapshotOperationFailureDetails"

    define_shape_methods
  end

  # Describes the location of snapshot data for a snapshot operation.
  class SnapshotOperationLocationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the location. The only supported value is `S3`.
    member location_type : (AWS::KinesisAnalyticsV2::StorageLocationType | ::String), "LocationType", converter: AWS::KinesisAnalyticsV2::Converters::StorageLocationType, required: true

    # **Required.**
    # Describes the Amazon S3 bucket and key prefix of the location.
    member s3_prefix_location : AWS::KinesisAnalyticsV2::SnapshotOperationS3PrefixLocation, "S3PrefixLocation", required: true

    define_shape_methods
  end

  # Describes an Amazon S3 bucket and key prefix for a snapshot operation.
  class SnapshotOperationS3PrefixLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon S3 bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The key prefix in the Amazon S3 bucket that you specified in the
    # request.
    member key_prefix : ::String, "KeyPrefix", required: true

    # The full key prefix that the exported snapshot data was written to.
    # This value includes the unique prefix that Managed Service for Apache
    # Flink appends to `KeyPrefix`. This field is present only after an
    # `ExportSnapshot` operation completes successfully.
    member exported_prefix : ::String, "ExportedPrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::SnapshotOperationStatus, SnapshotOperationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Describes the source of an enhanced snapshot. For a snapshot that was
  # created from an application, `SourceApplicationDescription` is present.
  # For an imported snapshot, `S3PrefixLocation` is present.
  class SnapshotSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 location that the snapshot was imported from. This field
    # is present only if `SnapshotInitiatorOperation` is `ImportSnapshot`.
    member s3_prefix_location : AWS::KinesisAnalyticsV2::S3PrefixLocation, "S3PrefixLocation"

    # Describes the application that the snapshot was created from. This
    # field is not present for imported snapshots.
    member source_application_description : AWS::KinesisAnalyticsV2::SourceApplicationDescription, "SourceApplicationDescription"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::SnapshotStatus, SnapshotStatus,
    {Creating, "CREATING", ""},
    {Ready, "READY", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the application that an enhanced snapshot was created from.
  class SourceApplicationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The timestamp that indicates when the source application was created.
    member application_creation_timestamp : ::Time, "ApplicationCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The version ID of the source application when the snapshot was
    # created.
    member application_version_id : ::Int64, "ApplicationVersionId", required: true

    define_shape_methods
  end

  # For a SQL-based Kinesis Data Analytics application, describes the format
  # of the data in the streaming source, and how each data element maps to
  # corresponding columns created in the in-application stream.
  class SourceSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the format of the records on the streaming source.
    member record_format : AWS::KinesisAnalyticsV2::RecordFormat, "RecordFormat", required: true

    # **Required.**
    # A list of `RecordColumn` objects.
    member record_columns : ::Array(AWS::KinesisAnalyticsV2::RecordColumn), "RecordColumns", required: true

    # Specifies the encoding of the records in the streaming source. For
    # example, UTF-8.
    member record_encoding : ::String, "RecordEncoding"

    define_shape_methods
  end

  # Describes the inputs, outputs, and reference data sources for a
  # SQL-based Kinesis Data Analytics application.
  class SqlApplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The array of Input objects describing the input streams used by the
    # application.
    member inputs : ::Array(AWS::KinesisAnalyticsV2::Input), "Inputs"

    # The array of Output objects describing the destination streams used by
    # the application.
    member outputs : ::Array(AWS::KinesisAnalyticsV2::Output), "Outputs"

    # The array of ReferenceDataSource objects describing the reference data
    # sources used by the application.
    member reference_data_sources : ::Array(AWS::KinesisAnalyticsV2::ReferenceDataSource), "ReferenceDataSources"

    define_shape_methods
  end

  # Describes the inputs, outputs, and reference data sources for a
  # SQL-based Kinesis Data Analytics application.
  class SqlApplicationConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The array of InputDescription objects describing the input streams
    # used by the application.
    member input_descriptions : ::Array(AWS::KinesisAnalyticsV2::InputDescription), "InputDescriptions"

    # The array of OutputDescription objects describing the destination
    # streams used by the application.
    member output_descriptions : ::Array(AWS::KinesisAnalyticsV2::OutputDescription), "OutputDescriptions"

    # The array of ReferenceDataSourceDescription objects describing the
    # reference data sources used by the application.
    member reference_data_source_descriptions : ::Array(AWS::KinesisAnalyticsV2::ReferenceDataSourceDescription), "ReferenceDataSourceDescriptions"

    define_shape_methods
  end

  # Describes updates to the input streams, destination streams, and
  # reference data sources for a SQL-based Kinesis Data Analytics
  # application.
  class SqlApplicationConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The array of InputUpdate objects describing the new input streams used
    # by the application.
    member input_updates : ::Array(AWS::KinesisAnalyticsV2::InputUpdate), "InputUpdates"

    # The array of OutputUpdate objects describing the new destination
    # streams used by the application.
    member output_updates : ::Array(AWS::KinesisAnalyticsV2::OutputUpdate), "OutputUpdates"

    # The array of ReferenceDataSourceUpdate objects describing the new
    # reference data sources used by the application.
    member reference_data_source_updates : ::Array(AWS::KinesisAnalyticsV2::ReferenceDataSourceUpdate), "ReferenceDataSourceUpdates"

    define_shape_methods
  end

  # Describes the starting parameters for a SQL-based Kinesis Data Analytics
  # application.
  class SqlRunConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input source ID. You can get this ID by calling the
    # DescribeApplication operation.
    member input_id : ::String, "InputId", required: true

    # **Required.**
    # The point at which you want the application to start processing
    # records from the streaming source.
    member input_starting_position_configuration : AWS::KinesisAnalyticsV2::InputStartingPositionConfiguration, "InputStartingPositionConfiguration", required: true

    define_shape_methods
  end

  class StartApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # Identifies the run configuration (start parameters) of a Managed
    # Service for Apache Flink application.
    member run_configuration : AWS::KinesisAnalyticsV2::RunConfiguration, "RunConfiguration"

    define_shape_methods
  end

  class StartApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The operation ID that can be used to track the request.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class StopApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the running application to stop.
    member application_name : ::String, "ApplicationName", required: true

    # Set to `true` to force the application to stop. If you set `Force` to
    # `true`, Managed Service for Apache Flink stops the application without
    # taking a snapshot.
    #
    # **Note:**
    #
    # Force-stopping your application may lead to data loss or duplication.
    # To prevent data loss or duplicate processing of data during
    # application restarts, we recommend you to take frequent snapshots of
    # your application.
    #
    # You can only force stop a Managed Service for Apache Flink
    # application. You can't force stop a SQL-based Kinesis Data Analytics
    # application.
    #
    # The application must be in the `STARTING`, `UPDATING`, `STOPPING`,
    # `AUTOSCALING`, or `RUNNING` status.
    member force : ::Bool, "Force"

    define_shape_methods
  end

  class StopApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The operation ID that can be used to track the request.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::StorageLocationType, StorageLocationType,
    {S3, "S3", ""},
  )

  # A key-value pair (the value is optional) that you can define and assign
  # to Amazon resources. If you specify a tag that already exists, the tag
  # value is replaced with the value that you specify in the request. Note
  # that the maximum number of application tags includes system tags. The
  # maximum number of user-defined application tags is 50. For more
  # information, see [Using
  # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/java/how-tagging.html).
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the key-value tag.
    member key : ::String, "Key", required: true

    # The value of the key-value tag. The value is optional.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application to assign the tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The key-value tags to assign to the application.
    member tags : ::Array(AWS::KinesisAnalyticsV2::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Application created with too many tags, or too many tags added to an
  # application. Note that the maximum number of application tags includes
  # system tags. The maximum number of user-defined application tags is 50.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  struct UnableToDetectSchemaExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Raw stream data that was sampled to infer the schema.
    member raw_input_records : ::Array(::String), "RawInputRecords"

    # Stream data that was modified by the processor specified in the
    # `InputProcessingConfiguration` parameter.
    member processed_input_records : ::Array(::String), "ProcessedInputRecords"

    define_shape_methods
  end

  # The data format is not valid. Kinesis Data Analytics cannot detect the
  # schema for the given streaming source.
  class UnableToDetectSchemaException < ServiceError
    json_error UnableToDetectSchemaExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because a specified parameter is not supported
  # or a specified resource is not valid for this operation.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Managed Service for Apache Flink application from which
    # to remove the tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of keys of tags to remove from the specified application.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplicationMaintenanceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application for which you want to update the
    # maintenance configuration.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Describes the application maintenance configuration update.
    member application_maintenance_configuration_update : AWS::KinesisAnalyticsV2::ApplicationMaintenanceConfigurationUpdate, "ApplicationMaintenanceConfigurationUpdate", required: true

    define_shape_methods
  end

  class UpdateApplicationMaintenanceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationARN"

    # The application maintenance configuration description after the
    # update.
    member application_maintenance_configuration_description : AWS::KinesisAnalyticsV2::ApplicationMaintenanceConfigurationDescription, "ApplicationMaintenanceConfigurationDescription"

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application to update.
    member application_name : ::String, "ApplicationName", required: true

    # The current application version ID. You must provide the
    # `CurrentApplicationVersionId` or the `ConditionalToken`.You can
    # retrieve the application version ID using DescribeApplication. For
    # better concurrency support, use the `ConditionalToken` parameter
    # instead of `CurrentApplicationVersionId`.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId"

    # Describes application configuration updates.
    member application_configuration_update : AWS::KinesisAnalyticsV2::ApplicationConfigurationUpdate, "ApplicationConfigurationUpdate"

    # Describes updates to the service execution role.
    member service_execution_role_update : ::String, "ServiceExecutionRoleUpdate"

    # Describes updates to the application's starting parameters.
    member run_configuration_update : AWS::KinesisAnalyticsV2::RunConfigurationUpdate, "RunConfigurationUpdate"

    # Describes application Amazon CloudWatch logging option updates. You
    # can only update existing CloudWatch logging options with this action.
    # To add a new CloudWatch logging option, use
    # AddApplicationCloudWatchLoggingOption.
    member cloud_watch_logging_option_updates : ::Array(AWS::KinesisAnalyticsV2::CloudWatchLoggingOptionUpdate), "CloudWatchLoggingOptionUpdates"

    # A value you use to implement strong concurrency for application
    # updates. You must provide the `CurrentApplicationVersionId` or the
    # `ConditionalToken`. You get the application's current
    # `ConditionalToken` using DescribeApplication. For better concurrency
    # support, use the `ConditionalToken` parameter instead of
    # `CurrentApplicationVersionId`.
    member conditional_token : ::String, "ConditionalToken"

    # Updates the Managed Service for Apache Flink runtime environment used
    # to run your code. To avoid issues you must:
    #
    # - Ensure your new jar and dependencies are compatible with the new
    #   runtime selected.
    # - Ensure your new code's state is compatible with the snapshot from
    #   which your application will start
    member runtime_environment_update : (AWS::KinesisAnalyticsV2::RuntimeEnvironment | ::String), "RuntimeEnvironmentUpdate", converter: AWS::KinesisAnalyticsV2::Converters::RuntimeEnvironment

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes application updates.
    member application_detail : AWS::KinesisAnalyticsV2::ApplicationDetail, "ApplicationDetail", required: true

    # The operation ID that can be used to track the request.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalyticsV2::UrlType, UrlType,
    {FlinkDashboardUrl, "FLINK_DASHBOARD_URL", ""},
    {ZeppelinUiUrl, "ZEPPELIN_UI_URL", ""},
  )

  # Describes the parameters of a VPC used by the application.
  class VpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The array of
    # [Subnet](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_Subnet.html)
    # IDs used by the VPC configuration.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The array of
    # [SecurityGroup](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_SecurityGroup.html)
    # IDs used by the VPC configuration.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    define_shape_methods
  end

  # Describes the parameters of a VPC used by the application.
  class VpcConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the VPC configuration.
    member vpc_configuration_id : ::String, "VpcConfigurationId", required: true

    # **Required.**
    # The ID of the associated VPC.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # The array of
    # [Subnet](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_Subnet.html)
    # IDs used by the VPC configuration.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The array of
    # [SecurityGroup](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_SecurityGroup.html)
    # IDs used by the VPC configuration.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    define_shape_methods
  end

  # Describes updates to the VPC configuration used by the application.
  class VpcConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes an update to the ID of the VPC configuration.
    member vpc_configuration_id : ::String, "VpcConfigurationId", required: true

    # Describes updates to the array of
    # [Subnet](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_Subnet.html)
    # IDs used by the VPC configuration.
    member subnet_id_updates : ::Array(::String), "SubnetIdUpdates"

    # Describes updates to the array of
    # [SecurityGroup](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_SecurityGroup.html)
    # IDs used by the VPC configuration.
    member security_group_id_updates : ::Array(::String), "SecurityGroupIdUpdates"

    define_shape_methods
  end

  # The configuration of a Managed Service for Apache Flink Studio notebook.
  class ZeppelinApplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The monitoring configuration of a Managed Service for Apache Flink
    # Studio notebook.
    member monitoring_configuration : AWS::KinesisAnalyticsV2::ZeppelinMonitoringConfiguration, "MonitoringConfiguration"

    # The Amazon Glue Data Catalog that you use in queries in a Managed
    # Service for Apache Flink Studio notebook.
    member catalog_configuration : AWS::KinesisAnalyticsV2::CatalogConfiguration, "CatalogConfiguration"

    # The information required to deploy a Managed Service for Apache Flink
    # Studio notebook as an application with durable state.
    member deploy_as_application_configuration : AWS::KinesisAnalyticsV2::DeployAsApplicationConfiguration, "DeployAsApplicationConfiguration"

    # Custom artifacts are dependency JARs and user-defined functions (UDF).
    member custom_artifacts_configuration : ::Array(AWS::KinesisAnalyticsV2::CustomArtifactConfiguration), "CustomArtifactsConfiguration"

    define_shape_methods
  end

  # The configuration of a Managed Service for Apache Flink Studio notebook.
  class ZeppelinApplicationConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The monitoring configuration of a Managed Service for Apache Flink
    # Studio notebook.
    member monitoring_configuration_description : AWS::KinesisAnalyticsV2::ZeppelinMonitoringConfigurationDescription, "MonitoringConfigurationDescription", required: true

    # The Amazon Glue Data Catalog that is associated with the Managed
    # Service for Apache Flink Studio notebook.
    member catalog_configuration_description : AWS::KinesisAnalyticsV2::CatalogConfigurationDescription, "CatalogConfigurationDescription"

    # The parameters required to deploy a Managed Service for Apache Flink
    # Studio notebook as an application with durable state.
    member deploy_as_application_configuration_description : AWS::KinesisAnalyticsV2::DeployAsApplicationConfigurationDescription, "DeployAsApplicationConfigurationDescription"

    # Custom artifacts are dependency JARs and user-defined functions (UDF).
    member custom_artifacts_configuration_description : ::Array(AWS::KinesisAnalyticsV2::CustomArtifactConfigurationDescription), "CustomArtifactsConfigurationDescription"

    define_shape_methods
  end

  # Updates to the configuration of Managed Service for Apache Flink Studio
  # notebook.
  class ZeppelinApplicationConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updates to the monitoring configuration of a Managed Service for
    # Apache Flink Studio notebook.
    member monitoring_configuration_update : AWS::KinesisAnalyticsV2::ZeppelinMonitoringConfigurationUpdate, "MonitoringConfigurationUpdate"

    # Updates to the configuration of the Amazon Glue Data Catalog that is
    # associated with the Managed Service for Apache Flink Studio notebook.
    member catalog_configuration_update : AWS::KinesisAnalyticsV2::CatalogConfigurationUpdate, "CatalogConfigurationUpdate"

    member deploy_as_application_configuration_update : AWS::KinesisAnalyticsV2::DeployAsApplicationConfigurationUpdate, "DeployAsApplicationConfigurationUpdate"

    # Updates to the customer artifacts. Custom artifacts are dependency JAR
    # files and user-defined functions (UDF).
    member custom_artifacts_configuration_update : ::Array(AWS::KinesisAnalyticsV2::CustomArtifactConfiguration), "CustomArtifactsConfigurationUpdate"

    define_shape_methods
  end

  # Describes configuration parameters for Amazon CloudWatch logging for a
  # Managed Service for Apache Flink Studio notebook. For more information
  # about CloudWatch logging, see
  # [Monitoring](https://docs.aws.amazon.com/kinesisanalytics/latest/java/monitoring-overview.html).
  class ZeppelinMonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The verbosity of the CloudWatch Logs for an application.
    member log_level : (AWS::KinesisAnalyticsV2::LogLevel | ::String), "LogLevel", converter: AWS::KinesisAnalyticsV2::Converters::LogLevel, required: true

    define_shape_methods
  end

  # The monitoring configuration for Apache Zeppelin within a Managed
  # Service for Apache Flink Studio notebook.
  class ZeppelinMonitoringConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the verbosity of the CloudWatch Logs for an application.
    member log_level : (AWS::KinesisAnalyticsV2::LogLevel | ::String), "LogLevel", converter: AWS::KinesisAnalyticsV2::Converters::LogLevel

    define_shape_methods
  end

  # Updates to the monitoring configuration for Apache Zeppelin within a
  # Managed Service for Apache Flink Studio notebook.
  class ZeppelinMonitoringConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Updates to the logging level for Apache Zeppelin within a Managed
    # Service for Apache Flink Studio notebook.
    member log_level_update : (AWS::KinesisAnalyticsV2::LogLevel | ::String), "LogLevelUpdate", converter: AWS::KinesisAnalyticsV2::Converters::LogLevel, required: true

    define_shape_methods
  end
end
