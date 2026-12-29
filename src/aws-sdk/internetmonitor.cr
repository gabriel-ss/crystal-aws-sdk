require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./internetmonitor/service_error"
require "./internetmonitor/client"
{% if file_exists?(__DIR__ + "/internetmonitor/endpoint_resolver.cr") %}
  require "./internetmonitor/endpoint_resolver"
{% end %}
require "./internetmonitor/shapes"
require "./internetmonitor/paginators"

module AWS::InternetMonitor
  Log = AWS::Log.for(self)

  VERSION = "2021-06-03"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::InternetMonitor::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/internetmonitor/internetmonitor.cr") %}
  require "./customizations/internetmonitor/internetmonitor"
{% end %}
