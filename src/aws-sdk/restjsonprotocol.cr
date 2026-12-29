require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./restjsonprotocol/service_error"
require "./restjsonprotocol/client"
{% if file_exists?(__DIR__ + "/restjsonprotocol/endpoint_resolver.cr") %}
  require "./restjsonprotocol/endpoint_resolver"
{% end %}
require "./restjsonprotocol/shapes"
require "./restjsonprotocol/paginators"

module AWS::RestJsonProtocol
  Log = AWS::Log.for(self)

  VERSION = "2019-12-16"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::RestJsonProtocol::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/restjsonprotocol/restjsonprotocol.cr") %}
  require "./customizations/restjsonprotocol/restjsonprotocol"
{% end %}
