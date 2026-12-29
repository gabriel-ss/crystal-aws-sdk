require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./nonquerycompatiblerpcv2protocol/service_error"
require "./nonquerycompatiblerpcv2protocol/client"
{% if file_exists?(__DIR__ + "/nonquerycompatiblerpcv2protocol/endpoint_resolver.cr") %}
  require "./nonquerycompatiblerpcv2protocol/endpoint_resolver"
{% end %}
require "./nonquerycompatiblerpcv2protocol/shapes"
require "./nonquerycompatiblerpcv2protocol/paginators"

module AWS::NonQueryCompatibleRpcV2Protocol
  Log = AWS::Log.for(self)

  VERSION = "2025-06-20"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::NonQueryCompatibleRpcV2Protocol::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/nonquerycompatiblerpcv2protocol/nonquerycompatiblerpcv2protocol.cr") %}
  require "./customizations/nonquerycompatiblerpcv2protocol/nonquerycompatiblerpcv2protocol"
{% end %}
