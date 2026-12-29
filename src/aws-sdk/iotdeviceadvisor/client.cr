require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTDeviceAdvisor
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("api.iotdeviceadvisor", config, signing_name: "iotdeviceadvisor", sdk_id: "IotDeviceAdvisor")
    end

    # Creates a Device Advisor test suite.
    #
    # Requires permission to access the
    # [CreateSuiteDefinition](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_suite_definition, "CreateSuiteDefinition", ::AWS::IoTDeviceAdvisor::CreateSuiteDefinitionRequest, ::AWS::IoTDeviceAdvisor::CreateSuiteDefinitionResponse, "POST", "/suiteDefinitions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException],
      idempotency_token: true

    # Deletes a Device Advisor test suite.
    #
    # Requires permission to access the
    # [DeleteSuiteDefinition](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_suite_definition, "DeleteSuiteDefinition", ::AWS::IoTDeviceAdvisor::DeleteSuiteDefinitionRequest, ::AWS::IoTDeviceAdvisor::DeleteSuiteDefinitionResponse, "DELETE", "/suiteDefinitions/{suiteDefinitionId}", path_shape: "DeleteSuiteDefinitionRequest",
      errors: [InternalServerException, ValidationException]

    # Gets information about an Device Advisor endpoint.
    rest_operation get_endpoint, "GetEndpoint", ::AWS::IoTDeviceAdvisor::GetEndpointRequest, ::AWS::IoTDeviceAdvisor::GetEndpointResponse, "GET", "/endpoint",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets information about a Device Advisor test suite.
    #
    # Requires permission to access the
    # [GetSuiteDefinition](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_suite_definition, "GetSuiteDefinition", ::AWS::IoTDeviceAdvisor::GetSuiteDefinitionRequest, ::AWS::IoTDeviceAdvisor::GetSuiteDefinitionResponse, "GET", "/suiteDefinitions/{suiteDefinitionId}", path_shape: "GetSuiteDefinitionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets information about a Device Advisor test suite run.
    #
    # Requires permission to access the
    # [GetSuiteRun](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_suite_run, "GetSuiteRun", ::AWS::IoTDeviceAdvisor::GetSuiteRunRequest, ::AWS::IoTDeviceAdvisor::GetSuiteRunResponse, "GET", "/suiteDefinitions/{suiteDefinitionId}/suiteRuns/{suiteRunId}", path_shape: "GetSuiteRunRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets a report download link for a successful Device Advisor qualifying
    # test suite run.
    #
    # Requires permission to access the
    # [GetSuiteRunReport](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_suite_run_report, "GetSuiteRunReport", ::AWS::IoTDeviceAdvisor::GetSuiteRunReportRequest, ::AWS::IoTDeviceAdvisor::GetSuiteRunReportResponse, "GET", "/suiteDefinitions/{suiteDefinitionId}/suiteRuns/{suiteRunId}/report", path_shape: "GetSuiteRunReportRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the Device Advisor test suites you have created.
    #
    # Requires permission to access the
    # [ListSuiteDefinitions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_suite_definitions, "ListSuiteDefinitions", ::AWS::IoTDeviceAdvisor::ListSuiteDefinitionsRequest, ::AWS::IoTDeviceAdvisor::ListSuiteDefinitionsResponse, "GET", "/suiteDefinitions",
      errors: [InternalServerException, ValidationException]

    # Lists runs of the specified Device Advisor test suite. You can list
    # all runs of the test suite, or the runs of a specific version of the
    # test suite.
    #
    # Requires permission to access the
    # [ListSuiteRuns](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_suite_runs, "ListSuiteRuns", ::AWS::IoTDeviceAdvisor::ListSuiteRunsRequest, ::AWS::IoTDeviceAdvisor::ListSuiteRunsResponse, "GET", "/suiteRuns",
      errors: [InternalServerException, ValidationException]

    # Lists the tags attached to an IoT Device Advisor resource.
    #
    # Requires permission to access the
    # [ListTagsForResource](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoTDeviceAdvisor::ListTagsForResourceRequest, ::AWS::IoTDeviceAdvisor::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Starts a Device Advisor test suite run.
    #
    # Requires permission to access the
    # [StartSuiteRun](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation start_suite_run, "StartSuiteRun", ::AWS::IoTDeviceAdvisor::StartSuiteRunRequest, ::AWS::IoTDeviceAdvisor::StartSuiteRunResponse, "POST", "/suiteDefinitions/{suiteDefinitionId}/suiteRuns", path_shape: "StartSuiteRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ValidationException]

    # Stops a Device Advisor test suite run that is currently running.
    #
    # Requires permission to access the
    # [StopSuiteRun](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation stop_suite_run, "StopSuiteRun", ::AWS::IoTDeviceAdvisor::StopSuiteRunRequest, ::AWS::IoTDeviceAdvisor::StopSuiteRunResponse, "POST", "/suiteDefinitions/{suiteDefinitionId}/suiteRuns/{suiteRunId}/stop", path_shape: "StopSuiteRunRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds to and modifies existing tags of an IoT Device Advisor resource.
    #
    # Requires permission to access the
    # [TagResource](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation tag_resource, "TagResource", ::AWS::IoTDeviceAdvisor::TagResourceRequest, ::AWS::IoTDeviceAdvisor::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from an IoT Device Advisor resource.
    #
    # Requires permission to access the
    # [UntagResource](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation untag_resource, "UntagResource", ::AWS::IoTDeviceAdvisor::UntagResourceRequest, ::AWS::IoTDeviceAdvisor::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a Device Advisor test suite.
    #
    # Requires permission to access the
    # [UpdateSuiteDefinition](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_suite_definition, "UpdateSuiteDefinition", ::AWS::IoTDeviceAdvisor::UpdateSuiteDefinitionRequest, ::AWS::IoTDeviceAdvisor::UpdateSuiteDefinitionResponse, "PATCH", "/suiteDefinitions/{suiteDefinitionId}", path_shape: "UpdateSuiteDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    def list_suite_definitions_pages(input : ListSuiteDefinitionsRequest) : ::Iterator(ListSuiteDefinitionsResponse)
      Paginators::ListSuiteDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_suite_definitions_pages, ListSuiteDefinitionsRequest, ::Iterator(ListSuiteDefinitionsResponse))

    def list_suite_definitions_each_item(input : ListSuiteDefinitionsRequest) : ::Iterator(SuiteDefinitionInformation)
      list_suite_definitions_pages(input).flat_map do |page|
        page.suite_definition_information_list || ::Array(SuiteDefinitionInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_suite_definitions_each_item, ListSuiteDefinitionsRequest, ::Iterator(SuiteDefinitionInformation))

    def list_suite_runs_pages(input : ListSuiteRunsRequest) : ::Iterator(ListSuiteRunsResponse)
      Paginators::ListSuiteRuns.new(self, input)
    end

    define_kwargs_overload(:list_suite_runs_pages, ListSuiteRunsRequest, ::Iterator(ListSuiteRunsResponse))

    def list_suite_runs_each_item(input : ListSuiteRunsRequest) : ::Iterator(SuiteRunInformation)
      list_suite_runs_pages(input).flat_map do |page|
        page.suite_runs_list || ::Array(SuiteRunInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_suite_runs_each_item, ListSuiteRunsRequest, ::Iterator(SuiteRunInformation))
    OPERATIONS = {
      {name: :create_suite_definition, input: CreateSuiteDefinitionRequest, output: CreateSuiteDefinitionResponse, kind: :request},
      {name: :delete_suite_definition, input: DeleteSuiteDefinitionRequest, output: DeleteSuiteDefinitionResponse, kind: :request},
      {name: :get_endpoint, input: GetEndpointRequest, output: GetEndpointResponse, kind: :request},
      {name: :get_suite_definition, input: GetSuiteDefinitionRequest, output: GetSuiteDefinitionResponse, kind: :request},
      {name: :get_suite_run, input: GetSuiteRunRequest, output: GetSuiteRunResponse, kind: :request},
      {name: :get_suite_run_report, input: GetSuiteRunReportRequest, output: GetSuiteRunReportResponse, kind: :request},
      {name: :list_suite_definitions, input: ListSuiteDefinitionsRequest, output: ListSuiteDefinitionsResponse, kind: :request},
      {name: :list_suite_runs, input: ListSuiteRunsRequest, output: ListSuiteRunsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_suite_run, input: StartSuiteRunRequest, output: StartSuiteRunResponse, kind: :request},
      {name: :stop_suite_run, input: StopSuiteRunRequest, output: StopSuiteRunResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_suite_definition, input: UpdateSuiteDefinitionRequest, output: UpdateSuiteDefinitionResponse, kind: :request},
    }
  end
end
