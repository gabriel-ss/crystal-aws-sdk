require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MigrationHub
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSMigrationHub", "mgh", "1.1", config, sdk_id: "Migration Hub")
    end

    # Associates a created artifact of an AWS cloud resource, the target
    # receiving the migration, with the migration task performed by a
    # migration tool. This API has the following traits:
    #
    # - Migration tools can call the `AssociateCreatedArtifact` operation to
    #   indicate which AWS artifact is associated with a migration task.
    # - The created artifact name must be provided in ARN (Amazon Resource
    #   Name) format which will contain information about type and region;
    #   for example:
    #   `arn:aws:ec2:us-east-1:488216288981:image/ami-6d0ba87b`.
    # - Examples of the AWS resource behind the created artifact are, AMI's,
    #   EC2 instance, or DMS endpoint, etc.
    json_operation associate_created_artifact, "AssociateCreatedArtifact", ::AWS::MigrationHub::AssociateCreatedArtifactRequest, ::AWS::MigrationHub::AssociateCreatedArtifactResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Associates a discovered resource ID from Application Discovery Service
    # with a migration task.
    json_operation associate_discovered_resource, "AssociateDiscoveredResource", ::AWS::MigrationHub::AssociateDiscoveredResourceRequest, ::AWS::MigrationHub::AssociateDiscoveredResourceResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, PolicyErrorException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Associates a source resource with a migration task. For example, the
    # source resource can be a source server, an application, or a migration
    # wave.
    json_operation associate_source_resource, "AssociateSourceResource", ::AWS::MigrationHub::AssociateSourceResourceRequest, ::AWS::MigrationHub::AssociateSourceResourceResponse,
      errors: [AccessDeniedException, DryRunOperation, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Creates a progress update stream which is an AWS resource used for
    # access control as well as a namespace for migration task names that is
    # implicitly linked to your AWS account. It must uniquely identify the
    # migration tool as it is used for all updates made by the tool;
    # however, it does not need to be unique for each AWS account because it
    # is scoped to the AWS account.
    json_operation create_progress_update_stream, "CreateProgressUpdateStream", ::AWS::MigrationHub::CreateProgressUpdateStreamRequest, ::AWS::MigrationHub::CreateProgressUpdateStreamResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Deletes a progress update stream, including all of its tasks, which
    # was previously created as an AWS resource used for access control.
    # This API has the following traits:
    #
    # - The only parameter needed for `DeleteProgressUpdateStream` is the
    #   stream name (same as a `CreateProgressUpdateStream` call).
    # - The call will return, and a background process will asynchronously
    #   delete the stream and all of its resources (tasks, associated
    #   resources, resource attributes, created artifacts).
    # - If the stream takes time to be deleted, it might still show up on a
    #   `ListProgressUpdateStreams` call.
    # - `CreateProgressUpdateStream`, `ImportMigrationTask`,
    #   `NotifyMigrationTaskState`, and all Associate[*] APIs related to the
    #   tasks belonging to the stream will throw "InvalidInputException" if
    #   the stream of the same name is in the process of being deleted.
    # - Once the stream and all of its resources are deleted,
    #   `CreateProgressUpdateStream` for a stream of the same name will
    #   succeed, and that stream will be an entirely new logical resource
    #   (without any resources associated with the old stream).
    json_operation delete_progress_update_stream, "DeleteProgressUpdateStream", ::AWS::MigrationHub::DeleteProgressUpdateStreamRequest, ::AWS::MigrationHub::DeleteProgressUpdateStreamResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Gets the migration status of an application.
    json_operation describe_application_state, "DescribeApplicationState", ::AWS::MigrationHub::DescribeApplicationStateRequest, ::AWS::MigrationHub::DescribeApplicationStateResponse,
      errors: [AccessDeniedException, HomeRegionNotSetException, InternalServerError, InvalidInputException, PolicyErrorException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Retrieves a list of all attributes associated with a specific
    # migration task.
    json_operation describe_migration_task, "DescribeMigrationTask", ::AWS::MigrationHub::DescribeMigrationTaskRequest, ::AWS::MigrationHub::DescribeMigrationTaskResponse,
      errors: [AccessDeniedException, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Disassociates a created artifact of an AWS resource with a migration
    # task performed by a migration tool that was previously associated.
    # This API has the following traits:
    #
    # - A migration user can call the `DisassociateCreatedArtifacts`
    #   operation to disassociate a created AWS Artifact from a migration
    #   task.
    # - The created artifact name must be provided in ARN (Amazon Resource
    #   Name) format which will contain information about type and region;
    #   for example:
    #   `arn:aws:ec2:us-east-1:488216288981:image/ami-6d0ba87b`.
    # - Examples of the AWS resource behind the created artifact are, AMI's,
    #   EC2 instance, or RDS instance, etc.
    json_operation disassociate_created_artifact, "DisassociateCreatedArtifact", ::AWS::MigrationHub::DisassociateCreatedArtifactRequest, ::AWS::MigrationHub::DisassociateCreatedArtifactResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Disassociate an Application Discovery Service discovered resource from
    # a migration task.
    json_operation disassociate_discovered_resource, "DisassociateDiscoveredResource", ::AWS::MigrationHub::DisassociateDiscoveredResourceRequest, ::AWS::MigrationHub::DisassociateDiscoveredResourceResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Removes the association between a source resource and a migration
    # task.
    json_operation disassociate_source_resource, "DisassociateSourceResource", ::AWS::MigrationHub::DisassociateSourceResourceRequest, ::AWS::MigrationHub::DisassociateSourceResourceResponse,
      errors: [AccessDeniedException, DryRunOperation, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Registers a new migration task which represents a server, database,
    # etc., being migrated to AWS by a migration tool.
    #
    # This API is a prerequisite to calling the `NotifyMigrationTaskState`
    # API as the migration tool must first register the migration task with
    # Migration Hub.
    json_operation import_migration_task, "ImportMigrationTask", ::AWS::MigrationHub::ImportMigrationTaskRequest, ::AWS::MigrationHub::ImportMigrationTaskResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Lists all the migration statuses for your applications. If you use the
    # optional `ApplicationIds` parameter, only the migration statuses for
    # those applications will be returned.
    json_operation list_application_states, "ListApplicationStates", ::AWS::MigrationHub::ListApplicationStatesRequest, ::AWS::MigrationHub::ListApplicationStatesResponse,
      errors: [AccessDeniedException, HomeRegionNotSetException, InternalServerError, InvalidInputException, ServiceUnavailableException, ThrottlingException]

    # Lists the created artifacts attached to a given migration task in an
    # update stream. This API has the following traits:
    #
    # - Gets the list of the created artifacts while migration is taking
    #   place.
    # - Shows the artifacts created by the migration tool that was
    #   associated by the `AssociateCreatedArtifact` API.
    # - Lists created artifacts in a paginated interface.
    json_operation list_created_artifacts, "ListCreatedArtifacts", ::AWS::MigrationHub::ListCreatedArtifactsRequest, ::AWS::MigrationHub::ListCreatedArtifactsResponse,
      errors: [AccessDeniedException, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Lists discovered resources associated with the given `MigrationTask`.
    json_operation list_discovered_resources, "ListDiscoveredResources", ::AWS::MigrationHub::ListDiscoveredResourcesRequest, ::AWS::MigrationHub::ListDiscoveredResourcesResponse,
      errors: [AccessDeniedException, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Lists all, or filtered by resource name, migration tasks associated
    # with the user account making this call. This API has the following
    # traits:
    #
    # - Can show a summary list of the most recent migration tasks.
    # - Can show a summary list of migration tasks associated with a given
    #   discovered resource.
    # - Lists migration tasks in a paginated interface.
    json_operation list_migration_tasks, "ListMigrationTasks", ::AWS::MigrationHub::ListMigrationTasksRequest, ::AWS::MigrationHub::ListMigrationTasksResponse,
      errors: [AccessDeniedException, HomeRegionNotSetException, InternalServerError, InvalidInputException, PolicyErrorException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # This is a paginated API that returns all the migration-task states for
    # the specified `MigrationTaskName` and `ProgressUpdateStream`.
    json_operation list_migration_task_updates, "ListMigrationTaskUpdates", ::AWS::MigrationHub::ListMigrationTaskUpdatesRequest, ::AWS::MigrationHub::ListMigrationTaskUpdatesResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Lists progress update streams associated with the user account making
    # this call.
    json_operation list_progress_update_streams, "ListProgressUpdateStreams", ::AWS::MigrationHub::ListProgressUpdateStreamsRequest, ::AWS::MigrationHub::ListProgressUpdateStreamsResponse,
      errors: [AccessDeniedException, HomeRegionNotSetException, InternalServerError, InvalidInputException, ServiceUnavailableException, ThrottlingException]

    # Lists all the source resource that are associated with the specified
    # `MigrationTaskName` and `ProgressUpdateStream`.
    json_operation list_source_resources, "ListSourceResources", ::AWS::MigrationHub::ListSourceResourcesRequest, ::AWS::MigrationHub::ListSourceResourcesResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Sets the migration state of an application. For a given application
    # identified by the value passed to `ApplicationId`, its status is set
    # or updated by passing one of three values to `Status`: `NOT_STARTED |
    # IN_PROGRESS | COMPLETED`.
    json_operation notify_application_state, "NotifyApplicationState", ::AWS::MigrationHub::NotifyApplicationStateRequest, ::AWS::MigrationHub::NotifyApplicationStateResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, PolicyErrorException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Notifies Migration Hub of the current status, progress, or other
    # detail regarding a migration task. This API has the following traits:
    #
    # - Migration tools will call the `NotifyMigrationTaskState` API to
    #   share the latest progress and status.
    # - `MigrationTaskName` is used for addressing updates to the correct
    #   target.
    # - `ProgressUpdateStream` is used for access control and to provide a
    #   namespace for each migration tool.
    json_operation notify_migration_task_state, "NotifyMigrationTaskState", ::AWS::MigrationHub::NotifyMigrationTaskStateRequest, ::AWS::MigrationHub::NotifyMigrationTaskStateResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    # Provides identifying details of the resource being migrated so that it
    # can be associated in the Application Discovery Service repository.
    # This association occurs asynchronously after `PutResourceAttributes`
    # returns.
    #
    # **Important:**
    #
    # - Keep in mind that subsequent calls to PutResourceAttributes will
    #   override previously stored attributes. For example, if it is first
    #   called with a MAC address, but later, it is desired to *add* an IP
    #   address, it will then be required to call it with *both* the IP and
    #   MAC addresses to prevent overriding the MAC address.
    # - Note the instructions regarding the special use case of the
    #   [`ResourceAttributeList`](https://docs.aws.amazon.com/migrationhub/latest/ug/API_PutResourceAttributes.html#migrationhub-PutResourceAttributes-request-ResourceAttributeList)
    #   parameter when specifying any "VM" related value.
    #
    # **Note:**
    #
    # Because this is an asynchronous call, it will always return 200,
    # whether an association occurs or not. To confirm if an association was
    # found based on the provided details, call `ListDiscoveredResources`.
    json_operation put_resource_attributes, "PutResourceAttributes", ::AWS::MigrationHub::PutResourceAttributesRequest, ::AWS::MigrationHub::PutResourceAttributesResponse,
      errors: [AccessDeniedException, DryRunOperation, HomeRegionNotSetException, InternalServerError, InvalidInputException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedOperation]

    def list_application_states_pages(input : ListApplicationStatesRequest) : ::Iterator(ListApplicationStatesResponse)
      Paginators::ListApplicationStates.new(self, input)
    end

    define_kwargs_overload(:list_application_states_pages, ListApplicationStatesRequest, ::Iterator(ListApplicationStatesResponse))

    def list_application_states_each_item(input : ListApplicationStatesRequest) : ::Iterator(ApplicationState)
      list_application_states_pages(input).flat_map do |page|
        page.application_state_list || ::Array(ApplicationState?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_states_each_item, ListApplicationStatesRequest, ::Iterator(ApplicationState))

    def list_created_artifacts_pages(input : ListCreatedArtifactsRequest) : ::Iterator(ListCreatedArtifactsResponse)
      Paginators::ListCreatedArtifacts.new(self, input)
    end

    define_kwargs_overload(:list_created_artifacts_pages, ListCreatedArtifactsRequest, ::Iterator(ListCreatedArtifactsResponse))

    def list_created_artifacts_each_item(input : ListCreatedArtifactsRequest) : ::Iterator(CreatedArtifact)
      list_created_artifacts_pages(input).flat_map do |page|
        page.created_artifact_list || ::Array(CreatedArtifact?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_created_artifacts_each_item, ListCreatedArtifactsRequest, ::Iterator(CreatedArtifact))

    def list_discovered_resources_pages(input : ListDiscoveredResourcesRequest) : ::Iterator(ListDiscoveredResourcesResponse)
      Paginators::ListDiscoveredResources.new(self, input)
    end

    define_kwargs_overload(:list_discovered_resources_pages, ListDiscoveredResourcesRequest, ::Iterator(ListDiscoveredResourcesResponse))

    def list_discovered_resources_each_item(input : ListDiscoveredResourcesRequest) : ::Iterator(DiscoveredResource)
      list_discovered_resources_pages(input).flat_map do |page|
        page.discovered_resource_list || ::Array(DiscoveredResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_discovered_resources_each_item, ListDiscoveredResourcesRequest, ::Iterator(DiscoveredResource))

    def list_migration_tasks_pages(input : ListMigrationTasksRequest) : ::Iterator(ListMigrationTasksResponse)
      Paginators::ListMigrationTasks.new(self, input)
    end

    define_kwargs_overload(:list_migration_tasks_pages, ListMigrationTasksRequest, ::Iterator(ListMigrationTasksResponse))

    def list_migration_tasks_each_item(input : ListMigrationTasksRequest) : ::Iterator(MigrationTaskSummary)
      list_migration_tasks_pages(input).flat_map do |page|
        page.migration_task_summary_list || ::Array(MigrationTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_migration_tasks_each_item, ListMigrationTasksRequest, ::Iterator(MigrationTaskSummary))

    def list_migration_task_updates_pages(input : ListMigrationTaskUpdatesRequest) : ::Iterator(ListMigrationTaskUpdatesResponse)
      Paginators::ListMigrationTaskUpdates.new(self, input)
    end

    define_kwargs_overload(:list_migration_task_updates_pages, ListMigrationTaskUpdatesRequest, ::Iterator(ListMigrationTaskUpdatesResponse))

    def list_migration_task_updates_each_item(input : ListMigrationTaskUpdatesRequest) : ::Iterator(MigrationTaskUpdate)
      list_migration_task_updates_pages(input).flat_map do |page|
        page.migration_task_update_list || ::Array(MigrationTaskUpdate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_migration_task_updates_each_item, ListMigrationTaskUpdatesRequest, ::Iterator(MigrationTaskUpdate))

    def list_progress_update_streams_pages(input : ListProgressUpdateStreamsRequest) : ::Iterator(ListProgressUpdateStreamsResponse)
      Paginators::ListProgressUpdateStreams.new(self, input)
    end

    define_kwargs_overload(:list_progress_update_streams_pages, ListProgressUpdateStreamsRequest, ::Iterator(ListProgressUpdateStreamsResponse))

    def list_progress_update_streams_each_item(input : ListProgressUpdateStreamsRequest) : ::Iterator(ProgressUpdateStreamSummary)
      list_progress_update_streams_pages(input).flat_map do |page|
        page.progress_update_stream_summary_list || ::Array(ProgressUpdateStreamSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_progress_update_streams_each_item, ListProgressUpdateStreamsRequest, ::Iterator(ProgressUpdateStreamSummary))

    def list_source_resources_pages(input : ListSourceResourcesRequest) : ::Iterator(ListSourceResourcesResponse)
      Paginators::ListSourceResources.new(self, input)
    end

    define_kwargs_overload(:list_source_resources_pages, ListSourceResourcesRequest, ::Iterator(ListSourceResourcesResponse))

    def list_source_resources_each_item(input : ListSourceResourcesRequest) : ::Iterator(SourceResource)
      list_source_resources_pages(input).flat_map do |page|
        page.source_resource_list || ::Array(SourceResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_resources_each_item, ListSourceResourcesRequest, ::Iterator(SourceResource))
    OPERATIONS = {
      {name: :associate_created_artifact, input: AssociateCreatedArtifactRequest, output: AssociateCreatedArtifactResponse, kind: :request},
      {name: :associate_discovered_resource, input: AssociateDiscoveredResourceRequest, output: AssociateDiscoveredResourceResponse, kind: :request},
      {name: :associate_source_resource, input: AssociateSourceResourceRequest, output: AssociateSourceResourceResponse, kind: :request},
      {name: :create_progress_update_stream, input: CreateProgressUpdateStreamRequest, output: CreateProgressUpdateStreamResponse, kind: :request},
      {name: :delete_progress_update_stream, input: DeleteProgressUpdateStreamRequest, output: DeleteProgressUpdateStreamResponse, kind: :request},
      {name: :describe_application_state, input: DescribeApplicationStateRequest, output: DescribeApplicationStateResponse, kind: :request},
      {name: :describe_migration_task, input: DescribeMigrationTaskRequest, output: DescribeMigrationTaskResponse, kind: :request},
      {name: :disassociate_created_artifact, input: DisassociateCreatedArtifactRequest, output: DisassociateCreatedArtifactResponse, kind: :request},
      {name: :disassociate_discovered_resource, input: DisassociateDiscoveredResourceRequest, output: DisassociateDiscoveredResourceResponse, kind: :request},
      {name: :disassociate_source_resource, input: DisassociateSourceResourceRequest, output: DisassociateSourceResourceResponse, kind: :request},
      {name: :import_migration_task, input: ImportMigrationTaskRequest, output: ImportMigrationTaskResponse, kind: :request},
      {name: :list_application_states, input: ListApplicationStatesRequest, output: ListApplicationStatesResponse, kind: :request},
      {name: :list_created_artifacts, input: ListCreatedArtifactsRequest, output: ListCreatedArtifactsResponse, kind: :request},
      {name: :list_discovered_resources, input: ListDiscoveredResourcesRequest, output: ListDiscoveredResourcesResponse, kind: :request},
      {name: :list_migration_tasks, input: ListMigrationTasksRequest, output: ListMigrationTasksResponse, kind: :request},
      {name: :list_migration_task_updates, input: ListMigrationTaskUpdatesRequest, output: ListMigrationTaskUpdatesResponse, kind: :request},
      {name: :list_progress_update_streams, input: ListProgressUpdateStreamsRequest, output: ListProgressUpdateStreamsResponse, kind: :request},
      {name: :list_source_resources, input: ListSourceResourcesRequest, output: ListSourceResourcesResponse, kind: :request},
      {name: :notify_application_state, input: NotifyApplicationStateRequest, output: NotifyApplicationStateResponse, kind: :request},
      {name: :notify_migration_task_state, input: NotifyMigrationTaskStateRequest, output: NotifyMigrationTaskStateResponse, kind: :request},
      {name: :put_resource_attributes, input: PutResourceAttributesRequest, output: PutResourceAttributesResponse, kind: :request},
    }
  end
end
