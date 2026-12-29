require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./marketplacecatalog/service_error"
require "./marketplacecatalog/client"
{% if file_exists?(__DIR__ + "/marketplacecatalog/endpoint_resolver.cr") %}
  require "./marketplacecatalog/endpoint_resolver"
{% end %}
require "./marketplacecatalog/shapes"
require "./marketplacecatalog/paginators"

module AWS::MarketplaceCatalog
  Log = AWS::Log.for(self)

  VERSION = "2018-09-17"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MarketplaceCatalog::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/marketplacecatalog/marketplacecatalog.cr") %}
  require "./customizations/marketplacecatalog/marketplacecatalog"
{% end %}
