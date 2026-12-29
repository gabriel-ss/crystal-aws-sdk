require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EMRServerless
  # Information about an application. Amazon EMR Serverless uses
  # applications to run jobs.
  class Application
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The ARN of the application.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon EMR release associated with the application.
    member release_label : ::String, "releaseLabel", required: true

    # **Required.**
    # The type of application, such as Spark or Hive.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The state of the application.
    member state : (AWS::EMRServerless::ApplicationState | ::String), "state", converter: AWS::EMRServerless::Converters::ApplicationState, required: true

    # **Required.**
    # The date and time when the application run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the application run was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the application.
    member name : ::String, "name"

    # The state details of the application.
    member state_details : ::String, "stateDetails"

    # The initial capacity of the application.
    member initial_capacity : ::Hash(::String, AWS::EMRServerless::InitialCapacityConfig), "initialCapacity"

    # The maximum capacity of the application. This is cumulative across all
    # workers at any given point in time during the lifespan of the
    # application is created. No new resources will be created once any one
    # of the defined limits is hit.
    member maximum_capacity : AWS::EMRServerless::MaximumAllowedResources, "maximumCapacity"

    # The tags assigned to the application.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration for an application to automatically start on job
    # submission.
    member auto_start_configuration : AWS::EMRServerless::AutoStartConfig, "autoStartConfiguration"

    # The configuration for an application to automatically stop after a
    # certain amount of time being idle.
    member auto_stop_configuration : AWS::EMRServerless::AutoStopConfig, "autoStopConfiguration"

    # The network configuration for customer VPC connectivity for the
    # application.
    member network_configuration : AWS::EMRServerless::NetworkConfiguration, "networkConfiguration"

    # The CPU architecture of an application.
    member architecture : (AWS::EMRServerless::Architecture | ::String), "architecture", converter: AWS::EMRServerless::Converters::Architecture

    # The image configuration applied to all worker types.
    member image_configuration : AWS::EMRServerless::ImageConfiguration, "imageConfiguration"

    # The specification applied to each worker type.
    member worker_type_specifications : ::Hash(::String, AWS::EMRServerless::WorkerTypeSpecification), "workerTypeSpecifications"

    # The
    # [Configuration](https://docs.aws.amazon.com/emr-serverless/latest/APIReference/API_Configuration.html)
    # specifications of an application. Each configuration consists of a
    # classification and properties. You use this parameter when creating or
    # updating an application. To see the runtimeConfiguration object of an
    # application, run the
    # [GetApplication](https://docs.aws.amazon.com/emr-serverless/latest/APIReference/API_GetApplication.html)
    # API operation.
    member runtime_configuration : ::Array(AWS::EMRServerless::Configuration), "runtimeConfiguration"

    member monitoring_configuration : AWS::EMRServerless::MonitoringConfiguration, "monitoringConfiguration"

    # The configuration object that allows encrypting local disks.
    member disk_encryption_configuration : AWS::EMRServerless::DiskEncryptionConfiguration, "diskEncryptionConfiguration"

    # The interactive configuration object that enables the interactive use
    # cases for an application.
    member interactive_configuration : AWS::EMRServerless::InteractiveConfiguration, "interactiveConfiguration"

    # The scheduler configuration for batch and streaming jobs running on
    # this application. Supported with release labels emr-7.0.0 and above.
    member scheduler_configuration : AWS::EMRServerless::SchedulerConfiguration, "schedulerConfiguration"

    # The IAM Identity Center configuration applied to enable trusted
    # identity propagation.
    member identity_center_configuration : AWS::EMRServerless::IdentityCenterConfiguration, "identityCenterConfiguration"

    # The configuration object that enables job level cost allocation.
    member job_level_cost_allocation_configuration : AWS::EMRServerless::JobLevelCostAllocationConfiguration, "jobLevelCostAllocationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", state_details="
      @state_details.inspect(io)
      io << ", initial_capacity="
      @initial_capacity.inspect(io)
      io << ", maximum_capacity="
      @maximum_capacity.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", auto_start_configuration="
      @auto_start_configuration.inspect(io)
      io << ", auto_stop_configuration="
      @auto_stop_configuration.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", architecture="
      @architecture.inspect(io)
      io << ", image_configuration="
      @image_configuration.inspect(io)
      io << ", worker_type_specifications="
      @worker_type_specifications.inspect(io)
      io << ", runtime_configuration="
      io << "[REDACTED]"
      io << ", monitoring_configuration="
      @monitoring_configuration.inspect(io)
      io << ", disk_encryption_configuration="
      @disk_encryption_configuration.inspect(io)
      io << ", interactive_configuration="
      @interactive_configuration.inspect(io)
      io << ", scheduler_configuration="
      @scheduler_configuration.inspect(io)
      io << ", identity_center_configuration="
      @identity_center_configuration.inspect(io)
      io << ", job_level_cost_allocation_configuration="
      @job_level_cost_allocation_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRServerless::ApplicationState, ApplicationState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Starting, "STARTING", ""},
    {Started, "STARTED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Terminated, "TERMINATED", ""},
  )

  # The summary of attributes associated with an application.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the application.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the application.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon EMR release associated with the application.
    member release_label : ::String, "releaseLabel", required: true

    # **Required.**
    # The type of application, such as Spark or Hive.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The state of the application.
    member state : (AWS::EMRServerless::ApplicationState | ::String), "state", converter: AWS::EMRServerless::Converters::ApplicationState, required: true

    # **Required.**
    # The date and time when the application was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the application was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the application.
    member name : ::String, "name"

    # The state details of the application.
    member state_details : ::String, "stateDetails"

    # The CPU architecture of an application.
    member architecture : (AWS::EMRServerless::Architecture | ::String), "architecture", converter: AWS::EMRServerless::Converters::Architecture

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRServerless::Architecture, Architecture,
    {Arm64, "ARM64", ""},
    {X8664, "X86_64", ""},
  )

  # The configuration for an application to automatically start on job
  # submission.
  class AutoStartConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables the application to automatically start on job submission.
    # Defaults to true.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # The configuration for an application to automatically stop after a
  # certain amount of time being idle.
  class AutoStopConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables the application to automatically stop after a certain amount
    # of time being idle. Defaults to true.
    member enabled : ::Bool, "enabled"

    # The amount of idle time in minutes after which your application will
    # automatically stop. Defaults to 15 minutes.
    member idle_timeout_minutes : ::Int32, "idleTimeoutMinutes"

    define_shape_methods
  end

  class CancelJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application on which the job run will be canceled.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The ID of the job run to cancel.
    member job_run_id : ::String, "jobRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobRunId"}

    # The duration in seconds to wait before forcefully terminating the job
    # after cancellation is requested.
    member shutdown_grace_period_in_seconds : ::Int32, "shutdownGracePeriodInSeconds", ignore_serialize: true, http: {location: :query, wire: "shutdownGracePeriodInSeconds"}

    define_shape_methods
  end

  class CancelJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output contains the application ID on which the job run is
    # cancelled.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The output contains the ID of the cancelled job run.
    member job_run_id : ::String, "jobRunId", required: true

    define_shape_methods
  end

  # The Amazon CloudWatch configuration for monitoring logs. You can
  # configure your jobs to send log information to CloudWatch.
  class CloudWatchLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables CloudWatch logging.
    member enabled : ::Bool, "enabled", required: true

    # The name of the log group in Amazon CloudWatch Logs where you want to
    # publish your logs.
    member log_group_name : ::String, "logGroupName"

    # Prefix for the CloudWatch log stream name.
    member log_stream_name_prefix : ::String, "logStreamNamePrefix"

    # The Key Management Service (KMS) key ARN to encrypt the logs that you
    # store in CloudWatch Logs.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    # The types of logs that you want to publish to CloudWatch. If you don't
    # specify any log types, driver STDOUT and STDERR logs will be published
    # to CloudWatch Logs by default. For more information including the
    # supported worker types for Hive and Spark, see [Logging for EMR
    # Serverless with
    # CloudWatch](https://docs.aws.amazon.com/emr/latest/EMR-Serverless-UserGuide/logging.html#jobs-log-storage-cw).
    #
    # - **Key Valid Values**: `SPARK_DRIVER`, `SPARK_EXECUTOR`,
    #   `HIVE_DRIVER`, `TEZ_TASK`
    # - **Array Members Valid Values**: `STDOUT`, `STDERR`, `HIVE_LOG`,
    #   `TEZ_AM`, `SYSTEM_LOGS`
    member log_types : ::Hash(::String, ::Array(::String)), "logTypes"

    define_shape_methods
  end

  # A configuration specification to be used when provisioning an
  # application. A configuration consists of a classification, properties,
  # and optional nested configurations. A classification refers to an
  # application-specific configuration file. Properties are the settings you
  # want to change in that file.
  class Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The classification within a configuration.
    member classification : ::String, "classification", required: true

    # A set of properties specified within a configuration classification.
    member properties : ::Hash(::String, ::String), "properties"

    # A list of additional configurations to apply within a configuration
    # object.
    member configurations : ::Array(AWS::EMRServerless::Configuration), "configurations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " classification="
      @classification.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ", configurations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A configuration specification to be used to override existing
  # configurations.
  class ConfigurationOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The override configurations for the application.
    member application_configuration : ::Array(AWS::EMRServerless::Configuration), "applicationConfiguration"

    # The override configurations for monitoring.
    member monitoring_configuration : AWS::EMRServerless::MonitoringConfiguration, "monitoringConfiguration"

    # The override configuration to encrypt local disks.
    member disk_encryption_configuration : AWS::EMRServerless::DiskEncryptionConfiguration, "diskEncryptionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_configuration="
      io << "[REDACTED]"
      io << ", monitoring_configuration="
      @monitoring_configuration.inspect(io)
      io << ", disk_encryption_configuration="
      @disk_encryption_configuration.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon EMR release associated with the application.
    member release_label : ::String, "releaseLabel", required: true

    # **Required.**
    # The type of application you want to start, such as Spark or Hive.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The client idempotency token of the application to create. Its value
    # must be unique for each request.
    member client_token : ::String, "clientToken", required: true

    # The name of the application.
    member name : ::String, "name"

    # The capacity to initialize when the application is created.
    member initial_capacity : ::Hash(::String, AWS::EMRServerless::InitialCapacityConfig), "initialCapacity"

    # The maximum capacity to allocate when the application is created. This
    # is cumulative across all workers at any given point in time, not just
    # when an application is created. No new resources will be created once
    # any one of the defined limits is hit.
    member maximum_capacity : AWS::EMRServerless::MaximumAllowedResources, "maximumCapacity"

    # The tags assigned to the application.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration for an application to automatically start on job
    # submission.
    member auto_start_configuration : AWS::EMRServerless::AutoStartConfig, "autoStartConfiguration"

    # The configuration for an application to automatically stop after a
    # certain amount of time being idle.
    member auto_stop_configuration : AWS::EMRServerless::AutoStopConfig, "autoStopConfiguration"

    # The network configuration for customer VPC connectivity.
    member network_configuration : AWS::EMRServerless::NetworkConfiguration, "networkConfiguration"

    # The CPU architecture of an application.
    member architecture : (AWS::EMRServerless::Architecture | ::String), "architecture", converter: AWS::EMRServerless::Converters::Architecture

    # The image configuration for all worker types. You can either set this
    # parameter or `imageConfiguration` for each worker type in
    # `workerTypeSpecifications`.
    member image_configuration : AWS::EMRServerless::ImageConfigurationInput, "imageConfiguration"

    # The key-value pairs that specify worker type to
    # `WorkerTypeSpecificationInput`. This parameter must contain all valid
    # worker types for a Spark or Hive application. Valid worker types
    # include `Driver` and `Executor` for Spark applications and
    # `HiveDriver` and `TezTask` for Hive applications. You can either set
    # image details in this parameter for each worker type, or in
    # `imageConfiguration` for all worker types.
    member worker_type_specifications : ::Hash(::String, AWS::EMRServerless::WorkerTypeSpecificationInput), "workerTypeSpecifications"

    # The
    # [Configuration](https://docs.aws.amazon.com/emr-serverless/latest/APIReference/API_Configuration.html)
    # specifications to use when creating an application. Each configuration
    # consists of a classification and properties. This configuration is
    # applied to all the job runs submitted under the application.
    member runtime_configuration : ::Array(AWS::EMRServerless::Configuration), "runtimeConfiguration"

    # The configuration setting for monitoring.
    member monitoring_configuration : AWS::EMRServerless::MonitoringConfiguration, "monitoringConfiguration"

    # The configuration object that allows encrypting local disks.
    member disk_encryption_configuration : AWS::EMRServerless::DiskEncryptionConfiguration, "diskEncryptionConfiguration"

    # The interactive configuration object that enables the interactive use
    # cases to use when running an application.
    member interactive_configuration : AWS::EMRServerless::InteractiveConfiguration, "interactiveConfiguration"

    # The scheduler configuration for batch and streaming jobs running on
    # this application. Supported with release labels emr-7.0.0 and above.
    member scheduler_configuration : AWS::EMRServerless::SchedulerConfiguration, "schedulerConfiguration"

    # The IAM Identity Center Configuration accepts the Identity Center
    # instance parameter required to enable trusted identity propagation.
    # This configuration allows identity propagation between integrated
    # services and the Identity Center instance.
    member identity_center_configuration : AWS::EMRServerless::IdentityCenterConfigurationInput, "identityCenterConfiguration"

    # The configuration object that enables job level cost allocation.
    member job_level_cost_allocation_configuration : AWS::EMRServerless::JobLevelCostAllocationConfiguration, "jobLevelCostAllocationConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " release_label="
      @release_label.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", initial_capacity="
      @initial_capacity.inspect(io)
      io << ", maximum_capacity="
      @maximum_capacity.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", auto_start_configuration="
      @auto_start_configuration.inspect(io)
      io << ", auto_stop_configuration="
      @auto_stop_configuration.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", architecture="
      @architecture.inspect(io)
      io << ", image_configuration="
      @image_configuration.inspect(io)
      io << ", worker_type_specifications="
      @worker_type_specifications.inspect(io)
      io << ", runtime_configuration="
      io << "[REDACTED]"
      io << ", monitoring_configuration="
      @monitoring_configuration.inspect(io)
      io << ", disk_encryption_configuration="
      @disk_encryption_configuration.inspect(io)
      io << ", interactive_configuration="
      @interactive_configuration.inspect(io)
      io << ", scheduler_configuration="
      @scheduler_configuration.inspect(io)
      io << ", identity_center_configuration="
      @identity_center_configuration.inspect(io)
      io << ", job_level_cost_allocation_configuration="
      @job_level_cost_allocation_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output contains the application ID.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The output contains the ARN of the application.
    member arn : ::String, "arn", required: true

    # The output contains the name of the application.
    member name : ::String, "name"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that will be deleted.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration object that allows encrypting local disks.
  class DiskEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the optional encryption context that will be used when
    # encrypting the data. An encryption context is a collection of
    # non-secret key-value pairs that represent additional authenticated
    # data.
    member encryption_context : ::Hash(::String, ::String), "encryptionContext"

    # The KMS key ARN to encrypt local disks.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    define_shape_methods
  end

  # The Amazon EMR Serverless Flex settings for the job run.
  class FlexExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables Amazon EMR Serverless Flex capacity for the job run and
    # defaults to false. If set to true, the job run uses Flex capacity.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that will be described.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output displays information about the specified application.
    member application : AWS::EMRServerless::Application, "application", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDashboardForJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The ID of the job run.
    member job_run_id : ::String, "jobRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobRunId"}

    # An optimal parameter that indicates the amount of attempts for the
    # job. If not specified, this value defaults to the attempt of the
    # latest job.
    member attempt : ::Int32, "attempt", ignore_serialize: true, http: {location: :query, wire: "attempt"}

    # Allows access to system profile logs for Lake Formation-enabled jobs.
    # Default is false.
    member access_system_profile_logs : ::Bool, "accessSystemProfileLogs", ignore_serialize: true, http: {location: :query, wire: "accessSystemProfileLogs"}

    define_shape_methods
  end

  class GetDashboardForJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL to view job run's dashboard.
    member url : ::String, "url"

    define_shape_methods
  end

  class GetJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application on which the job run is submitted.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The ID of the job run.
    member job_run_id : ::String, "jobRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobRunId"}

    # An optimal parameter that indicates the amount of attempts for the
    # job. If not specified, this value defaults to the attempt of the
    # latest job.
    member attempt : ::Int32, "attempt", ignore_serialize: true, http: {location: :query, wire: "attempt"}

    define_shape_methods
  end

  class GetJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output displays information about the job run.
    member job_run : AWS::EMRServerless::JobRun, "jobRun", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_run="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourceDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that the resource belongs to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceId"}

    # **Required.**
    # The type of resource to access the dashboard for. Currently, only
    # `Session` is supported.
    member resource_type : (AWS::EMRServerless::ResourceType | ::String), "resourceType", converter: AWS::EMRServerless::Converters::ResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    # Allows access to system profile logs for Lake Formation-enabled
    # sessions. Default is false.
    member access_system_profile_logs : ::Bool, "accessSystemProfileLogs", ignore_serialize: true, http: {location: :query, wire: "accessSystemProfileLogs"}

    define_shape_methods
  end

  class GetResourceDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A URL to the resource dashboard. For an active resource, this URL
    # opens the live application UI. For a terminated resource, this URL
    # opens the persistent application UI. This value is not included in the
    # response if the URL is not available.
    member url : ::String, "url"

    define_shape_methods
  end

  class GetSessionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that the session belongs to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The ID of the session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class GetSessionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output contains the ID of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The output contains the ID of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The endpoint URL for connecting to the session.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The authentication token for connecting to the session endpoint. Call
    # `GetSessionEndpoint` again to obtain a new token before it expires.
    member auth_token : ::String, "authToken", required: true

    # **Required.**
    # The expiration time of the authentication token.
    member auth_token_expires_at : ::Time, "authTokenExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", auth_token="
      io << "[REDACTED]"
      io << ", auth_token_expires_at="
      @auth_token_expires_at.inspect(io)
      io << ">"
    end
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that the session belongs to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The ID of the session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output displays information about the session.
    member session : AWS::EMRServerless::Session, "session", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configurations for the Hive job driver.
  class Hive
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The query for the Hive job run.
    member query : ::String, "query", required: true

    # The query file for the Hive job run.
    member init_query_file : ::String, "initQueryFile"

    # The parameters for the Hive job run.
    member parameters : ::String, "parameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query="
      io << "[REDACTED]"
      io << ", init_query_file="
      io << "[REDACTED]"
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The IAM Identity Center Configuration accepts the Identity Center
  # instance parameter required to enable trusted identity propagation. This
  # configuration allows identity propagation between integrated services
  # and the Identity Center instance.
  class IdentityCenterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM Identity Center instance.
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn"

    # The ARN of the EMR Serverless created IAM Identity Center Application
    # that provides trusted-identity propagation.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn"

    # Enables user background sessions for this application so Livy sessions
    # can continue running after users log out of their interactive notebook
    # or their Identity Center sessions expire.
    member user_background_sessions_enabled : ::Bool, "userBackgroundSessionsEnabled"

    define_shape_methods
  end

  # The IAM Identity Center Configuration accepts the Identity Center
  # instance parameter required to enable trusted identity propagation. This
  # configuration allows identity propagation between integrated services
  # and the Identity Center instance.
  class IdentityCenterConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the IAM Identity Center instance.
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn"

    # Enables user background sessions for this application so Livy sessions
    # can continue running after users log out of their interactive notebook
    # or their Identity Center sessions expire.
    member user_background_sessions_enabled : ::Bool, "userBackgroundSessionsEnabled"

    define_shape_methods
  end

  # The applied image configuration.
  class ImageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image URI.
    member image_uri : ::String, "imageUri", required: true

    # The SHA256 digest of the image URI. This indicates which specific
    # image the application is configured for. The image digest doesn't
    # exist until an application has started.
    member resolved_image_digest : ::String, "resolvedImageDigest"

    # Boolean value indicating if the digest resolution is application level
    # or workload level. If true, a custom image URI is resolved at
    # application start time and all workloads submitted will use that image
    # digest. If false, the custom image URI is resolved at the workload
    # submission time.
    member application_level_digest_resolution : ::Bool, "applicationLevelDigestResolution"

    define_shape_methods
  end

  # The image configuration.
  class ImageConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URI of an image in the Amazon ECR registry. This field is required
    # when you create a new application. If you leave this field blank in an
    # update, Amazon EMR will remove the image configuration.
    member image_uri : ::String, "imageUri"

    # Boolean value indicating if the digest resolution is application level
    # or workload level. If true, a custom image URI is resolved at
    # application start time and all workloads submitted will use that image
    # digest. If false, the custom image URI is resolved at the workload
    # submission time.
    member application_level_digest_resolution : ::Bool, "applicationLevelDigestResolution"

    define_shape_methods
  end

  # The initial capacity configuration per worker.
  class InitialCapacityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of workers in the initial capacity configuration.
    member worker_count : ::Int64, "workerCount", default: 0_i64, required: true

    # The resource configuration of the initial capacity configuration.
    member worker_configuration : AWS::EMRServerless::WorkerResourceConfig, "workerConfiguration"

    define_shape_methods
  end

  # The configuration to use to enable the different types of interactive
  # use cases in an application.
  class InteractiveConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables you to connect an application to Amazon EMR Studio to run
    # interactive workloads in a notebook.
    member studio_enabled : ::Bool, "studioEnabled"

    # Enables an Apache Livy endpoint that you can connect to and run
    # interactive jobs.
    member livy_endpoint_enabled : ::Bool, "livyEndpointEnabled"

    # Enables interactive sessions on the application. When set to `true`,
    # you can start interactive sessions using the `StartSession` operation.
    member session_enabled : ::Bool, "sessionEnabled"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Request processing failed because of an error or failure with the
  # service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The driver that the job runs on.
  module JobDriver
    module Readers
      define_variant_readers(
        {as_spark_submit, Variants::SparkSubmit, AWS::EMRServerless::SparkSubmit},
        {as_hive, Variants::Hive, AWS::EMRServerless::Hive},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The job driver parameters specified for Spark.
      class SparkSubmit
        getter value : AWS::EMRServerless::SparkSubmit

        def initialize(@value : AWS::EMRServerless::SparkSubmit)
        end

        include Readers
        override_variant_reader(as_spark_submit, AWS::EMRServerless::SparkSubmit)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::EMRServerless::SparkSubmit.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The job driver parameters specified for Hive.
      class Hive
        getter value : AWS::EMRServerless::Hive

        def initialize(@value : AWS::EMRServerless::Hive)
        end

        include Readers
        override_variant_reader(as_hive, AWS::EMRServerless::Hive)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::EMRServerless::Hive.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SparkSubmit | Variants::Hive | Unknown

    define_variant_factories(
      {spark_submit, SparkSubmit, AWS::EMRServerless::SparkSubmit},
      {hive, Hive, AWS::EMRServerless::Hive},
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
                 when "sparkSubmit" then Variants::SparkSubmit.new(pull)
                 when "hive"        then Variants::Hive.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "JobDriver",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "JobDriver",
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
              in Variants::SparkSubmit then "sparkSubmit"
              in Variants::Hive        then "hive"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("EMRServerless::JobDriver::Unknown"))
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
        pull.read_array { arr << ::AWS::EMRServerless::JobDriver.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::EMRServerless::JobDriver.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::EMRServerless::JobDriver.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::EMRServerless::JobDriver.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration object that enables job level cost allocation.
  class JobLevelCostAllocationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables job level cost allocation for the application.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Information about a job run. A job run is a unit of work, such as a
  # Spark JAR, Hive query, or SparkSQL query, that you submit to an Amazon
  # EMR Serverless application.
  class JobRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the application the job is running on.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The ID of the job run.
    member job_run_id : ::String, "jobRunId", required: true

    # **Required.**
    # The execution role ARN of the job run.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The user who created the job run.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time when the job run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the job run was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The execution role ARN of the job run.
    member execution_role : ::String, "executionRole", required: true

    # **Required.**
    # The state of the job run.
    member state : (AWS::EMRServerless::JobRunState | ::String), "state", converter: AWS::EMRServerless::Converters::JobRunState, required: true

    # **Required.**
    # The state details of the job run.
    member state_details : ::String, "stateDetails", required: true

    # **Required.**
    # The Amazon EMR release associated with the application your job is
    # running on.
    member release_label : ::String, "releaseLabel", required: true

    # **Required.**
    # The job driver for the job run.
    member job_driver : AWS::EMRServerless::JobDriver::Type, "jobDriver", converter: AWS::EMRServerless::JobDriver, required: true

    # The optional job run name. This doesn't have to be unique.
    member name : ::String, "name"

    member execution_iam_policy : AWS::EMRServerless::JobRunExecutionIamPolicy, "executionIamPolicy"

    # The configuration settings that are used to override default
    # configuration.
    member configuration_overrides : AWS::EMRServerless::ConfigurationOverrides, "configurationOverrides"

    # The tags assigned to the job run.
    member tags : ::Hash(::String, ::String), "tags"

    # The aggregate vCPU, memory, and storage resources used from the time
    # the job starts to execute, until the time the job terminates, rounded
    # up to the nearest second.
    member total_resource_utilization : AWS::EMRServerless::TotalResourceUtilization, "totalResourceUtilization"

    member network_configuration : AWS::EMRServerless::NetworkConfiguration, "networkConfiguration"

    # The job run total execution duration in seconds. This field is only
    # available for job runs in a `COMPLETED`, `FAILED`, or `CANCELLED`
    # state.
    member total_execution_duration_seconds : ::Int32, "totalExecutionDurationSeconds"

    # Returns the job run timeout value from the `StartJobRun` call. If you
    # didn't specify a timeout, this value defaults to 720 minutes.
    #
    # For BATCH mode job runs, the maximum value is 10080 minutes (7 days)
    # starting with Amazon EMR release 7.11.
    member execution_timeout_minutes : ::Int64, "executionTimeoutMinutes"

    # The aggregate vCPU, memory, and storage that Amazon Web Services has
    # billed for the job run. The billed resources include a 1-minute
    # minimum usage for workers, plus additional storage over 20 GB per
    # worker. Note that billed resources do not include usage for idle
    # pre-initialized workers.
    member billed_resource_utilization : AWS::EMRServerless::ResourceUtilization, "billedResourceUtilization"

    # The mode of the job run.
    member mode : (AWS::EMRServerless::JobRunMode | ::String), "mode", converter: AWS::EMRServerless::Converters::JobRunMode

    # The retry policy of the job run.
    member retry_policy : AWS::EMRServerless::RetryPolicy, "retryPolicy"

    # The attempt of the job run.
    member attempt : ::Int32, "attempt"

    # The date and time of when the job run attempt was created.
    member attempt_created_at : ::Time, "attemptCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of when the job run attempt was last updated.
    member attempt_updated_at : ::Time, "attemptUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the job moved to the RUNNING state.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the job was terminated.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The total time for a job in the QUEUED state in milliseconds.
    member queued_duration_milliseconds : ::Int64, "queuedDurationMilliseconds"

    member image_configuration : AWS::EMRServerless::ImageConfiguration, "imageConfiguration"

    # The specification applied to each worker type. Includes the
    # JobRun-level ImageConfiguration when the
    # applicationLevelDigestResolution is false for the application.
    member worker_type_specifications : ::Hash(::String, AWS::EMRServerless::WorkerTypeSpecification), "workerTypeSpecifications"

    # The Amazon EMR Serverless Flex settings for the job run.
    member flex_execution : AWS::EMRServerless::FlexExecution, "flexExecution"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", job_run_id="
      @job_run_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", state_details="
      @state_details.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", job_driver="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", execution_iam_policy="
      @execution_iam_policy.inspect(io)
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", total_resource_utilization="
      @total_resource_utilization.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", total_execution_duration_seconds="
      @total_execution_duration_seconds.inspect(io)
      io << ", execution_timeout_minutes="
      @execution_timeout_minutes.inspect(io)
      io << ", billed_resource_utilization="
      @billed_resource_utilization.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", retry_policy="
      @retry_policy.inspect(io)
      io << ", attempt="
      @attempt.inspect(io)
      io << ", attempt_created_at="
      @attempt_created_at.inspect(io)
      io << ", attempt_updated_at="
      @attempt_updated_at.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", queued_duration_milliseconds="
      @queued_duration_milliseconds.inspect(io)
      io << ", image_configuration="
      @image_configuration.inspect(io)
      io << ", worker_type_specifications="
      @worker_type_specifications.inspect(io)
      io << ", flex_execution="
      @flex_execution.inspect(io)
      io << ">"
    end
  end

  # The summary of attributes associated with a job run attempt.
  class JobRunAttemptSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the application the job is running on.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The ID of the job run attempt.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the job run.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The user who created the job run.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time of when the job run was created.
    member job_created_at : ::Time, "jobCreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the job run attempt was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time of when the job run attempt was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution role of the job run..
    member execution_role : ::String, "executionRole", required: true

    # **Required.**
    # The state of the job run attempt.
    member state : (AWS::EMRServerless::JobRunState | ::String), "state", converter: AWS::EMRServerless::Converters::JobRunState, required: true

    # **Required.**
    # The state details of the job run attempt.
    member state_details : ::String, "stateDetails", required: true

    # **Required.**
    # The Amazon EMR release label of the job run attempt.
    member release_label : ::String, "releaseLabel", required: true

    # The name of the job run attempt.
    member name : ::String, "name"

    # The mode of the job run attempt.
    member mode : (AWS::EMRServerless::JobRunMode | ::String), "mode", converter: AWS::EMRServerless::Converters::JobRunMode

    # The type of the job run, such as Spark or Hive.
    member type_ : ::String, "type"

    # The attempt number of the job run execution.
    member attempt : ::Int32, "attempt"

    # The Amazon EMR Serverless Flex settings for the job run attempt.
    member flex_execution : AWS::EMRServerless::FlexExecution, "flexExecution"

    define_shape_methods
  end

  # Optional IAM policy. The resulting job IAM role permissions will be an
  # intersection of the policies passed and the policy associated with your
  # job execution role.
  class JobRunExecutionIamPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An IAM inline policy to use as an execution IAM policy.
    member policy : ::String, "policy"

    # A list of Amazon Resource Names (ARNs) to use as an execution IAM
    # policy.
    member policy_arns : ::Array(::String), "policyArns"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRServerless::JobRunMode, JobRunMode,
    {Batch, "BATCH", ""},
    {Streaming, "STREAMING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EMRServerless::JobRunState, JobRunState,
    {Submitted, "SUBMITTED", ""},
    {Pending, "PENDING", ""},
    {Scheduled, "SCHEDULED", ""},
    {Running, "RUNNING", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Queued, "QUEUED", ""},
  )

  # The summary of attributes associated with a job run.
  class JobRunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the application the job is running on.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The ID of the job run.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the job run.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The user who created the job run.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time when the job run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the job run was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The execution role ARN of the job run.
    member execution_role : ::String, "executionRole", required: true

    # **Required.**
    # The state of the job run.
    member state : (AWS::EMRServerless::JobRunState | ::String), "state", converter: AWS::EMRServerless::Converters::JobRunState, required: true

    # **Required.**
    # The state details of the job run.
    member state_details : ::String, "stateDetails", required: true

    # **Required.**
    # The Amazon EMR release associated with the application your job is
    # running on.
    member release_label : ::String, "releaseLabel", required: true

    # The optional job run name. This doesn't have to be unique.
    member name : ::String, "name"

    # The mode of the job run.
    member mode : (AWS::EMRServerless::JobRunMode | ::String), "mode", converter: AWS::EMRServerless::Converters::JobRunMode

    # The type of job run, such as Spark or Hive.
    member type_ : ::String, "type"

    # The attempt number of the job run execution.
    member attempt : ::Int32, "attempt"

    # The date and time of when the job run attempt was created.
    member attempt_created_at : ::Time, "attemptCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of when the job run attempt was last updated.
    member attempt_updated_at : ::Time, "attemptUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon EMR Serverless Flex settings for the job run.
    member flex_execution : AWS::EMRServerless::FlexExecution, "flexExecution"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of application results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of applications that can be listed.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An optional filter for application states. Note that if this filter
    # contains multiple states, the resulting list will be grouped by the
    # state.
    member states : ::Array((AWS::EMRServerless::ApplicationState | ::String)), "states", converter: ::JSON::ArrayConverter(AWS::EMRServerless::Converters::ApplicationState), ignore_serialize: true, http: {location: :query, wire: "states", list: true}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output lists the specified applications.
    member applications : ::Array(AWS::EMRServerless::ApplicationSummary), "applications", required: true

    # The output displays the token for the next set of application results.
    # This is required for pagination and is available as a response of the
    # previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobRunAttemptsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application for which to list job runs.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The ID of the job run to list.
    member job_run_id : ::String, "jobRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobRunId"}

    # The token for the next set of job run attempt results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of job run attempts to list.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListJobRunAttemptsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The array of the listed job run attempt objects.
    member job_run_attempts : ::Array(AWS::EMRServerless::JobRunAttemptSummary), "jobRunAttempts", required: true

    # The output displays the token for the next set of application results.
    # This is required for pagination and is available as a response of the
    # previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application for which to list the job run.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The token for the next set of job run results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of job runs that can be listed.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The lower bound of the option to filter by creation date and time.
    member created_at_after : ::Time, "createdAtAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAtAfter"}

    # The upper bound of the option to filter by creation date and time.
    member created_at_before : ::Time, "createdAtBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAtBefore"}

    # An optional filter for job run states. Note that if this filter
    # contains multiple states, the resulting list will be grouped by the
    # state.
    member states : ::Array((AWS::EMRServerless::JobRunState | ::String)), "states", converter: ::JSON::ArrayConverter(AWS::EMRServerless::Converters::JobRunState), ignore_serialize: true, http: {location: :query, wire: "states", list: true}

    # The mode of the job runs to list.
    member mode : (AWS::EMRServerless::JobRunMode | ::String), "mode", converter: AWS::EMRServerless::Converters::JobRunMode, ignore_serialize: true, http: {location: :query, wire: "mode"}

    define_shape_methods
  end

  class ListJobRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output lists information about the specified job runs.
    member job_runs : ::Array(AWS::EMRServerless::JobRunSummary), "jobRuns", required: true

    # The output displays the token for the next set of job run results.
    # This is required for pagination and is available as a response of the
    # previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application to list sessions for.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The token for the next set of session results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of sessions to return in each page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An optional filter for session states. Note that if this filter
    # contains multiple states, the resulting list will be grouped by the
    # state.
    member states : ::Array((AWS::EMRServerless::SessionState | ::String)), "states", converter: ::JSON::ArrayConverter(AWS::EMRServerless::Converters::SessionState), ignore_serialize: true, http: {location: :query, wire: "states", list: true}

    # The lower bound of the option to filter by creation date and time.
    member created_at_after : ::Time, "createdAtAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAtAfter"}

    # The upper bound of the option to filter by creation date and time.
    member created_at_before : ::Time, "createdAtBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAtBefore"}

    define_shape_methods
  end

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output lists information about the specified sessions.
    member sessions : ::Array(AWS::EMRServerless::SessionSummary), "sessions", required: true

    # The output displays the token for the next set of session results.
    # This is required for pagination and is available as a response of the
    # previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # the tags for. Currently, the supported resources are Amazon EMR
    # Serverless applications and job runs.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The managed log persistence configuration for a job run.
  class ManagedPersistenceMonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables managed logging and defaults to true. If set to false, managed
    # logging will be turned off.
    member enabled : ::Bool, "enabled"

    # The KMS key ARN to encrypt the logs stored in managed log persistence.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    define_shape_methods
  end

  # The maximum allowed cumulative resources for an application. No new
  # resources will be created once the limit is hit.
  class MaximumAllowedResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum allowed CPU for an application.
    member cpu : ::String, "cpu", required: true

    # **Required.**
    # The maximum allowed resources for an application.
    member memory : ::String, "memory", required: true

    # The maximum allowed disk for an application.
    member disk : ::String, "disk"

    define_shape_methods
  end

  # The configuration setting for monitoring.
  class MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 configuration for monitoring log publishing.
    member s3_monitoring_configuration : AWS::EMRServerless::S3MonitoringConfiguration, "s3MonitoringConfiguration"

    # The managed log persistence configuration for a job run.
    member managed_persistence_monitoring_configuration : AWS::EMRServerless::ManagedPersistenceMonitoringConfiguration, "managedPersistenceMonitoringConfiguration"

    # The Amazon CloudWatch configuration for monitoring logs. You can
    # configure your jobs to send log information to CloudWatch.
    member cloud_watch_logging_configuration : AWS::EMRServerless::CloudWatchLoggingConfiguration, "cloudWatchLoggingConfiguration"

    # The monitoring configuration object you can configure to send metrics
    # to Amazon Managed Service for Prometheus for a job run.
    member prometheus_monitoring_configuration : AWS::EMRServerless::PrometheusMonitoringConfiguration, "prometheusMonitoringConfiguration"

    define_shape_methods
  end

  # The network configuration for customer VPC connectivity.
  class NetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The array of subnet Ids for customer VPC connectivity.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The array of security group Ids for customer VPC connectivity.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    define_shape_methods
  end

  # The monitoring configuration object you can configure to send metrics to
  # Amazon Managed Service for Prometheus for a job run.
  class PrometheusMonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The remote write URL in the Amazon Managed Service for Prometheus
    # workspace to send metrics to.
    member remote_write_url : ::String, "remoteWriteUrl"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRServerless::ResourceType, ResourceType,
    {Session, "SESSION", ""},
  )

  # The resource utilization for memory, storage, and vCPU for jobs.
  class ResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The aggregated vCPU used per hour from the time the job starts
    # executing until the job is terminated.
    member v_cpu_hour : ::Float64, "vCPUHour", converter: AWS::JSON::Float64Converter

    # The aggregated memory used per hour from the time the job starts
    # executing until the job is terminated.
    member memory_gb_hour : ::Float64, "memoryGBHour", converter: AWS::JSON::Float64Converter

    # The aggregated storage used per hour from the time the job starts
    # executing until the job is terminated.
    member storage_gb_hour : ::Float64, "storageGBHour", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The retry policy to use for a job run.
  class RetryPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of attempts for the job run. This parameter is only
    # applicable for `BATCH` mode.
    member max_attempts : ::Int32, "maxAttempts"

    # Maximum number of failed attempts per hour. This [arameter is only
    # applicable for `STREAMING` mode.
    member max_failed_attempts_per_hour : ::Int32, "maxFailedAttemptsPerHour"

    define_shape_methods
  end

  # The Amazon S3 configuration for monitoring log publishing. You can
  # configure your jobs to send log information to Amazon S3.
  class S3MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 destination URI for log publishing.
    member log_uri : ::String, "logUri"

    # The KMS key ARN to encrypt the logs published to the given Amazon S3
    # destination.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    define_shape_methods
  end

  # The scheduler configuration for batch and streaming jobs running on this
  # application. Supported with release labels emr-7.0.0 and above.
  class SchedulerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum duration in minutes for the job in QUEUED state. If
    # scheduler configuration is enabled on your application, the default
    # value is 360 minutes (6 hours). The valid range is from 15 to 720.
    member queue_timeout_minutes : ::Int32, "queueTimeoutMinutes"

    # The maximum concurrent job runs on this application. If scheduler
    # configuration is enabled on your application, the default value is 15.
    # The valid range is 1 to 1000.
    member max_concurrent_runs : ::Int32, "maxConcurrentRuns"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of resources per account has been reached.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about a session, including the session state, configuration,
  # and timestamps.
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the application that the session belongs to.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The ID of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The state of the session.
    member state : (AWS::EMRServerless::SessionState | ::String), "state", converter: AWS::EMRServerless::Converters::SessionState, required: true

    # **Required.**
    # Additional details about the current state of the session.
    member state_details : ::String, "stateDetails", required: true

    # **Required.**
    # The Amazon EMR release label associated with the session.
    member release_label : ::String, "releaseLabel", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution role for the session.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The IAM principal that created the session.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time that the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the session was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The optional name of the session.
    member name : ::String, "name"

    # The date and time that the session moved to a running state.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the session was terminated or failed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the session became idle.
    member idle_since : ::Time, "idleSince", converter: AWS::JSON::EpochSecondsConverter

    # The configuration overrides for the session, including runtime
    # configuration properties.
    member configuration_overrides : AWS::EMRServerless::SessionConfigurationOverrides, "configurationOverrides"

    # The network configuration for customer VPC connectivity for the
    # session.
    member network_configuration : AWS::EMRServerless::NetworkConfiguration, "networkConfiguration"

    # The idle timeout in minutes for the session. After the session remains
    # idle for this duration, it is automatically terminated.
    member idle_timeout_minutes : ::Int64, "idleTimeoutMinutes"

    # The tags assigned to the session.
    member tags : ::Hash(::String, ::String), "tags"

    # The aggregate vCPU, memory, and storage resources used from the time
    # the session starts to execute, until the time the session terminates,
    # rounded up to the nearest second.
    member total_resource_utilization : AWS::EMRServerless::TotalResourceUtilization, "totalResourceUtilization"

    # The aggregate vCPU, memory, and storage that Amazon Web Services has
    # billed for the session. The billed resources include a 1-minute
    # minimum usage for workers, plus additional storage over 20 GB per
    # worker. Note that billed resources do not include usage for idle
    # pre-initialized workers.
    member billed_resource_utilization : AWS::EMRServerless::ResourceUtilization, "billedResourceUtilization"

    # The total execution duration of the session in seconds.
    member total_execution_duration_seconds : ::Int64, "totalExecutionDurationSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", state_details="
      @state_details.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", idle_since="
      @idle_since.inspect(io)
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", idle_timeout_minutes="
      @idle_timeout_minutes.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", total_resource_utilization="
      @total_resource_utilization.inspect(io)
      io << ", billed_resource_utilization="
      @billed_resource_utilization.inspect(io)
      io << ", total_execution_duration_seconds="
      @total_execution_duration_seconds.inspect(io)
      io << ">"
    end
  end

  # The configuration overrides for a session.
  class SessionConfigurationOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The runtime configuration for the session. Contains Spark
    # configuration properties specified at session creation time.
    member runtime_configuration : ::Array(AWS::EMRServerless::Configuration), "runtimeConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " runtime_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRServerless::SessionState, SessionState,
    {Submitted, "SUBMITTED", ""},
    {Starting, "STARTING", ""},
    {Started, "STARTED", ""},
    {Idle, "IDLE", ""},
    {Busy, "BUSY", ""},
    {Failed, "FAILED", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
  )

  # The summary of attributes associated with a session.
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the application that the session belongs to.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The ID of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The state of the session.
    member state : (AWS::EMRServerless::SessionState | ::String), "state", converter: AWS::EMRServerless::Converters::SessionState, required: true

    # **Required.**
    # Additional details about the current state of the session.
    member state_details : ::String, "stateDetails", required: true

    # **Required.**
    # The Amazon EMR release label associated with the session.
    member release_label : ::String, "releaseLabel", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution role for the session.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The IAM principal that created the session.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time that the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the session was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The optional name of the session.
    member name : ::String, "name"

    define_shape_methods
  end

  # The configurations for the Spark submit job driver.
  class SparkSubmit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entry point for the Spark submit job run.
    member entry_point : ::String, "entryPoint", required: true

    # The arguments for the Spark submit job run.
    member entry_point_arguments : ::Array(::String), "entryPointArguments"

    # The parameters for the Spark submit job run.
    member spark_submit_parameters : ::String, "sparkSubmitParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entry_point="
      io << "[REDACTED]"
      io << ", entry_point_arguments="
      io << "[REDACTED]"
      io << ", spark_submit_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application to start.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class StartApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application on which to run the job.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The client idempotency token of the job run to start. Its value must
    # be unique for each request.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The execution role ARN for the job run.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # You can pass an optional IAM policy. The resulting job IAM role
    # permissions will be an intersection of this policy and the policy
    # associated with your job execution role.
    member execution_iam_policy : AWS::EMRServerless::JobRunExecutionIamPolicy, "executionIamPolicy"

    # The job driver for the job run.
    member job_driver : AWS::EMRServerless::JobDriver::Type, "jobDriver", converter: AWS::EMRServerless::JobDriver

    # The configuration overrides for the job run.
    member configuration_overrides : AWS::EMRServerless::ConfigurationOverrides, "configurationOverrides"

    # The tags assigned to the job run.
    member tags : ::Hash(::String, ::String), "tags"

    # The maximum duration, in minutes, for the job run. If the job run
    # exceeds this duration, Amazon EMR Serverless cancels it automatically.
    #
    # For BATCH mode job runs, the maximum value is 10080 minutes (7 days)
    # starting with Amazon EMR release 7.11. Setting a value of 0 to disable
    # the timeout is no longer supported for BATCH mode job runs.
    member execution_timeout_minutes : ::Int64, "executionTimeoutMinutes"

    # The optional job run name. This doesn't have to be unique.
    member name : ::String, "name"

    # The mode of the job run when it starts.
    member mode : (AWS::EMRServerless::JobRunMode | ::String), "mode", converter: AWS::EMRServerless::Converters::JobRunMode

    # The retry policy when job run starts.
    member retry_policy : AWS::EMRServerless::RetryPolicy, "retryPolicy"

    # The Amazon EMR Serverless Flex settings for the job run. If you don't
    # specify these settings, the job run doesn't use Flex capacity.
    member flex_execution : AWS::EMRServerless::FlexExecution, "flexExecution"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", execution_iam_policy="
      @execution_iam_policy.inspect(io)
      io << ", job_driver="
      io << "[REDACTED]"
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", execution_timeout_minutes="
      @execution_timeout_minutes.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", retry_policy="
      @retry_policy.inspect(io)
      io << ", flex_execution="
      @flex_execution.inspect(io)
      io << ">"
    end
  end

  class StartJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This output displays the application ID on which the job run was
    # submitted.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The output contains the ID of the started job run.
    member job_run_id : ::String, "jobRunId", required: true

    # **Required.**
    # This output displays the ARN of the job run..
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class StartSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application on which to start the session.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token, the server returns the
    # successful response without performing the operation again.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The execution role ARN for the session. Amazon EMR Serverless uses
    # this role to access Amazon Web Services resources on your behalf
    # during session execution.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # The configuration overrides for the session. Only runtime
    # configuration overrides are supported.
    member configuration_overrides : AWS::EMRServerless::SessionConfigurationOverrides, "configurationOverrides"

    # The tags to assign to the session.
    member tags : ::Hash(::String, ::String), "tags"

    # The idle timeout in minutes for the session. After the session remains
    # idle for this duration, Amazon EMR Serverless automatically terminates
    # it.
    member idle_timeout_minutes : ::Int64, "idleTimeoutMinutes"

    # The optional name for the session.
    member name : ::String, "name"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", idle_timeout_minutes="
      @idle_timeout_minutes.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class StartSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output contains the application ID on which the session was
    # started.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The output contains the ID of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The output contains the ARN of the session.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class StopApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application to stop.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class StopApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # the tags for. Currently, the supported resources are Amazon EMR
    # Serverless applications and job runs.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add to the resource. A tag is an array of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TerminateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that the session belongs to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The ID of the session to terminate.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class TerminateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output contains the application ID on which the session was
    # terminated.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The output contains the ID of the terminated session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  # The aggregate vCPU, memory, and storage resources used from the time job
  # start executing till the time job is terminated, rounded up to the
  # nearest second.
  class TotalResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The aggregated vCPU used per hour from the time job start executing
    # till the time job is terminated.
    member v_cpu_hour : ::Float64, "vCPUHour", converter: AWS::JSON::Float64Converter

    # The aggregated memory used per hour from the time job start executing
    # till the time job is terminated.
    member memory_gb_hour : ::Float64, "memoryGBHour", converter: AWS::JSON::Float64Converter

    # The aggregated storage used per hour from the time job start executing
    # till the time job is terminated.
    member storage_gb_hour : ::Float64, "storageGBHour", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # the tags for. Currently, the supported resources are Amazon EMR
    # Serverless applications and job runs.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to be removed.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application to update.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The client idempotency token of the application to update. Its value
    # must be unique for each request.
    member client_token : ::String, "clientToken", required: true

    # The capacity to initialize when the application is updated.
    member initial_capacity : ::Hash(::String, AWS::EMRServerless::InitialCapacityConfig), "initialCapacity"

    # The maximum capacity to allocate when the application is updated. This
    # is cumulative across all workers at any given point in time during the
    # lifespan of the application. No new resources will be created once any
    # one of the defined limits is hit.
    member maximum_capacity : AWS::EMRServerless::MaximumAllowedResources, "maximumCapacity"

    # The configuration for an application to automatically start on job
    # submission.
    member auto_start_configuration : AWS::EMRServerless::AutoStartConfig, "autoStartConfiguration"

    # The configuration for an application to automatically stop after a
    # certain amount of time being idle.
    member auto_stop_configuration : AWS::EMRServerless::AutoStopConfig, "autoStopConfiguration"

    member network_configuration : AWS::EMRServerless::NetworkConfiguration, "networkConfiguration"

    # The CPU architecture of an application.
    member architecture : (AWS::EMRServerless::Architecture | ::String), "architecture", converter: AWS::EMRServerless::Converters::Architecture

    # The image configuration to be used for all worker types. You can
    # either set this parameter or `imageConfiguration` for each worker type
    # in `WorkerTypeSpecificationInput`.
    member image_configuration : AWS::EMRServerless::ImageConfigurationInput, "imageConfiguration"

    # The key-value pairs that specify worker type to
    # `WorkerTypeSpecificationInput`. This parameter must contain all valid
    # worker types for a Spark or Hive application. Valid worker types
    # include `Driver` and `Executor` for Spark applications and
    # `HiveDriver` and `TezTask` for Hive applications. You can either set
    # image details in this parameter for each worker type, or in
    # `imageConfiguration` for all worker types.
    member worker_type_specifications : ::Hash(::String, AWS::EMRServerless::WorkerTypeSpecificationInput), "workerTypeSpecifications"

    # The interactive configuration object that contains new interactive use
    # cases when the application is updated.
    member interactive_configuration : AWS::EMRServerless::InteractiveConfiguration, "interactiveConfiguration"

    # The Amazon EMR release label for the application. You can change the
    # release label to use a different release of Amazon EMR.
    member release_label : ::String, "releaseLabel"

    # The
    # [Configuration](https://docs.aws.amazon.com/emr-serverless/latest/APIReference/API_Configuration.html)
    # specifications to use when updating an application. Each configuration
    # consists of a classification and properties. This configuration is
    # applied across all the job runs submitted under the application.
    member runtime_configuration : ::Array(AWS::EMRServerless::Configuration), "runtimeConfiguration"

    # The configuration setting for monitoring.
    member monitoring_configuration : AWS::EMRServerless::MonitoringConfiguration, "monitoringConfiguration"

    # The configuration object that allows encrypting local disks.
    member disk_encryption_configuration : AWS::EMRServerless::DiskEncryptionConfiguration, "diskEncryptionConfiguration"

    # The scheduler configuration for batch and streaming jobs running on
    # this application. Supported with release labels emr-7.0.0 and above.
    member scheduler_configuration : AWS::EMRServerless::SchedulerConfiguration, "schedulerConfiguration"

    # Specifies the IAM Identity Center configuration used to enable or
    # disable trusted identity propagation. When provided, this
    # configuration determines how the application interacts with IAM
    # Identity Center for user authentication and access control.
    member identity_center_configuration : AWS::EMRServerless::IdentityCenterConfigurationInput, "identityCenterConfiguration"

    # The configuration object that enables job level cost allocation.
    member job_level_cost_allocation_configuration : AWS::EMRServerless::JobLevelCostAllocationConfiguration, "jobLevelCostAllocationConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", initial_capacity="
      @initial_capacity.inspect(io)
      io << ", maximum_capacity="
      @maximum_capacity.inspect(io)
      io << ", auto_start_configuration="
      @auto_start_configuration.inspect(io)
      io << ", auto_stop_configuration="
      @auto_stop_configuration.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", architecture="
      @architecture.inspect(io)
      io << ", image_configuration="
      @image_configuration.inspect(io)
      io << ", worker_type_specifications="
      @worker_type_specifications.inspect(io)
      io << ", interactive_configuration="
      @interactive_configuration.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", runtime_configuration="
      io << "[REDACTED]"
      io << ", monitoring_configuration="
      @monitoring_configuration.inspect(io)
      io << ", disk_encryption_configuration="
      @disk_encryption_configuration.inspect(io)
      io << ", scheduler_configuration="
      @scheduler_configuration.inspect(io)
      io << ", identity_center_configuration="
      @identity_center_configuration.inspect(io)
      io << ", job_level_cost_allocation_configuration="
      @job_level_cost_allocation_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the updated application.
    member application : AWS::EMRServerless::Application, "application", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The cumulative configuration requirements for every worker instance of
  # the worker type.
  class WorkerResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CPU requirements for every worker instance of the worker type.
    member cpu : ::String, "cpu", required: true

    # **Required.**
    # The memory requirements for every worker instance of the worker type.
    member memory : ::String, "memory", required: true

    # The disk requirements for every worker instance of the worker type.
    member disk : ::String, "disk"

    # The disk type for every worker instance of the work type. Shuffle
    # optimized disks have higher performance characteristics and are better
    # for shuffle heavy workloads. Default is `STANDARD`.
    member disk_type : ::String, "diskType"

    define_shape_methods
  end

  # The specifications for a worker type.
  class WorkerTypeSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The image configuration for a worker type.
    member image_configuration : AWS::EMRServerless::ImageConfiguration, "imageConfiguration"

    define_shape_methods
  end

  # The specifications for a worker type.
  class WorkerTypeSpecificationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The image configuration for a worker type.
    member image_configuration : AWS::EMRServerless::ImageConfigurationInput, "imageConfiguration"

    define_shape_methods
  end
end
