require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./devicefarm/service_error"
require "./devicefarm/client"
{% if file_exists?(__DIR__ + "/devicefarm/endpoint_resolver.cr") %}
  require "./devicefarm/endpoint_resolver"
{% end %}
require "./devicefarm/shapes"
require "./devicefarm/paginators"

module AWS::DeviceFarm
  Log = AWS::Log.for(self)

  VERSION = "2015-06-23"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DeviceFarm::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/devicefarm/devicefarm.cr") %}
  require "./customizations/devicefarm/devicefarm"
{% end %}
