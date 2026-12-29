require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CodeCatalyst
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("codecatalyst", config, sdk_id: "CodeCatalyst", bearer_only: true)
    end

    private RETRYABLE_ERRORS_GETUSERDETAILS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_VERIFYSESSION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEACCESSTOKEN            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCESSTOKEN            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSTOKENS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSPACE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESPACE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESPACE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSPACES                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEVENVIRONMENTS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEVENTLOGS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROJECT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROJECT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROJECT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROJECT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROJECTS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDEVENVIRONMENT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEVENVIRONMENT            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDEVENVIRONMENT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDEVENVIRONMENT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEVENVIRONMENTSESSIONS   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTDEVENVIRONMENT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTDEVENVIRONMENTSESSION   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPDEVENVIRONMENT           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPDEVENVIRONMENTSESSION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSOURCEREPOSITORY          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESOURCEREPOSITORY       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESOURCEREPOSITORY       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSOURCEREPOSITORIES       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSOURCEREPOSITORYCLONEURLS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESOURCEREPOSITORYBRANCH = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSOURCEREPOSITORYBRANCHES = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKFLOW                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTWORKFLOWRUN             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKFLOWRUN               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWRUNS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIPTION              = ::Set(::String){"ThrottlingException"}
    # Returns information about a user.
    rest_operation get_user_details, "GetUserDetails", ::AWS::CodeCatalyst::GetUserDetailsRequest, ::AWS::CodeCatalyst::GetUserDetailsResponse, "GET", "/userDetails",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETUSERDETAILS}

    # Verifies whether the calling user has a valid Amazon CodeCatalyst
    # login and session. If successful, this returns the ID of the user in
    # Amazon CodeCatalyst.
    rest_operation verify_session, "VerifySession", nil, ::AWS::CodeCatalyst::VerifySessionResponse, "GET", "/session",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_VERIFYSESSION}

    # Creates a personal access token (PAT) for the current user. A personal
    # access token (PAT) is similar to a password. It is associated with
    # your user identity for use across all spaces and projects in Amazon
    # CodeCatalyst. You use PATs to access CodeCatalyst from resources that
    # include integrated development environments (IDEs) and Git-based
    # source repositories. PATs represent you in Amazon CodeCatalyst and you
    # can manage them in your user settings.For more information, see
    # [Managing personal access tokens in Amazon
    # CodeCatalyst](https://docs.aws.amazon.com/codecatalyst/latest/userguide/ipa-tokens-keys.html).
    rest_operation create_access_token, "CreateAccessToken", ::AWS::CodeCatalyst::CreateAccessTokenRequest, ::AWS::CodeCatalyst::CreateAccessTokenResponse, "PUT", "/v1/accessTokens",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEACCESSTOKEN}

    # Deletes a specified personal access token (PAT). A personal access
    # token can only be deleted by the user who created it.
    rest_operation delete_access_token, "DeleteAccessToken", ::AWS::CodeCatalyst::DeleteAccessTokenRequest, ::AWS::CodeCatalyst::DeleteAccessTokenResponse, "DELETE", "/v1/accessTokens/{id}", path_shape: "DeleteAccessTokenRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCESSTOKEN}

    # Lists all personal access tokens (PATs) associated with the user who
    # calls the API. You can only list PATs associated with your Amazon Web
    # Services Builder ID.
    rest_operation list_access_tokens, "ListAccessTokens", ::AWS::CodeCatalyst::ListAccessTokensRequest, ::AWS::CodeCatalyst::ListAccessTokensResponse, "POST", "/v1/accessTokens",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSTOKENS}

    # Returns information about an space.
    rest_operation get_space, "GetSpace", ::AWS::CodeCatalyst::GetSpaceRequest, ::AWS::CodeCatalyst::GetSpaceResponse, "GET", "/v1/spaces/{name}", path_shape: "GetSpaceRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSPACE}

    # Changes one or more values for a space.
    rest_operation update_space, "UpdateSpace", ::AWS::CodeCatalyst::UpdateSpaceRequest, ::AWS::CodeCatalyst::UpdateSpaceResponse, "PATCH", "/v1/spaces/{name}", path_shape: "UpdateSpaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESPACE}

    # Deletes a space.
    #
    # **Important:**
    #
    # Deleting a space cannot be undone. Additionally, since space names
    # must be unique across Amazon CodeCatalyst, you cannot reuse names of
    # deleted spaces.
    rest_operation delete_space, "DeleteSpace", ::AWS::CodeCatalyst::DeleteSpaceRequest, ::AWS::CodeCatalyst::DeleteSpaceResponse, "DELETE", "/v1/spaces/{name}", path_shape: "DeleteSpaceRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESPACE}

    # Retrieves a list of spaces.
    rest_operation list_spaces, "ListSpaces", ::AWS::CodeCatalyst::ListSpacesRequest, ::AWS::CodeCatalyst::ListSpacesResponse, "POST", "/v1/spaces",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSPACES}

    # Retrieves a list of Dev Environments in a project.
    rest_operation list_dev_environments, "ListDevEnvironments", ::AWS::CodeCatalyst::ListDevEnvironmentsRequest, ::AWS::CodeCatalyst::ListDevEnvironmentsResponse, "POST", "/v1/spaces/{spaceName}/devEnvironments", path_shape: "ListDevEnvironmentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEVENVIRONMENTS}

    # Retrieves a list of events that occurred during a specific time in a
    # space. You can use these events to audit user and system activity in a
    # space. For more information, see
    # [Monitoring](https://docs.aws.amazon.com/codecatalyst/latest/userguide/ipa-monitoring.html)
    # in the *Amazon CodeCatalyst User Guide*.
    #
    # **Note:**
    #
    # ListEventLogs guarantees events for the last 30 days in a given space.
    # You can also view and retrieve a list of management events over the
    # last 90 days for Amazon CodeCatalyst in the CloudTrail console by
    # viewing Event history, or by creating a trail to create and maintain a
    # record of events that extends past 90 days. For more information, see
    # [Working with CloudTrail Event
    # History](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/view-cloudtrail-events.html)
    # and [Working with CloudTrail
    # trails](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-getting-started.html).
    rest_operation list_event_logs, "ListEventLogs", ::AWS::CodeCatalyst::ListEventLogsRequest, ::AWS::CodeCatalyst::ListEventLogsResponse, "POST", "/v1/spaces/{spaceName}/eventLogs", path_shape: "ListEventLogsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEVENTLOGS}

    # Creates a project in a specified space.
    rest_operation create_project, "CreateProject", ::AWS::CodeCatalyst::CreateProjectRequest, ::AWS::CodeCatalyst::CreateProjectResponse, "PUT", "/v1/spaces/{spaceName}/projects", path_shape: "CreateProjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROJECT}

    # Returns information about a project.
    rest_operation get_project, "GetProject", ::AWS::CodeCatalyst::GetProjectRequest, ::AWS::CodeCatalyst::GetProjectResponse, "GET", "/v1/spaces/{spaceName}/projects/{name}", path_shape: "GetProjectRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROJECT}

    # Changes one or more values for a project.
    rest_operation update_project, "UpdateProject", ::AWS::CodeCatalyst::UpdateProjectRequest, ::AWS::CodeCatalyst::UpdateProjectResponse, "PATCH", "/v1/spaces/{spaceName}/projects/{name}", path_shape: "UpdateProjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROJECT}

    # Deletes a project in a space.
    rest_operation delete_project, "DeleteProject", ::AWS::CodeCatalyst::DeleteProjectRequest, ::AWS::CodeCatalyst::DeleteProjectResponse, "DELETE", "/v1/spaces/{spaceName}/projects/{name}", path_shape: "DeleteProjectRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROJECT}

    # Retrieves a list of projects.
    rest_operation list_projects, "ListProjects", ::AWS::CodeCatalyst::ListProjectsRequest, ::AWS::CodeCatalyst::ListProjectsResponse, "POST", "/v1/spaces/{spaceName}/projects", path_shape: "ListProjectsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROJECTS}

    # Creates a Dev Environment in Amazon CodeCatalyst, a cloud-based
    # development environment that you can use to quickly work on the code
    # stored in the source repositories of your project.
    #
    # **Note:**
    #
    # When created in the Amazon CodeCatalyst console, by default a Dev
    # Environment is configured to have a 2 core processor, 4GB of RAM, and
    # 16GB of persistent storage. None of these defaults apply to a Dev
    # Environment created programmatically.
    rest_operation create_dev_environment, "CreateDevEnvironment", ::AWS::CodeCatalyst::CreateDevEnvironmentRequest, ::AWS::CodeCatalyst::CreateDevEnvironmentResponse, "PUT", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments", path_shape: "CreateDevEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDEVENVIRONMENT}

    # Returns information about a Dev Environment for a source repository in
    # a project. Dev Environments are specific to the user who creates them.
    rest_operation get_dev_environment, "GetDevEnvironment", ::AWS::CodeCatalyst::GetDevEnvironmentRequest, ::AWS::CodeCatalyst::GetDevEnvironmentResponse, "GET", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments/{id}", path_shape: "GetDevEnvironmentRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDEVENVIRONMENT}

    # Changes one or more values for a Dev Environment. Updating certain
    # values of the Dev Environment will cause a restart.
    rest_operation update_dev_environment, "UpdateDevEnvironment", ::AWS::CodeCatalyst::UpdateDevEnvironmentRequest, ::AWS::CodeCatalyst::UpdateDevEnvironmentResponse, "PATCH", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments/{id}", path_shape: "UpdateDevEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDEVENVIRONMENT}

    # Deletes a Dev Environment.
    rest_operation delete_dev_environment, "DeleteDevEnvironment", ::AWS::CodeCatalyst::DeleteDevEnvironmentRequest, ::AWS::CodeCatalyst::DeleteDevEnvironmentResponse, "DELETE", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments/{id}", path_shape: "DeleteDevEnvironmentRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDEVENVIRONMENT}

    # Retrieves a list of active sessions for a Dev Environment in a
    # project.
    rest_operation list_dev_environment_sessions, "ListDevEnvironmentSessions", ::AWS::CodeCatalyst::ListDevEnvironmentSessionsRequest, ::AWS::CodeCatalyst::ListDevEnvironmentSessionsResponse, "POST", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments/{devEnvironmentId}/sessions", path_shape: "ListDevEnvironmentSessionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEVENVIRONMENTSESSIONS}

    # Starts a specified Dev Environment and puts it into an active state.
    rest_operation start_dev_environment, "StartDevEnvironment", ::AWS::CodeCatalyst::StartDevEnvironmentRequest, ::AWS::CodeCatalyst::StartDevEnvironmentResponse, "PUT", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments/{id}/start", path_shape: "StartDevEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTDEVENVIRONMENT}

    # Starts a session for a specified Dev Environment.
    rest_operation start_dev_environment_session, "StartDevEnvironmentSession", ::AWS::CodeCatalyst::StartDevEnvironmentSessionRequest, ::AWS::CodeCatalyst::StartDevEnvironmentSessionResponse, "PUT", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments/{id}/session", path_shape: "StartDevEnvironmentSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTDEVENVIRONMENTSESSION}

    # Pauses a specified Dev Environment and places it in a non-running
    # state. Stopped Dev Environments do not consume compute minutes.
    rest_operation stop_dev_environment, "StopDevEnvironment", ::AWS::CodeCatalyst::StopDevEnvironmentRequest, ::AWS::CodeCatalyst::StopDevEnvironmentResponse, "PUT", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments/{id}/stop", path_shape: "StopDevEnvironmentRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPDEVENVIRONMENT}

    # Stops a session for a specified Dev Environment.
    rest_operation stop_dev_environment_session, "StopDevEnvironmentSession", ::AWS::CodeCatalyst::StopDevEnvironmentSessionRequest, ::AWS::CodeCatalyst::StopDevEnvironmentSessionResponse, "DELETE", "/v1/spaces/{spaceName}/projects/{projectName}/devEnvironments/{id}/session/{sessionId}", path_shape: "StopDevEnvironmentSessionRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPDEVENVIRONMENTSESSION}

    # Returns information about a source repository.
    rest_operation get_source_repository, "GetSourceRepository", ::AWS::CodeCatalyst::GetSourceRepositoryRequest, ::AWS::CodeCatalyst::GetSourceRepositoryResponse, "GET", "/v1/spaces/{spaceName}/projects/{projectName}/sourceRepositories/{name}", path_shape: "GetSourceRepositoryRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSOURCEREPOSITORY}

    # Deletes a source repository in Amazon CodeCatalyst. You cannot use
    # this API to delete a linked repository. It can only be used to delete
    # a Amazon CodeCatalyst source repository.
    rest_operation delete_source_repository, "DeleteSourceRepository", ::AWS::CodeCatalyst::DeleteSourceRepositoryRequest, ::AWS::CodeCatalyst::DeleteSourceRepositoryResponse, "DELETE", "/v1/spaces/{spaceName}/projects/{projectName}/sourceRepositories/{name}", path_shape: "DeleteSourceRepositoryRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESOURCEREPOSITORY}

    # Creates an empty Git-based source repository in a specified project.
    # The repository is created with an initial empty commit with a default
    # branch named `main`.
    rest_operation create_source_repository, "CreateSourceRepository", ::AWS::CodeCatalyst::CreateSourceRepositoryRequest, ::AWS::CodeCatalyst::CreateSourceRepositoryResponse, "PUT", "/v1/spaces/{spaceName}/projects/{projectName}/sourceRepositories/{name}", path_shape: "CreateSourceRepositoryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESOURCEREPOSITORY}

    # Retrieves a list of source repositories in a project.
    rest_operation list_source_repositories, "ListSourceRepositories", ::AWS::CodeCatalyst::ListSourceRepositoriesRequest, ::AWS::CodeCatalyst::ListSourceRepositoriesResponse, "POST", "/v1/spaces/{spaceName}/projects/{projectName}/sourceRepositories", path_shape: "ListSourceRepositoriesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSOURCEREPOSITORIES}

    # Returns information about the URLs that can be used with a Git client
    # to clone a source repository.
    rest_operation get_source_repository_clone_urls, "GetSourceRepositoryCloneUrls", ::AWS::CodeCatalyst::GetSourceRepositoryCloneUrlsRequest, ::AWS::CodeCatalyst::GetSourceRepositoryCloneUrlsResponse, "GET", "/v1/spaces/{spaceName}/projects/{projectName}/sourceRepositories/{sourceRepositoryName}/cloneUrls", path_shape: "GetSourceRepositoryCloneUrlsRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSOURCEREPOSITORYCLONEURLS}

    # Creates a branch in a specified source repository in Amazon
    # CodeCatalyst.
    #
    # **Note:**
    #
    # This API only creates a branch in a source repository hosted in Amazon
    # CodeCatalyst. You cannot use this API to create a branch in a linked
    # repository.
    rest_operation create_source_repository_branch, "CreateSourceRepositoryBranch", ::AWS::CodeCatalyst::CreateSourceRepositoryBranchRequest, ::AWS::CodeCatalyst::CreateSourceRepositoryBranchResponse, "PUT", "/v1/spaces/{spaceName}/projects/{projectName}/sourceRepositories/{sourceRepositoryName}/branches/{name}", path_shape: "CreateSourceRepositoryBranchRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESOURCEREPOSITORYBRANCH}

    # Retrieves a list of branches in a specified source repository.
    rest_operation list_source_repository_branches, "ListSourceRepositoryBranches", ::AWS::CodeCatalyst::ListSourceRepositoryBranchesRequest, ::AWS::CodeCatalyst::ListSourceRepositoryBranchesResponse, "POST", "/v1/spaces/{spaceName}/projects/{projectName}/sourceRepositories/{sourceRepositoryName}/branches", path_shape: "ListSourceRepositoryBranchesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSOURCEREPOSITORYBRANCHES}

    # Returns information about a workflow.
    rest_operation get_workflow, "GetWorkflow", ::AWS::CodeCatalyst::GetWorkflowRequest, ::AWS::CodeCatalyst::GetWorkflowResponse, "GET", "/v1/spaces/{spaceName}/projects/{projectName}/workflows/{id}", path_shape: "GetWorkflowRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOW}

    # Retrieves a list of workflows in a specified project.
    rest_operation list_workflows, "ListWorkflows", ::AWS::CodeCatalyst::ListWorkflowsRequest, ::AWS::CodeCatalyst::ListWorkflowsResponse, "POST", "/v1/spaces/{spaceName}/projects/{projectName}/workflows", path_shape: "ListWorkflowsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWS}

    # Begins a run of a specified workflow.
    rest_operation start_workflow_run, "StartWorkflowRun", ::AWS::CodeCatalyst::StartWorkflowRunRequest, ::AWS::CodeCatalyst::StartWorkflowRunResponse, "PUT", "/v1/spaces/{spaceName}/projects/{projectName}/workflowRuns", path_shape: "StartWorkflowRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTWORKFLOWRUN},
      idempotency_token: true

    # Returns information about a specified run of a workflow.
    rest_operation get_workflow_run, "GetWorkflowRun", ::AWS::CodeCatalyst::GetWorkflowRunRequest, ::AWS::CodeCatalyst::GetWorkflowRunResponse, "GET", "/v1/spaces/{spaceName}/projects/{projectName}/workflowRuns/{id}", path_shape: "GetWorkflowRunRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOWRUN}

    # Retrieves a list of workflow runs of a specified workflow.
    rest_operation list_workflow_runs, "ListWorkflowRuns", ::AWS::CodeCatalyst::ListWorkflowRunsRequest, ::AWS::CodeCatalyst::ListWorkflowRunsResponse, "POST", "/v1/spaces/{spaceName}/projects/{projectName}/workflowRuns", path_shape: "ListWorkflowRunsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWRUNS}

    # Returns information about the Amazon Web Services account used for
    # billing purposes and the billing plan for the space.
    rest_operation get_subscription, "GetSubscription", ::AWS::CodeCatalyst::GetSubscriptionRequest, ::AWS::CodeCatalyst::GetSubscriptionResponse, "GET", "/v1/spaces/{spaceName}/subscription", path_shape: "GetSubscriptionRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIPTION}

    def list_access_tokens_pages(input : ListAccessTokensRequest) : ::Iterator(ListAccessTokensResponse)
      Paginators::ListAccessTokens.new(self, input)
    end

    define_kwargs_overload(:list_access_tokens_pages, ListAccessTokensRequest, ::Iterator(ListAccessTokensResponse))

    def list_access_tokens_each_item(input : ListAccessTokensRequest) : ::Iterator(AccessTokenSummary)
      list_access_tokens_pages(input).flat_map do |page|
        page.items || ::Array(AccessTokenSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_tokens_each_item, ListAccessTokensRequest, ::Iterator(AccessTokenSummary))

    def list_spaces_pages(input : ListSpacesRequest) : ::Iterator(ListSpacesResponse)
      Paginators::ListSpaces.new(self, input)
    end

    define_kwargs_overload(:list_spaces_pages, ListSpacesRequest, ::Iterator(ListSpacesResponse))

    def list_spaces_each_item(input : ListSpacesRequest) : ::Iterator(SpaceSummary)
      list_spaces_pages(input).flat_map do |page|
        page.items || ::Array(SpaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_spaces_each_item, ListSpacesRequest, ::Iterator(SpaceSummary))

    def list_dev_environments_pages(input : ListDevEnvironmentsRequest) : ::Iterator(ListDevEnvironmentsResponse)
      Paginators::ListDevEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_dev_environments_pages, ListDevEnvironmentsRequest, ::Iterator(ListDevEnvironmentsResponse))

    def list_dev_environments_each_item(input : ListDevEnvironmentsRequest) : ::Iterator(DevEnvironmentSummary)
      list_dev_environments_pages(input).flat_map do |page|
        page.items || ::Array(DevEnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dev_environments_each_item, ListDevEnvironmentsRequest, ::Iterator(DevEnvironmentSummary))

    def list_event_logs_pages(input : ListEventLogsRequest) : ::Iterator(ListEventLogsResponse)
      Paginators::ListEventLogs.new(self, input)
    end

    define_kwargs_overload(:list_event_logs_pages, ListEventLogsRequest, ::Iterator(ListEventLogsResponse))

    def list_event_logs_each_item(input : ListEventLogsRequest) : ::Iterator(EventLogEntry)
      list_event_logs_pages(input).flat_map do |page|
        page.items || ::Array(EventLogEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_logs_each_item, ListEventLogsRequest, ::Iterator(EventLogEntry))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(ProjectSummary)
      list_projects_pages(input).flat_map do |page|
        page.items || ::Array(ProjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(ProjectSummary))

    def list_dev_environment_sessions_pages(input : ListDevEnvironmentSessionsRequest) : ::Iterator(ListDevEnvironmentSessionsResponse)
      Paginators::ListDevEnvironmentSessions.new(self, input)
    end

    define_kwargs_overload(:list_dev_environment_sessions_pages, ListDevEnvironmentSessionsRequest, ::Iterator(ListDevEnvironmentSessionsResponse))

    def list_dev_environment_sessions_each_item(input : ListDevEnvironmentSessionsRequest) : ::Iterator(DevEnvironmentSessionSummary)
      list_dev_environment_sessions_pages(input).flat_map do |page|
        page.items || ::Array(DevEnvironmentSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dev_environment_sessions_each_item, ListDevEnvironmentSessionsRequest, ::Iterator(DevEnvironmentSessionSummary))

    def list_source_repositories_pages(input : ListSourceRepositoriesRequest) : ::Iterator(ListSourceRepositoriesResponse)
      Paginators::ListSourceRepositories.new(self, input)
    end

    define_kwargs_overload(:list_source_repositories_pages, ListSourceRepositoriesRequest, ::Iterator(ListSourceRepositoriesResponse))

    def list_source_repositories_each_item(input : ListSourceRepositoriesRequest) : ::Iterator(ListSourceRepositoriesItem)
      list_source_repositories_pages(input).flat_map do |page|
        page.items || ::Array(ListSourceRepositoriesItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_repositories_each_item, ListSourceRepositoriesRequest, ::Iterator(ListSourceRepositoriesItem))

    def list_source_repository_branches_pages(input : ListSourceRepositoryBranchesRequest) : ::Iterator(ListSourceRepositoryBranchesResponse)
      Paginators::ListSourceRepositoryBranches.new(self, input)
    end

    define_kwargs_overload(:list_source_repository_branches_pages, ListSourceRepositoryBranchesRequest, ::Iterator(ListSourceRepositoryBranchesResponse))

    def list_source_repository_branches_each_item(input : ListSourceRepositoryBranchesRequest) : ::Iterator(ListSourceRepositoryBranchesItem)
      list_source_repository_branches_pages(input).flat_map do |page|
        page.items || ::Array(ListSourceRepositoryBranchesItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_repository_branches_each_item, ListSourceRepositoryBranchesRequest, ::Iterator(ListSourceRepositoryBranchesItem))

    def list_workflows_pages(input : ListWorkflowsRequest) : ::Iterator(ListWorkflowsResponse)
      Paginators::ListWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_workflows_pages, ListWorkflowsRequest, ::Iterator(ListWorkflowsResponse))

    def list_workflows_each_item(input : ListWorkflowsRequest) : ::Iterator(WorkflowSummary)
      list_workflows_pages(input).flat_map do |page|
        page.items || ::Array(WorkflowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflows_each_item, ListWorkflowsRequest, ::Iterator(WorkflowSummary))

    def list_workflow_runs_pages(input : ListWorkflowRunsRequest) : ::Iterator(ListWorkflowRunsResponse)
      Paginators::ListWorkflowRuns.new(self, input)
    end

    define_kwargs_overload(:list_workflow_runs_pages, ListWorkflowRunsRequest, ::Iterator(ListWorkflowRunsResponse))

    def list_workflow_runs_each_item(input : ListWorkflowRunsRequest) : ::Iterator(WorkflowRunSummary)
      list_workflow_runs_pages(input).flat_map do |page|
        page.items || ::Array(WorkflowRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_runs_each_item, ListWorkflowRunsRequest, ::Iterator(WorkflowRunSummary))
    OPERATIONS = {
      {name: :get_user_details, input: GetUserDetailsRequest, output: GetUserDetailsResponse, kind: :request},
      {name: :verify_session, input: ::Nil, output: VerifySessionResponse, kind: :unit_input},
      {name: :create_access_token, input: CreateAccessTokenRequest, output: CreateAccessTokenResponse, kind: :request},
      {name: :delete_access_token, input: DeleteAccessTokenRequest, output: DeleteAccessTokenResponse, kind: :request},
      {name: :list_access_tokens, input: ListAccessTokensRequest, output: ListAccessTokensResponse, kind: :request},
      {name: :get_space, input: GetSpaceRequest, output: GetSpaceResponse, kind: :request},
      {name: :update_space, input: UpdateSpaceRequest, output: UpdateSpaceResponse, kind: :request},
      {name: :delete_space, input: DeleteSpaceRequest, output: DeleteSpaceResponse, kind: :request},
      {name: :list_spaces, input: ListSpacesRequest, output: ListSpacesResponse, kind: :request},
      {name: :list_dev_environments, input: ListDevEnvironmentsRequest, output: ListDevEnvironmentsResponse, kind: :request},
      {name: :list_event_logs, input: ListEventLogsRequest, output: ListEventLogsResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :get_project, input: GetProjectRequest, output: GetProjectResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: DeleteProjectResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :create_dev_environment, input: CreateDevEnvironmentRequest, output: CreateDevEnvironmentResponse, kind: :request},
      {name: :get_dev_environment, input: GetDevEnvironmentRequest, output: GetDevEnvironmentResponse, kind: :request},
      {name: :update_dev_environment, input: UpdateDevEnvironmentRequest, output: UpdateDevEnvironmentResponse, kind: :request},
      {name: :delete_dev_environment, input: DeleteDevEnvironmentRequest, output: DeleteDevEnvironmentResponse, kind: :request},
      {name: :list_dev_environment_sessions, input: ListDevEnvironmentSessionsRequest, output: ListDevEnvironmentSessionsResponse, kind: :request},
      {name: :start_dev_environment, input: StartDevEnvironmentRequest, output: StartDevEnvironmentResponse, kind: :request},
      {name: :start_dev_environment_session, input: StartDevEnvironmentSessionRequest, output: StartDevEnvironmentSessionResponse, kind: :request},
      {name: :stop_dev_environment, input: StopDevEnvironmentRequest, output: StopDevEnvironmentResponse, kind: :request},
      {name: :stop_dev_environment_session, input: StopDevEnvironmentSessionRequest, output: StopDevEnvironmentSessionResponse, kind: :request},
      {name: :get_source_repository, input: GetSourceRepositoryRequest, output: GetSourceRepositoryResponse, kind: :request},
      {name: :delete_source_repository, input: DeleteSourceRepositoryRequest, output: DeleteSourceRepositoryResponse, kind: :request},
      {name: :create_source_repository, input: CreateSourceRepositoryRequest, output: CreateSourceRepositoryResponse, kind: :request},
      {name: :list_source_repositories, input: ListSourceRepositoriesRequest, output: ListSourceRepositoriesResponse, kind: :request},
      {name: :get_source_repository_clone_urls, input: GetSourceRepositoryCloneUrlsRequest, output: GetSourceRepositoryCloneUrlsResponse, kind: :request},
      {name: :create_source_repository_branch, input: CreateSourceRepositoryBranchRequest, output: CreateSourceRepositoryBranchResponse, kind: :request},
      {name: :list_source_repository_branches, input: ListSourceRepositoryBranchesRequest, output: ListSourceRepositoryBranchesResponse, kind: :request},
      {name: :get_workflow, input: GetWorkflowRequest, output: GetWorkflowResponse, kind: :request},
      {name: :list_workflows, input: ListWorkflowsRequest, output: ListWorkflowsResponse, kind: :request},
      {name: :start_workflow_run, input: StartWorkflowRunRequest, output: StartWorkflowRunResponse, kind: :request},
      {name: :get_workflow_run, input: GetWorkflowRunRequest, output: GetWorkflowRunResponse, kind: :request},
      {name: :list_workflow_runs, input: ListWorkflowRunsRequest, output: ListWorkflowRunsResponse, kind: :request},
      {name: :get_subscription, input: GetSubscriptionRequest, output: GetSubscriptionResponse, kind: :request},
    }
  end
end
