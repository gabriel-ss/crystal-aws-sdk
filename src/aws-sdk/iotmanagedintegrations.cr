require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iotmanagedintegrations/service_error"
require "./iotmanagedintegrations/client"
{% if file_exists?(__DIR__ + "/iotmanagedintegrations/endpoint_resolver.cr") %}
  require "./iotmanagedintegrations/endpoint_resolver"
{% end %}
require "./iotmanagedintegrations/shapes"
require "./iotmanagedintegrations/paginators"

module AWS::IoTManagedIntegrations
  Log = AWS::Log.for(self)

  VERSION = "2025-03-03"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTManagedIntegrations::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iotmanagedintegrations/iotmanagedintegrations.cr") %}
  require "./customizations/iotmanagedintegrations/iotmanagedintegrations"
{% end %}
