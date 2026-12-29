require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./forecast/service_error"
require "./forecast/client"
{% if file_exists?(__DIR__ + "/forecast/endpoint_resolver.cr") %}
  require "./forecast/endpoint_resolver"
{% end %}
require "./forecast/shapes"
require "./forecast/paginators"

module AWS::Forecast
  Log = AWS::Log.for(self)

  VERSION = "2018-06-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Forecast::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/forecast/forecast.cr") %}
  require "./customizations/forecast/forecast"
{% end %}
