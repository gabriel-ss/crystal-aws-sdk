require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./georoutes/service_error"
require "./georoutes/client"
{% if file_exists?(__DIR__ + "/georoutes/endpoint_resolver.cr") %}
  require "./georoutes/endpoint_resolver"
{% end %}
require "./georoutes/shapes"
require "./georoutes/paginators"

module AWS::GeoRoutes
  Log = AWS::Log.for(self)

  VERSION = "2020-11-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::GeoRoutes::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/georoutes/georoutes.cr") %}
  require "./customizations/georoutes/georoutes"
{% end %}
