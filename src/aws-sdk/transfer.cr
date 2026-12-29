require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./transfer/service_error"
require "./transfer/client"
{% if file_exists?(__DIR__ + "/transfer/endpoint_resolver.cr") %}
  require "./transfer/endpoint_resolver"
{% end %}
require "./transfer/shapes"
require "./transfer/paginators"

module AWS::Transfer
  Log = AWS::Log.for(self)

  VERSION = "2018-11-05"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Transfer::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/transfer/transfer.cr") %}
  require "./customizations/transfer/transfer"
{% end %}
