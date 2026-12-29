require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./queryprotocol/service_error"
require "./queryprotocol/client"
{% if file_exists?(__DIR__ + "/queryprotocol/endpoint_resolver.cr") %}
  require "./queryprotocol/endpoint_resolver"
{% end %}
require "./queryprotocol/shapes"
require "./queryprotocol/paginators"

module AWS::QueryProtocol
  Log = AWS::Log.for(self)

  VERSION = "2020-01-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::QueryProtocol::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/queryprotocol/queryprotocol.cr") %}
  require "./customizations/queryprotocol/queryprotocol"
{% end %}
