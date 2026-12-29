require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./wellarchitected/service_error"
require "./wellarchitected/client"
{% if file_exists?(__DIR__ + "/wellarchitected/endpoint_resolver.cr") %}
  require "./wellarchitected/endpoint_resolver"
{% end %}
require "./wellarchitected/shapes"
require "./wellarchitected/paginators"

module AWS::WellArchitected
  Log = AWS::Log.for(self)

  VERSION = "2020-03-31"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WellArchitected::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/wellarchitected/wellarchitected.cr") %}
  require "./customizations/wellarchitected/wellarchitected"
{% end %}
