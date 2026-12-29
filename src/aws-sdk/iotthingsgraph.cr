require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iotthingsgraph/service_error"
require "./iotthingsgraph/client"
{% if file_exists?(__DIR__ + "/iotthingsgraph/endpoint_resolver.cr") %}
  require "./iotthingsgraph/endpoint_resolver"
{% end %}
require "./iotthingsgraph/shapes"
require "./iotthingsgraph/paginators"

module AWS::IoTThingsGraph
  Log = AWS::Log.for(self)

  VERSION = "2018-09-06"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTThingsGraph::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iotthingsgraph/iotthingsgraph.cr") %}
  require "./customizations/iotthingsgraph/iotthingsgraph"
{% end %}
