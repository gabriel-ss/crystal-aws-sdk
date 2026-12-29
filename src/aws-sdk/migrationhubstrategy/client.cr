require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MigrationHubStrategy
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("migrationhub-strategy", config, sdk_id: "MigrationHubStrategy")
    end

    # Retrieves details about an application component.
    rest_operation get_application_component_details, "GetApplicationComponentDetails", ::AWS::MigrationHubStrategy::GetApplicationComponentDetailsRequest, ::AWS::MigrationHubStrategy::GetApplicationComponentDetailsResponse, "GET", "/get-applicationcomponent-details/{applicationComponentId}", path_shape: "GetApplicationComponentDetailsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a list of all the recommended strategies and tools for an
    # application component running on a server.
    rest_operation get_application_component_strategies, "GetApplicationComponentStrategies", ::AWS::MigrationHubStrategy::GetApplicationComponentStrategiesRequest, ::AWS::MigrationHubStrategy::GetApplicationComponentStrategiesResponse, "GET", "/get-applicationcomponent-strategies/{applicationComponentId}", path_shape: "GetApplicationComponentStrategiesRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the status of an on-going assessment.
    rest_operation get_assessment, "GetAssessment", ::AWS::MigrationHubStrategy::GetAssessmentRequest, ::AWS::MigrationHubStrategy::GetAssessmentResponse, "GET", "/get-assessment/{id}", path_shape: "GetAssessmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the details about a specific import task.
    rest_operation get_import_file_task, "GetImportFileTask", ::AWS::MigrationHubStrategy::GetImportFileTaskRequest, ::AWS::MigrationHubStrategy::GetImportFileTaskResponse, "GET", "/get-import-file-task/{id}", path_shape: "GetImportFileTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieve the latest ID of a specific assessment task.
    rest_operation get_latest_assessment_id, "GetLatestAssessmentId", ::AWS::MigrationHubStrategy::GetLatestAssessmentIdRequest, ::AWS::MigrationHubStrategy::GetLatestAssessmentIdResponse, "GET", "/get-latest-assessment-id",
      errors: [AccessDeniedException, DependencyException, InternalServerException, ValidationException]

    # Retrieves your migration and modernization preferences.
    rest_operation get_portfolio_preferences, "GetPortfolioPreferences", ::AWS::MigrationHubStrategy::GetPortfolioPreferencesRequest, ::AWS::MigrationHubStrategy::GetPortfolioPreferencesResponse, "GET", "/get-portfolio-preferences",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Retrieves overall summary including the number of servers to rehost
    # and the overall number of anti-patterns.
    rest_operation get_portfolio_summary, "GetPortfolioSummary", ::AWS::MigrationHubStrategy::GetPortfolioSummaryRequest, ::AWS::MigrationHubStrategy::GetPortfolioSummaryResponse, "GET", "/get-portfolio-summary",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException]

    # Retrieves detailed information about the specified recommendation
    # report.
    rest_operation get_recommendation_report_details, "GetRecommendationReportDetails", ::AWS::MigrationHubStrategy::GetRecommendationReportDetailsRequest, ::AWS::MigrationHubStrategy::GetRecommendationReportDetailsResponse, "GET", "/get-recommendation-report-details/{id}", path_shape: "GetRecommendationReportDetailsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specified server.
    rest_operation get_server_details, "GetServerDetails", ::AWS::MigrationHubStrategy::GetServerDetailsRequest, ::AWS::MigrationHubStrategy::GetServerDetailsResponse, "GET", "/get-server-details/{serverId}", path_shape: "GetServerDetailsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves recommended strategies and tools for the specified server.
    rest_operation get_server_strategies, "GetServerStrategies", ::AWS::MigrationHubStrategy::GetServerStrategiesRequest, ::AWS::MigrationHubStrategy::GetServerStrategiesResponse, "GET", "/get-server-strategies/{serverId}", path_shape: "GetServerStrategiesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of all the servers fetched from customer vCenter
    # using Strategy Recommendation Collector.
    rest_operation list_analyzable_servers, "ListAnalyzableServers", ::AWS::MigrationHubStrategy::ListAnalyzableServersRequest, ::AWS::MigrationHubStrategy::ListAnalyzableServersResponse, "POST", "/list-analyzable-servers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of all the application components (processes).
    rest_operation list_application_components, "ListApplicationComponents", ::AWS::MigrationHubStrategy::ListApplicationComponentsRequest, ::AWS::MigrationHubStrategy::ListApplicationComponentsResponse, "POST", "/list-applicationcomponents",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceLinkedRoleLockClientException, ValidationException]

    # Retrieves a list of all the installed collectors.
    rest_operation list_collectors, "ListCollectors", ::AWS::MigrationHubStrategy::ListCollectorsRequest, ::AWS::MigrationHubStrategy::ListCollectorsResponse, "GET", "/list-collectors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of all the imports performed.
    rest_operation list_import_file_task, "ListImportFileTask", ::AWS::MigrationHubStrategy::ListImportFileTaskRequest, ::AWS::MigrationHubStrategy::ListImportFileTaskResponse, "GET", "/list-import-file-task",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of all the servers.
    rest_operation list_servers, "ListServers", ::AWS::MigrationHubStrategy::ListServersRequest, ::AWS::MigrationHubStrategy::ListServersResponse, "POST", "/list-servers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Saves the specified migration and modernization preferences.
    rest_operation put_portfolio_preferences, "PutPortfolioPreferences", ::AWS::MigrationHubStrategy::PutPortfolioPreferencesRequest, ::AWS::MigrationHubStrategy::PutPortfolioPreferencesResponse, "POST", "/put-portfolio-preferences",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Starts the assessment of an on-premises environment.
    rest_operation start_assessment, "StartAssessment", ::AWS::MigrationHubStrategy::StartAssessmentRequest, ::AWS::MigrationHubStrategy::StartAssessmentResponse, "POST", "/start-assessment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException]

    # Starts a file import.
    rest_operation start_import_file_task, "StartImportFileTask", ::AWS::MigrationHubStrategy::StartImportFileTaskRequest, ::AWS::MigrationHubStrategy::StartImportFileTaskResponse, "POST", "/start-import-file-task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts generating a recommendation report.
    rest_operation start_recommendation_report_generation, "StartRecommendationReportGeneration", ::AWS::MigrationHubStrategy::StartRecommendationReportGenerationRequest, ::AWS::MigrationHubStrategy::StartRecommendationReportGenerationResponse, "POST", "/start-recommendation-report-generation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Stops the assessment of an on-premises environment.
    rest_operation stop_assessment, "StopAssessment", ::AWS::MigrationHubStrategy::StopAssessmentRequest, ::AWS::MigrationHubStrategy::StopAssessmentResponse, "POST", "/stop-assessment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the configuration of an application component.
    rest_operation update_application_component_config, "UpdateApplicationComponentConfig", ::AWS::MigrationHubStrategy::UpdateApplicationComponentConfigRequest, ::AWS::MigrationHubStrategy::UpdateApplicationComponentConfigResponse, "POST", "/update-applicationcomponent-config/",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the configuration of the specified server.
    rest_operation update_server_config, "UpdateServerConfig", ::AWS::MigrationHubStrategy::UpdateServerConfigRequest, ::AWS::MigrationHubStrategy::UpdateServerConfigResponse, "POST", "/update-server-config/",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_server_details_pages(input : GetServerDetailsRequest) : ::Iterator(GetServerDetailsResponse)
      Paginators::GetServerDetails.new(self, input)
    end

    define_kwargs_overload(:get_server_details_pages, GetServerDetailsRequest, ::Iterator(GetServerDetailsResponse))

    def get_server_details_each_item(input : GetServerDetailsRequest) : ::Iterator(AssociatedApplication)
      get_server_details_pages(input).flat_map do |page|
        page.associated_applications || ::Array(AssociatedApplication?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_server_details_each_item, GetServerDetailsRequest, ::Iterator(AssociatedApplication))

    def list_analyzable_servers_pages(input : ListAnalyzableServersRequest) : ::Iterator(ListAnalyzableServersResponse)
      Paginators::ListAnalyzableServers.new(self, input)
    end

    define_kwargs_overload(:list_analyzable_servers_pages, ListAnalyzableServersRequest, ::Iterator(ListAnalyzableServersResponse))

    def list_analyzable_servers_each_item(input : ListAnalyzableServersRequest) : ::Iterator(AnalyzableServerSummary)
      list_analyzable_servers_pages(input).flat_map do |page|
        page.analyzable_servers || ::Array(AnalyzableServerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analyzable_servers_each_item, ListAnalyzableServersRequest, ::Iterator(AnalyzableServerSummary))

    def list_application_components_pages(input : ListApplicationComponentsRequest) : ::Iterator(ListApplicationComponentsResponse)
      Paginators::ListApplicationComponents.new(self, input)
    end

    define_kwargs_overload(:list_application_components_pages, ListApplicationComponentsRequest, ::Iterator(ListApplicationComponentsResponse))

    def list_application_components_each_item(input : ListApplicationComponentsRequest) : ::Iterator(ApplicationComponentDetail)
      list_application_components_pages(input).flat_map do |page|
        page.application_component_infos || ::Array(ApplicationComponentDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_components_each_item, ListApplicationComponentsRequest, ::Iterator(ApplicationComponentDetail))

    def list_collectors_pages(input : ListCollectorsRequest) : ::Iterator(ListCollectorsResponse)
      Paginators::ListCollectors.new(self, input)
    end

    define_kwargs_overload(:list_collectors_pages, ListCollectorsRequest, ::Iterator(ListCollectorsResponse))

    def list_collectors_each_item(input : ListCollectorsRequest) : ::Iterator(Collector)
      list_collectors_pages(input).flat_map do |page|
        page.collectors || ::Array(Collector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collectors_each_item, ListCollectorsRequest, ::Iterator(Collector))

    def list_import_file_task_pages(input : ListImportFileTaskRequest) : ::Iterator(ListImportFileTaskResponse)
      Paginators::ListImportFileTask.new(self, input)
    end

    define_kwargs_overload(:list_import_file_task_pages, ListImportFileTaskRequest, ::Iterator(ListImportFileTaskResponse))

    def list_import_file_task_each_item(input : ListImportFileTaskRequest) : ::Iterator(ImportFileTaskInformation)
      list_import_file_task_pages(input).flat_map do |page|
        page.task_infos || ::Array(ImportFileTaskInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_import_file_task_each_item, ListImportFileTaskRequest, ::Iterator(ImportFileTaskInformation))

    def list_servers_pages(input : ListServersRequest) : ::Iterator(ListServersResponse)
      Paginators::ListServers.new(self, input)
    end

    define_kwargs_overload(:list_servers_pages, ListServersRequest, ::Iterator(ListServersResponse))

    def list_servers_each_item(input : ListServersRequest) : ::Iterator(ServerDetail)
      list_servers_pages(input).flat_map do |page|
        page.server_infos || ::Array(ServerDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_servers_each_item, ListServersRequest, ::Iterator(ServerDetail))
    OPERATIONS = {
      {name: :get_application_component_details, input: GetApplicationComponentDetailsRequest, output: GetApplicationComponentDetailsResponse, kind: :request},
      {name: :get_application_component_strategies, input: GetApplicationComponentStrategiesRequest, output: GetApplicationComponentStrategiesResponse, kind: :request},
      {name: :get_assessment, input: GetAssessmentRequest, output: GetAssessmentResponse, kind: :request},
      {name: :get_import_file_task, input: GetImportFileTaskRequest, output: GetImportFileTaskResponse, kind: :request},
      {name: :get_latest_assessment_id, input: GetLatestAssessmentIdRequest, output: GetLatestAssessmentIdResponse, kind: :request},
      {name: :get_portfolio_preferences, input: GetPortfolioPreferencesRequest, output: GetPortfolioPreferencesResponse, kind: :request},
      {name: :get_portfolio_summary, input: GetPortfolioSummaryRequest, output: GetPortfolioSummaryResponse, kind: :request},
      {name: :get_recommendation_report_details, input: GetRecommendationReportDetailsRequest, output: GetRecommendationReportDetailsResponse, kind: :request},
      {name: :get_server_details, input: GetServerDetailsRequest, output: GetServerDetailsResponse, kind: :request},
      {name: :get_server_strategies, input: GetServerStrategiesRequest, output: GetServerStrategiesResponse, kind: :request},
      {name: :list_analyzable_servers, input: ListAnalyzableServersRequest, output: ListAnalyzableServersResponse, kind: :request},
      {name: :list_application_components, input: ListApplicationComponentsRequest, output: ListApplicationComponentsResponse, kind: :request},
      {name: :list_collectors, input: ListCollectorsRequest, output: ListCollectorsResponse, kind: :request},
      {name: :list_import_file_task, input: ListImportFileTaskRequest, output: ListImportFileTaskResponse, kind: :request},
      {name: :list_servers, input: ListServersRequest, output: ListServersResponse, kind: :request},
      {name: :put_portfolio_preferences, input: PutPortfolioPreferencesRequest, output: PutPortfolioPreferencesResponse, kind: :request},
      {name: :start_assessment, input: StartAssessmentRequest, output: StartAssessmentResponse, kind: :request},
      {name: :start_import_file_task, input: StartImportFileTaskRequest, output: StartImportFileTaskResponse, kind: :request},
      {name: :start_recommendation_report_generation, input: StartRecommendationReportGenerationRequest, output: StartRecommendationReportGenerationResponse, kind: :request},
      {name: :stop_assessment, input: StopAssessmentRequest, output: StopAssessmentResponse, kind: :request},
      {name: :update_application_component_config, input: UpdateApplicationComponentConfigRequest, output: UpdateApplicationComponentConfigResponse, kind: :request},
      {name: :update_server_config, input: UpdateServerConfigRequest, output: UpdateServerConfigResponse, kind: :request},
    }
  end
end
