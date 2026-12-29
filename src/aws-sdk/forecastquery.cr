require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./forecastquery/service_error"
require "./forecastquery/client"
{% if file_exists?(__DIR__ + "/forecastquery/endpoint_resolver.cr") %}
  require "./forecastquery/endpoint_resolver"
{% end %}
require "./forecastquery/shapes"
require "./forecastquery/paginators"

module AWS::Forecastquery
  Log = AWS::Log.for(self)

  VERSION = "2018-06-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Forecastquery::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/forecastquery/forecastquery.cr") %}
  require "./customizations/forecastquery/forecastquery"
{% end %}
