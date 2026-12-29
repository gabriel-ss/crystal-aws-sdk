require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./geomaps/service_error"
require "./geomaps/client"
{% if file_exists?(__DIR__ + "/geomaps/endpoint_resolver.cr") %}
  require "./geomaps/endpoint_resolver"
{% end %}
require "./geomaps/shapes"
require "./geomaps/paginators"

module AWS::GeoMaps
  Log = AWS::Log.for(self)

  VERSION = "2020-11-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::GeoMaps::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/geomaps/geomaps.cr") %}
  require "./customizations/geomaps/geomaps"
{% end %}
