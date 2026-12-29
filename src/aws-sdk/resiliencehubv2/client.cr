require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Resiliencehubv2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("resiliencehub", config, sdk_id: "resiliencehubv2")
    end

    # Creates a resilience assertion for a service.
    rest_operation create_assertion, "CreateAssertion", ::AWS::Resiliencehubv2::CreateAssertionRequest, ::AWS::Resiliencehubv2::CreateAssertionResponse, "POST", "/v2/create-assertion",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Creates an input source for a service.
    rest_operation create_input_source, "CreateInputSource", ::AWS::Resiliencehubv2::CreateInputSourceRequest, ::AWS::Resiliencehubv2::CreateInputSourceResponse, "POST", "/v2/create-input-source",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Creates a resilience policy that defines availability and disaster
    # recovery requirements.
    rest_operation create_policy, "CreatePolicy", ::AWS::Resiliencehubv2::CreatePolicyRequest, ::AWS::Resiliencehubv2::CreatePolicyResponse, "POST", "/v2/create-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # On-demand report creation. Idempotent — duplicate requests with same
    # clientToken return existing result.
    rest_operation create_report, "CreateReport", ::AWS::Resiliencehubv2::CreateReportRequest, ::AWS::Resiliencehubv2::CreateReportResponse, "POST", "/v2/create-report",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a service.
    rest_operation create_service, "CreateService", ::AWS::Resiliencehubv2::CreateServiceRequest, ::AWS::Resiliencehubv2::CreateServiceResponse, "POST", "/v2/create-service",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a service function within a service.
    rest_operation create_service_function, "CreateServiceFunction", ::AWS::Resiliencehubv2::CreateServiceFunctionRequest, ::AWS::Resiliencehubv2::CreateServiceFunctionResponse, "POST", "/v2/create-service-function",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Associates resources with a service function.
    rest_operation create_service_function_resources, "CreateServiceFunctionResources", ::AWS::Resiliencehubv2::CreateServiceFunctionResourcesRequest, ::AWS::Resiliencehubv2::CreateServiceFunctionResourcesResponse, "POST", "/v2/create-service-function-resources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates a system that represents a logical grouping of services.
    rest_operation create_system, "CreateSystem", ::AWS::Resiliencehubv2::CreateSystemRequest, ::AWS::Resiliencehubv2::CreateSystemResponse, "POST", "/v2/create-system",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a test for a service by configuring a test template. Each
    # service has one test per template.
    rest_operation create_test, "CreateTest", ::AWS::Resiliencehubv2::CreateTestRequest, ::AWS::Resiliencehubv2::CreateTestResponse, "POST", "/v2/create-test",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # The `CreateTestTemplate` operation creates a custom test template in
    # AWS Resilience Hub. A custom test template defines the fault actions
    # to run, the order to run them in, the test boundary, and the
    # evaluation criteria. You can then create tests for your services from
    # the template. The new template starts at version 1.
    #
    # You don't specify a test duration. The maximum duration of a test run
    # is the duration of the longest chain of actions in the template, up to
    # 720 minutes. Each account has a quota of 100 test templates. If you
    # exceed this quota, the operation fails with a
    # `ServiceQuotaExceededException`.
    rest_operation create_test_template, "CreateTestTemplate", ::AWS::Resiliencehubv2::CreateTestTemplateRequest, ::AWS::Resiliencehubv2::CreateTestTemplateResponse, "POST", "/v2/create-test-template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new version of a custom test template. You must specify at
    # least one of `evaluationCriteria`, `actions`, or `versionDescription`.
    # Every request creates a new version, even if it matches the previous
    # version. The new version becomes the latest version of the template,
    # and fields that you don't specify keep their values from the previous
    # latest version.
    #
    # Tests that you pinned to an earlier version keep using that version
    # until you update them. You can't create versions of recommended test
    # templates.
    rest_operation create_test_template_version, "CreateTestTemplateVersion", ::AWS::Resiliencehubv2::CreateTestTemplateVersionRequest, ::AWS::Resiliencehubv2::CreateTestTemplateVersionResponse, "POST", "/v2/create-test-template-version",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a user journey within a system.
    rest_operation create_user_journey, "CreateUserJourney", ::AWS::Resiliencehubv2::CreateUserJourneyRequest, ::AWS::Resiliencehubv2::CreateUserJourneyResponse, "POST", "/v2/create-user-journey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Deletes a resilience assertion from a service.
    rest_operation delete_assertion, "DeleteAssertion", ::AWS::Resiliencehubv2::DeleteAssertionRequest, ::AWS::Resiliencehubv2::DeleteAssertionResponse, "POST", "/v2/delete-assertion",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes an input source.
    rest_operation delete_input_source, "DeleteInputSource", ::AWS::Resiliencehubv2::DeleteInputSourceRequest, ::AWS::Resiliencehubv2::DeleteInputSourceResponse, "POST", "/v2/delete-input-source",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a resilience policy.
    rest_operation delete_policy, "DeletePolicy", ::AWS::Resiliencehubv2::DeletePolicyRequest, ::AWS::Resiliencehubv2::DeletePolicyResponse, "POST", "/v2/delete-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a service.
    rest_operation delete_service, "DeleteService", ::AWS::Resiliencehubv2::DeleteServiceRequest, ::AWS::Resiliencehubv2::DeleteServiceResponse, "POST", "/v2/delete-service",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a service function.
    rest_operation delete_service_function, "DeleteServiceFunction", ::AWS::Resiliencehubv2::DeleteServiceFunctionRequest, ::AWS::Resiliencehubv2::DeleteServiceFunctionResponse, "POST", "/v2/delete-function",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes resources from a service function.
    rest_operation delete_service_function_resources, "DeleteServiceFunctionResources", ::AWS::Resiliencehubv2::DeleteServiceFunctionResourcesRequest, ::AWS::Resiliencehubv2::DeleteServiceFunctionResourcesResponse, "POST", "/v2/delete-service-function-resources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a system.
    rest_operation delete_system, "DeleteSystem", ::AWS::Resiliencehubv2::DeleteSystemRequest, ::AWS::Resiliencehubv2::DeleteSystemResponse, "POST", "/v2/delete-system",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a test.
    rest_operation delete_test, "DeleteTest", ::AWS::Resiliencehubv2::DeleteTestRequest, ::AWS::Resiliencehubv2::DeleteTestResponse, "POST", "/v2/delete-test",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes monitoring sources from a test. The operation is transactional
    # and idempotent — removing a source that is not attached is a no-op.
    rest_operation delete_test_sources, "DeleteTestSources", ::AWS::Resiliencehubv2::DeleteTestSourcesRequest, ::AWS::Resiliencehubv2::DeleteTestSourcesResponse, "POST", "/v2/delete-test-sources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a custom test template and all of its versions. You can't
    # delete recommended test templates.
    rest_operation delete_test_template, "DeleteTestTemplate", ::AWS::Resiliencehubv2::DeleteTestTemplateRequest, ::AWS::Resiliencehubv2::DeleteTestTemplateResponse, "POST", "/v2/delete-test-template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a user journey.
    rest_operation delete_user_journey, "DeleteUserJourney", ::AWS::Resiliencehubv2::DeleteUserJourneyRequest, ::AWS::Resiliencehubv2::DeleteUserJourneyResponse, "POST", "/v2/delete-user-journey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves the dependency insights generated for a service. The
    # response reports the current generation status; insights are populated
    # once generation has completed. If generation failed, the response
    # includes an error code, whose possible values are listed under the
    # response's errorCode field, and a message describing the cause. To use
    # this operation, you must have the
    # `resiliencehub:GetDependencyInsights` permission on the service.
    rest_operation get_dependency_insights, "GetDependencyInsights", ::AWS::Resiliencehubv2::GetDependencyInsightsRequest, ::AWS::Resiliencehubv2::GetDependencyInsightsResponse, "GET", "/v2/get-dependency-insights",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a finding by findingId.
    rest_operation get_failure_mode_finding, "GetFailureModeFinding", ::AWS::Resiliencehubv2::GetFailureModeFindingRequest, ::AWS::Resiliencehubv2::GetFailureModeFindingResponse, "GET", "/v2/get-failure-mode-finding",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves a resilience policy by ARN.
    rest_operation get_policy, "GetPolicy", ::AWS::Resiliencehubv2::GetPolicyRequest, ::AWS::Resiliencehubv2::GetPolicyResponse, "GET", "/v2/get-policy",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the resilience score of a service, or previews it under a
    # proposed scoring configuration.
    rest_operation get_resilience_score, "GetResilienceScore", ::AWS::Resiliencehubv2::GetResilienceScoreRequest, ::AWS::Resiliencehubv2::GetResilienceScoreResponse, "POST", "/v2/get-resilience-score",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the active resilience scoring configuration for your
    # account.
    rest_operation get_scoring_configuration, "GetScoringConfiguration", ::AWS::Resiliencehubv2::GetScoringConfigurationRequest, ::AWS::Resiliencehubv2::GetScoringConfigurationResponse, "GET", "/v2/get-scoring-configuration",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Retrieves a service by ARN.
    rest_operation get_service, "GetService", ::AWS::Resiliencehubv2::GetServiceRequest, ::AWS::Resiliencehubv2::GetServiceResponse, "GET", "/v2/get-service",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a system by ARN.
    rest_operation get_system, "GetSystem", ::AWS::Resiliencehubv2::GetSystemRequest, ::AWS::Resiliencehubv2::GetSystemResponse, "GET", "/v2/get-system",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a test by ID.
    rest_operation get_test, "GetTest", ::AWS::Resiliencehubv2::GetTestRequest, ::AWS::Resiliencehubv2::GetTestResponse, "GET", "/v2/get-test",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves a test run by ID, including its status, results, and the
    # configuration snapshotted when the run started.
    rest_operation get_test_run, "GetTestRun", ::AWS::Resiliencehubv2::GetTestRunRequest, ::AWS::Resiliencehubv2::GetTestRunResponse, "GET", "/v2/get-test-run",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves a resilience test template by ARN, including the parameters
    # it accepts and the fault actions it runs.
    rest_operation get_test_template, "GetTestTemplate", ::AWS::Resiliencehubv2::GetTestTemplateRequest, ::AWS::Resiliencehubv2::GetTestTemplateResponse, "GET", "/v2/get-test-template",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a user journey.
    rest_operation get_user_journey, "GetUserJourney", ::AWS::Resiliencehubv2::GetUserJourneyRequest, ::AWS::Resiliencehubv2::GetUserJourneyResponse, "GET", "/v2/get-user-journey",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Imports a V1 app into the V2 resource model, creating a service with
    # the same name.
    rest_operation import_app, "ImportApp", ::AWS::Resiliencehubv2::ImportAppRequest, ::AWS::Resiliencehubv2::ImportAppResponse, "POST", "/v2/import-app",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Imports a V1 policy into V2, mapping RTO/RPO values from V1 scenarios.
    rest_operation import_policy, "ImportPolicy", ::AWS::Resiliencehubv2::ImportPolicyRequest, ::AWS::Resiliencehubv2::ImportPolicyResponse, "POST", "/v2/import-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Lists resilience assertions for a service.
    rest_operation list_assertions, "ListAssertions", ::AWS::Resiliencehubv2::ListAssertionsRequest, ::AWS::Resiliencehubv2::ListAssertionsResponse, "GET", "/v2/list-assertions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists dependencies discovered for services.
    rest_operation list_dependencies, "ListDependencies", ::AWS::Resiliencehubv2::ListDependenciesRequest, ::AWS::Resiliencehubv2::ListDependenciesResponse, "GET", "/v2/list-dependencies",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists failure mode assessments.
    rest_operation list_failure_mode_assessments, "ListFailureModeAssessments", ::AWS::Resiliencehubv2::ListFailureModeAssessmentsRequest, ::AWS::Resiliencehubv2::ListFailureModeAssessmentsResponse, "GET", "/v2/list-failure-mode-assessments",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # List findings.
    rest_operation list_failure_mode_findings, "ListFailureModeFindings", ::AWS::Resiliencehubv2::ListFailureModeFindingsRequest, ::AWS::Resiliencehubv2::ListFailureModeFindingsResponse, "GET", "/v2/list-failure-mode-findings",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists input sources for a service.
    rest_operation list_input_sources, "ListInputSources", ::AWS::Resiliencehubv2::ListInputSourcesRequest, ::AWS::Resiliencehubv2::ListInputSourcesResponse, "GET", "/v2/list-input-sources",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists resilience policies.
    rest_operation list_policies, "ListPolicies", ::AWS::Resiliencehubv2::ListPoliciesRequest, ::AWS::Resiliencehubv2::ListPoliciesResponse, "GET", "/v2/list-policies",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Lists events for a resilience policy, including services that started
    # or stopped using it, changes to cross-account sharing, and deletion of
    # the policy.
    rest_operation list_policy_events, "ListPolicyEvents", ::AWS::Resiliencehubv2::ListPolicyEventsRequest, ::AWS::Resiliencehubv2::ListPolicyEventsResponse, "GET", "/v2/list-policy-events",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # List reports for a service, or all reports owned by the account if
    # serviceArn is not provided.
    rest_operation list_reports, "ListReports", ::AWS::Resiliencehubv2::ListReportsRequest, ::AWS::Resiliencehubv2::ListReportsResponse, "GET", "/v2/list-reports",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the AWS resources that AWS Fault Injection Service (AWS FIS)
    # resolved as targets for a test run.
    rest_operation list_resolved_test_run_target_resources, "ListResolvedTestRunTargetResources", ::AWS::Resiliencehubv2::ListResolvedTestRunTargetResourcesRequest, ::AWS::Resiliencehubv2::ListResolvedTestRunTargetResourcesResponse, "GET", "/v2/test-runs/{testRunId}/resolved-target-resources", path_shape: "ListResolvedTestRunTargetResourcesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # List resources.
    rest_operation list_resources, "ListResources", ::AWS::Resiliencehubv2::ListResourcesRequest, ::AWS::Resiliencehubv2::ListResourcesResponse, "GET", "/v2/list-resources",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists events for a service.
    rest_operation list_service_events, "ListServiceEvents", ::AWS::Resiliencehubv2::ListServiceEventsRequest, ::AWS::Resiliencehubv2::ListServiceEventsResponse, "GET", "/v2/list-service-events",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists service functions for a service.
    rest_operation list_service_functions, "ListServiceFunctions", ::AWS::Resiliencehubv2::ListServiceFunctionsRequest, ::AWS::Resiliencehubv2::ListServiceFunctionsResponse, "GET", "/v2/list-functions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists services.
    rest_operation list_services, "ListServices", ::AWS::Resiliencehubv2::ListServicesRequest, ::AWS::Resiliencehubv2::ListServicesResponse, "GET", "/v2/list-services",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Lists score events for a service.
    rest_operation list_service_score_events, "ListServiceScoreEvents", ::AWS::Resiliencehubv2::ListServiceScoreEventsRequest, ::AWS::Resiliencehubv2::ListServiceScoreEventsResponse, "GET", "/v2/list-service-score-events",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists topology edges for a service.
    rest_operation list_service_topology_edges, "ListServiceTopologyEdges", ::AWS::Resiliencehubv2::ListServiceTopologyEdgesRequest, ::AWS::Resiliencehubv2::ListServiceTopologyEdgesResponse, "GET", "/v2/list-service-topology-edges",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Lists events for a system.
    rest_operation list_system_events, "ListSystemEvents", ::AWS::Resiliencehubv2::ListSystemEventsRequest, ::AWS::Resiliencehubv2::ListSystemEventsResponse, "GET", "/v2/list-system-events",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists systems.
    rest_operation list_systems, "ListSystems", ::AWS::Resiliencehubv2::ListSystemsRequest, ::AWS::Resiliencehubv2::ListSystemsResponse, "GET", "/v2/list-systems",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Lists the tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Resiliencehubv2::ListTagsForResourceRequest, ::AWS::Resiliencehubv2::ListTagsForResourceResponse, "GET", "/v2/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the dependencies that a test run blocked. Each dependency
    # reflects the discovered classification captured when the run started,
    # so results do not change if a dependency is reclassified after the
    # run.
    rest_operation list_test_run_dependencies, "ListTestRunDependencies", ::AWS::Resiliencehubv2::ListTestRunDependenciesRequest, ::AWS::Resiliencehubv2::ListTestRunDependenciesResponse, "GET", "/v2/test-runs/{testRunId}/dependencies", path_shape: "ListTestRunDependenciesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the events in a test run's timeline.
    rest_operation list_test_run_events, "ListTestRunEvents", ::AWS::Resiliencehubv2::ListTestRunEventsRequest, ::AWS::Resiliencehubv2::ListTestRunEventsResponse, "GET", "/v2/test-runs/{testRunId}/events", path_shape: "ListTestRunEventsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the runs of a test, or all test runs for a service.
    rest_operation list_test_runs, "ListTestRuns", ::AWS::Resiliencehubv2::ListTestRunsRequest, ::AWS::Resiliencehubv2::ListTestRunsResponse, "GET", "/v2/list-test-runs",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the state-change events observed for a test run monitoring
    # source. Events are returned for one source per call, in chronological
    # order.
    rest_operation list_test_run_source_events, "ListTestRunSourceEvents", ::AWS::Resiliencehubv2::ListTestRunSourceEventsRequest, ::AWS::Resiliencehubv2::ListTestRunSourceEventsResponse, "GET", "/v2/test-runs/{testRunId}/source-events", path_shape: "ListTestRunSourceEventsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the monitoring source snapshots captured for a test run,
    # optionally filtered by type.
    rest_operation list_test_run_sources, "ListTestRunSources", ::AWS::Resiliencehubv2::ListTestRunSourcesRequest, ::AWS::Resiliencehubv2::ListTestRunSourcesResponse, "GET", "/v2/test-runs/{testRunId}/sources", path_shape: "ListTestRunSourcesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the tests configured for a service.
    rest_operation list_tests, "ListTests", ::AWS::Resiliencehubv2::ListTestsRequest, ::AWS::Resiliencehubv2::ListTestsResponse, "GET", "/v2/list-tests",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the monitoring sources attached to a test, optionally filtered
    # by type.
    rest_operation list_test_sources, "ListTestSources", ::AWS::Resiliencehubv2::ListTestSourcesRequest, ::AWS::Resiliencehubv2::ListTestSourcesResponse, "GET", "/v2/tests/{testId}/sources", path_shape: "ListTestSourcesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the available resilience test templates. A test template is a
    # pre-configured, AWS recommended test that defines which resilience
    # capability to validate.
    rest_operation list_test_templates, "ListTestTemplates", ::AWS::Resiliencehubv2::ListTestTemplatesRequest, ::AWS::Resiliencehubv2::ListTestTemplatesResponse, "GET", "/v2/list-test-templates",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the versions of a test template. We recommend using pagination
    # to ensure that the operation returns quickly and successfully.
    rest_operation list_test_template_versions, "ListTestTemplateVersions", ::AWS::Resiliencehubv2::ListTestTemplateVersionsRequest, ::AWS::Resiliencehubv2::ListTestTemplateVersionsResponse, "GET", "/v2/list-test-template-versions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists user journeys for a system.
    rest_operation list_user_journeys, "ListUserJourneys", ::AWS::Resiliencehubv2::ListUserJourneysRequest, ::AWS::Resiliencehubv2::ListUserJourneysResponse, "GET", "/v2/list-user-journeys",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Sets the resilience scoring configuration for your account.
    rest_operation put_scoring_configuration, "PutScoringConfiguration", ::AWS::Resiliencehubv2::PutScoringConfigurationRequest, ::AWS::Resiliencehubv2::PutScoringConfigurationResponse, "POST", "/v2/put-scoring-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Adds or updates the monitoring sources on a test. The operation is
    # transactional — either every source is written or the call fails and
    # nothing is written.
    rest_operation put_test_sources, "PutTestSources", ::AWS::Resiliencehubv2::PutTestSourcesRequest, ::AWS::Resiliencehubv2::PutTestSourcesResponse, "POST", "/v2/put-test-sources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Starts generating dependency insights for a service. Generation runs
    # asynchronously; the response returns the initial status, and you
    # retrieve the results with GetDependencyInsights. To use this
    # operation, you must have the `resiliencehub:StartDependencyInsights`
    # permission on the service.
    rest_operation start_dependency_insights, "StartDependencyInsights", ::AWS::Resiliencehubv2::StartDependencyInsightsRequest, ::AWS::Resiliencehubv2::StartDependencyInsightsResponse, "POST", "/v2/start-dependency-insights",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Starts a failure mode assessment.
    rest_operation start_failure_mode_assessment, "StartFailureModeAssessment", ::AWS::Resiliencehubv2::StartFailureModeAssessmentRequest, ::AWS::Resiliencehubv2::StartFailureModeAssessmentResponse, "POST", "/v2/start-failure-mode-assessment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Starts a run of a test. Each run scopes to the current resources in
    # the service and produces a pass or fail outcome.
    rest_operation start_test_run, "StartTestRun", ::AWS::Resiliencehubv2::StartTestRunRequest, ::AWS::Resiliencehubv2::StartTestRunResponse, "POST", "/v2/start-test-run",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Stops an in-progress test run.
    rest_operation stop_test_run, "StopTestRun", ::AWS::Resiliencehubv2::StopTestRunRequest, ::AWS::Resiliencehubv2::StopTestRunResponse, "POST", "/v2/stop-test-run",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Resiliencehubv2::TagResourceRequest, ::AWS::Resiliencehubv2::TagResourceResponse, "POST", "/v2/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Resiliencehubv2::UntagResourceRequest, ::AWS::Resiliencehubv2::UntagResourceResponse, "DELETE", "/v2/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a resilience assertion.
    rest_operation update_assertion, "UpdateAssertion", ::AWS::Resiliencehubv2::UpdateAssertionRequest, ::AWS::Resiliencehubv2::UpdateAssertionResponse, "POST", "/v2/update-assertion",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a dependency classification.
    rest_operation update_dependency, "UpdateDependency", ::AWS::Resiliencehubv2::UpdateDependencyRequest, ::AWS::Resiliencehubv2::UpdateDependencyResponse, "POST", "/v2/update-dependency",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an existing finding.
    rest_operation update_failure_mode_finding, "UpdateFailureModeFinding", ::AWS::Resiliencehubv2::UpdateFailureModeFindingRequest, ::AWS::Resiliencehubv2::UpdateFailureModeFindingResponse, "POST", "/v2/update-failure-mode-finding",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an existing resilience policy.
    rest_operation update_policy, "UpdatePolicy", ::AWS::Resiliencehubv2::UpdatePolicyRequest, ::AWS::Resiliencehubv2::UpdatePolicyResponse, "POST", "/v2/update-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing service.
    rest_operation update_service, "UpdateService", ::AWS::Resiliencehubv2::UpdateServiceRequest, ::AWS::Resiliencehubv2::UpdateServiceResponse, "POST", "/v2/update-service",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a service function.
    rest_operation update_service_function, "UpdateServiceFunction", ::AWS::Resiliencehubv2::UpdateServiceFunctionRequest, ::AWS::Resiliencehubv2::UpdateServiceFunctionResponse, "POST", "/v2/update-function",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an existing system.
    rest_operation update_system, "UpdateSystem", ::AWS::Resiliencehubv2::UpdateSystemRequest, ::AWS::Resiliencehubv2::UpdateSystemResponse, "POST", "/v2/update-system",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the configuration of an existing test.
    rest_operation update_test, "UpdateTest", ::AWS::Resiliencehubv2::UpdateTestRequest, ::AWS::Resiliencehubv2::UpdateTestResponse, "POST", "/v2/update-test",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates the description and organization sharing of a custom test
    # template. These settings apply to the template as a whole and don't
    # create a new version. To change the actions or evaluation criteria,
    # use `CreateTestTemplateVersion`.
    rest_operation update_test_template, "UpdateTestTemplate", ::AWS::Resiliencehubv2::UpdateTestTemplateRequest, ::AWS::Resiliencehubv2::UpdateTestTemplateResponse, "POST", "/v2/update-test-template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing user journey.
    rest_operation update_user_journey, "UpdateUserJourney", ::AWS::Resiliencehubv2::UpdateUserJourneyRequest, ::AWS::Resiliencehubv2::UpdateUserJourneyResponse, "POST", "/v2/update-user-journey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    def list_assertions_pages(input : ListAssertionsRequest) : ::Iterator(ListAssertionsResponse)
      Paginators::ListAssertions.new(self, input)
    end

    define_kwargs_overload(:list_assertions_pages, ListAssertionsRequest, ::Iterator(ListAssertionsResponse))

    def list_assertions_each_item(input : ListAssertionsRequest) : ::Iterator(Assertion)
      list_assertions_pages(input).flat_map do |page|
        page.assertions || ::Array(Assertion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assertions_each_item, ListAssertionsRequest, ::Iterator(Assertion))

    def list_dependencies_pages(input : ListDependenciesRequest) : ::Iterator(ListDependenciesResponse)
      Paginators::ListDependencies.new(self, input)
    end

    define_kwargs_overload(:list_dependencies_pages, ListDependenciesRequest, ::Iterator(ListDependenciesResponse))

    def list_dependencies_each_item(input : ListDependenciesRequest) : ::Iterator(DependencySummary)
      list_dependencies_pages(input).flat_map do |page|
        page.dependency_summaries || ::Array(DependencySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dependencies_each_item, ListDependenciesRequest, ::Iterator(DependencySummary))

    def list_failure_mode_assessments_pages(input : ListFailureModeAssessmentsRequest) : ::Iterator(ListFailureModeAssessmentsResponse)
      Paginators::ListFailureModeAssessments.new(self, input)
    end

    define_kwargs_overload(:list_failure_mode_assessments_pages, ListFailureModeAssessmentsRequest, ::Iterator(ListFailureModeAssessmentsResponse))

    def list_failure_mode_assessments_each_item(input : ListFailureModeAssessmentsRequest) : ::Iterator(AssessmentSummary)
      list_failure_mode_assessments_pages(input).flat_map do |page|
        page.assessment_summaries || ::Array(AssessmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_failure_mode_assessments_each_item, ListFailureModeAssessmentsRequest, ::Iterator(AssessmentSummary))

    def list_failure_mode_findings_pages(input : ListFailureModeFindingsRequest) : ::Iterator(ListFailureModeFindingsResponse)
      Paginators::ListFailureModeFindings.new(self, input)
    end

    define_kwargs_overload(:list_failure_mode_findings_pages, ListFailureModeFindingsRequest, ::Iterator(ListFailureModeFindingsResponse))

    def list_failure_mode_findings_each_item(input : ListFailureModeFindingsRequest) : ::Iterator(FindingSummary)
      list_failure_mode_findings_pages(input).flat_map do |page|
        page.findings_summary || ::Array(FindingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_failure_mode_findings_each_item, ListFailureModeFindingsRequest, ::Iterator(FindingSummary))

    def list_input_sources_pages(input : ListInputSourcesRequest) : ::Iterator(ListInputSourcesResponse)
      Paginators::ListInputSources.new(self, input)
    end

    define_kwargs_overload(:list_input_sources_pages, ListInputSourcesRequest, ::Iterator(ListInputSourcesResponse))

    def list_input_sources_each_item(input : ListInputSourcesRequest) : ::Iterator(InputSourceSummary)
      list_input_sources_pages(input).flat_map do |page|
        page.input_source_summaries || ::Array(InputSourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_input_sources_each_item, ListInputSourcesRequest, ::Iterator(InputSourceSummary))

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(PolicySummary)
      list_policies_pages(input).flat_map do |page|
        page.policy_summaries || ::Array(PolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(PolicySummary))

    def list_policy_events_pages(input : ListPolicyEventsRequest) : ::Iterator(ListPolicyEventsResponse)
      Paginators::ListPolicyEvents.new(self, input)
    end

    define_kwargs_overload(:list_policy_events_pages, ListPolicyEventsRequest, ::Iterator(ListPolicyEventsResponse))

    def list_policy_events_each_item(input : ListPolicyEventsRequest) : ::Iterator(PolicyEvent)
      list_policy_events_pages(input).flat_map do |page|
        page.events || ::Array(PolicyEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_events_each_item, ListPolicyEventsRequest, ::Iterator(PolicyEvent))

    def list_reports_pages(input : ListReportsRequest) : ::Iterator(ListReportsResponse)
      Paginators::ListReports.new(self, input)
    end

    define_kwargs_overload(:list_reports_pages, ListReportsRequest, ::Iterator(ListReportsResponse))

    def list_reports_each_item(input : ListReportsRequest) : ::Iterator(ReportGenerationResult)
      list_reports_pages(input).flat_map do |page|
        page.report_generation_results || ::Array(ReportGenerationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reports_each_item, ListReportsRequest, ::Iterator(ReportGenerationResult))

    def list_resolved_test_run_target_resources_pages(input : ListResolvedTestRunTargetResourcesRequest) : ::Iterator(ListResolvedTestRunTargetResourcesResponse)
      Paginators::ListResolvedTestRunTargetResources.new(self, input)
    end

    define_kwargs_overload(:list_resolved_test_run_target_resources_pages, ListResolvedTestRunTargetResourcesRequest, ::Iterator(ListResolvedTestRunTargetResourcesResponse))

    def list_resolved_test_run_target_resources_each_item(input : ListResolvedTestRunTargetResourcesRequest) : ::Iterator(ResolvedTargetResource)
      list_resolved_test_run_target_resources_pages(input).flat_map do |page|
        page.resolved_target_resources || ::Array(ResolvedTargetResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolved_test_run_target_resources_each_item, ListResolvedTestRunTargetResourcesRequest, ::Iterator(ResolvedTargetResource))

    def list_resources_pages(input : ListResourcesRequest) : ::Iterator(ListResourcesResponse)
      Paginators::ListResources.new(self, input)
    end

    define_kwargs_overload(:list_resources_pages, ListResourcesRequest, ::Iterator(ListResourcesResponse))

    def list_resources_each_item(input : ListResourcesRequest) : ::Iterator(ServiceResource)
      list_resources_pages(input).flat_map do |page|
        page.service_resources || ::Array(ServiceResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_each_item, ListResourcesRequest, ::Iterator(ServiceResource))

    def list_service_events_pages(input : ListServiceEventsRequest) : ::Iterator(ListServiceEventsResponse)
      Paginators::ListServiceEvents.new(self, input)
    end

    define_kwargs_overload(:list_service_events_pages, ListServiceEventsRequest, ::Iterator(ListServiceEventsResponse))

    def list_service_events_each_item(input : ListServiceEventsRequest) : ::Iterator(ServiceEvent)
      list_service_events_pages(input).flat_map do |page|
        page.events || ::Array(ServiceEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_events_each_item, ListServiceEventsRequest, ::Iterator(ServiceEvent))

    def list_service_functions_pages(input : ListServiceFunctionsRequest) : ::Iterator(ListServiceFunctionsResponse)
      Paginators::ListServiceFunctions.new(self, input)
    end

    define_kwargs_overload(:list_service_functions_pages, ListServiceFunctionsRequest, ::Iterator(ListServiceFunctionsResponse))

    def list_service_functions_each_item(input : ListServiceFunctionsRequest) : ::Iterator(ServiceFunction)
      list_service_functions_pages(input).flat_map do |page|
        page.service_functions || ::Array(ServiceFunction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_functions_each_item, ListServiceFunctionsRequest, ::Iterator(ServiceFunction))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(ServiceSummary)
      list_services_pages(input).flat_map do |page|
        page.service_summaries || ::Array(ServiceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(ServiceSummary))

    def list_service_score_events_pages(input : ListServiceScoreEventsRequest) : ::Iterator(ListServiceScoreEventsResponse)
      Paginators::ListServiceScoreEvents.new(self, input)
    end

    define_kwargs_overload(:list_service_score_events_pages, ListServiceScoreEventsRequest, ::Iterator(ListServiceScoreEventsResponse))

    def list_service_score_events_each_item(input : ListServiceScoreEventsRequest) : ::Iterator(ServiceScoreEvent)
      list_service_score_events_pages(input).flat_map do |page|
        page.events || ::Array(ServiceScoreEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_score_events_each_item, ListServiceScoreEventsRequest, ::Iterator(ServiceScoreEvent))

    def list_service_topology_edges_pages(input : ListServiceTopologyEdgesRequest) : ::Iterator(ListServiceTopologyEdgesResponse)
      Paginators::ListServiceTopologyEdges.new(self, input)
    end

    define_kwargs_overload(:list_service_topology_edges_pages, ListServiceTopologyEdgesRequest, ::Iterator(ListServiceTopologyEdgesResponse))

    def list_service_topology_edges_each_item(input : ListServiceTopologyEdgesRequest) : ::Iterator(ServiceTopologyEdgeSummary)
      list_service_topology_edges_pages(input).flat_map do |page|
        page.service_topology_edge_summaries || ::Array(ServiceTopologyEdgeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_topology_edges_each_item, ListServiceTopologyEdgesRequest, ::Iterator(ServiceTopologyEdgeSummary))

    def list_system_events_pages(input : ListSystemEventsRequest) : ::Iterator(ListSystemEventsResponse)
      Paginators::ListSystemEvents.new(self, input)
    end

    define_kwargs_overload(:list_system_events_pages, ListSystemEventsRequest, ::Iterator(ListSystemEventsResponse))

    def list_system_events_each_item(input : ListSystemEventsRequest) : ::Iterator(SystemEvent)
      list_system_events_pages(input).flat_map do |page|
        page.events || ::Array(SystemEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_system_events_each_item, ListSystemEventsRequest, ::Iterator(SystemEvent))

    def list_systems_pages(input : ListSystemsRequest) : ::Iterator(ListSystemsResponse)
      Paginators::ListSystems.new(self, input)
    end

    define_kwargs_overload(:list_systems_pages, ListSystemsRequest, ::Iterator(ListSystemsResponse))

    def list_systems_each_item(input : ListSystemsRequest) : ::Iterator(SystemSummary)
      list_systems_pages(input).flat_map do |page|
        page.system_summaries || ::Array(SystemSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_systems_each_item, ListSystemsRequest, ::Iterator(SystemSummary))

    def list_test_run_dependencies_pages(input : ListTestRunDependenciesRequest) : ::Iterator(ListTestRunDependenciesResponse)
      Paginators::ListTestRunDependencies.new(self, input)
    end

    define_kwargs_overload(:list_test_run_dependencies_pages, ListTestRunDependenciesRequest, ::Iterator(ListTestRunDependenciesResponse))

    def list_test_run_dependencies_each_item(input : ListTestRunDependenciesRequest) : ::Iterator(TestRunDependencySummary)
      list_test_run_dependencies_pages(input).flat_map do |page|
        page.dependencies || ::Array(TestRunDependencySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_run_dependencies_each_item, ListTestRunDependenciesRequest, ::Iterator(TestRunDependencySummary))

    def list_test_run_events_pages(input : ListTestRunEventsRequest) : ::Iterator(ListTestRunEventsResponse)
      Paginators::ListTestRunEvents.new(self, input)
    end

    define_kwargs_overload(:list_test_run_events_pages, ListTestRunEventsRequest, ::Iterator(ListTestRunEventsResponse))

    def list_test_run_events_each_item(input : ListTestRunEventsRequest) : ::Iterator(TestRunEvent)
      list_test_run_events_pages(input).flat_map do |page|
        page.events || ::Array(TestRunEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_run_events_each_item, ListTestRunEventsRequest, ::Iterator(TestRunEvent))

    def list_test_runs_pages(input : ListTestRunsRequest) : ::Iterator(ListTestRunsResponse)
      Paginators::ListTestRuns.new(self, input)
    end

    define_kwargs_overload(:list_test_runs_pages, ListTestRunsRequest, ::Iterator(ListTestRunsResponse))

    def list_test_runs_each_item(input : ListTestRunsRequest) : ::Iterator(TestRunSummary)
      list_test_runs_pages(input).flat_map do |page|
        page.test_runs || ::Array(TestRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_runs_each_item, ListTestRunsRequest, ::Iterator(TestRunSummary))

    def list_test_run_source_events_pages(input : ListTestRunSourceEventsRequest) : ::Iterator(ListTestRunSourceEventsResponse)
      Paginators::ListTestRunSourceEvents.new(self, input)
    end

    define_kwargs_overload(:list_test_run_source_events_pages, ListTestRunSourceEventsRequest, ::Iterator(ListTestRunSourceEventsResponse))

    def list_test_run_source_events_each_item(input : ListTestRunSourceEventsRequest) : ::Iterator(TestRunSourceEvent)
      list_test_run_source_events_pages(input).flat_map do |page|
        page.test_run_source_events || ::Array(TestRunSourceEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_run_source_events_each_item, ListTestRunSourceEventsRequest, ::Iterator(TestRunSourceEvent))

    def list_test_run_sources_pages(input : ListTestRunSourcesRequest) : ::Iterator(ListTestRunSourcesResponse)
      Paginators::ListTestRunSources.new(self, input)
    end

    define_kwargs_overload(:list_test_run_sources_pages, ListTestRunSourcesRequest, ::Iterator(ListTestRunSourcesResponse))

    def list_test_run_sources_each_item(input : ListTestRunSourcesRequest) : ::Iterator(TestRunSourceSummary::Type)
      list_test_run_sources_pages(input).flat_map do |page|
        page.test_run_sources || ::Array(TestRunSourceSummary::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_run_sources_each_item, ListTestRunSourcesRequest, ::Iterator(TestRunSourceSummary::Type))

    def list_tests_pages(input : ListTestsRequest) : ::Iterator(ListTestsResponse)
      Paginators::ListTests.new(self, input)
    end

    define_kwargs_overload(:list_tests_pages, ListTestsRequest, ::Iterator(ListTestsResponse))

    def list_tests_each_item(input : ListTestsRequest) : ::Iterator(TestSummary)
      list_tests_pages(input).flat_map do |page|
        page.tests || ::Array(TestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tests_each_item, ListTestsRequest, ::Iterator(TestSummary))

    def list_test_sources_pages(input : ListTestSourcesRequest) : ::Iterator(ListTestSourcesResponse)
      Paginators::ListTestSources.new(self, input)
    end

    define_kwargs_overload(:list_test_sources_pages, ListTestSourcesRequest, ::Iterator(ListTestSourcesResponse))

    def list_test_sources_each_item(input : ListTestSourcesRequest) : ::Iterator(TestSourceSummary::Type)
      list_test_sources_pages(input).flat_map do |page|
        page.test_sources || ::Array(TestSourceSummary::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_sources_each_item, ListTestSourcesRequest, ::Iterator(TestSourceSummary::Type))

    def list_test_templates_pages(input : ListTestTemplatesRequest) : ::Iterator(ListTestTemplatesResponse)
      Paginators::ListTestTemplates.new(self, input)
    end

    define_kwargs_overload(:list_test_templates_pages, ListTestTemplatesRequest, ::Iterator(ListTestTemplatesResponse))

    def list_test_templates_each_item(input : ListTestTemplatesRequest) : ::Iterator(TestTemplateSummary)
      list_test_templates_pages(input).flat_map do |page|
        page.test_templates || ::Array(TestTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_templates_each_item, ListTestTemplatesRequest, ::Iterator(TestTemplateSummary))

    def list_test_template_versions_pages(input : ListTestTemplateVersionsRequest) : ::Iterator(ListTestTemplateVersionsResponse)
      Paginators::ListTestTemplateVersions.new(self, input)
    end

    define_kwargs_overload(:list_test_template_versions_pages, ListTestTemplateVersionsRequest, ::Iterator(ListTestTemplateVersionsResponse))

    def list_test_template_versions_each_item(input : ListTestTemplateVersionsRequest) : ::Iterator(TestTemplateVersionSummary)
      list_test_template_versions_pages(input).flat_map do |page|
        page.test_template_versions || ::Array(TestTemplateVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_template_versions_each_item, ListTestTemplateVersionsRequest, ::Iterator(TestTemplateVersionSummary))

    def list_user_journeys_pages(input : ListUserJourneysRequest) : ::Iterator(ListUserJourneysResponse)
      Paginators::ListUserJourneys.new(self, input)
    end

    define_kwargs_overload(:list_user_journeys_pages, ListUserJourneysRequest, ::Iterator(ListUserJourneysResponse))

    def list_user_journeys_each_item(input : ListUserJourneysRequest) : ::Iterator(UserJourneySummary)
      list_user_journeys_pages(input).flat_map do |page|
        page.user_journey_summaries || ::Array(UserJourneySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_journeys_each_item, ListUserJourneysRequest, ::Iterator(UserJourneySummary))

    # Wait until a service assessment completes successfully
    def wait_until_service_assessment_completed(input : GetServiceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetServiceResponse
      AWS::Waiters.poll(
        waiter_name: "ServiceAssessmentCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetServiceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_service(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.assessment_status).try { |__v| __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.assessment_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetServiceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_service_assessment_completed, GetServiceRequest, GetServiceResponse)

    # Wait until service resource discovery completes
    def wait_until_service_resource_discovery_completed(input : GetServiceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetServiceResponse
      AWS::Waiters.poll(
        waiter_name: "ServiceResourceDiscoveryCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetServiceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_service(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.resource_discovery).try(&.status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.resource_discovery).try(&.status).try { |__v| __v.to_s == "COMPLETED_WITH_FAILURES" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.resource_discovery).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetServiceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_service_resource_discovery_completed, GetServiceRequest, GetServiceResponse)

    # Wait until a failure mode assessment completes successfully
    def wait_until_failure_mode_assessment_success(input : ListFailureModeAssessmentsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ListFailureModeAssessmentsResponse
      AWS::Waiters.poll(
        waiter_name: "FailureModeAssessmentSuccess",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ListFailureModeAssessmentsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = list_failure_mode_assessments(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.assessment_summaries)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.assessment_summaries).try(&.map { |__el| __el.try(&.assessment_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.assessment_summaries).try(&.map { |__el| __el.try(&.assessment_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(ListFailureModeAssessmentsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_failure_mode_assessment_success, ListFailureModeAssessmentsRequest, ListFailureModeAssessmentsResponse)

    # Wait until report generation succeeds
    def wait_until_report_succeeded(input : ListReportsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ListReportsResponse
      AWS::Waiters.poll(
        waiter_name: "ReportSucceeded",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ListReportsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = list_reports(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.report_generation_results)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.report_generation_results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.report_generation_results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(ListReportsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_report_succeeded, ListReportsRequest, ListReportsResponse)
    OPERATIONS = {
      {name: :create_assertion, input: CreateAssertionRequest, output: CreateAssertionResponse, kind: :request},
      {name: :create_input_source, input: CreateInputSourceRequest, output: CreateInputSourceResponse, kind: :request},
      {name: :create_policy, input: CreatePolicyRequest, output: CreatePolicyResponse, kind: :request},
      {name: :create_report, input: CreateReportRequest, output: CreateReportResponse, kind: :request},
      {name: :create_service, input: CreateServiceRequest, output: CreateServiceResponse, kind: :request},
      {name: :create_service_function, input: CreateServiceFunctionRequest, output: CreateServiceFunctionResponse, kind: :request},
      {name: :create_service_function_resources, input: CreateServiceFunctionResourcesRequest, output: CreateServiceFunctionResourcesResponse, kind: :request},
      {name: :create_system, input: CreateSystemRequest, output: CreateSystemResponse, kind: :request},
      {name: :create_test, input: CreateTestRequest, output: CreateTestResponse, kind: :request},
      {name: :create_test_template, input: CreateTestTemplateRequest, output: CreateTestTemplateResponse, kind: :request},
      {name: :create_test_template_version, input: CreateTestTemplateVersionRequest, output: CreateTestTemplateVersionResponse, kind: :request},
      {name: :create_user_journey, input: CreateUserJourneyRequest, output: CreateUserJourneyResponse, kind: :request},
      {name: :delete_assertion, input: DeleteAssertionRequest, output: DeleteAssertionResponse, kind: :request},
      {name: :delete_input_source, input: DeleteInputSourceRequest, output: DeleteInputSourceResponse, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: DeletePolicyResponse, kind: :request},
      {name: :delete_service, input: DeleteServiceRequest, output: DeleteServiceResponse, kind: :request},
      {name: :delete_service_function, input: DeleteServiceFunctionRequest, output: DeleteServiceFunctionResponse, kind: :request},
      {name: :delete_service_function_resources, input: DeleteServiceFunctionResourcesRequest, output: DeleteServiceFunctionResourcesResponse, kind: :request},
      {name: :delete_system, input: DeleteSystemRequest, output: DeleteSystemResponse, kind: :request},
      {name: :delete_test, input: DeleteTestRequest, output: DeleteTestResponse, kind: :request},
      {name: :delete_test_sources, input: DeleteTestSourcesRequest, output: DeleteTestSourcesResponse, kind: :request},
      {name: :delete_test_template, input: DeleteTestTemplateRequest, output: DeleteTestTemplateResponse, kind: :request},
      {name: :delete_user_journey, input: DeleteUserJourneyRequest, output: DeleteUserJourneyResponse, kind: :request},
      {name: :get_dependency_insights, input: GetDependencyInsightsRequest, output: GetDependencyInsightsResponse, kind: :request},
      {name: :get_failure_mode_finding, input: GetFailureModeFindingRequest, output: GetFailureModeFindingResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_resilience_score, input: GetResilienceScoreRequest, output: GetResilienceScoreResponse, kind: :request},
      {name: :get_scoring_configuration, input: GetScoringConfigurationRequest, output: GetScoringConfigurationResponse, kind: :request},
      {name: :get_service, input: GetServiceRequest, output: GetServiceResponse, kind: :request},
      {name: :get_system, input: GetSystemRequest, output: GetSystemResponse, kind: :request},
      {name: :get_test, input: GetTestRequest, output: GetTestResponse, kind: :request},
      {name: :get_test_run, input: GetTestRunRequest, output: GetTestRunResponse, kind: :request},
      {name: :get_test_template, input: GetTestTemplateRequest, output: GetTestTemplateResponse, kind: :request},
      {name: :get_user_journey, input: GetUserJourneyRequest, output: GetUserJourneyResponse, kind: :request},
      {name: :import_app, input: ImportAppRequest, output: ImportAppResponse, kind: :request},
      {name: :import_policy, input: ImportPolicyRequest, output: ImportPolicyResponse, kind: :request},
      {name: :list_assertions, input: ListAssertionsRequest, output: ListAssertionsResponse, kind: :request},
      {name: :list_dependencies, input: ListDependenciesRequest, output: ListDependenciesResponse, kind: :request},
      {name: :list_failure_mode_assessments, input: ListFailureModeAssessmentsRequest, output: ListFailureModeAssessmentsResponse, kind: :request},
      {name: :list_failure_mode_findings, input: ListFailureModeFindingsRequest, output: ListFailureModeFindingsResponse, kind: :request},
      {name: :list_input_sources, input: ListInputSourcesRequest, output: ListInputSourcesResponse, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :list_policy_events, input: ListPolicyEventsRequest, output: ListPolicyEventsResponse, kind: :request},
      {name: :list_reports, input: ListReportsRequest, output: ListReportsResponse, kind: :request},
      {name: :list_resolved_test_run_target_resources, input: ListResolvedTestRunTargetResourcesRequest, output: ListResolvedTestRunTargetResourcesResponse, kind: :request},
      {name: :list_resources, input: ListResourcesRequest, output: ListResourcesResponse, kind: :request},
      {name: :list_service_events, input: ListServiceEventsRequest, output: ListServiceEventsResponse, kind: :request},
      {name: :list_service_functions, input: ListServiceFunctionsRequest, output: ListServiceFunctionsResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :list_service_score_events, input: ListServiceScoreEventsRequest, output: ListServiceScoreEventsResponse, kind: :request},
      {name: :list_service_topology_edges, input: ListServiceTopologyEdgesRequest, output: ListServiceTopologyEdgesResponse, kind: :request},
      {name: :list_system_events, input: ListSystemEventsRequest, output: ListSystemEventsResponse, kind: :request},
      {name: :list_systems, input: ListSystemsRequest, output: ListSystemsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_test_run_dependencies, input: ListTestRunDependenciesRequest, output: ListTestRunDependenciesResponse, kind: :request},
      {name: :list_test_run_events, input: ListTestRunEventsRequest, output: ListTestRunEventsResponse, kind: :request},
      {name: :list_test_runs, input: ListTestRunsRequest, output: ListTestRunsResponse, kind: :request},
      {name: :list_test_run_source_events, input: ListTestRunSourceEventsRequest, output: ListTestRunSourceEventsResponse, kind: :request},
      {name: :list_test_run_sources, input: ListTestRunSourcesRequest, output: ListTestRunSourcesResponse, kind: :request},
      {name: :list_tests, input: ListTestsRequest, output: ListTestsResponse, kind: :request},
      {name: :list_test_sources, input: ListTestSourcesRequest, output: ListTestSourcesResponse, kind: :request},
      {name: :list_test_templates, input: ListTestTemplatesRequest, output: ListTestTemplatesResponse, kind: :request},
      {name: :list_test_template_versions, input: ListTestTemplateVersionsRequest, output: ListTestTemplateVersionsResponse, kind: :request},
      {name: :list_user_journeys, input: ListUserJourneysRequest, output: ListUserJourneysResponse, kind: :request},
      {name: :put_scoring_configuration, input: PutScoringConfigurationRequest, output: PutScoringConfigurationResponse, kind: :request},
      {name: :put_test_sources, input: PutTestSourcesRequest, output: PutTestSourcesResponse, kind: :request},
      {name: :start_dependency_insights, input: StartDependencyInsightsRequest, output: StartDependencyInsightsResponse, kind: :request},
      {name: :start_failure_mode_assessment, input: StartFailureModeAssessmentRequest, output: StartFailureModeAssessmentResponse, kind: :request},
      {name: :start_test_run, input: StartTestRunRequest, output: StartTestRunResponse, kind: :request},
      {name: :stop_test_run, input: StopTestRunRequest, output: StopTestRunResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_assertion, input: UpdateAssertionRequest, output: UpdateAssertionResponse, kind: :request},
      {name: :update_dependency, input: UpdateDependencyRequest, output: UpdateDependencyResponse, kind: :request},
      {name: :update_failure_mode_finding, input: UpdateFailureModeFindingRequest, output: UpdateFailureModeFindingResponse, kind: :request},
      {name: :update_policy, input: UpdatePolicyRequest, output: UpdatePolicyResponse, kind: :request},
      {name: :update_service, input: UpdateServiceRequest, output: UpdateServiceResponse, kind: :request},
      {name: :update_service_function, input: UpdateServiceFunctionRequest, output: UpdateServiceFunctionResponse, kind: :request},
      {name: :update_system, input: UpdateSystemRequest, output: UpdateSystemResponse, kind: :request},
      {name: :update_test, input: UpdateTestRequest, output: UpdateTestResponse, kind: :request},
      {name: :update_test_template, input: UpdateTestTemplateRequest, output: UpdateTestTemplateResponse, kind: :request},
      {name: :update_user_journey, input: UpdateUserJourneyRequest, output: UpdateUserJourneyResponse, kind: :request},
    }
  end
end
