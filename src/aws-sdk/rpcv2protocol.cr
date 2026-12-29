require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./rpcv2protocol/service_error"
require "./rpcv2protocol/client"
{% if file_exists?(__DIR__ + "/rpcv2protocol/endpoint_resolver.cr") %}
  require "./rpcv2protocol/endpoint_resolver"
{% end %}
require "./rpcv2protocol/shapes"
require "./rpcv2protocol/paginators"

module AWS::RpcV2Protocol
  Log = AWS::Log.for(self)

  VERSION = "2020-07-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::RpcV2Protocol::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/rpcv2protocol/rpcv2protocol.cr") %}
  require "./customizations/rpcv2protocol/rpcv2protocol"
{% end %}
