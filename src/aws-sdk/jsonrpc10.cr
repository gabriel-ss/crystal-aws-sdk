require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./jsonrpc10/service_error"
require "./jsonrpc10/client"
{% if file_exists?(__DIR__ + "/jsonrpc10/endpoint_resolver.cr") %}
  require "./jsonrpc10/endpoint_resolver"
{% end %}
require "./jsonrpc10/shapes"
require "./jsonrpc10/paginators"

module AWS::JSONRPC10
  Log = AWS::Log.for(self)

  VERSION = "2020-07-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::JSONRPC10::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/jsonrpc10/jsonrpc10.cr") %}
  require "./customizations/jsonrpc10/jsonrpc10"
{% end %}
