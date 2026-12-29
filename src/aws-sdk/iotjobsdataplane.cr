require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iotjobsdataplane/service_error"
require "./iotjobsdataplane/client"
{% if file_exists?(__DIR__ + "/iotjobsdataplane/endpoint_resolver.cr") %}
  require "./iotjobsdataplane/endpoint_resolver"
{% end %}
require "./iotjobsdataplane/shapes"
require "./iotjobsdataplane/paginators"

module AWS::IoTJobsDataPlane
  Log = AWS::Log.for(self)

  VERSION = "2017-09-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTJobsDataPlane::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iotjobsdataplane/iotjobsdataplane.cr") %}
  require "./customizations/iotjobsdataplane/iotjobsdataplane"
{% end %}
