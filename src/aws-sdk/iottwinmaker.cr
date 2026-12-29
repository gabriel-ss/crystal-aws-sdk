require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iottwinmaker/service_error"
require "./iottwinmaker/client"
{% if file_exists?(__DIR__ + "/iottwinmaker/endpoint_resolver.cr") %}
  require "./iottwinmaker/endpoint_resolver"
{% end %}
require "./iottwinmaker/shapes"
require "./iottwinmaker/paginators"

module AWS::IoTTwinMaker
  Log = AWS::Log.for(self)

  VERSION = "2021-11-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTTwinMaker::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iottwinmaker/iottwinmaker.cr") %}
  require "./customizations/iottwinmaker/iottwinmaker"
{% end %}
