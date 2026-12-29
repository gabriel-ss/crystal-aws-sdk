require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./lexruntimev2/service_error"
require "./lexruntimev2/client"
{% if file_exists?(__DIR__ + "/lexruntimev2/endpoint_resolver.cr") %}
  require "./lexruntimev2/endpoint_resolver"
{% end %}
require "./lexruntimev2/shapes"
require "./lexruntimev2/paginators"

module AWS::LexRuntimeV2
  Log = AWS::Log.for(self)

  VERSION = "2020-08-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::LexRuntimeV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/lexruntimev2/lexruntimev2.cr") %}
  require "./customizations/lexruntimev2/lexruntimev2"
{% end %}
