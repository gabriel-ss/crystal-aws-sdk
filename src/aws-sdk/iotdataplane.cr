require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iotdataplane/service_error"
require "./iotdataplane/client"
{% if file_exists?(__DIR__ + "/iotdataplane/endpoint_resolver.cr") %}
  require "./iotdataplane/endpoint_resolver"
{% end %}
require "./iotdataplane/shapes"
require "./iotdataplane/paginators"

module AWS::IoTDataPlane
  Log = AWS::Log.for(self)

  VERSION = "2015-05-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTDataPlane::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iotdataplane/iotdataplane.cr") %}
  require "./customizations/iotdataplane/iotdataplane"
{% end %}
