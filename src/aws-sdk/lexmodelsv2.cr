require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./lexmodelsv2/service_error"
require "./lexmodelsv2/client"
{% if file_exists?(__DIR__ + "/lexmodelsv2/endpoint_resolver.cr") %}
  require "./lexmodelsv2/endpoint_resolver"
{% end %}
require "./lexmodelsv2/shapes"
require "./lexmodelsv2/paginators"

module AWS::LexModelsV2
  Log = AWS::Log.for(self)

  VERSION = "2020-08-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::LexModelsV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/lexmodelsv2/lexmodelsv2.cr") %}
  require "./customizations/lexmodelsv2/lexmodelsv2"
{% end %}
