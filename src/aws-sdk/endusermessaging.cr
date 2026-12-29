require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./endusermessaging/service_error"
require "./endusermessaging/client"
{% if file_exists?(__DIR__ + "/endusermessaging/endpoint_resolver.cr") %}
  require "./endusermessaging/endpoint_resolver"
{% end %}
require "./endusermessaging/shapes"
require "./endusermessaging/paginators"

module AWS::EndUserMessaging
  Log = AWS::Log.for(self)

  VERSION = "2026-09-21"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EndUserMessaging::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/endusermessaging/endusermessaging.cr") %}
  require "./customizations/endusermessaging/endusermessaging"
{% end %}
