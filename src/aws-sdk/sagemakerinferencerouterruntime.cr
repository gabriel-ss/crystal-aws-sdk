require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakerinferencerouterruntime/service_error"
require "./sagemakerinferencerouterruntime/client"
{% if file_exists?(__DIR__ + "/sagemakerinferencerouterruntime/endpoint_resolver.cr") %}
  require "./sagemakerinferencerouterruntime/endpoint_resolver"
{% end %}
require "./sagemakerinferencerouterruntime/shapes"
require "./sagemakerinferencerouterruntime/paginators"

module AWS::SageMakerInferenceRouterRuntime
  Log = AWS::Log.for(self)

  VERSION = "2026-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMakerInferenceRouterRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakerinferencerouterruntime/sagemakerinferencerouterruntime.cr") %}
  require "./customizations/sagemakerinferencerouterruntime/sagemakerinferencerouterruntime"
{% end %}
