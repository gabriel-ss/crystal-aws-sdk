require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./connect/service_error"
require "./connect/client"
{% if file_exists?(__DIR__ + "/connect/endpoint_resolver.cr") %}
  require "./connect/endpoint_resolver"
{% end %}
require "./connect/shapes"
require "./connect/paginators"

module AWS::Connect
  Log = AWS::Log.for(self)

  VERSION = "2017-08-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Connect::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/connect/connect.cr") %}
  require "./customizations/connect/connect"
{% end %}
