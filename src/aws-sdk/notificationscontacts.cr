require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./notificationscontacts/service_error"
require "./notificationscontacts/client"
{% if file_exists?(__DIR__ + "/notificationscontacts/endpoint_resolver.cr") %}
  require "./notificationscontacts/endpoint_resolver"
{% end %}
require "./notificationscontacts/shapes"
require "./notificationscontacts/paginators"

module AWS::NotificationsContacts
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::NotificationsContacts::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/notificationscontacts/notificationscontacts.cr") %}
  require "./customizations/notificationscontacts/notificationscontacts"
{% end %}
