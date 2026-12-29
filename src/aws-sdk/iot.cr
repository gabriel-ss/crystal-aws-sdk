require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iot/service_error"
require "./iot/client"
{% if file_exists?(__DIR__ + "/iot/endpoint_resolver.cr") %}
  require "./iot/endpoint_resolver"
{% end %}
require "./iot/shapes"
require "./iot/paginators"

module AWS::IoT
  Log = AWS::Log.for(self)

  VERSION = "2015-05-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoT::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iot/iot.cr") %}
  require "./customizations/iot/iot"
{% end %}
