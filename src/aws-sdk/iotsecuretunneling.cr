require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iotsecuretunneling/service_error"
require "./iotsecuretunneling/client"
{% if file_exists?(__DIR__ + "/iotsecuretunneling/endpoint_resolver.cr") %}
  require "./iotsecuretunneling/endpoint_resolver"
{% end %}
require "./iotsecuretunneling/shapes"
require "./iotsecuretunneling/paginators"

module AWS::IoTSecureTunneling
  Log = AWS::Log.for(self)

  VERSION = "2018-10-05"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTSecureTunneling::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iotsecuretunneling/iotsecuretunneling.cr") %}
  require "./customizations/iotsecuretunneling/iotsecuretunneling"
{% end %}
