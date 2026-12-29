require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./greengrass/service_error"
require "./greengrass/client"
{% if file_exists?(__DIR__ + "/greengrass/endpoint_resolver.cr") %}
  require "./greengrass/endpoint_resolver"
{% end %}
require "./greengrass/shapes"
require "./greengrass/paginators"

module AWS::Greengrass
  Log = AWS::Log.for(self)

  VERSION = "2017-06-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Greengrass::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/greengrass/greengrass.cr") %}
  require "./customizations/greengrass/greengrass"
{% end %}
