require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./networkflowmonitor/service_error"
require "./networkflowmonitor/client"
{% if file_exists?(__DIR__ + "/networkflowmonitor/endpoint_resolver.cr") %}
  require "./networkflowmonitor/endpoint_resolver"
{% end %}
require "./networkflowmonitor/shapes"
require "./networkflowmonitor/paginators"

module AWS::NetworkFlowMonitor
  Log = AWS::Log.for(self)

  VERSION = "2023-04-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::NetworkFlowMonitor::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/networkflowmonitor/networkflowmonitor.cr") %}
  require "./customizations/networkflowmonitor/networkflowmonitor"
{% end %}
