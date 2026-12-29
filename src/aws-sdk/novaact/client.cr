require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::NovaAct
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("nova-act", config, sdk_id: "Nova Act")
    end

    private RETRYABLE_ERRORS_CREATEACT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEACT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACTS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACTS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_INVOKEACTSTEP             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_INVOKEACTSTEP            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMODELS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMODELS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESESSION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESESSION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSESSIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSESSIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKFLOWDEFINITION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWORKFLOWDEFINITION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKFLOWDEFINITION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWORKFLOWDEFINITION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKFLOWDEFINITION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWORKFLOWDEFINITION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWDEFINITIONS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKFLOWDEFINITIONS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKFLOWRUN         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWORKFLOWRUN        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKFLOWRUN            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWORKFLOWRUN           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKFLOWRUN         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEWORKFLOWRUN        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKFLOWRUN         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWORKFLOWRUN        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWRUNS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKFLOWRUNS         = ::Set(::String){"ThrottlingException"}
    # Creates a new AI task (act) within a session that can interact with
    # tools and perform specific actions.
    rest_operation create_act, "CreateAct", ::AWS::NovaAct::CreateActRequest, ::AWS::NovaAct::CreateActResponse, "PUT", "/workflow-definitions/{workflowDefinitionName}/workflow-runs/{workflowRunId}/sessions/{sessionId}/acts", path_shape: "CreateActRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACT, throttling_error_codes: THROTTLING_ERRORS_CREATEACT},
      idempotency_token: true

    # Lists all acts within a specific session with their current status and
    # execution details.
    rest_operation list_acts, "ListActs", ::AWS::NovaAct::ListActsRequest, ::AWS::NovaAct::ListActsResponse, "POST", "/workflow-definitions/{workflowDefinitionName}/acts", path_shape: "ListActsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACTS, throttling_error_codes: THROTTLING_ERRORS_LISTACTS}

    # Executes the next step of an act, processing tool call results and
    # returning new tool calls if needed.
    rest_operation invoke_act_step, "InvokeActStep", ::AWS::NovaAct::InvokeActStepRequest, ::AWS::NovaAct::InvokeActStepResponse, "PUT", "/workflow-definitions/{workflowDefinitionName}/workflow-runs/{workflowRunId}/sessions/{sessionId}/acts/{actId}/invoke-step/", path_shape: "InvokeActStepRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEACTSTEP, throttling_error_codes: THROTTLING_ERRORS_INVOKEACTSTEP}

    # Updates an existing act's configuration, status, or error information.
    rest_operation update_act, "UpdateAct", ::AWS::NovaAct::UpdateActRequest, ::AWS::NovaAct::UpdateActResponse, "PUT", "/workflow-definitions/{workflowDefinitionName}/workflow-runs/{workflowRunId}/sessions/{sessionId}/acts/{actId}", path_shape: "UpdateActRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACT, throttling_error_codes: THROTTLING_ERRORS_UPDATEACT}

    # Lists all available AI models that can be used for workflow execution,
    # including their status and compatibility information.
    rest_operation list_models, "ListModels", ::AWS::NovaAct::ListModelsRequest, ::AWS::NovaAct::ListModelsResponse, "POST", "/models",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMODELS, throttling_error_codes: THROTTLING_ERRORS_LISTMODELS}

    # Creates a new session context within a workflow run to manage
    # conversation state and acts.
    rest_operation create_session, "CreateSession", ::AWS::NovaAct::CreateSessionRequest, ::AWS::NovaAct::CreateSessionResponse, "PUT", "/workflow-definitions/{workflowDefinitionName}/workflow-runs/{workflowRunId}/sessions", path_shape: "CreateSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESESSION, throttling_error_codes: THROTTLING_ERRORS_CREATESESSION},
      idempotency_token: true

    # Lists all sessions within a specific workflow run.
    rest_operation list_sessions, "ListSessions", ::AWS::NovaAct::ListSessionsRequest, ::AWS::NovaAct::ListSessionsResponse, "POST", "/workflow-definitions/{workflowDefinitionName}/workflow-runs/{workflowRunId}", path_shape: "ListSessionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSESSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSESSIONS}

    # Creates a new workflow definition template that can be used to execute
    # multiple workflow runs.
    rest_operation create_workflow_definition, "CreateWorkflowDefinition", ::AWS::NovaAct::CreateWorkflowDefinitionRequest, ::AWS::NovaAct::CreateWorkflowDefinitionResponse, "PUT", "/workflow-definitions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKFLOWDEFINITION, throttling_error_codes: THROTTLING_ERRORS_CREATEWORKFLOWDEFINITION},
      idempotency_token: true

    # Retrieves the details and configuration of a specific workflow
    # definition.
    rest_operation get_workflow_definition, "GetWorkflowDefinition", ::AWS::NovaAct::GetWorkflowDefinitionRequest, ::AWS::NovaAct::GetWorkflowDefinitionResponse, "GET", "/workflow-definitions/{workflowDefinitionName}", path_shape: "GetWorkflowDefinitionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOWDEFINITION, throttling_error_codes: THROTTLING_ERRORS_GETWORKFLOWDEFINITION}

    # Deletes a workflow definition and all associated resources. This
    # operation cannot be undone.
    rest_operation delete_workflow_definition, "DeleteWorkflowDefinition", ::AWS::NovaAct::DeleteWorkflowDefinitionRequest, ::AWS::NovaAct::DeleteWorkflowDefinitionResponse, "DELETE", "/workflow-definitions/{workflowDefinitionName}", path_shape: "DeleteWorkflowDefinitionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKFLOWDEFINITION, throttling_error_codes: THROTTLING_ERRORS_DELETEWORKFLOWDEFINITION}

    # Lists all workflow definitions in your account with optional filtering
    # and pagination.
    rest_operation list_workflow_definitions, "ListWorkflowDefinitions", ::AWS::NovaAct::ListWorkflowDefinitionsRequest, ::AWS::NovaAct::ListWorkflowDefinitionsResponse, "POST", "/workflow-definitions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_LISTWORKFLOWDEFINITIONS}

    # Creates a new execution instance of a workflow definition with
    # specified parameters.
    rest_operation create_workflow_run, "CreateWorkflowRun", ::AWS::NovaAct::CreateWorkflowRunRequest, ::AWS::NovaAct::CreateWorkflowRunResponse, "PUT", "/workflow-definitions/{workflowDefinitionName}/workflow-runs", path_shape: "CreateWorkflowRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKFLOWRUN, throttling_error_codes: THROTTLING_ERRORS_CREATEWORKFLOWRUN},
      idempotency_token: true

    # Retrieves the current state, configuration, and execution details of a
    # workflow run.
    rest_operation get_workflow_run, "GetWorkflowRun", ::AWS::NovaAct::GetWorkflowRunRequest, ::AWS::NovaAct::GetWorkflowRunResponse, "GET", "/workflow-definitions/{workflowDefinitionName}/workflow-runs/{workflowRunId}", path_shape: "GetWorkflowRunRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOWRUN, throttling_error_codes: THROTTLING_ERRORS_GETWORKFLOWRUN}

    # Updates the configuration or state of an active workflow run.
    rest_operation update_workflow_run, "UpdateWorkflowRun", ::AWS::NovaAct::UpdateWorkflowRunRequest, ::AWS::NovaAct::UpdateWorkflowRunResponse, "PUT", "/workflow-definitions/{workflowDefinitionName}/workflow-runs/{workflowRunId}", path_shape: "UpdateWorkflowRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKFLOWRUN, throttling_error_codes: THROTTLING_ERRORS_UPDATEWORKFLOWRUN}

    # Terminates and cleans up a workflow run, stopping all associated acts
    # and sessions.
    rest_operation delete_workflow_run, "DeleteWorkflowRun", ::AWS::NovaAct::DeleteWorkflowRunRequest, ::AWS::NovaAct::DeleteWorkflowRunResponse, "DELETE", "/workflow-definitions/{workflowDefinitionName}/workflow-runs/{workflowRunId}", path_shape: "DeleteWorkflowRunRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKFLOWRUN, throttling_error_codes: THROTTLING_ERRORS_DELETEWORKFLOWRUN}

    # Lists all workflow runs for a specific workflow definition with
    # optional filtering and pagination.
    rest_operation list_workflow_runs, "ListWorkflowRuns", ::AWS::NovaAct::ListWorkflowRunsRequest, ::AWS::NovaAct::ListWorkflowRunsResponse, "POST", "/workflow-definitions/{workflowDefinitionName}/workflow-runs", path_shape: "ListWorkflowRunsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWRUNS, throttling_error_codes: THROTTLING_ERRORS_LISTWORKFLOWRUNS}

    def list_acts_pages(input : ListActsRequest) : ::Iterator(ListActsResponse)
      Paginators::ListActs.new(self, input)
    end

    define_kwargs_overload(:list_acts_pages, ListActsRequest, ::Iterator(ListActsResponse))

    def list_acts_each_item(input : ListActsRequest) : ::Iterator(ActSummary)
      list_acts_pages(input).flat_map do |page|
        page.act_summaries || ::Array(ActSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_acts_each_item, ListActsRequest, ::Iterator(ActSummary))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(SessionSummary)
      list_sessions_pages(input).flat_map do |page|
        page.session_summaries || ::Array(SessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(SessionSummary))

    def list_workflow_definitions_pages(input : ListWorkflowDefinitionsRequest) : ::Iterator(ListWorkflowDefinitionsResponse)
      Paginators::ListWorkflowDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_workflow_definitions_pages, ListWorkflowDefinitionsRequest, ::Iterator(ListWorkflowDefinitionsResponse))

    def list_workflow_definitions_each_item(input : ListWorkflowDefinitionsRequest) : ::Iterator(WorkflowDefinitionSummary)
      list_workflow_definitions_pages(input).flat_map do |page|
        page.workflow_definition_summaries || ::Array(WorkflowDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_definitions_each_item, ListWorkflowDefinitionsRequest, ::Iterator(WorkflowDefinitionSummary))

    def list_workflow_runs_pages(input : ListWorkflowRunsRequest) : ::Iterator(ListWorkflowRunsResponse)
      Paginators::ListWorkflowRuns.new(self, input)
    end

    define_kwargs_overload(:list_workflow_runs_pages, ListWorkflowRunsRequest, ::Iterator(ListWorkflowRunsResponse))

    def list_workflow_runs_each_item(input : ListWorkflowRunsRequest) : ::Iterator(WorkflowRunSummary)
      list_workflow_runs_pages(input).flat_map do |page|
        page.workflow_run_summaries || ::Array(WorkflowRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_runs_each_item, ListWorkflowRunsRequest, ::Iterator(WorkflowRunSummary))
    OPERATIONS = {
      {name: :create_act, input: CreateActRequest, output: CreateActResponse, kind: :request},
      {name: :list_acts, input: ListActsRequest, output: ListActsResponse, kind: :request},
      {name: :invoke_act_step, input: InvokeActStepRequest, output: InvokeActStepResponse, kind: :request},
      {name: :update_act, input: UpdateActRequest, output: UpdateActResponse, kind: :request},
      {name: :list_models, input: ListModelsRequest, output: ListModelsResponse, kind: :request},
      {name: :create_session, input: CreateSessionRequest, output: CreateSessionResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :create_workflow_definition, input: CreateWorkflowDefinitionRequest, output: CreateWorkflowDefinitionResponse, kind: :request},
      {name: :get_workflow_definition, input: GetWorkflowDefinitionRequest, output: GetWorkflowDefinitionResponse, kind: :request},
      {name: :delete_workflow_definition, input: DeleteWorkflowDefinitionRequest, output: DeleteWorkflowDefinitionResponse, kind: :request},
      {name: :list_workflow_definitions, input: ListWorkflowDefinitionsRequest, output: ListWorkflowDefinitionsResponse, kind: :request},
      {name: :create_workflow_run, input: CreateWorkflowRunRequest, output: CreateWorkflowRunResponse, kind: :request},
      {name: :get_workflow_run, input: GetWorkflowRunRequest, output: GetWorkflowRunResponse, kind: :request},
      {name: :update_workflow_run, input: UpdateWorkflowRunRequest, output: UpdateWorkflowRunResponse, kind: :request},
      {name: :delete_workflow_run, input: DeleteWorkflowRunRequest, output: DeleteWorkflowRunResponse, kind: :request},
      {name: :list_workflow_runs, input: ListWorkflowRunsRequest, output: ListWorkflowRunsResponse, kind: :request},
    }
  end
end
