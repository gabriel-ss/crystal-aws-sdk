require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./neptunegraph/service_error"
require "./neptunegraph/client"
{% if file_exists?(__DIR__ + "/neptunegraph/endpoint_resolver.cr") %}
  require "./neptunegraph/endpoint_resolver"
{% end %}
require "./neptunegraph/shapes"
require "./neptunegraph/paginators"

module AWS::NeptuneGraph
  Log = AWS::Log.for(self)

  VERSION = "2023-11-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::NeptuneGraph::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/neptunegraph/neptunegraph.cr") %}
  require "./customizations/neptunegraph/neptunegraph"
{% end %}
