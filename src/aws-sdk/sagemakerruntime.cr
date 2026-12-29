require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakerruntime/service_error"
require "./sagemakerruntime/client"
{% if file_exists?(__DIR__ + "/sagemakerruntime/endpoint_resolver.cr") %}
  require "./sagemakerruntime/endpoint_resolver"
{% end %}
require "./sagemakerruntime/shapes"
require "./sagemakerruntime/paginators"

module AWS::SageMakerRuntime
  Log = AWS::Log.for(self)

  VERSION = "2017-05-13"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMakerRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakerruntime/sagemakerruntime.cr") %}
  require "./customizations/sagemakerruntime/sagemakerruntime"
{% end %}
