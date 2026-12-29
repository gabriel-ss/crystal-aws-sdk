require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iotwireless/service_error"
require "./iotwireless/client"
{% if file_exists?(__DIR__ + "/iotwireless/endpoint_resolver.cr") %}
  require "./iotwireless/endpoint_resolver"
{% end %}
require "./iotwireless/shapes"
require "./iotwireless/paginators"

module AWS::IoTWireless
  Log = AWS::Log.for(self)

  VERSION = "2020-11-22"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTWireless::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iotwireless/iotwireless.cr") %}
  require "./customizations/iotwireless/iotwireless"
{% end %}
