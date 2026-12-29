require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BedrockDataAutomationRuntime
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonBedrockKeystoneRuntimeService", "bedrock-data-automation-runtime", "1.1", config, signing_name: "bedrock", sdk_id: "Bedrock Data Automation Runtime")
    end

    # Sync API: Invoke data automation.
    json_operation invoke_data_automation, "InvokeDataAutomation", ::AWS::BedrockDataAutomationRuntime::InvokeDataAutomationRequest, ::AWS::BedrockDataAutomationRuntime::InvokeDataAutomationResponse,
      errors: [AccessDeniedException, InternalServerException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # List tags for an Amazon Bedrock Data Automation resource
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BedrockDataAutomationRuntime::ListTagsForResourceRequest, ::AWS::BedrockDataAutomationRuntime::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Tag an Amazon Bedrock Data Automation resource
    json_operation tag_resource, "TagResource", ::AWS::BedrockDataAutomationRuntime::TagResourceRequest, ::AWS::BedrockDataAutomationRuntime::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Untag an Amazon Bedrock Data Automation resource
    json_operation untag_resource, "UntagResource", ::AWS::BedrockDataAutomationRuntime::UntagResourceRequest, ::AWS::BedrockDataAutomationRuntime::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Async API: Invoke data automation.
    json_operation invoke_data_automation_async, "InvokeDataAutomationAsync", ::AWS::BedrockDataAutomationRuntime::InvokeDataAutomationAsyncRequest, ::AWS::BedrockDataAutomationRuntime::InvokeDataAutomationAsyncResponse,
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # API used to get data automation status.
    json_operation get_data_automation_status, "GetDataAutomationStatus", ::AWS::BedrockDataAutomationRuntime::GetDataAutomationStatusRequest, ::AWS::BedrockDataAutomationRuntime::GetDataAutomationStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    OPERATIONS = {
      {name: :invoke_data_automation, input: InvokeDataAutomationRequest, output: InvokeDataAutomationResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :invoke_data_automation_async, input: InvokeDataAutomationAsyncRequest, output: InvokeDataAutomationAsyncResponse, kind: :request},
      {name: :get_data_automation_status, input: GetDataAutomationStatusRequest, output: GetDataAutomationStatusResponse, kind: :request},
    }
  end
end
