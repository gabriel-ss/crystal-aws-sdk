require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./bcmdashboards/service_error"
require "./bcmdashboards/client"
{% if file_exists?(__DIR__ + "/bcmdashboards/endpoint_resolver.cr") %}
  require "./bcmdashboards/endpoint_resolver"
{% end %}
require "./bcmdashboards/shapes"
require "./bcmdashboards/paginators"

module AWS::BCMDashboards
  Log = AWS::Log.for(self)

  VERSION = "2025-08-18"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BCMDashboards::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/bcmdashboards/bcmdashboards.cr") %}
  require "./customizations/bcmdashboards/bcmdashboards"
{% end %}
