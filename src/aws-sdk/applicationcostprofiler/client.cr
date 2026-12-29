require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ApplicationCostProfiler
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("application-cost-profiler", config, sdk_id: "ApplicationCostProfiler")
    end

    # Deletes the specified report definition in AWS Application Cost
    # Profiler. This stops the report from being generated.
    rest_operation delete_report_definition, "DeleteReportDefinition", ::AWS::ApplicationCostProfiler::DeleteReportDefinitionRequest, ::AWS::ApplicationCostProfiler::DeleteReportDefinitionResponse, "DELETE", "/reportDefinition/{reportId}", path_shape: "DeleteReportDefinitionRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the definition of a report already configured in AWS
    # Application Cost Profiler.
    rest_operation get_report_definition, "GetReportDefinition", ::AWS::ApplicationCostProfiler::GetReportDefinitionRequest, ::AWS::ApplicationCostProfiler::GetReportDefinitionResponse, "GET", "/reportDefinition/{reportId}", path_shape: "GetReportDefinitionRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Ingests application usage data from Amazon Simple Storage Service
    # (Amazon S3).
    #
    # The data must already exist in the S3 location. As part of the action,
    # AWS Application Cost Profiler copies the object from your S3 bucket to
    # an S3 bucket owned by Amazon for processing asynchronously.
    rest_operation import_application_usage, "ImportApplicationUsage", ::AWS::ApplicationCostProfiler::ImportApplicationUsageRequest, ::AWS::ApplicationCostProfiler::ImportApplicationUsageResponse, "POST", "/importApplicationUsage",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of all reports and their configurations for your AWS
    # account.
    #
    # The maximum number of reports is one.
    rest_operation list_report_definitions, "ListReportDefinitions", ::AWS::ApplicationCostProfiler::ListReportDefinitionsRequest, ::AWS::ApplicationCostProfiler::ListReportDefinitionsResponse, "GET", "/reportDefinition",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates the report definition for a report in Application Cost
    # Profiler.
    rest_operation put_report_definition, "PutReportDefinition", ::AWS::ApplicationCostProfiler::PutReportDefinitionRequest, ::AWS::ApplicationCostProfiler::PutReportDefinitionResponse, "POST", "/reportDefinition",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates existing report in AWS Application Cost Profiler.
    rest_operation update_report_definition, "UpdateReportDefinition", ::AWS::ApplicationCostProfiler::UpdateReportDefinitionRequest, ::AWS::ApplicationCostProfiler::UpdateReportDefinitionResponse, "PUT", "/reportDefinition/{reportId}", path_shape: "UpdateReportDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    def list_report_definitions_pages(input : ListReportDefinitionsRequest) : ::Iterator(ListReportDefinitionsResponse)
      Paginators::ListReportDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_report_definitions_pages, ListReportDefinitionsRequest, ::Iterator(ListReportDefinitionsResponse))

    def list_report_definitions_each_item(input : ListReportDefinitionsRequest) : ::Iterator(ReportDefinition)
      list_report_definitions_pages(input).flat_map do |page|
        page.report_definitions || ::Array(ReportDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_report_definitions_each_item, ListReportDefinitionsRequest, ::Iterator(ReportDefinition))
    OPERATIONS = {
      {name: :delete_report_definition, input: DeleteReportDefinitionRequest, output: DeleteReportDefinitionResponse, kind: :request},
      {name: :get_report_definition, input: GetReportDefinitionRequest, output: GetReportDefinitionResponse, kind: :request},
      {name: :import_application_usage, input: ImportApplicationUsageRequest, output: ImportApplicationUsageResponse, kind: :request},
      {name: :list_report_definitions, input: ListReportDefinitionsRequest, output: ListReportDefinitionsResponse, kind: :request},
      {name: :put_report_definition, input: PutReportDefinitionRequest, output: PutReportDefinitionResponse, kind: :request},
      {name: :update_report_definition, input: UpdateReportDefinitionRequest, output: UpdateReportDefinitionResponse, kind: :request},
    }
  end
end
