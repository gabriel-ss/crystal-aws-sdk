require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MWAAServerless
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonMWAAServerless", "airflow-serverless", "1.0", config, sdk_id: "MWAA Serverless")
    end

    private RETRYABLE_ERRORS_CREATEAIRFLOWUIURL    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAIRFLOWUIURL   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTASKINSTANCE       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTASKINSTANCE      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTASKINSTANCES     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTASKINSTANCES    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKFLOW        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWORKFLOW       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKFLOW           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWORKFLOW          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKFLOW        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEWORKFLOW       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKFLOW        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWORKFLOW       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKFLOWS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTWORKFLOWRUN      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTWORKFLOWRUN     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKFLOWRUN        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWORKFLOWRUN       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPWORKFLOWRUN       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPWORKFLOWRUN      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWRUNS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKFLOWRUNS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWVERSIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKFLOWVERSIONS = ::Set(::String){"ThrottlingException"}
    # Creates a launch URL that opens the Apache Airflow UI for your
    # workflows in Amazon Managed Workflows for Apache Airflow Serverless.
    # The UI shows the workflows in your account in the current AWS Region.
    # To start a UI session, open the URL in a browser before it expires.
    #
    # The UI runs with the permissions of the IAM identity that you use to
    # call this operation. You see only the workflows, workflow runs, and
    # logs that the identity can read, and you can start a workflow run only
    # if the identity has permission to start one.
    #
    # The UI session uses the caller's permissions. The session works only
    # from the network address that opened the URL. It ends at
    # `SessionExpiresAt` or when you sign out from the UI.
    json_operation create_airflow_ui_url, "CreateAirflowUiUrl", ::AWS::MWAAServerless::CreateAirflowUiUrlRequest, ::AWS::MWAAServerless::CreateAirflowUiUrlResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, OperationTimeoutException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAIRFLOWUIURL, throttling_error_codes: THROTTLING_ERRORS_CREATEAIRFLOWUIURL}

    # Lists all tags that are associated with a specified Amazon Managed
    # Workflows for Apache Airflow Serverless resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MWAAServerless::ListTagsForResourceRequest, ::AWS::MWAAServerless::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds tags to an Amazon Managed Workflows for Apache Airflow Serverless
    # resource. Tags are key-value pairs that help you organize and
    # categorize your resources.
    json_operation tag_resource, "TagResource", ::AWS::MWAAServerless::TagResourceRequest, ::AWS::MWAAServerless::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from an Amazon Managed Workflows for Apache Airflow
    # Serverless resource. This operation removes the specified tags from
    # the resource.
    json_operation untag_resource, "UntagResource", ::AWS::MWAAServerless::UntagResourceRequest, ::AWS::MWAAServerless::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Retrieves detailed information about a specific task instance within a
    # workflow run. Task instances represent individual tasks that are
    # executed as part of a workflow in the Amazon Managed Workflows for
    # Apache Airflow Serverless environment. Each task instance runs in an
    # isolated ECS container with dedicated resources and security
    # boundaries. The service tracks task execution state, retry attempts,
    # and provides detailed timing and error information for troubleshooting
    # and monitoring purposes.
    json_operation get_task_instance, "GetTaskInstance", ::AWS::MWAAServerless::GetTaskInstanceRequest, ::AWS::MWAAServerless::GetTaskInstanceResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTASKINSTANCE, throttling_error_codes: THROTTLING_ERRORS_GETTASKINSTANCE}

    # Lists all task instances for a specific workflow run, with optional
    # pagination support.
    json_operation list_task_instances, "ListTaskInstances", ::AWS::MWAAServerless::ListTaskInstancesRequest, ::AWS::MWAAServerless::ListTaskInstancesResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTASKINSTANCES, throttling_error_codes: THROTTLING_ERRORS_LISTTASKINSTANCES}

    # Creates a new workflow in Amazon Managed Workflows for Apache Airflow
    # Serverless. This operation initializes a workflow with the specified
    # configuration including the workflow definition, execution role, and
    # optional settings for encryption, logging, and networking. You must
    # provide the workflow definition as a YAML file stored in Amazon S3
    # that defines the DAG structure using supported Amazon Web Services
    # operators. Amazon Managed Workflows for Apache Airflow Serverless
    # automatically creates the first version of the workflow and sets up
    # the necessary execution environment with multi-tenant isolation and
    # security controls.
    json_operation create_workflow, "CreateWorkflow", ::AWS::MWAAServerless::CreateWorkflowRequest, ::AWS::MWAAServerless::CreateWorkflowResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, OperationTimeoutException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_CREATEWORKFLOW},
      idempotency_token: true

    # Retrieves detailed information about a workflow, including its
    # configuration, status, and metadata.
    json_operation get_workflow, "GetWorkflow", ::AWS::MWAAServerless::GetWorkflowRequest, ::AWS::MWAAServerless::GetWorkflowResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_GETWORKFLOW}

    # Updates an existing workflow with new configuration settings. This
    # operation allows you to modify the workflow definition, role, and
    # other settings. When you update a workflow, Amazon Managed Workflows
    # for Apache Airflow Serverless automatically creates a new version with
    # the updated configuration and disables scheduling on all previous
    # versions to ensure only one version is actively scheduled at a time.
    # The update operation maintains workflow history while providing a
    # clean transition to the new configuration.
    json_operation update_workflow, "UpdateWorkflow", ::AWS::MWAAServerless::UpdateWorkflowRequest, ::AWS::MWAAServerless::UpdateWorkflowResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_UPDATEWORKFLOW}

    # Deletes a workflow. By default, this operation deletes the workflow
    # and all of its versions. To delete only a specific version, provide
    # the `WorkflowVersion` parameter. This operation is permanent and can't
    # be undone.
    json_operation delete_workflow, "DeleteWorkflow", ::AWS::MWAAServerless::DeleteWorkflowRequest, ::AWS::MWAAServerless::DeleteWorkflowResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_DELETEWORKFLOW}

    # Lists all workflows in your account, with optional pagination support.
    # This operation returns summary information for workflows, showing only
    # the most recently created version of each workflow. Amazon Managed
    # Workflows for Apache Airflow Serverless maintains workflow metadata in
    # a highly available, distributed storage system that enables efficient
    # querying and filtering. The service implements proper access controls
    # to ensure you can only view workflows that you have permissions to
    # access, supporting both individual and team-based workflow management
    # scenarios.
    json_operation list_workflows, "ListWorkflows", ::AWS::MWAAServerless::ListWorkflowsRequest, ::AWS::MWAAServerless::ListWorkflowsResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWS, throttling_error_codes: THROTTLING_ERRORS_LISTWORKFLOWS}

    # Starts a new execution of a workflow. This operation creates a
    # workflow run that executes the tasks that are defined in the workflow.
    # Amazon Managed Workflows for Apache Airflow Serverless schedules the
    # workflow execution across its managed Airflow environment,
    # automatically scaling ECS worker tasks based on the workload. The
    # service handles task isolation, dependency resolution, and provides
    # comprehensive monitoring and logging throughout the execution
    # lifecycle.
    json_operation start_workflow_run, "StartWorkflowRun", ::AWS::MWAAServerless::StartWorkflowRunRequest, ::AWS::MWAAServerless::StartWorkflowRunResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTWORKFLOWRUN, throttling_error_codes: THROTTLING_ERRORS_STARTWORKFLOWRUN},
      idempotency_token: true

    # Retrieves detailed information about a specific workflow run,
    # including its status, execution details, and task instances.
    json_operation get_workflow_run, "GetWorkflowRun", ::AWS::MWAAServerless::GetWorkflowRunRequest, ::AWS::MWAAServerless::GetWorkflowRunResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOWRUN, throttling_error_codes: THROTTLING_ERRORS_GETWORKFLOWRUN}

    # Stops a running workflow execution. This operation terminates all
    # running tasks and prevents new tasks from starting. Amazon Managed
    # Workflows for Apache Airflow Serverless gracefully shuts down the
    # workflow execution by stopping task scheduling and terminating active
    # ECS worker containers. The operation transitions the workflow run to a
    # `STOPPING` state and then to `STOPPED` once all cleanup is complete.
    # In-flight tasks may complete or be terminated depending on their
    # current execution state.
    json_operation stop_workflow_run, "StopWorkflowRun", ::AWS::MWAAServerless::StopWorkflowRunRequest, ::AWS::MWAAServerless::StopWorkflowRunResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPWORKFLOWRUN, throttling_error_codes: THROTTLING_ERRORS_STOPWORKFLOWRUN}

    # Lists all runs for a specified workflow, with optional pagination and
    # filtering support.
    json_operation list_workflow_runs, "ListWorkflowRuns", ::AWS::MWAAServerless::ListWorkflowRunsRequest, ::AWS::MWAAServerless::ListWorkflowRunsResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWRUNS, throttling_error_codes: THROTTLING_ERRORS_LISTWORKFLOWRUNS}

    # Lists all versions of a specified workflow, with optional pagination
    # support.
    json_operation list_workflow_versions, "ListWorkflowVersions", ::AWS::MWAAServerless::ListWorkflowVersionsRequest, ::AWS::MWAAServerless::ListWorkflowVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, OperationTimeoutException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTWORKFLOWVERSIONS}

    def list_task_instances_pages(input : ListTaskInstancesRequest) : ::Iterator(ListTaskInstancesResponse)
      Paginators::ListTaskInstances.new(self, input)
    end

    define_kwargs_overload(:list_task_instances_pages, ListTaskInstancesRequest, ::Iterator(ListTaskInstancesResponse))

    def list_task_instances_each_item(input : ListTaskInstancesRequest) : ::Iterator(TaskInstanceSummary)
      list_task_instances_pages(input).flat_map do |page|
        page.task_instances || ::Array(TaskInstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_task_instances_each_item, ListTaskInstancesRequest, ::Iterator(TaskInstanceSummary))

    def list_workflows_pages(input : ListWorkflowsRequest) : ::Iterator(ListWorkflowsResponse)
      Paginators::ListWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_workflows_pages, ListWorkflowsRequest, ::Iterator(ListWorkflowsResponse))

    def list_workflows_each_item(input : ListWorkflowsRequest) : ::Iterator(WorkflowSummary)
      list_workflows_pages(input).flat_map do |page|
        page.workflows || ::Array(WorkflowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflows_each_item, ListWorkflowsRequest, ::Iterator(WorkflowSummary))

    def list_workflow_runs_pages(input : ListWorkflowRunsRequest) : ::Iterator(ListWorkflowRunsResponse)
      Paginators::ListWorkflowRuns.new(self, input)
    end

    define_kwargs_overload(:list_workflow_runs_pages, ListWorkflowRunsRequest, ::Iterator(ListWorkflowRunsResponse))

    def list_workflow_runs_each_item(input : ListWorkflowRunsRequest) : ::Iterator(WorkflowRunSummary)
      list_workflow_runs_pages(input).flat_map do |page|
        page.workflow_runs || ::Array(WorkflowRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_runs_each_item, ListWorkflowRunsRequest, ::Iterator(WorkflowRunSummary))

    def list_workflow_versions_pages(input : ListWorkflowVersionsRequest) : ::Iterator(ListWorkflowVersionsResponse)
      Paginators::ListWorkflowVersions.new(self, input)
    end

    define_kwargs_overload(:list_workflow_versions_pages, ListWorkflowVersionsRequest, ::Iterator(ListWorkflowVersionsResponse))

    def list_workflow_versions_each_item(input : ListWorkflowVersionsRequest) : ::Iterator(WorkflowVersionSummary)
      list_workflow_versions_pages(input).flat_map do |page|
        page.workflow_versions || ::Array(WorkflowVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_versions_each_item, ListWorkflowVersionsRequest, ::Iterator(WorkflowVersionSummary))
    OPERATIONS = {
      {name: :create_airflow_ui_url, input: CreateAirflowUiUrlRequest, output: CreateAirflowUiUrlResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_task_instance, input: GetTaskInstanceRequest, output: GetTaskInstanceResponse, kind: :request},
      {name: :list_task_instances, input: ListTaskInstancesRequest, output: ListTaskInstancesResponse, kind: :request},
      {name: :create_workflow, input: CreateWorkflowRequest, output: CreateWorkflowResponse, kind: :request},
      {name: :get_workflow, input: GetWorkflowRequest, output: GetWorkflowResponse, kind: :request},
      {name: :update_workflow, input: UpdateWorkflowRequest, output: UpdateWorkflowResponse, kind: :request},
      {name: :delete_workflow, input: DeleteWorkflowRequest, output: DeleteWorkflowResponse, kind: :request},
      {name: :list_workflows, input: ListWorkflowsRequest, output: ListWorkflowsResponse, kind: :request},
      {name: :start_workflow_run, input: StartWorkflowRunRequest, output: StartWorkflowRunResponse, kind: :request},
      {name: :get_workflow_run, input: GetWorkflowRunRequest, output: GetWorkflowRunResponse, kind: :request},
      {name: :stop_workflow_run, input: StopWorkflowRunRequest, output: StopWorkflowRunResponse, kind: :request},
      {name: :list_workflow_runs, input: ListWorkflowRunsRequest, output: ListWorkflowRunsResponse, kind: :request},
      {name: :list_workflow_versions, input: ListWorkflowVersionsRequest, output: ListWorkflowVersionsResponse, kind: :request},
    }
  end
end
