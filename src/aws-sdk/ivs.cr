require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ivs/service_error"
require "./ivs/client"
{% if file_exists?(__DIR__ + "/ivs/endpoint_resolver.cr") %}
  require "./ivs/endpoint_resolver"
{% end %}
require "./ivs/shapes"
require "./ivs/paginators"

module AWS::IVS
  Log = AWS::Log.for(self)

  VERSION = "2020-07-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IVS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ivs/ivs.cr") %}
  require "./customizations/ivs/ivs"
{% end %}
