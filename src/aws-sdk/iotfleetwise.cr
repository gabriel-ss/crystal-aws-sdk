require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iotfleetwise/service_error"
require "./iotfleetwise/client"
{% if file_exists?(__DIR__ + "/iotfleetwise/endpoint_resolver.cr") %}
  require "./iotfleetwise/endpoint_resolver"
{% end %}
require "./iotfleetwise/shapes"
require "./iotfleetwise/paginators"

module AWS::IoTFleetWise
  Log = AWS::Log.for(self)

  VERSION = "2021-06-17"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTFleetWise::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iotfleetwise/iotfleetwise.cr") %}
  require "./customizations/iotfleetwise/iotfleetwise"
{% end %}
