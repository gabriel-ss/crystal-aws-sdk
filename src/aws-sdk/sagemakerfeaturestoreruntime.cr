require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakerfeaturestoreruntime/service_error"
require "./sagemakerfeaturestoreruntime/client"
{% if file_exists?(__DIR__ + "/sagemakerfeaturestoreruntime/endpoint_resolver.cr") %}
  require "./sagemakerfeaturestoreruntime/endpoint_resolver"
{% end %}
require "./sagemakerfeaturestoreruntime/shapes"
require "./sagemakerfeaturestoreruntime/paginators"

module AWS::SageMakerFeatureStoreRuntime
  Log = AWS::Log.for(self)

  VERSION = "2020-07-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMakerFeatureStoreRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakerfeaturestoreruntime/sagemakerfeaturestoreruntime.cr") %}
  require "./customizations/sagemakerfeaturestoreruntime/sagemakerfeaturestoreruntime"
{% end %}
