require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./chimesdkmessaging/service_error"
require "./chimesdkmessaging/client"
{% if file_exists?(__DIR__ + "/chimesdkmessaging/endpoint_resolver.cr") %}
  require "./chimesdkmessaging/endpoint_resolver"
{% end %}
require "./chimesdkmessaging/shapes"
require "./chimesdkmessaging/paginators"

module AWS::ChimeSDKMessaging
  Log = AWS::Log.for(self)

  VERSION = "2021-05-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ChimeSDKMessaging::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/chimesdkmessaging/chimesdkmessaging.cr") %}
  require "./customizations/chimesdkmessaging/chimesdkmessaging"
{% end %}
