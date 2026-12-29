require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./jsonprotocol/service_error"
require "./jsonprotocol/client"
{% if file_exists?(__DIR__ + "/jsonprotocol/endpoint_resolver.cr") %}
  require "./jsonprotocol/endpoint_resolver"
{% end %}
require "./jsonprotocol/shapes"
require "./jsonprotocol/paginators"

module AWS::JsonProtocol
  Log = AWS::Log.for(self)

  VERSION = "2018-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::JsonProtocol::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/jsonprotocol/jsonprotocol.cr") %}
  require "./customizations/jsonprotocol/jsonprotocol"
{% end %}
