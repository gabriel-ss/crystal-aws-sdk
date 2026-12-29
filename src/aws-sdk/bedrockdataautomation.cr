require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./bedrockdataautomation/service_error"
require "./bedrockdataautomation/client"
{% if file_exists?(__DIR__ + "/bedrockdataautomation/endpoint_resolver.cr") %}
  require "./bedrockdataautomation/endpoint_resolver"
{% end %}
require "./bedrockdataautomation/shapes"
require "./bedrockdataautomation/paginators"

module AWS::BedrockDataAutomation
  Log = AWS::Log.for(self)

  VERSION = "2023-07-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BedrockDataAutomation::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/bedrockdataautomation/bedrockdataautomation.cr") %}
  require "./customizations/bedrockdataautomation/bedrockdataautomation"
{% end %}
