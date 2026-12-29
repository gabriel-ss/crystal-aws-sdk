require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ApplicationDiscoveryService
  # Information about agents that were instructed to start collecting data.
  # Information includes the agent ID, a description of the operation, and
  # whether the agent configuration was updated.
  class AgentConfigurationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The agent ID.
    member agent_id : ::String, "agentId"

    # Information about the status of the `StartDataCollection` and
    # `StopDataCollection` operations. The system has recorded the data
    # collection operation. The agent receives this command the next time it
    # polls for a new command.
    member operation_succeeded : ::Bool, "operationSucceeded", default: false

    # A description of the operation performed.
    member description : ::String, "description"

    define_shape_methods
  end

  # Information about agents associated with the user’s Amazon Web
  # Services account. Information includes agent IDs, IP addresses, media
  # access control (MAC) addresses, agent or collector status, hostname
  # where the agent resides, and agent version for each agent.
  class AgentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The agent or collector ID.
    member agent_id : ::String, "agentId"

    # The name of the host where the agent or collector resides. The host
    # can be a server or virtual machine.
    member host_name : ::String, "hostName"

    # Network details about the host where the agent or collector resides.
    member agent_network_info_list : ::Array(AWS::ApplicationDiscoveryService::AgentNetworkInfo), "agentNetworkInfoList"

    # The ID of the connector.
    member connector_id : ::String, "connectorId"

    # The agent or collector version.
    member version : ::String, "version"

    # The health of the agent.
    member health : (AWS::ApplicationDiscoveryService::AgentStatus | ::String), "health", converter: AWS::ApplicationDiscoveryService::Converters::AgentStatus

    # Time since agent health was reported.
    member last_health_ping_time : ::String, "lastHealthPingTime"

    # Status of the collection process for an agent.
    member collection_status : ::String, "collectionStatus"

    # Type of agent.
    member agent_type : ::String, "agentType"

    # Agent's first registration timestamp in UTC.
    member registered_time : ::String, "registeredTime"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", host_name="
      @host_name.inspect(io)
      io << ", agent_network_info_list="
      io << "[REDACTED]"
      io << ", connector_id="
      @connector_id.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", health="
      @health.inspect(io)
      io << ", last_health_ping_time="
      @last_health_ping_time.inspect(io)
      io << ", collection_status="
      @collection_status.inspect(io)
      io << ", agent_type="
      @agent_type.inspect(io)
      io << ", registered_time="
      @registered_time.inspect(io)
      io << ">"
    end
  end

  # Network details about the host where the agent/collector resides.
  class AgentNetworkInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address for the host where the agent/collector resides.
    member ip_address : ::String, "ipAddress"

    # The MAC address for the host where the agent/collector resides.
    member mac_address : ::String, "macAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_address="
      io << "[REDACTED]"
      io << ", mac_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::AgentStatus, AgentStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Running, "RUNNING", ""},
    {Unknown, "UNKNOWN", ""},
    {Blacklisted, "BLACKLISTED", ""},
    {Shutdown, "SHUTDOWN", ""},
  )

  class AssociateConfigurationItemsToApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration ID of an application with which items are to be
    # associated.
    member application_configuration_id : ::String, "applicationConfigurationId", required: true

    # **Required.**
    # The ID of each configuration item to be associated with an
    # application.
    member configuration_ids : ::Array(::String), "configurationIds", required: true

    define_shape_methods
  end

  class AssociateConfigurationItemsToApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct AuthorizationErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The user does not have permission to perform the action. Check the IAM
  # policy associated with this user.
  class AuthorizationErrorException < ServiceError
    json_error AuthorizationErrorExceptionPayload, message: message, message_key: "message"
  end

  # An object representing the agent or data collector that failed to
  # delete, each containing agentId, errorMessage, and errorCode.
  class BatchDeleteAgentError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the agent or data collector to delete.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The description of the error that occurred for the delete failed
    # agent.
    member error_message : ::String, "errorMessage", required: true

    # **Required.**
    # The type of error that occurred for the delete failed agent. Valid
    # status are: AGENT_IN_USE | NOT_FOUND | INTERNAL_SERVER_ERROR.
    member error_code : (AWS::ApplicationDiscoveryService::DeleteAgentErrorCode | ::String), "errorCode", converter: AWS::ApplicationDiscoveryService::Converters::DeleteAgentErrorCode, required: true

    define_shape_methods
  end

  class BatchDeleteAgentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of agents to delete.
    member delete_agents : ::Array(AWS::ApplicationDiscoveryService::DeleteAgent), "deleteAgents", required: true

    define_shape_methods
  end

  class BatchDeleteAgentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of agent IDs that failed to delete during the deletion task,
    # each paired with an error message.
    member errors : ::Array(AWS::ApplicationDiscoveryService::BatchDeleteAgentError), "errors"

    define_shape_methods
  end

  # A metadata object that represents the deletion task being executed.
  class BatchDeleteConfigurationTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deletion task's unique identifier.
    member task_id : ::String, "taskId"

    # The current execution status of the deletion task. Valid status are:
    # INITIALIZING | VALIDATING | DELETING | COMPLETED | FAILED.
    member status : (AWS::ApplicationDiscoveryService::BatchDeleteConfigurationTaskStatus | ::String), "status", converter: AWS::ApplicationDiscoveryService::Converters::BatchDeleteConfigurationTaskStatus

    # An epoch seconds timestamp (UTC) of when the deletion task was
    # started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # An epoch seconds timestamp (UTC) of when the deletion task was
    # completed or failed.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of configuration item to delete. Supported types are: SERVER.
    member configuration_type : (AWS::ApplicationDiscoveryService::DeletionConfigurationItemType | ::String), "configurationType", converter: AWS::ApplicationDiscoveryService::Converters::DeletionConfigurationItemType

    # The list of configuration IDs that were originally requested to be
    # deleted by the deletion task.
    member requested_configurations : ::Array(::String), "requestedConfigurations"

    # The list of configuration IDs that were successfully deleted by the
    # deletion task.
    member deleted_configurations : ::Array(::String), "deletedConfigurations"

    # A list of configuration IDs that failed to delete during the deletion
    # task, each paired with an error message.
    member failed_configurations : ::Array(AWS::ApplicationDiscoveryService::FailedConfiguration), "failedConfigurations"

    # A list of configuration IDs that produced warnings regarding their
    # deletion, paired with a warning message.
    member deletion_warnings : ::Array(AWS::ApplicationDiscoveryService::DeletionWarning), "deletionWarnings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::BatchDeleteConfigurationTaskStatus, BatchDeleteConfigurationTaskStatus,
    {Initializing, "INITIALIZING", ""},
    {Validating, "VALIDATING", ""},
    {Deleting, "DELETING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Error messages returned for each import task that you deleted as a
  # response for this command.
  class BatchDeleteImportDataError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique import ID associated with the error that occurred.
    member import_task_id : ::String, "importTaskId"

    # The type of error that occurred for a specific import task.
    member error_code : (AWS::ApplicationDiscoveryService::BatchDeleteImportDataErrorCode | ::String), "errorCode", converter: AWS::ApplicationDiscoveryService::Converters::BatchDeleteImportDataErrorCode

    # The description of the error that occurred for a specific import task.
    member error_description : ::String, "errorDescription"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::BatchDeleteImportDataErrorCode, BatchDeleteImportDataErrorCode,
    {NotFound, "NOT_FOUND", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
    {OverLimit, "OVER_LIMIT", ""},
  )

  class BatchDeleteImportDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs for the import tasks that you want to delete.
    member import_task_ids : ::Array(::String), "importTaskIds", required: true

    # Set to `true` to remove the deleted import task from
    # DescribeImportTasks.
    member delete_history : ::Bool, "deleteHistory"

    define_shape_methods
  end

  class BatchDeleteImportDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error messages returned for each import task that you deleted as a
    # response for this command.
    member errors : ::Array(AWS::ApplicationDiscoveryService::BatchDeleteImportDataError), "errors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::ConfigurationItemType, ConfigurationItemType,
    {Server, "SERVER", ""},
    {Process, "PROCESS", ""},
    {Connections, "CONNECTION", ""},
    {Application, "APPLICATION", ""},
  )

  # Tags for a configuration item. Tags are metadata that help you
  # categorize IT assets.
  class ConfigurationTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A type of IT asset to tag.
    member configuration_type : (AWS::ApplicationDiscoveryService::ConfigurationItemType | ::String), "configurationType", converter: AWS::ApplicationDiscoveryService::Converters::ConfigurationItemType

    # The configuration ID for the item to tag. You can specify a list of
    # keys and values.
    member configuration_id : ::String, "configurationId"

    # A type of tag on which to filter. For example, *serverType*.
    member key : ::String, "key"

    # A value on which to filter. For example *key = serverType* and *value
    # = web server*.
    member value : ::String, "value"

    # The time the configuration tag was created in Coordinated Universal
    # Time (UTC).
    member time_of_creation : ::Time, "timeOfCreation", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ConflictErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Conflict error.
  class ConflictErrorException < ServiceError
    json_error ConflictErrorExceptionPayload, message: message, message_key: "message"
  end

  # A list of continuous export descriptions.
  class ContinuousExportDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID assigned to this export.
    member export_id : ::String, "exportId"

    # Describes the status of the export. Can be one of the following
    # values:
    #
    # - START_IN_PROGRESS - setting up resources to start continuous export.
    # - START_FAILED - an error occurred setting up continuous export. To
    #   recover, call start-continuous-export again.
    # - ACTIVE - data is being exported to the customer bucket.
    # - ERROR - an error occurred during export. To fix the issue, call
    #   stop-continuous-export and start-continuous-export.
    # - STOP_IN_PROGRESS - stopping the export.
    # - STOP_FAILED - an error occurred stopping the export. To recover,
    #   call stop-continuous-export again.
    # - INACTIVE - the continuous export has been stopped. Data is no longer
    #   being exported to the customer bucket.
    member status : (AWS::ApplicationDiscoveryService::ContinuousExportStatus | ::String), "status", converter: AWS::ApplicationDiscoveryService::Converters::ContinuousExportStatus

    # Contains information about any errors that have occurred. This data
    # type can have the following values:
    #
    # - ACCESS_DENIED - You don’t have permission to start Data
    #   Exploration in Amazon Athena. Contact your Amazon Web Services
    #   administrator for help. For more information, see [Setting Up Amazon
    #   Web Services Application Discovery
    #   Service](http://docs.aws.amazon.com/application-discovery/latest/userguide/setting-up.html)
    #   in the Application Discovery Service User Guide.
    # - DELIVERY_STREAM_LIMIT_FAILURE - You reached the limit for Amazon
    #   Kinesis Data Firehose delivery streams. Reduce the number of streams
    #   or request a limit increase and try again. For more information, see
    #   [Kinesis Data Streams
    #   Limits](http://docs.aws.amazon.com/streams/latest/dev/service-sizes-and-limits.html)
    #   in the Amazon Kinesis Data Streams Developer Guide.
    # - FIREHOSE_ROLE_MISSING - The Data Exploration feature is in an error
    #   state because your user is missing the Amazon Web
    #   ServicesApplicationDiscoveryServiceFirehose role. Turn on Data
    #   Exploration in Amazon Athena and try again. For more information,
    #   see [Creating the Amazon Web
    #   ServicesApplicationDiscoveryServiceFirehose
    #   Role](https://docs.aws.amazon.com/application-discovery/latest/userguide/security-iam-awsmanpol.html#security-iam-awsmanpol-create-firehose-role)
    #   in the Application Discovery Service User Guide.
    # - FIREHOSE_STREAM_DOES_NOT_EXIST - The Data Exploration feature is in
    #   an error state because your user is missing one or more of the
    #   Kinesis data delivery streams.
    # - INTERNAL_FAILURE - The Data Exploration feature is in an error state
    #   because of an internal failure. Try again later. If this problem
    #   persists, contact Amazon Web Services Support.
    # - LAKE_FORMATION_ACCESS_DENIED - You don't have sufficient lake
    #   formation permissions to start continuous export. For more
    #   information, see [Upgrading Amazon Web Services Glue Data
    #   Permissions to the Amazon Web Services Lake Formation
    #   Model](http://docs.aws.amazon.com/lake-formation/latest/dg/upgrade-glue-lake-formation.html)
    #   in the Amazon Web Services *Lake Formation Developer Guide*. You can
    #   use one of the following two ways to resolve this issue. If you
    #   don’t want to use the Lake Formation permission model, you can
    #   change the default Data Catalog settings to use only Amazon Web
    #   Services Identity and Access Management (IAM) access control for new
    #   databases. For more information, see [Change Data Catalog
    #   Settings](https://docs.aws.amazon.com/lake-formation/latest/dg/getting-started-setup.html#setup-change-cat-settings)
    #   in the *Lake Formation Developer Guide*.
    # - You can give the service-linked IAM roles
    #   AWSServiceRoleForApplicationDiscoveryServiceContinuousExport and
    #   AWSApplicationDiscoveryServiceFirehose the required Lake Formation
    #   permissions. For more information, see [Granting Database
    #   Permissions](https://docs.aws.amazon.com/lake-formation/latest/dg/granting-database-permissions.html)
    #   in the *Lake Formation Developer Guide*.
    #   AWSServiceRoleForApplicationDiscoveryServiceContinuousExport - Grant
    #   database creator permissions, which gives the role database creation
    #   ability and implicit permissions for any created tables. For more
    #   information, see [Implicit Lake Formation
    #   Permissions](https://docs.aws.amazon.com/lake-formation/latest/dg/implicit-permissions.html)
    #   in the *Lake Formation Developer Guide*.
    # - AWSApplicationDiscoveryServiceFirehose - Grant describe permissions
    #   for all tables in the database.
    # - S3_BUCKET_LIMIT_FAILURE - You reached the limit for Amazon S3
    #   buckets. Reduce the number of S3 buckets or request a limit increase
    #   and try again. For more information, see [Bucket Restrictions and
    #   Limitations](http://docs.aws.amazon.com/AmazonS3/latest/dev/BucketRestrictions.html)
    #   in the Amazon Simple Storage Service Developer Guide.
    # - S3_NOT_SIGNED_UP - Your account is not signed up for the Amazon S3
    #   service. You must sign up before you can use Amazon S3. You can sign
    #   up at the following URL:
    #   [https://aws.amazon.com/s3](https://aws.amazon.com/s3).
    member status_detail : ::String, "statusDetail"

    # The name of the s3 bucket where the export data parquet files are
    # stored.
    member s3_bucket : ::String, "s3Bucket"

    # The timestamp representing when the continuous export was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that represents when this continuous export was stopped.
    member stop_time : ::Time, "stopTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of data collector used to gather this data (currently only
    # offered for AGENT).
    member data_source : (AWS::ApplicationDiscoveryService::DataSource | ::String), "dataSource", converter: AWS::ApplicationDiscoveryService::Converters::DataSource

    # An object which describes how the data is stored.
    #
    # - `databaseName` - the name of the Glue database used to store the
    #   schema.
    member schema_storage_config : ::Hash(::String, ::String), "schemaStorageConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::ContinuousExportStatus, ContinuousExportStatus,
    {StartInProgress, "START_IN_PROGRESS", ""},
    {StartFailed, "START_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Error, "ERROR", ""},
    {StopInProgress, "STOP_IN_PROGRESS", ""},
    {StopFailed, "STOP_FAILED", ""},
    {Inactive, "INACTIVE", ""},
  )

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application to be created.
    member name : ::String, "name", required: true

    # The description of the application to be created.
    member description : ::String, "description"

    # The name of the migration wave of the application to be created.
    member wave : ::String, "wave"

    define_shape_methods
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration ID of an application to be created.
    member configuration_id : ::String, "configurationId"

    define_shape_methods
  end

  class CreateTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of configuration items that you want to tag.
    member configuration_ids : ::Array(::String), "configurationIds", required: true

    # **Required.**
    # Tags that you want to associate with one or more configuration items.
    # Specify the tags that you want to create in a *key*-*value* format.
    # For example:
    #
    # `{"key": "serverType", "value": "webServer"}`
    member tags : ::Array(AWS::ApplicationDiscoveryService::Tag), "tags", required: true

    define_shape_methods
  end

  class CreateTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Inventory data for installed discovery agents.
  class CustomerAgentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Number of active discovery agents.
    member active_agents : ::Int32, "activeAgents", default: 0, required: true

    # **Required.**
    # Number of healthy discovery agents
    member healthy_agents : ::Int32, "healthyAgents", default: 0, required: true

    # **Required.**
    # Number of blacklisted discovery agents.
    member black_listed_agents : ::Int32, "blackListedAgents", default: 0, required: true

    # **Required.**
    # Number of discovery agents with status SHUTDOWN.
    member shutdown_agents : ::Int32, "shutdownAgents", default: 0, required: true

    # **Required.**
    # Number of unhealthy discovery agents.
    member unhealthy_agents : ::Int32, "unhealthyAgents", default: 0, required: true

    # **Required.**
    # Total number of discovery agents.
    member total_agents : ::Int32, "totalAgents", default: 0, required: true

    # **Required.**
    # Number of unknown discovery agents.
    member unknown_agents : ::Int32, "unknownAgents", default: 0, required: true

    define_shape_methods
  end

  # The inventory data for installed Agentless Collector collectors.
  class CustomerAgentlessCollectorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of active Agentless Collector collectors.
    member active_agentless_collectors : ::Int32, "activeAgentlessCollectors", default: 0, required: true

    # **Required.**
    # The number of healthy Agentless Collector collectors.
    member healthy_agentless_collectors : ::Int32, "healthyAgentlessCollectors", default: 0, required: true

    # **Required.**
    # The number of deny-listed Agentless Collector collectors.
    member deny_listed_agentless_collectors : ::Int32, "denyListedAgentlessCollectors", default: 0, required: true

    # **Required.**
    # The number of Agentless Collector collectors with `SHUTDOWN` status.
    member shutdown_agentless_collectors : ::Int32, "shutdownAgentlessCollectors", default: 0, required: true

    # **Required.**
    # The number of unhealthy Agentless Collector collectors.
    member unhealthy_agentless_collectors : ::Int32, "unhealthyAgentlessCollectors", default: 0, required: true

    # **Required.**
    # The total number of Agentless Collector collectors.
    member total_agentless_collectors : ::Int32, "totalAgentlessCollectors", default: 0, required: true

    # **Required.**
    # The number of unknown Agentless Collector collectors.
    member unknown_agentless_collectors : ::Int32, "unknownAgentlessCollectors", default: 0, required: true

    define_shape_methods
  end

  # Inventory data for installed discovery connectors.
  class CustomerConnectorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Number of active discovery connectors.
    member active_connectors : ::Int32, "activeConnectors", default: 0, required: true

    # **Required.**
    # Number of healthy discovery connectors.
    member healthy_connectors : ::Int32, "healthyConnectors", default: 0, required: true

    # **Required.**
    # Number of blacklisted discovery connectors.
    member black_listed_connectors : ::Int32, "blackListedConnectors", default: 0, required: true

    # **Required.**
    # Number of discovery connectors with status SHUTDOWN,
    member shutdown_connectors : ::Int32, "shutdownConnectors", default: 0, required: true

    # **Required.**
    # Number of unhealthy discovery connectors.
    member unhealthy_connectors : ::Int32, "unhealthyConnectors", default: 0, required: true

    # **Required.**
    # Total number of discovery connectors.
    member total_connectors : ::Int32, "totalConnectors", default: 0, required: true

    # **Required.**
    # Number of unknown discovery connectors.
    member unknown_connectors : ::Int32, "unknownConnectors", default: 0, required: true

    define_shape_methods
  end

  # The inventory data for installed Migration Evaluator collectors.
  class CustomerMeCollectorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of active Migration Evaluator collectors.
    member active_me_collectors : ::Int32, "activeMeCollectors", default: 0, required: true

    # **Required.**
    # The number of healthy Migration Evaluator collectors.
    member healthy_me_collectors : ::Int32, "healthyMeCollectors", default: 0, required: true

    # **Required.**
    # The number of deny-listed Migration Evaluator collectors.
    member deny_listed_me_collectors : ::Int32, "denyListedMeCollectors", default: 0, required: true

    # **Required.**
    # The number of Migration Evaluator collectors with `SHUTDOWN` status.
    member shutdown_me_collectors : ::Int32, "shutdownMeCollectors", default: 0, required: true

    # **Required.**
    # The number of unhealthy Migration Evaluator collectors.
    member unhealthy_me_collectors : ::Int32, "unhealthyMeCollectors", default: 0, required: true

    # **Required.**
    # The total number of Migration Evaluator collectors.
    member total_me_collectors : ::Int32, "totalMeCollectors", default: 0, required: true

    # **Required.**
    # The number of unknown Migration Evaluator collectors.
    member unknown_me_collectors : ::Int32, "unknownMeCollectors", default: 0, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::DataSource, DataSource,
    {Agent, "AGENT", ""},
  )

  # An object representing the agent or data collector to be deleted along
  # with the optional configurations for error handling.
  class DeleteAgent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the agent or data collector to delete.
    member agent_id : ::String, "agentId", required: true

    # Optional flag used to force delete an agent or data collector. It is
    # needed to delete any agent in HEALTHY/UNHEALTHY/RUNNING status. Note
    # that deleting an agent that is actively reporting health causes it to
    # be re-registered with a different agent ID after data collector
    # re-connects with Amazon Web Services.
    member force : ::Bool, "force", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::DeleteAgentErrorCode, DeleteAgentErrorCode,
    {NotFound, "NOT_FOUND", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
    {AgentInUse, "AGENT_IN_USE", ""},
  )

  class DeleteApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration ID of an application to be deleted.
    member configuration_ids : ::Array(::String), "configurationIds", required: true

    define_shape_methods
  end

  class DeleteApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of configuration items with tags that you want to delete.
    member configuration_ids : ::Array(::String), "configurationIds", required: true

    # Tags that you want to delete from one or more configuration items.
    # Specify the tags that you want to delete in a *key*-*value* format.
    # For example:
    #
    # `{"key": "serverType", "value": "webServer"}`
    member tags : ::Array(AWS::ApplicationDiscoveryService::Tag), "tags"

    define_shape_methods
  end

  class DeleteTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::DeletionConfigurationItemType, DeletionConfigurationItemType,
    {Server, "SERVER", ""},
  )

  # A configuration ID paired with a warning message.
  class DeletionWarning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the configuration that produced a warning.
    member configuration_id : ::String, "configurationId"

    # The integer warning code associated with the warning message.
    member warning_code : ::Int32, "warningCode", default: 0

    # A descriptive message of the warning the associated configuration ID
    # produced.
    member warning_text : ::String, "warningText"

    define_shape_methods
  end

  class DescribeAgentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The agent or the collector IDs for which you want information. If you
    # specify no IDs, the system returns information about all
    # agents/collectors associated with your user.
    member agent_ids : ::Array(::String), "agentIds"

    # You can filter the request using various logical operators and a
    # *key*-*value* format. For example:
    #
    # `{"key": "collectionStatus", "value": "STARTED"}`
    member filters : ::Array(AWS::ApplicationDiscoveryService::Filter), "filters"

    # The total number of agents/collectors to return in a single page of
    # output. The maximum value is 100.
    member max_results : ::Int32, "maxResults"

    # Token to retrieve the next set of results. For example, if you
    # previously specified 100 IDs for `DescribeAgentsRequest$agentIds` but
    # set `DescribeAgentsRequest$maxResults` to 10, you received a set of 10
    # results along with a token. Use that token in this query to get the
    # next set of 10.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeAgentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists agents or the collector by ID or lists all agents/collectors
    # associated with your user, if you did not specify an agent/collector
    # ID. The output includes agent/collector IDs, IP addresses, media
    # access control (MAC) addresses, agent/collector health, host name
    # where the agent/collector resides, and the version number of each
    # agent/collector.
    member agents_info : ::Array(AWS::ApplicationDiscoveryService::AgentInfo), "agentsInfo"

    # Token to retrieve the next set of results. For example, if you
    # specified 100 IDs for `DescribeAgentsRequest$agentIds` but set
    # `DescribeAgentsRequest$maxResults` to 10, you received a set of 10
    # results along with this token. Use this token in the next query to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agents_info="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeBatchDeleteConfigurationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the task to delete.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  class DescribeBatchDeleteConfigurationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `BatchDeleteConfigurationTask` that represents the deletion task
    # being executed.
    member task : AWS::ApplicationDiscoveryService::BatchDeleteConfigurationTask, "task"

    define_shape_methods
  end

  class DescribeConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more configuration IDs.
    member configuration_ids : ::Array(::String), "configurationIds", required: true

    define_shape_methods
  end

  class DescribeConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A key in the response map. The value is an array of data.
    member configurations : ::Array(::Hash(::String, ::String)), "configurations"

    define_shape_methods
  end

  class DescribeContinuousExportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique IDs assigned to the exports.
    member export_ids : ::Array(::String), "exportIds"

    # A number between 1 and 100 specifying the maximum number of continuous
    # export descriptions returned.
    member max_results : ::Int32, "maxResults"

    # The token from the previous call to `DescribeExportTasks`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeContinuousExportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of continuous export descriptions.
    member descriptions : ::Array(AWS::ApplicationDiscoveryService::ContinuousExportDescription), "descriptions"

    # The token from the previous call to `DescribeExportTasks`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeExportConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of continuous export IDs to search for.
    member export_ids : ::Array(::String), "exportIds"

    # A number between 1 and 100 specifying the maximum number of continuous
    # export descriptions returned.
    member max_results : ::Int32, "maxResults"

    # The token from the previous call to describe-export-tasks.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeExportConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member exports_info : ::Array(AWS::ApplicationDiscoveryService::ExportInfo), "exportsInfo"

    # The token from the previous call to describe-export-tasks.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeExportTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more unique identifiers used to query the status of an export
    # request.
    member export_ids : ::Array(::String), "exportIds"

    # One or more filters.
    #
    # - `AgentId` - ID of the agent whose collected data will be exported
    member filters : ::Array(AWS::ApplicationDiscoveryService::ExportFilter), "filters"

    # The maximum number of volume results returned by `DescribeExportTasks`
    # in paginated output. When this parameter is used,
    # `DescribeExportTasks` only returns `maxResults` results in a single
    # page along with a `nextToken` response element.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated
    # `DescribeExportTasks` request where `maxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeExportTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains one or more sets of export request details. When the status
    # of a request is `SUCCEEDED`, the response includes a URL for an Amazon
    # S3 bucket where you can view the data in a CSV file.
    member exports_info : ::Array(AWS::ApplicationDiscoveryService::ExportInfo), "exportsInfo"

    # The `nextToken` value to include in a future `DescribeExportTasks`
    # request. When the results of a `DescribeExportTasks` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImportTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of name-value pairs that you provide to filter the results
    # for the `DescribeImportTask` request to a specific subset of results.
    # Currently, wildcard values aren't supported for filters.
    member filters : ::Array(AWS::ApplicationDiscoveryService::ImportTaskFilter), "filters"

    # The maximum number of results that you want this request to return, up
    # to 100.
    member max_results : ::Int32, "maxResults"

    # The token to request a specific page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImportTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to request the next page of results.
    member next_token : ::String, "nextToken"

    # A returned array of import tasks that match any applied filters, up to
    # the specified number of maximum results.
    member tasks : ::Array(AWS::ApplicationDiscoveryService::ImportTask), "tasks"

    define_shape_methods
  end

  class DescribeTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # You can filter the list using a *key*-*value* format. You can separate
    # these items by using logical operators. Allowed filters include
    # `tagKey`, `tagValue`, and `configurationId`.
    member filters : ::Array(AWS::ApplicationDiscoveryService::TagFilter), "filters"

    # The total number of items to return in a single page of output. The
    # maximum value is 100.
    member max_results : ::Int32, "maxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Depending on the input, this is a list of configuration items tagged
    # with a specific tag, or a list of tags for a specific configuration
    # item.
    member tags : ::Array(AWS::ApplicationDiscoveryService::ConfigurationTag), "tags"

    # The call returns a token. Use this token to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DisassociateConfigurationItemsFromApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration ID of an application from which each item is
    # disassociated.
    member application_configuration_id : ::String, "applicationConfigurationId", required: true

    # **Required.**
    # Configuration ID of each item to be disassociated from an application.
    member configuration_ids : ::Array(::String), "configurationIds", required: true

    define_shape_methods
  end

  class DisassociateConfigurationItemsFromApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Indicates that the exported data must include EC2 instance type matches
  # for on-premises servers that are discovered through Amazon Web Services
  # Application Discovery Service.
  class Ec2RecommendationsExportPreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If set to true, the export
    # [preferences](https://docs.aws.amazon.com/application-discovery/latest/APIReference/API_StartExportTask.html#API_StartExportTask_RequestSyntax)
    # is set to `Ec2RecommendationsExportPreferences`.
    member enabled : ::Bool, "enabled", default: false

    # The recommended EC2 instance type that matches the CPU usage metric of
    # server performance data.
    member cpu_performance_metric_basis : AWS::ApplicationDiscoveryService::UsageMetricBasis, "cpuPerformanceMetricBasis"

    # The recommended EC2 instance type that matches the Memory usage metric
    # of server performance data.
    member ram_performance_metric_basis : AWS::ApplicationDiscoveryService::UsageMetricBasis, "ramPerformanceMetricBasis"

    # The target tenancy to use for your recommended EC2 instances.
    member tenancy : (AWS::ApplicationDiscoveryService::Tenancy | ::String), "tenancy", converter: AWS::ApplicationDiscoveryService::Converters::Tenancy

    # An array of instance types to exclude from recommendations.
    member excluded_instance_types : ::Array(::String), "excludedInstanceTypes"

    # The target Amazon Web Services Region for the recommendations. You can
    # use any of the Region codes available for the chosen service, as
    # listed in [Amazon Web Services service
    # endpoints](https://docs.aws.amazon.com/general/latest/gr/rande.html)
    # in the *Amazon Web Services General Reference*.
    member preferred_region : ::String, "preferredRegion"

    # The contract type for a reserved instance. If blank, we assume an
    # On-Demand instance is preferred.
    member reserved_instance_options : AWS::ApplicationDiscoveryService::ReservedInstanceOptions, "reservedInstanceOptions"

    define_shape_methods
  end

  class ExportConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier that you can use to query the export status.
    member export_id : ::String, "exportId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::ExportDataFormat, ExportDataFormat,
    {Csv, "CSV", ""},
  )

  # Used to select which agent's data is to be exported. A single agent ID
  # may be selected for export using the
  # [StartExportTask](http://docs.aws.amazon.com/application-discovery/latest/APIReference/API_StartExportTask.html)
  # action.
  class ExportFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A single `ExportFilter` name. Supported filters: `agentIds`.
    member name : ::String, "name", required: true

    # **Required.**
    # A single agent ID for a Discovery Agent. An agent ID can be found
    # using the
    # [DescribeAgents](http://docs.aws.amazon.com/application-discovery/latest/APIReference/API_DescribeAgents.html)
    # action. Typically an ADS agent ID is in the form
    # `o-0123456789abcdef0`.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # Supported condition: `EQUALS`
    member condition : ::String, "condition", required: true

    define_shape_methods
  end

  # Information regarding the export status of discovered data. The value is
  # an array of objects.
  class ExportInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier used to query an export.
    member export_id : ::String, "exportId", required: true

    # **Required.**
    # The status of the data export job.
    member export_status : (AWS::ApplicationDiscoveryService::ExportStatus | ::String), "exportStatus", converter: AWS::ApplicationDiscoveryService::Converters::ExportStatus, required: true

    # **Required.**
    # A status message provided for API callers.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # The time that the data export was initiated.
    member export_request_time : ::Time, "exportRequestTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A URL for an Amazon S3 bucket where you can review the exported data.
    # The URL is displayed only if the export succeeded.
    member configurations_download_url : ::String, "configurationsDownloadUrl"

    # If true, the export of agent information exceeded the size limit for a
    # single export and the exported data is incomplete for the requested
    # time range. To address this, select a smaller time range for the
    # export by using `startDate` and `endDate`.
    member is_truncated : ::Bool, "isTruncated", default: false

    # The value of `startTime` parameter in the `StartExportTask` request.
    # If no `startTime` was requested, this result does not appear in
    # `ExportInfo`.
    member requested_start_time : ::Time, "requestedStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The `endTime` used in the `StartExportTask` request. If no `endTime`
    # was requested, this result does not appear in `ExportInfo`.
    member requested_end_time : ::Time, "requestedEndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Indicates the type of data that is being exported. Only one
  # `ExportPreferences` can be enabled for a
  # [StartExportTask](https://docs.aws.amazon.com/application-discovery/latest/APIReference/API_StartExportTask.html)
  # action.
  module ExportPreferences
    module Readers
      define_variant_readers(
        {as_ec2_recommendations_preferences, Variants::Ec2RecommendationsPreferences, AWS::ApplicationDiscoveryService::Ec2RecommendationsExportPreferences},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # If enabled, exported data includes EC2 instance type matches for
      # on-premises servers discovered through Amazon Web Services Application
      # Discovery Service.
      class Ec2RecommendationsPreferences
        getter value : AWS::ApplicationDiscoveryService::Ec2RecommendationsExportPreferences

        def initialize(@value : AWS::ApplicationDiscoveryService::Ec2RecommendationsExportPreferences)
        end

        include Readers
        override_variant_reader(as_ec2_recommendations_preferences, AWS::ApplicationDiscoveryService::Ec2RecommendationsExportPreferences)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationDiscoveryService::Ec2RecommendationsExportPreferences.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Ec2RecommendationsPreferences | Unknown

    define_variant_factories(
      {ec2_recommendations_preferences, Ec2RecommendationsPreferences, AWS::ApplicationDiscoveryService::Ec2RecommendationsExportPreferences},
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
                 when "ec2RecommendationsPreferences" then Variants::Ec2RecommendationsPreferences.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExportPreferences",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExportPreferences",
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
              in Variants::Ec2RecommendationsPreferences then "ec2RecommendationsPreferences"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationDiscoveryService::ExportPreferences::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationDiscoveryService::ExportPreferences.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationDiscoveryService::ExportPreferences.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationDiscoveryService::ExportPreferences.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationDiscoveryService::ExportPreferences.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::ExportStatus, ExportStatus,
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  # A configuration ID paired with an error message.
  class FailedConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the configuration the failed to delete.
    member configuration_id : ::String, "configurationId"

    # The integer error code associated with the error message.
    member error_status_code : ::Int32, "errorStatusCode", default: 0

    # A descriptive message indicating why the associated configuration
    # failed to delete.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::FileClassification, FileClassification,
    {ModelizeitExport, "MODELIZEIT_EXPORT", ""},
    {RvtoolsExport, "RVTOOLS_EXPORT", ""},
    {VmwareNsxExport, "VMWARE_NSX_EXPORT", ""},
    {ImportTemplate, "IMPORT_TEMPLATE", ""},
  )

  # A filter that can use conditional operators.
  #
  # For more information about filters, see [Querying Discovered
  # Configuration
  # Items](https://docs.aws.amazon.com/application-discovery/latest/userguide/discovery-api-queries.html)
  # in the *Amazon Web Services Application Discovery Service User Guide*.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member name : ::String, "name", required: true

    # **Required.**
    # A string value on which to filter. For example, if you choose the
    # `destinationServer.osVersion` filter name, you could specify `Ubuntu`
    # for the value.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # A conditional operator. The following operators are valid: EQUALS,
    # NOT_EQUALS, CONTAINS, NOT_CONTAINS. If you specify multiple filters,
    # the system utilizes all filters as though concatenated by *AND*. If
    # you specify multiple values for a particular filter, the system
    # differentiates the values using *OR*. Calling either
    # *DescribeConfigurations* or *ListConfigurations* returns attributes of
    # matching configuration items.
    member condition : ::String, "condition", required: true

    define_shape_methods
  end

  class GetDiscoverySummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetDiscoverySummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of servers discovered.
    member servers : ::Int64, "servers", default: 0_i64

    # The number of applications discovered.
    member applications : ::Int64, "applications", default: 0_i64

    # The number of servers mapped to applications.
    member servers_mapped_to_applications : ::Int64, "serversMappedToApplications", default: 0_i64

    # The number of servers mapped to tags.
    member servers_mappedto_tags : ::Int64, "serversMappedtoTags", default: 0_i64

    # Details about discovered agents, including agent status and health.
    member agent_summary : AWS::ApplicationDiscoveryService::CustomerAgentInfo, "agentSummary"

    # Details about discovered connectors, including connector status and
    # health.
    member connector_summary : AWS::ApplicationDiscoveryService::CustomerConnectorInfo, "connectorSummary"

    # Details about Migration Evaluator collectors, including collector
    # status and health.
    member me_collector_summary : AWS::ApplicationDiscoveryService::CustomerMeCollectorInfo, "meCollectorSummary"

    # Details about Agentless Collector collectors, including status.
    member agentless_collector_summary : AWS::ApplicationDiscoveryService::CustomerAgentlessCollectorInfo, "agentlessCollectorSummary"

    define_shape_methods
  end

  struct HomeRegionNotSetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The home Region is not set. Set the home Region to continue.
  class HomeRegionNotSetException < ServiceError
    json_error HomeRegionNotSetExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::ImportStatus, ImportStatus,
    {ImportInProgress, "IMPORT_IN_PROGRESS", ""},
    {ImportComplete, "IMPORT_COMPLETE", ""},
    {ImportCompleteWithErrors, "IMPORT_COMPLETE_WITH_ERRORS", ""},
    {ImportFailed, "IMPORT_FAILED", ""},
    {ImportFailedServerLimitExceeded, "IMPORT_FAILED_SERVER_LIMIT_EXCEEDED", ""},
    {ImportFailedRecordLimitExceeded, "IMPORT_FAILED_RECORD_LIMIT_EXCEEDED", ""},
    {ImportFailedUnsupportedFileType, "IMPORT_FAILED_UNSUPPORTED_FILE_TYPE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteFailedLimitExceeded, "DELETE_FAILED_LIMIT_EXCEEDED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # An array of information related to the import task request that includes
  # status information, times, IDs, the Amazon S3 Object URL for the import
  # file, and more.
  class ImportTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID for a specific import task. These IDs aren't globally
    # unique, but they are unique within an Amazon Web Services account.
    member import_task_id : ::String, "importTaskId"

    # A unique token used to prevent the same import request from occurring
    # more than once. If you didn't provide a token, a token was
    # automatically generated when the import task request was sent.
    member client_request_token : ::String, "clientRequestToken"

    # A descriptive name for an import task. You can use this name to filter
    # future requests related to this import task, such as identifying
    # applications and servers that were included in this import task. We
    # recommend that you use a meaningful name for each import task.
    member name : ::String, "name"

    # The URL for your import file that you've uploaded to Amazon S3.
    member import_url : ::String, "importUrl"

    # The status of the import task. An import can have the status of
    # `IMPORT_COMPLETE` and still have some records fail to import from the
    # overall request. More information can be found in the downloadable
    # archive defined in the `errorsAndFailedEntriesZip` field, or in the
    # Migration Hub management console.
    member status : (AWS::ApplicationDiscoveryService::ImportStatus | ::String), "status", converter: AWS::ApplicationDiscoveryService::Converters::ImportStatus

    # The time that the import task request was made, presented in the Unix
    # time stamp format.
    member import_request_time : ::Time, "importRequestTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the import task request finished, presented in the Unix
    # time stamp format.
    member import_completion_time : ::Time, "importCompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the import task request was deleted, presented in the
    # Unix time stamp format.
    member import_deleted_time : ::Time, "importDeletedTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of file detected by the import task.
    member file_classification : (AWS::ApplicationDiscoveryService::FileClassification | ::String), "fileClassification", converter: AWS::ApplicationDiscoveryService::Converters::FileClassification

    # The total number of server records in the import file that were
    # successfully imported.
    member server_import_success : ::Int32, "serverImportSuccess", default: 0

    # The total number of server records in the import file that failed to
    # be imported.
    member server_import_failure : ::Int32, "serverImportFailure", default: 0

    # The total number of application records in the import file that were
    # successfully imported.
    member application_import_success : ::Int32, "applicationImportSuccess", default: 0

    # The total number of application records in the import file that failed
    # to be imported.
    member application_import_failure : ::Int32, "applicationImportFailure", default: 0

    # A link to a compressed archive folder (in the ZIP format) that
    # contains an error log and a file of failed records. You can use these
    # two files to quickly identify records that failed, why they failed,
    # and correct those records. Afterward, you can upload the corrected
    # file to your Amazon S3 bucket and create another import task request.
    #
    # This field also includes authorization information so you can confirm
    # the authenticity of the compressed archive before you download it.
    #
    # If some records failed to be imported we recommend that you correct
    # the records in the failed entries file and then imports that failed
    # entries file. This prevents you from having to correct and update the
    # larger original file and attempt importing it again.
    member errors_and_failed_entries_zip : ::String, "errorsAndFailedEntriesZip"

    define_shape_methods
  end

  # A name-values pair of elements you can use to filter the results when
  # querying your import tasks. Currently, wildcards are not supported for
  # filters.
  #
  # **Note:**
  #
  # When filtering by import status, all other filter values are ignored.
  class ImportTaskFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name, status, or import task ID for a specific import task.
    member name : (AWS::ApplicationDiscoveryService::ImportTaskFilterName | ::String), "name", converter: AWS::ApplicationDiscoveryService::Converters::ImportTaskFilterName

    # An array of strings that you can provide to match against a specific
    # name, status, or import task ID to filter the results for your import
    # task queries.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::ImportTaskFilterName, ImportTaskFilterName,
    {ImportTaskId, "IMPORT_TASK_ID", ""},
    {Status, "STATUS", ""},
    {Name, "NAME", ""},
    {FileClassification, "FILE_CLASSIFICATION", ""},
  )

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more parameters are not valid. Verify the parameters and try
  # again.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The value of one or more parameters are either invalid or out of range.
  # Verify the parameter values and try again.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The limit of 200 configuration IDs per request has been exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid configuration identified by Application Discovery Service.
    member configuration_type : (AWS::ApplicationDiscoveryService::ConfigurationItemType | ::String), "configurationType", converter: AWS::ApplicationDiscoveryService::Converters::ConfigurationItemType, required: true

    # You can filter the request using various logical operators and a
    # *key*-*value* format. For example:
    #
    # `{"key": "serverType", "value": "webServer"}`
    #
    # For a complete list of filter options and guidance about using them
    # with this action, see [Using the ListConfigurations
    # Action](https://docs.aws.amazon.com/application-discovery/latest/userguide/discovery-api-queries.html#ListConfigurations)
    # in the *Amazon Web Services Application Discovery Service User Guide*.
    member filters : ::Array(AWS::ApplicationDiscoveryService::Filter), "filters"

    # The total number of items to return. The maximum value is 100.
    member max_results : ::Int32, "maxResults"

    # Token to retrieve the next set of results. For example, if a previous
    # call to ListConfigurations returned 100 items, but you set
    # `ListConfigurationsRequest$maxResults` to 10, you received a set of 10
    # results along with a token. Use that token in this query to get the
    # next set of 10.
    member next_token : ::String, "nextToken"

    # Certain filter criteria return output that can be sorted in ascending
    # or descending order. For a list of output characteristics for each
    # filter, see [Using the ListConfigurations
    # Action](https://docs.aws.amazon.com/application-discovery/latest/userguide/discovery-api-queries.html#ListConfigurations)
    # in the *Amazon Web Services Application Discovery Service User Guide*.
    member order_by : ::Array(AWS::ApplicationDiscoveryService::OrderByElement), "orderBy"

    define_shape_methods
  end

  class ListConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns configuration details, including the configuration ID,
    # attribute names, and attribute values.
    member configurations : ::Array(::Hash(::String, ::String)), "configurations"

    # Token to retrieve the next set of results. For example, if your call
    # to ListConfigurations returned 100 items, but you set
    # `ListConfigurationsRequest$maxResults` to 10, you received a set of 10
    # results along with this token. Use this token in the next query to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServerNeighborsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration ID of the server for which neighbors are being listed.
    member configuration_id : ::String, "configurationId", required: true

    # Flag to indicate if port and protocol information is needed as part of
    # the response.
    member port_information_needed : ::Bool, "portInformationNeeded"

    # List of configuration IDs to test for one-hop-away.
    member neighbor_configuration_ids : ::Array(::String), "neighborConfigurationIds"

    # Maximum number of results to return in a single page of output.
    member max_results : ::Int32, "maxResults"

    # Token to retrieve the next set of results. For example, if you
    # previously specified 100 IDs for
    # `ListServerNeighborsRequest$neighborConfigurationIds` but set
    # `ListServerNeighborsRequest$maxResults` to 10, you received a set of
    # 10 results along with a token. Use that token in this query to get the
    # next set of 10.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServerNeighborsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of distinct servers that are one hop away from the given server.
    member neighbors : ::Array(AWS::ApplicationDiscoveryService::NeighborConnectionDetail), "neighbors", required: true

    # Token to retrieve the next set of results. For example, if you
    # specified 100 IDs for
    # `ListServerNeighborsRequest$neighborConfigurationIds` but set
    # `ListServerNeighborsRequest$maxResults` to 10, you received a set of
    # 10 results along with this token. Use this token in the next query to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken"

    # Count of distinct servers that are one hop away from the given server.
    member known_dependency_count : ::Int64, "knownDependencyCount", default: 0_i64

    define_shape_methods
  end

  # Details about neighboring servers.
  class NeighborConnectionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the server that opened the network connection.
    member source_server_id : ::String, "sourceServerId", required: true

    # **Required.**
    # The ID of the server that accepted the network connection.
    member destination_server_id : ::String, "destinationServerId", required: true

    # **Required.**
    # The number of open network connections with the neighboring server.
    member connections_count : ::Int64, "connectionsCount", default: 0_i64, required: true

    # The destination network port for the connection.
    member destination_port : ::Int32, "destinationPort"

    # The network protocol used for the connection.
    member transport_protocol : ::String, "transportProtocol"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::OfferingClass, OfferingClass,
    {Standard, "STANDARD", ""},
    {Convertible, "CONVERTIBLE", ""},
  )

  struct OperationNotPermittedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This operation is not permitted.
  class OperationNotPermittedException < ServiceError
    json_error OperationNotPermittedExceptionPayload, message: message, message_key: "message"
  end

  # A field and direction for ordered output.
  class OrderByElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field on which to order.
    member field_name : ::String, "fieldName", required: true

    # Ordering direction.
    member sort_order : (AWS::ApplicationDiscoveryService::OrderString | ::String), "sortOrder", converter: AWS::ApplicationDiscoveryService::Converters::OrderString

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::PurchasingOption, PurchasingOption,
    {AllUpfront, "ALL_UPFRONT", ""},
    {PartialUpfront, "PARTIAL_UPFRONT", ""},
    {NoUpfront, "NO_UPFRONT", ""},
  )

  # Used to provide Reserved Instance preferences for the recommendation.
  class ReservedInstanceOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payment plan to use for your Reserved Instance.
    member purchasing_option : (AWS::ApplicationDiscoveryService::PurchasingOption | ::String), "purchasingOption", converter: AWS::ApplicationDiscoveryService::Converters::PurchasingOption, required: true

    # **Required.**
    # The flexibility to change the instance types needed for your Reserved
    # Instance.
    member offering_class : (AWS::ApplicationDiscoveryService::OfferingClass | ::String), "offeringClass", converter: AWS::ApplicationDiscoveryService::Converters::OfferingClass, required: true

    # **Required.**
    # The preferred duration of the Reserved Instance term.
    member term_length : (AWS::ApplicationDiscoveryService::TermLength | ::String), "termLength", converter: AWS::ApplicationDiscoveryService::Converters::TermLength, required: true

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This issue occurs when the same `clientRequestToken` is used with the
  # `StartImportTask` action, but with different parameters. For example,
  # you use the same request token but have two different import URLs, you
  # can encounter this issue. If the import tasks are meant to be different,
  # use a different `clientRequestToken`, and try again.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified configuration ID was not located. Verify the configuration
  # ID and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServerInternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The server experienced an internal error. Try again.
  class ServerInternalErrorException < ServiceError
    json_error ServerInternalErrorExceptionPayload, message: message, message_key: "message"
  end

  class StartBatchDeleteConfigurationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of configuration item to delete. Supported types are: SERVER.
    member configuration_type : (AWS::ApplicationDiscoveryService::DeletionConfigurationItemType | ::String), "configurationType", converter: AWS::ApplicationDiscoveryService::Converters::DeletionConfigurationItemType, required: true

    # **Required.**
    # The list of configuration IDs that will be deleted by the task.
    member configuration_ids : ::Array(::String), "configurationIds", required: true

    define_shape_methods
  end

  class StartBatchDeleteConfigurationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier associated with the newly started deletion task.
    member task_id : ::String, "taskId"

    define_shape_methods
  end

  class StartContinuousExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartContinuousExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID assigned to this export.
    member export_id : ::String, "exportId"

    # The name of the s3 bucket where the export data parquet files are
    # stored.
    member s3_bucket : ::String, "s3Bucket"

    # The timestamp representing when the continuous export was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of data collector used to gather this data (currently only
    # offered for AGENT).
    member data_source : (AWS::ApplicationDiscoveryService::DataSource | ::String), "dataSource", converter: AWS::ApplicationDiscoveryService::Converters::DataSource

    # A dictionary which describes how the data is stored.
    #
    # - `databaseName` - the name of the Glue database used to store the
    #   schema.
    member schema_storage_config : ::Hash(::String, ::String), "schemaStorageConfig"

    define_shape_methods
  end

  class StartDataCollectionByAgentIdsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the agents from which to start collecting data. If you send
    # a request to an agent ID that you do not have permission to contact,
    # according to your Amazon Web Services account, the service does not
    # throw an exception. Instead, it returns the error in the *Description*
    # field. If you send a request to multiple agents and you do not have
    # permission to contact some of those agents, the system does not throw
    # an exception. Instead, the system shows `Failed` in the *Description*
    # field.
    member agent_ids : ::Array(::String), "agentIds", required: true

    define_shape_methods
  end

  class StartDataCollectionByAgentIdsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about agents that were instructed to start collecting
    # data. Information includes the agent ID, a description of the
    # operation performed, and whether the agent configuration was updated.
    member agents_configuration_status : ::Array(AWS::ApplicationDiscoveryService::AgentConfigurationStatus), "agentsConfigurationStatus"

    define_shape_methods
  end

  class StartExportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The file format for the returned export data. Default value is `CSV`.
    # **Note:** *The* `GRAPHML` *option has been deprecated.*
    member export_data_format : ::Array((AWS::ApplicationDiscoveryService::ExportDataFormat | ::String)), "exportDataFormat", converter: ::JSON::ArrayConverter(AWS::ApplicationDiscoveryService::Converters::ExportDataFormat)

    # If a filter is present, it selects the single `agentId` of the
    # Application Discovery Agent for which data is exported. The `agentId`
    # can be found in the results of the `DescribeAgents` API or CLI. If no
    # filter is present, `startTime` and `endTime` are ignored and exported
    # data includes both Amazon Web Services Application Discovery Service
    # Agentless Collector collectors data and summary data from Application
    # Discovery Agent agents.
    member filters : ::Array(AWS::ApplicationDiscoveryService::ExportFilter), "filters"

    # The start timestamp for exported data from the single Application
    # Discovery Agent selected in the filters. If no value is specified,
    # data is exported starting from the first data collected by the agent.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end timestamp for exported data from the single Application
    # Discovery Agent selected in the filters. If no value is specified,
    # exported data includes the most recent data collected by the agent.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the type of data that needs to be exported. Only one
    # [ExportPreferences](https://docs.aws.amazon.com/application-discovery/latest/APIReference/API_ExportPreferences.html)
    # can be enabled at any time.
    member preferences : AWS::ApplicationDiscoveryService::ExportPreferences::Type, "preferences", converter: AWS::ApplicationDiscoveryService::ExportPreferences

    define_shape_methods
  end

  class StartExportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier used to query the status of an export request.
    member export_id : ::String, "exportId"

    define_shape_methods
  end

  class StartImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Optional. A unique token that you can provide to prevent the same
    # import request from occurring more than once. If you don't provide a
    # token, a token is automatically generated.
    #
    # Sending more than one `StartImportTask` request with the same client
    # request token will return information about the original import task
    # with that client request token.
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # A descriptive name for this request. You can use this name to filter
    # future requests related to this import task, such as identifying
    # applications and servers that were included in this import task. We
    # recommend that you use a meaningful name for each import task.
    member name : ::String, "name", required: true

    # **Required.**
    # The URL for your import file that you've uploaded to Amazon S3.
    #
    # **Note:**
    #
    # If you're using the Amazon Web Services CLI, this URL is structured as
    # follows: `s3://BucketName/ImportFileName.CSV`
    member import_url : ::String, "importUrl", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of information related to the import task request including
    # status information, times, IDs, the Amazon S3 Object URL for the
    # import file, and more.
    member task : AWS::ApplicationDiscoveryService::ImportTask, "task"

    define_shape_methods
  end

  class StopContinuousExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID assigned to this export.
    member export_id : ::String, "exportId", required: true

    define_shape_methods
  end

  class StopContinuousExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Timestamp that represents when this continuous export started
    # collecting data.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp that represents when this continuous export was stopped.
    member stop_time : ::Time, "stopTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StopDataCollectionByAgentIdsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the agents from which to stop collecting data.
    member agent_ids : ::Array(::String), "agentIds", required: true

    define_shape_methods
  end

  class StopDataCollectionByAgentIdsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the agents that were instructed to stop collecting
    # data. Information includes the agent ID, a description of the
    # operation performed, and whether the agent configuration was updated.
    member agents_configuration_status : ::Array(AWS::ApplicationDiscoveryService::AgentConfigurationStatus), "agentsConfigurationStatus"

    define_shape_methods
  end

  # Metadata that help you categorize IT assets.
  #
  # **Important:**
  #
  # Do not store sensitive information (like personal data) in tags.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of tag on which to filter.
    member key : ::String, "key", required: true

    # **Required.**
    # A value for a tag key on which to filter.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The tag filter. Valid names are: `tagKey`, `tagValue`,
  # `configurationId`.
  class TagFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name of the tag filter.
    member name : ::String, "name", required: true

    # **Required.**
    # Values for the tag filter.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::Tenancy, Tenancy,
    {Dedicated, "DEDICATED", ""},
    {Shared, "SHARED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::TermLength, TermLength,
    {OneYear, "ONE_YEAR", ""},
    {ThreeYear, "THREE_YEAR", ""},
  )

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration ID of the application to be updated.
    member configuration_id : ::String, "configurationId", required: true

    # New name of the application to be updated.
    member name : ::String, "name"

    # New description of the application to be updated.
    member description : ::String, "description"

    # The new migration wave of the application that you want to update.
    member wave : ::String, "wave"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the performance metrics to use for the server that is used for
  # recommendations.
  class UsageMetricBasis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A utilization metric that is used by the recommendations.
    member name : ::String, "name"

    # Specifies the percentage of the specified utilization metric that is
    # used by the recommendations.
    member percentage_adjust : ::Float64, "percentageAdjust", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationDiscoveryService::OrderString, OrderString,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )
end
