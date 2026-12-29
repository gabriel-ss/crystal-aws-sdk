require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./marketplacemetering/service_error"
require "./marketplacemetering/client"
{% if file_exists?(__DIR__ + "/marketplacemetering/endpoint_resolver.cr") %}
  require "./marketplacemetering/endpoint_resolver"
{% end %}
require "./marketplacemetering/shapes"
require "./marketplacemetering/paginators"

module AWS::MarketplaceMetering
  Log = AWS::Log.for(self)

  VERSION = "2016-01-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MarketplaceMetering::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/marketplacemetering/marketplacemetering.cr") %}
  require "./customizations/marketplacemetering/marketplacemetering"
{% end %}
