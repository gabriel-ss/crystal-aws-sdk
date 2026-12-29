require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./qconnect/service_error"
require "./qconnect/client"
{% if file_exists?(__DIR__ + "/qconnect/endpoint_resolver.cr") %}
  require "./qconnect/endpoint_resolver"
{% end %}
require "./qconnect/shapes"
require "./qconnect/paginators"

module AWS::QConnect
  Log = AWS::Log.for(self)

  VERSION = "2020-10-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::QConnect::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/qconnect/qconnect.cr") %}
  require "./customizations/qconnect/qconnect"
{% end %}
