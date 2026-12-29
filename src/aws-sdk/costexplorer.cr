require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./costexplorer/service_error"
require "./costexplorer/client"
{% if file_exists?(__DIR__ + "/costexplorer/endpoint_resolver.cr") %}
  require "./costexplorer/endpoint_resolver"
{% end %}
require "./costexplorer/shapes"
require "./costexplorer/paginators"

module AWS::CostExplorer
  Log = AWS::Log.for(self)

  VERSION = "2017-10-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CostExplorer::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/costexplorer/costexplorer.cr") %}
  require "./customizations/costexplorer/costexplorer"
{% end %}
