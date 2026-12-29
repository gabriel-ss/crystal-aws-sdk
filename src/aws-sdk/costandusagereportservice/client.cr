require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CostandUsageReportService
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSOrigamiServiceGatewayService", "cur", "1.1", config, sdk_id: "Cost and Usage Report Service")
    end

    # Deletes the specified report. Any tags associated with the report are
    # also deleted.
    json_operation delete_report_definition, "DeleteReportDefinition", ::AWS::CostandUsageReportService::DeleteReportDefinitionRequest, ::AWS::CostandUsageReportService::DeleteReportDefinitionResponse,
      errors: [InternalErrorException, ValidationException]

    # Lists the Amazon Web Services Cost and Usage Report available to this
    # account.
    json_operation describe_report_definitions, "DescribeReportDefinitions", ::AWS::CostandUsageReportService::DescribeReportDefinitionsRequest, ::AWS::CostandUsageReportService::DescribeReportDefinitionsResponse,
      errors: [InternalErrorException]

    # Lists the tags associated with the specified report definition.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CostandUsageReportService::ListTagsForResourceRequest, ::AWS::CostandUsageReportService::ListTagsForResourceResponse,
      errors: [InternalErrorException, ResourceNotFoundException, ValidationException]

    # Allows you to programmatically update your report preferences.
    json_operation modify_report_definition, "ModifyReportDefinition", ::AWS::CostandUsageReportService::ModifyReportDefinitionRequest, ::AWS::CostandUsageReportService::ModifyReportDefinitionResponse,
      errors: [InternalErrorException, ValidationException]

    # Creates a new report using the description that you provide.
    json_operation put_report_definition, "PutReportDefinition", ::AWS::CostandUsageReportService::PutReportDefinitionRequest, ::AWS::CostandUsageReportService::PutReportDefinitionResponse,
      errors: [DuplicateReportNameException, InternalErrorException, ReportLimitReachedException, ResourceNotFoundException, ValidationException]

    # Associates a set of tags with a report definition.
    json_operation tag_resource, "TagResource", ::AWS::CostandUsageReportService::TagResourceRequest, ::AWS::CostandUsageReportService::TagResourceResponse,
      errors: [InternalErrorException, ResourceNotFoundException, ValidationException]

    # Disassociates a set of tags from a report definition.
    json_operation untag_resource, "UntagResource", ::AWS::CostandUsageReportService::UntagResourceRequest, ::AWS::CostandUsageReportService::UntagResourceResponse,
      errors: [InternalErrorException, ResourceNotFoundException, ValidationException]

    def describe_report_definitions_pages(input : DescribeReportDefinitionsRequest) : ::Iterator(DescribeReportDefinitionsResponse)
      Paginators::DescribeReportDefinitions.new(self, input)
    end

    define_kwargs_overload(:describe_report_definitions_pages, DescribeReportDefinitionsRequest, ::Iterator(DescribeReportDefinitionsResponse))

    def describe_report_definitions_each_item(input : DescribeReportDefinitionsRequest) : ::Iterator(ReportDefinition)
      describe_report_definitions_pages(input).flat_map do |page|
        page.report_definitions || ::Array(ReportDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_report_definitions_each_item, DescribeReportDefinitionsRequest, ::Iterator(ReportDefinition))
    OPERATIONS = {
      {name: :delete_report_definition, input: DeleteReportDefinitionRequest, output: DeleteReportDefinitionResponse, kind: :request},
      {name: :describe_report_definitions, input: DescribeReportDefinitionsRequest, output: DescribeReportDefinitionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :modify_report_definition, input: ModifyReportDefinitionRequest, output: ModifyReportDefinitionResponse, kind: :request},
      {name: :put_report_definition, input: PutReportDefinitionRequest, output: PutReportDefinitionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
