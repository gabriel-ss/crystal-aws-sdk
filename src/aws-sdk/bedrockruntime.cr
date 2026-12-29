require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./bedrockruntime/service_error"
require "./bedrockruntime/client"
{% if file_exists?(__DIR__ + "/bedrockruntime/endpoint_resolver.cr") %}
  require "./bedrockruntime/endpoint_resolver"
{% end %}
require "./bedrockruntime/shapes"
require "./bedrockruntime/paginators"

module AWS::BedrockRuntime
  Log = AWS::Log.for(self)

  VERSION = "2023-09-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BedrockRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/bedrockruntime/bedrockruntime.cr") %}
  require "./customizations/bedrockruntime/bedrockruntime"
{% end %}
