require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./bedrockagentcorecontrol/service_error"
require "./bedrockagentcorecontrol/client"
{% if file_exists?(__DIR__ + "/bedrockagentcorecontrol/endpoint_resolver.cr") %}
  require "./bedrockagentcorecontrol/endpoint_resolver"
{% end %}
require "./bedrockagentcorecontrol/shapes"
require "./bedrockagentcorecontrol/paginators"

module AWS::BedrockAgentCoreControl
  Log = AWS::Log.for(self)

  VERSION = "2023-06-05"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BedrockAgentCoreControl::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/bedrockagentcorecontrol/bedrockagentcorecontrol.cr") %}
  require "./customizations/bedrockagentcorecontrol/bedrockagentcorecontrol"
{% end %}
