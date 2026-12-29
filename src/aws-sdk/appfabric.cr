require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./appfabric/service_error"
require "./appfabric/client"
{% if file_exists?(__DIR__ + "/appfabric/endpoint_resolver.cr") %}
  require "./appfabric/endpoint_resolver"
{% end %}
require "./appfabric/shapes"
require "./appfabric/paginators"

module AWS::AppFabric
  Log = AWS::Log.for(self)

  VERSION = "2023-05-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AppFabric::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/appfabric/appfabric.cr") %}
  require "./customizations/appfabric/appfabric"
{% end %}
