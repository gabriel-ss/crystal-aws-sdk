require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MigrationHub
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The state of an application discovered through Migration Hub import, the
  # AWS Agentless Discovery Connector, or the AWS Application Discovery
  # Agent.
  class ApplicationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configurationId from the Application Discovery Service that
    # uniquely identifies an application.
    member application_id : ::String, "ApplicationId"

    # The current status of an application.
    member application_status : (AWS::MigrationHub::ApplicationStatus | ::String), "ApplicationStatus", converter: AWS::MigrationHub::Converters::ApplicationStatus

    # The timestamp when the application status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHub::ApplicationStatus, ApplicationStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
  )

  class AssociateCreatedArtifactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # Unique identifier that references the migration task. *Do not store
    # personal data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # **Required.**
    # An ARN of the AWS resource related to the migration (e.g., AMI, EC2
    # instance, RDS instance, etc.)
    member created_artifact : AWS::MigrationHub::CreatedArtifact, "CreatedArtifact", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class AssociateCreatedArtifactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateDiscoveredResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # The identifier given to the MigrationTask. *Do not store personal data
    # in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # **Required.**
    # Object representing a Resource.
    member discovered_resource : AWS::MigrationHub::DiscoveredResource, "DiscoveredResource", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class AssociateDiscoveredResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateSourceResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the progress-update stream, which is used for access
    # control as well as a namespace for migration-task names that is
    # implicitly linked to your AWS account. The progress-update stream must
    # uniquely identify the migration tool as it is used for all updates
    # made by the tool; however, it does not need to be unique for each AWS
    # account because it is scoped to the AWS account.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # A unique identifier that references the migration task. *Do not
    # include sensitive data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # **Required.**
    # The source resource that you want to associate.
    member source_resource : AWS::MigrationHub::SourceResource, "SourceResource", required: true

    # This is an optional parameter that you can use to test whether the
    # call will succeed. Set this parameter to `true` to verify that you
    # have the permissions that are required to make the call, and that you
    # have specified the other parameters in the call correctly.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class AssociateSourceResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateProgressUpdateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream. *Do not store personal data in
    # this field.*
    member progress_update_stream_name : ::String, "ProgressUpdateStreamName", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class CreateProgressUpdateStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An ARN of the AWS cloud resource target receiving the migration (e.g.,
  # AMI, EC2 instance, RDS instance, etc.).
  class CreatedArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An ARN that uniquely identifies the result of a migration task.
    member name : ::String, "Name", required: true

    # A description that can be free-form text to record additional detail
    # about the artifact for clarity or for later reference.
    member description : ::String, "Description"

    define_shape_methods
  end

  class DeleteProgressUpdateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream. *Do not store personal data in
    # this field.*
    member progress_update_stream_name : ::String, "ProgressUpdateStreamName", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class DeleteProgressUpdateStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeApplicationStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configurationId in Application Discovery Service that uniquely
    # identifies the grouped application.
    member application_id : ::String, "ApplicationId", required: true

    define_shape_methods
  end

  class DescribeApplicationStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of the application - Not Started, In-Progress, Complete.
    member application_status : (AWS::MigrationHub::ApplicationStatus | ::String), "ApplicationStatus", converter: AWS::MigrationHub::Converters::ApplicationStatus

    # The timestamp when the application status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeMigrationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # The identifier given to the MigrationTask. *Do not store personal data
    # in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    define_shape_methods
  end

  class DescribeMigrationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Object encapsulating information about the migration task.
    member migration_task : AWS::MigrationHub::MigrationTask, "MigrationTask"

    define_shape_methods
  end

  class DisassociateCreatedArtifactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # Unique identifier that references the migration task to be
    # disassociated with the artifact. *Do not store personal data in this
    # field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # **Required.**
    # An ARN of the AWS resource related to the migration (e.g., AMI, EC2
    # instance, RDS instance, etc.)
    member created_artifact_name : ::String, "CreatedArtifactName", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class DisassociateCreatedArtifactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateDiscoveredResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # The identifier given to the MigrationTask. *Do not store personal data
    # in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # **Required.**
    # ConfigurationId of the Application Discovery Service resource to be
    # disassociated.
    member configuration_id : ::String, "ConfigurationId", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class DisassociateDiscoveredResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateSourceResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the progress-update stream, which is used for access
    # control as well as a namespace for migration-task names that is
    # implicitly linked to your AWS account. The progress-update stream must
    # uniquely identify the migration tool as it is used for all updates
    # made by the tool; however, it does not need to be unique for each AWS
    # account because it is scoped to the AWS account.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # A unique identifier that references the migration task. *Do not
    # include sensitive data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # **Required.**
    # The name that was specified for the source resource.
    member source_resource_name : ::String, "SourceResourceName", required: true

    # This is an optional parameter that you can use to test whether the
    # call will succeed. Set this parameter to `true` to verify that you
    # have the permissions that are required to make the call, and that you
    # have specified the other parameters in the call correctly.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class DisassociateSourceResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Object representing the on-premises resource being migrated.
  class DiscoveredResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configurationId in Application Discovery Service that uniquely
    # identifies the on-premise resource.
    member configuration_id : ::String, "ConfigurationId", required: true

    # A description that can be free-form text to record additional detail
    # about the discovered resource for clarity or later reference.
    member description : ::String, "Description"

    define_shape_methods
  end

  struct DryRunOperationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised to indicate a successfully authorized action when the
  # `DryRun` flag is set to "true".
  class DryRunOperation < ServiceError
    json_error DryRunOperationPayload, message: message, message_key: "Message"
  end

  struct HomeRegionNotSetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The home region is not set. Set the home region to continue.
  class HomeRegionNotSetException < ServiceError
    json_error HomeRegionNotSetExceptionPayload, message: message, message_key: "Message"
  end

  class ImportMigrationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream. >
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # Unique identifier that references the migration task. *Do not store
    # personal data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class ImportMigrationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised when an internal, configuration, or dependency error is
  # encountered.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised when the provided input violates a policy constraint or
  # is entered in the wrong format or data type.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "Message"
  end

  class ListApplicationStatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configurationIds from the Application Discovery Service that
    # uniquely identifies your applications.
    member application_ids : ::Array(::String), "ApplicationIds"

    # If a `NextToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `NextToken`.
    member next_token : ::String, "NextToken"

    # Maximum number of results to be returned per page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListApplicationStatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Applications that exist in Application Discovery Service.
    member application_state_list : ::Array(AWS::MigrationHub::ApplicationState), "ApplicationStateList"

    # If a `NextToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `NextToken`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCreatedArtifactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # Unique identifier that references the migration task. *Do not store
    # personal data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # If a `NextToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `NextToken`.
    member next_token : ::String, "NextToken"

    # Maximum number of results to be returned per page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCreatedArtifactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are more created artifacts than the max result, return the
    # next token to be passed to the next call as a bookmark of where to
    # start from.
    member next_token : ::String, "NextToken"

    # List of created artifacts up to the maximum number of results
    # specified in the request.
    member created_artifact_list : ::Array(AWS::MigrationHub::CreatedArtifact), "CreatedArtifactList"

    define_shape_methods
  end

  class ListDiscoveredResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # The name of the MigrationTask. *Do not store personal data in this
    # field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # If a `NextToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `NextToken`.
    member next_token : ::String, "NextToken"

    # The maximum number of results returned per page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDiscoveredResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are more discovered resources than the max result, return the
    # next token to be passed to the next call as a bookmark of where to
    # start from.
    member next_token : ::String, "NextToken"

    # Returned list of discovered resources associated with the given
    # MigrationTask.
    member discovered_resource_list : ::Array(AWS::MigrationHub::DiscoveredResource), "DiscoveredResourceList"

    define_shape_methods
  end

  class ListMigrationTaskUpdatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the progress-update stream, which is used for access
    # control as well as a namespace for migration-task names that is
    # implicitly linked to your AWS account. The progress-update stream must
    # uniquely identify the migration tool as it is used for all updates
    # made by the tool; however, it does not need to be unique for each AWS
    # account because it is scoped to the AWS account.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # A unique identifier that references the migration task. *Do not
    # include sensitive data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # If `NextToken` was returned by a previous call, there are more results
    # available. The value of `NextToken` is a unique pagination token for
    # each page. To retrieve the next page of results, specify the
    # `NextToken` value that the previous call returned. Keep all other
    # arguments unchanged. Each pagination token expires after 24 hours.
    # Using an expired pagination token will return an HTTP 400 InvalidToken
    # error.
    member next_token : ::String, "NextToken"

    # The maximum number of results to include in the response. If more
    # results exist than the value that you specify here for `MaxResults`,
    # the response will include a token that you can use to retrieve the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMigrationTaskUpdatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response includes a `NextToken` value, that means that there
    # are more results available. The value of `NextToken` is a unique
    # pagination token for each page. To retrieve the next page of results,
    # call this API again and specify this `NextToken` value in the request.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an HTTP
    # 400 InvalidToken error.
    member next_token : ::String, "NextToken"

    # The list of migration-task updates.
    member migration_task_update_list : ::Array(AWS::MigrationHub::MigrationTaskUpdate), "MigrationTaskUpdateList"

    define_shape_methods
  end

  class ListMigrationTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If a `NextToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `NextToken`.
    member next_token : ::String, "NextToken"

    # Value to specify how many results are returned per page.
    member max_results : ::Int32, "MaxResults"

    # Filter migration tasks by discovered resource name.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  class ListMigrationTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are more migration tasks than the max result, return the next
    # token to be passed to the next call as a bookmark of where to start
    # from.
    member next_token : ::String, "NextToken"

    # Lists the migration task's summary which includes:
    # `MigrationTaskName`, `ProgressPercent`, `ProgressUpdateStream`,
    # `Status`, and the `UpdateDateTime` for each task.
    member migration_task_summary_list : ::Array(AWS::MigrationHub::MigrationTaskSummary), "MigrationTaskSummaryList"

    define_shape_methods
  end

  class ListProgressUpdateStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If a `NextToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `NextToken`.
    member next_token : ::String, "NextToken"

    # Filter to limit the maximum number of results to list per page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListProgressUpdateStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of progress update streams up to the max number of results passed
    # in the input.
    member progress_update_stream_summary_list : ::Array(AWS::MigrationHub::ProgressUpdateStreamSummary), "ProgressUpdateStreamSummaryList"

    # If there are more streams created than the max result, return the next
    # token to be passed to the next call as a bookmark of where to start
    # from.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSourceResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the progress-update stream, which is used for access
    # control as well as a namespace for migration-task names that is
    # implicitly linked to your AWS account. The progress-update stream must
    # uniquely identify the migration tool as it is used for all updates
    # made by the tool; however, it does not need to be unique for each AWS
    # account because it is scoped to the AWS account.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # A unique identifier that references the migration task. *Do not store
    # confidential data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # If `NextToken` was returned by a previous call, there are more results
    # available. The value of `NextToken` is a unique pagination token for
    # each page. To retrieve the next page of results, specify the
    # `NextToken` value that the previous call returned. Keep all other
    # arguments unchanged. Each pagination token expires after 24 hours.
    # Using an expired pagination token will return an HTTP 400 InvalidToken
    # error.
    member next_token : ::String, "NextToken"

    # The maximum number of results to include in the response. If more
    # results exist than the value that you specify here for `MaxResults`,
    # the response will include a token that you can use to retrieve the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListSourceResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response includes a `NextToken` value, that means that there
    # are more results available. The value of `NextToken` is a unique
    # pagination token for each page. To retrieve the next page of results,
    # call this API again and specify this `NextToken` value in the request.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an HTTP
    # 400 InvalidToken error.
    member next_token : ::String, "NextToken"

    # The list of source resources.
    member source_resource_list : ::Array(AWS::MigrationHub::SourceResource), "SourceResourceList"

    define_shape_methods
  end

  # Represents a migration task in a migration tool.
  class MigrationTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name that identifies the vendor of the migration tool being used.
    member progress_update_stream : ::String, "ProgressUpdateStream"

    # Unique identifier that references the migration task. *Do not store
    # personal data in this field.*
    member migration_task_name : ::String, "MigrationTaskName"

    # Task object encapsulating task information.
    member task : AWS::MigrationHub::Task, "Task"

    # The timestamp when the task was gathered.
    member update_date_time : ::Time, "UpdateDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Information about the resource that is being migrated. This data will
    # be used to map the task to a resource in the Application Discovery
    # Service repository.
    member resource_attribute_list : ::Array(AWS::MigrationHub::ResourceAttribute), "ResourceAttributeList"

    define_shape_methods
  end

  # MigrationTaskSummary includes `MigrationTaskName`, `ProgressPercent`,
  # `ProgressUpdateStream`, `Status`, and `UpdateDateTime` for each task.
  class MigrationTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An AWS resource used for access control. It should uniquely identify
    # the migration tool as it is used for all updates made by the tool.
    member progress_update_stream : ::String, "ProgressUpdateStream"

    # Unique identifier that references the migration task. *Do not store
    # personal data in this field.*
    member migration_task_name : ::String, "MigrationTaskName"

    # Status of the task.
    member status : (AWS::MigrationHub::Status | ::String), "Status", converter: AWS::MigrationHub::Converters::Status

    # Indication of the percentage completion of the task.
    member progress_percent : ::Int32, "ProgressPercent"

    # Detail information of what is being done within the overall status
    # state.
    member status_detail : ::String, "StatusDetail"

    # The timestamp when the task was gathered.
    member update_date_time : ::Time, "UpdateDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A migration-task progress update.
  class MigrationTaskUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp for the update.
    member update_date_time : ::Time, "UpdateDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of the update.
    member update_type : (AWS::MigrationHub::UpdateType | ::String), "UpdateType", converter: AWS::MigrationHub::Converters::UpdateType

    member migration_task_state : AWS::MigrationHub::Task, "MigrationTaskState"

    define_shape_methods
  end

  class NotifyApplicationStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configurationId in Application Discovery Service that uniquely
    # identifies the grouped application.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # Status of the application - Not Started, In-Progress, Complete.
    member status : (AWS::MigrationHub::ApplicationStatus | ::String), "Status", converter: AWS::MigrationHub::Converters::ApplicationStatus, required: true

    # The timestamp when the application state changed.
    member update_date_time : ::Time, "UpdateDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class NotifyApplicationStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class NotifyMigrationTaskStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # Unique identifier that references the migration task. *Do not store
    # personal data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # **Required.**
    # Information about the task's progress and status.
    member task : AWS::MigrationHub::Task, "Task", required: true

    # **Required.**
    # The timestamp when the task was gathered.
    member update_date_time : ::Time, "UpdateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Number of seconds after the UpdateDateTime within which the Migration
    # Hub can expect an update. If Migration Hub does not receive an update
    # within the specified interval, then the migration task will be
    # considered stale.
    member next_update_seconds : ::Int32, "NextUpdateSeconds", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class NotifyMigrationTaskStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct PolicyErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised when there are problems accessing Application Discovery
  # Service (Application Discovery Service); most likely due to a
  # misconfigured policy or the `migrationhub-discovery` role is missing or
  # not configured correctly.
  class PolicyErrorException < ServiceError
    json_error PolicyErrorExceptionPayload, message: message, message_key: "Message"
  end

  # Summary of the AWS resource used for access control that is implicitly
  # linked to your AWS account.
  class ProgressUpdateStreamSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the ProgressUpdateStream. *Do not store personal data in
    # this field.*
    member progress_update_stream_name : ::String, "ProgressUpdateStreamName"

    define_shape_methods
  end

  class PutResourceAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ProgressUpdateStream.
    member progress_update_stream : ::String, "ProgressUpdateStream", required: true

    # **Required.**
    # Unique identifier that references the migration task. *Do not store
    # personal data in this field.*
    member migration_task_name : ::String, "MigrationTaskName", required: true

    # **Required.**
    # Information about the resource that is being migrated. This data will
    # be used to map the task to a resource in the Application Discovery
    # Service repository.
    #
    # **Note:**
    #
    # Takes the object array of `ResourceAttribute` where the `Type` field
    # is reserved for the following values: `IPV4_ADDRESS | IPV6_ADDRESS |
    # MAC_ADDRESS | FQDN | VM_MANAGER_ID | VM_MANAGED_OBJECT_REFERENCE |
    # VM_NAME | VM_PATH | BIOS_ID | MOTHERBOARD_SERIAL_NUMBER` where the
    # identifying value can be a string up to 256 characters.
    #
    # **Important:**
    #
    # - If any "VM" related value is set for a `ResourceAttribute` object,
    #   it is required that `VM_MANAGER_ID`, as a minimum, is always set. If
    #   `VM_MANAGER_ID` is not set, then all "VM" fields will be discarded
    #   and "VM" fields will not be used for matching the migration task to
    #   a server in Application Discovery Service repository. See the
    #   [Example](https://docs.aws.amazon.com/migrationhub/latest/ug/API_PutResourceAttributes.html#API_PutResourceAttributes_Examples)
    #   section below for a use case of specifying "VM" related values.
    # - If a server you are trying to match has multiple IP or MAC
    #   addresses, you should provide as many as you know in separate
    #   type/value pairs passed to the `ResourceAttributeList` parameter to
    #   maximize the chances of matching.
    member resource_attribute_list : ::Array(AWS::MigrationHub::ResourceAttribute), "ResourceAttributeList", required: true

    # Optional boolean flag to indicate whether any effect should take
    # place. Used to test if the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class PutResourceAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Attribute associated with a resource.
  #
  # Note the corresponding format required per type listed below:
  #
  # IPV4
  #
  # `x.x.x.x`
  #
  # *where x is an integer in the range [0,255]*
  #
  # IPV6
  #
  # `y : y : y : y : y : y : y : y`
  #
  # *where y is a hexadecimal between 0 and FFFF. [0, FFFF]*
  #
  # MAC_ADDRESS
  #
  # `^([0-9A-Fa-f]{2}[:-]){5}([0-9A-Fa-f]{2})$`
  #
  # FQDN
  #
  # `^[^<>{}\\\\/?,=\\p{Cntrl}]{1,256}$`
  class ResourceAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Type of resource.
    member type_ : (AWS::MigrationHub::ResourceAttributeType | ::String), "Type", converter: AWS::MigrationHub::Converters::ResourceAttributeType, required: true

    # **Required.**
    # Value of the resource type.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHub::ResourceAttributeType, ResourceAttributeType,
    {Ipv4Address, "IPV4_ADDRESS", ""},
    {Ipv6Address, "IPV6_ADDRESS", ""},
    {MacAddress, "MAC_ADDRESS", ""},
    {Fqdn, "FQDN", ""},
    {VmManagerId, "VM_MANAGER_ID", ""},
    {VmManagedObjectReference, "VM_MANAGED_OBJECT_REFERENCE", ""},
    {VmName, "VM_NAME", ""},
    {VmPath, "VM_PATH", ""},
    {BiosId, "BIOS_ID", ""},
    {MotherboardSerialNumber, "MOTHERBOARD_SERIAL_NUMBER", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised when the request references a resource (Application
  # Discovery Service configuration, update stream, migration task, etc.)
  # that does not exist in Application Discovery Service (Application
  # Discovery Service) or in Migration Hub's repository.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised when there is an internal, configuration, or dependency
  # error encountered.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  # A source resource can be a source server, a migration wave, an
  # application, or any other resource that you track.
  class SourceResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is the name that you want to use to identify the resource. If the
    # resource is an AWS resource, we recommend that you set this parameter
    # to the ARN of the resource.
    member name : ::String, "Name", required: true

    # A description that can be free-form text to record additional detail
    # about the resource for clarity or later reference.
    member description : ::String, "Description"

    # A free-form description of the status of the resource.
    member status_detail : ::String, "StatusDetail"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHub::Status, Status,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Task object encapsulating task information.
  class Task
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Status of the task - Not Started, In-Progress, Complete.
    member status : (AWS::MigrationHub::Status | ::String), "Status", converter: AWS::MigrationHub::Converters::Status, required: true

    # Details of task status as notified by a migration tool. A tool might
    # use this field to provide clarifying information about the status that
    # is unique to that tool or that explains an error state.
    member status_detail : ::String, "StatusDetail"

    # Indication of the percentage completion of the task.
    member progress_percent : ::Int32, "ProgressPercent"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that provides information about the exception.
    member message : ::String, "Message"

    # The number of seconds the caller should wait before retrying.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct UnauthorizedOperationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised to indicate a request was not authorized when the
  # `DryRun` flag is set to "true".
  class UnauthorizedOperation < ServiceError
    json_error UnauthorizedOperationPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHub::UpdateType, UpdateType,
    {MigrationTaskStateUpdated, "MIGRATION_TASK_STATE_UPDATED", ""},
  )
end
