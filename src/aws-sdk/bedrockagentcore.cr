require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./bedrockagentcore/service_error"
require "./bedrockagentcore/client"
{% if file_exists?(__DIR__ + "/bedrockagentcore/endpoint_resolver.cr") %}
  require "./bedrockagentcore/endpoint_resolver"
{% end %}
require "./bedrockagentcore/shapes"
require "./bedrockagentcore/paginators"

module AWS::BedrockAgentCore
  Log = AWS::Log.for(self)

  VERSION = "2024-02-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BedrockAgentCore::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/bedrockagentcore/bedrockagentcore.cr") %}
  require "./customizations/bedrockagentcore/bedrockagentcore"
{% end %}
