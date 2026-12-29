require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./marketplaceentitlementservice/service_error"
require "./marketplaceentitlementservice/client"
{% if file_exists?(__DIR__ + "/marketplaceentitlementservice/endpoint_resolver.cr") %}
  require "./marketplaceentitlementservice/endpoint_resolver"
{% end %}
require "./marketplaceentitlementservice/shapes"
require "./marketplaceentitlementservice/paginators"

module AWS::MarketplaceEntitlementService
  Log = AWS::Log.for(self)

  VERSION = "2017-01-11"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MarketplaceEntitlementService::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/marketplaceentitlementservice/marketplaceentitlementservice.cr") %}
  require "./customizations/marketplaceentitlementservice/marketplaceentitlementservice"
{% end %}
