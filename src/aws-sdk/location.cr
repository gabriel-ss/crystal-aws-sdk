require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./location/service_error"
require "./location/client"
{% if file_exists?(__DIR__ + "/location/endpoint_resolver.cr") %}
  require "./location/endpoint_resolver"
{% end %}
require "./location/shapes"
require "./location/paginators"

module AWS::Location
  Log = AWS::Log.for(self)

  VERSION = "2020-11-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Location::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/location/location.cr") %}
  require "./customizations/location/location"
{% end %}
