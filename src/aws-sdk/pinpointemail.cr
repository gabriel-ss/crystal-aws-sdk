require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./pinpointemail/service_error"
require "./pinpointemail/client"
{% if file_exists?(__DIR__ + "/pinpointemail/endpoint_resolver.cr") %}
  require "./pinpointemail/endpoint_resolver"
{% end %}
require "./pinpointemail/shapes"
require "./pinpointemail/paginators"

module AWS::PinpointEmail
  Log = AWS::Log.for(self)

  VERSION = "2018-07-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PinpointEmail::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/pinpointemail/pinpointemail.cr") %}
  require "./customizations/pinpointemail/pinpointemail"
{% end %}
