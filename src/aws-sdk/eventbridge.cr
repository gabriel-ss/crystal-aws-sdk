require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./eventbridge/service_error"
require "./eventbridge/client"
{% if file_exists?(__DIR__ + "/eventbridge/endpoint_resolver.cr") %}
  require "./eventbridge/endpoint_resolver"
{% end %}
require "./eventbridge/shapes"
require "./eventbridge/paginators"

module AWS::EventBridge
  Log = AWS::Log.for(self)

  VERSION = "2015-10-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EventBridge::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/eventbridge/eventbridge.cr") %}
  require "./customizations/eventbridge/eventbridge"
{% end %}
