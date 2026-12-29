require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./marketplacecommerceanalytics/service_error"
require "./marketplacecommerceanalytics/client"
{% if file_exists?(__DIR__ + "/marketplacecommerceanalytics/endpoint_resolver.cr") %}
  require "./marketplacecommerceanalytics/endpoint_resolver"
{% end %}
require "./marketplacecommerceanalytics/shapes"
require "./marketplacecommerceanalytics/paginators"

module AWS::MarketplaceCommerceAnalytics
  Log = AWS::Log.for(self)

  VERSION = "2015-07-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MarketplaceCommerceAnalytics::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/marketplacecommerceanalytics/marketplacecommerceanalytics.cr") %}
  require "./customizations/marketplacecommerceanalytics/marketplacecommerceanalytics"
{% end %}
