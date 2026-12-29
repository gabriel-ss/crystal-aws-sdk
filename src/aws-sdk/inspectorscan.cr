require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./inspectorscan/service_error"
require "./inspectorscan/client"
{% if file_exists?(__DIR__ + "/inspectorscan/endpoint_resolver.cr") %}
  require "./inspectorscan/endpoint_resolver"
{% end %}
require "./inspectorscan/shapes"
require "./inspectorscan/paginators"

module AWS::InspectorScan
  Log = AWS::Log.for(self)

  VERSION = "2023-08-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::InspectorScan::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/inspectorscan/inspectorscan.cr") %}
  require "./customizations/inspectorscan/inspectorscan"
{% end %}
