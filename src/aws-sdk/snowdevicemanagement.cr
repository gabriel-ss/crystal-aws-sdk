require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./snowdevicemanagement/service_error"
require "./snowdevicemanagement/client"
{% if file_exists?(__DIR__ + "/snowdevicemanagement/endpoint_resolver.cr") %}
  require "./snowdevicemanagement/endpoint_resolver"
{% end %}
require "./snowdevicemanagement/shapes"
require "./snowdevicemanagement/paginators"

module AWS::SnowDeviceManagement
  Log = AWS::Log.for(self)

  VERSION = "2021-08-04"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SnowDeviceManagement::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/snowdevicemanagement/snowdevicemanagement.cr") %}
  require "./customizations/snowdevicemanagement/snowdevicemanagement"
{% end %}
