require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./networkmonitor/service_error"
require "./networkmonitor/client"
{% if file_exists?(__DIR__ + "/networkmonitor/endpoint_resolver.cr") %}
  require "./networkmonitor/endpoint_resolver"
{% end %}
require "./networkmonitor/shapes"
require "./networkmonitor/paginators"

module AWS::NetworkMonitor
  Log = AWS::Log.for(self)

  VERSION = "2023-08-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::NetworkMonitor::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/networkmonitor/networkmonitor.cr") %}
  require "./customizations/networkmonitor/networkmonitor"
{% end %}
