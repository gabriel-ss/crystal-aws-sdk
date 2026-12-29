require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./bedrockdataautomationruntime/service_error"
require "./bedrockdataautomationruntime/client"
{% if file_exists?(__DIR__ + "/bedrockdataautomationruntime/endpoint_resolver.cr") %}
  require "./bedrockdataautomationruntime/endpoint_resolver"
{% end %}
require "./bedrockdataautomationruntime/shapes"
require "./bedrockdataautomationruntime/paginators"

module AWS::BedrockDataAutomationRuntime
  Log = AWS::Log.for(self)

  VERSION = "2024-06-13"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BedrockDataAutomationRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/bedrockdataautomationruntime/bedrockdataautomationruntime.cr") %}
  require "./customizations/bedrockdataautomationruntime/bedrockdataautomationruntime"
{% end %}
