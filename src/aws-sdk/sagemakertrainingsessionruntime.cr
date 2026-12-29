require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakertrainingsessionruntime/service_error"
require "./sagemakertrainingsessionruntime/client"
{% if file_exists?(__DIR__ + "/sagemakertrainingsessionruntime/endpoint_resolver.cr") %}
  require "./sagemakertrainingsessionruntime/endpoint_resolver"
{% end %}
require "./sagemakertrainingsessionruntime/shapes"
require "./sagemakertrainingsessionruntime/paginators"

module AWS::SageMakerTrainingSessionRuntime
  Log = AWS::Log.for(self)

  VERSION = "2025-02-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMakerTrainingSessionRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakertrainingsessionruntime/sagemakertrainingsessionruntime.cr") %}
  require "./customizations/sagemakertrainingsessionruntime/sagemakertrainingsessionruntime"
{% end %}
