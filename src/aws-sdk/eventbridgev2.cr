require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./eventbridgev2/service_error"
require "./eventbridgev2/client"
{% if file_exists?(__DIR__ + "/eventbridgev2/endpoint_resolver.cr") %}
  require "./eventbridgev2/endpoint_resolver"
{% end %}
require "./eventbridgev2/shapes"
require "./eventbridgev2/paginators"

module AWS::EventBridgeV2
  Log = AWS::Log.for(self)

  VERSION = "2025-05-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EventBridgeV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/eventbridgev2/eventbridgev2.cr") %}
  require "./customizations/eventbridgev2/eventbridgev2"
{% end %}
