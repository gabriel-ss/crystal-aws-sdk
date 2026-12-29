require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EMRServerless
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "emr-serverless", sdk_id: "EMR Serverless")
    end

    # Lists the tags assigned to the resources.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::EMRServerless::ListTagsForResourceRequest, ::AWS::EMRServerless::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Assigns tags to resources. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key and an
    # optional value, both of which you define. Tags enable you to
    # categorize your Amazon Web Services resources by attributes such as
    # purpose, owner, or environment. When you have many resources of the
    # same type, you can quickly identify a specific resource based on the
    # tags you've assigned to it.
    rest_operation tag_resource, "TagResource", ::AWS::EMRServerless::TagResourceRequest, ::AWS::EMRServerless::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from resources.
    rest_operation untag_resource, "UntagResource", ::AWS::EMRServerless::UntagResourceRequest, ::AWS::EMRServerless::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates an application.
    rest_operation create_application, "CreateApplication", ::AWS::EMRServerless::CreateApplicationRequest, ::AWS::EMRServerless::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Displays detailed information about a specified application.
    rest_operation get_application, "GetApplication", ::AWS::EMRServerless::GetApplicationRequest, ::AWS::EMRServerless::GetApplicationResponse, "GET", "/applications/{applicationId}", path_shape: "GetApplicationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a specified application. An application has to be in a stopped
    # or created state in order to be updated.
    rest_operation update_application, "UpdateApplication", ::AWS::EMRServerless::UpdateApplicationRequest, ::AWS::EMRServerless::UpdateApplicationResponse, "PATCH", "/applications/{applicationId}", path_shape: "UpdateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an application. An application has to be in a stopped or
    # created state in order to be deleted.
    rest_operation delete_application, "DeleteApplication", ::AWS::EMRServerless::DeleteApplicationRequest, ::AWS::EMRServerless::DeleteApplicationResponse, "DELETE", "/applications/{applicationId}", path_shape: "DeleteApplicationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists applications based on a set of parameters.
    rest_operation list_applications, "ListApplications", ::AWS::EMRServerless::ListApplicationsRequest, ::AWS::EMRServerless::ListApplicationsResponse, "GET", "/applications",
      errors: [InternalServerException, ValidationException]

    # Returns a URL that you can use to access the application UIs for a
    # specified resource, such as a session.
    #
    # For resources in a running state, the application UI is a live user
    # interface such as the Spark web UI. For terminated resources, the
    # application UI is a persistent application user interface such as the
    # Spark History Server.
    #
    # **Note:**
    #
    # The URL is valid for one hour after you generate it. To access the
    # application UI after that hour elapses, you must invoke the API again
    # to generate a new URL.
    rest_operation get_resource_dashboard, "GetResourceDashboard", ::AWS::EMRServerless::GetResourceDashboardRequest, ::AWS::EMRServerless::GetResourceDashboardResponse, "GET", "/applications/{applicationId}/dashboard", path_shape: "GetResourceDashboardRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Starts a specified application and initializes initial capacity if
    # configured.
    rest_operation start_application, "StartApplication", ::AWS::EMRServerless::StartApplicationRequest, ::AWS::EMRServerless::StartApplicationResponse, "POST", "/applications/{applicationId}/start", path_shape: "StartApplicationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Stops a specified application and releases initial capacity if
    # configured. All scheduled and running jobs must be completed or
    # cancelled before stopping an application.
    rest_operation stop_application, "StopApplication", ::AWS::EMRServerless::StopApplicationRequest, ::AWS::EMRServerless::StopApplicationResponse, "POST", "/applications/{applicationId}/stop", path_shape: "StopApplicationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Starts a job run.
    rest_operation start_job_run, "StartJobRun", ::AWS::EMRServerless::StartJobRunRequest, ::AWS::EMRServerless::StartJobRunResponse, "POST", "/applications/{applicationId}/jobruns", path_shape: "StartJobRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Displays detailed information about a job run.
    rest_operation get_job_run, "GetJobRun", ::AWS::EMRServerless::GetJobRunRequest, ::AWS::EMRServerless::GetJobRunResponse, "GET", "/applications/{applicationId}/jobruns/{jobRunId}", path_shape: "GetJobRunRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Cancels a job run.
    rest_operation cancel_job_run, "CancelJobRun", ::AWS::EMRServerless::CancelJobRunRequest, ::AWS::EMRServerless::CancelJobRunResponse, "DELETE", "/applications/{applicationId}/jobruns/{jobRunId}", path_shape: "CancelJobRunRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists job runs based on a set of parameters.
    rest_operation list_job_runs, "ListJobRuns", ::AWS::EMRServerless::ListJobRunsRequest, ::AWS::EMRServerless::ListJobRunsResponse, "GET", "/applications/{applicationId}/jobruns", path_shape: "ListJobRunsRequest",
      errors: [InternalServerException, ValidationException]

    # Creates and returns a URL that you can use to access the application
    # UIs for a job run.
    #
    # For jobs in a running state, the application UI is a live user
    # interface such as the Spark or Tez web UI. For completed jobs, the
    # application UI is a persistent application user interface such as the
    # Spark History Server or persistent Tez UI.
    #
    # **Note:**
    #
    # The URL is valid for one hour after you generate it. To access the
    # application UI after that hour elapses, you must invoke the API again
    # to generate a new URL.
    rest_operation get_dashboard_for_job_run, "GetDashboardForJobRun", ::AWS::EMRServerless::GetDashboardForJobRunRequest, ::AWS::EMRServerless::GetDashboardForJobRunResponse, "GET", "/applications/{applicationId}/jobruns/{jobRunId}/dashboard", path_shape: "GetDashboardForJobRunRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists all attempt of a job run.
    rest_operation list_job_run_attempts, "ListJobRunAttempts", ::AWS::EMRServerless::ListJobRunAttemptsRequest, ::AWS::EMRServerless::ListJobRunAttemptsResponse, "GET", "/applications/{applicationId}/jobruns/{jobRunId}/attempts", path_shape: "ListJobRunAttemptsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates and starts a new session on the specified application. The
    # application must be in the `STARTED` state or have `AutoStart`
    # enabled, and have interactive sessions enabled. This operation is
    # supported for EMR release 7.13.0 and later.
    rest_operation start_session, "StartSession", ::AWS::EMRServerless::StartSessionRequest, ::AWS::EMRServerless::StartSessionResponse, "POST", "/applications/{applicationId}/sessions", path_shape: "StartSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Displays detailed information about a session.
    rest_operation get_session, "GetSession", ::AWS::EMRServerless::GetSessionRequest, ::AWS::EMRServerless::GetSessionResponse, "GET", "/applications/{applicationId}/sessions/{sessionId}", path_shape: "GetSessionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Terminates the specified session. After you terminate a session, it
    # enters the `TERMINATING` state and then the `TERMINATED` state. You
    # can still access the Spark History Server for a terminated session
    # through the `GetResourceDashboard` operation.
    rest_operation terminate_session, "TerminateSession", ::AWS::EMRServerless::TerminateSessionRequest, ::AWS::EMRServerless::TerminateSessionResponse, "DELETE", "/applications/{applicationId}/sessions/{sessionId}", path_shape: "TerminateSessionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists sessions for the specified application. You can filter sessions
    # by state and creation time.
    rest_operation list_sessions, "ListSessions", ::AWS::EMRServerless::ListSessionsRequest, ::AWS::EMRServerless::ListSessionsResponse, "GET", "/applications/{applicationId}/sessions", path_shape: "ListSessionsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns the session endpoint URL and a time-limited authentication
    # token for the specified session. Use the endpoint and token to connect
    # a client to the session. Call this operation again when the
    # authentication token expires to obtain a new token.
    rest_operation get_session_endpoint, "GetSessionEndpoint", ::AWS::EMRServerless::GetSessionEndpointRequest, ::AWS::EMRServerless::GetSessionEndpointResponse, "GET", "/applications/{applicationId}/sessions/{sessionId}/endpoint", path_shape: "GetSessionEndpointRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_job_runs_pages(input : ListJobRunsRequest) : ::Iterator(ListJobRunsResponse)
      Paginators::ListJobRuns.new(self, input)
    end

    define_kwargs_overload(:list_job_runs_pages, ListJobRunsRequest, ::Iterator(ListJobRunsResponse))

    def list_job_runs_each_item(input : ListJobRunsRequest) : ::Iterator(JobRunSummary)
      list_job_runs_pages(input).flat_map do |page|
        page.job_runs || ::Array(JobRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_runs_each_item, ListJobRunsRequest, ::Iterator(JobRunSummary))

    def list_job_run_attempts_pages(input : ListJobRunAttemptsRequest) : ::Iterator(ListJobRunAttemptsResponse)
      Paginators::ListJobRunAttempts.new(self, input)
    end

    define_kwargs_overload(:list_job_run_attempts_pages, ListJobRunAttemptsRequest, ::Iterator(ListJobRunAttemptsResponse))

    def list_job_run_attempts_each_item(input : ListJobRunAttemptsRequest) : ::Iterator(JobRunAttemptSummary)
      list_job_run_attempts_pages(input).flat_map do |page|
        page.job_run_attempts || ::Array(JobRunAttemptSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_run_attempts_each_item, ListJobRunAttemptsRequest, ::Iterator(JobRunAttemptSummary))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(SessionSummary)
      list_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(SessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(SessionSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :get_resource_dashboard, input: GetResourceDashboardRequest, output: GetResourceDashboardResponse, kind: :request},
      {name: :start_application, input: StartApplicationRequest, output: StartApplicationResponse, kind: :request},
      {name: :stop_application, input: StopApplicationRequest, output: StopApplicationResponse, kind: :request},
      {name: :start_job_run, input: StartJobRunRequest, output: StartJobRunResponse, kind: :request},
      {name: :get_job_run, input: GetJobRunRequest, output: GetJobRunResponse, kind: :request},
      {name: :cancel_job_run, input: CancelJobRunRequest, output: CancelJobRunResponse, kind: :request},
      {name: :list_job_runs, input: ListJobRunsRequest, output: ListJobRunsResponse, kind: :request},
      {name: :get_dashboard_for_job_run, input: GetDashboardForJobRunRequest, output: GetDashboardForJobRunResponse, kind: :request},
      {name: :list_job_run_attempts, input: ListJobRunAttemptsRequest, output: ListJobRunAttemptsResponse, kind: :request},
      {name: :start_session, input: StartSessionRequest, output: StartSessionResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :terminate_session, input: TerminateSessionRequest, output: TerminateSessionResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :get_session_endpoint, input: GetSessionEndpointRequest, output: GetSessionEndpointResponse, kind: :request},
    }
  end
end
