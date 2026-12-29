require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./marketplacedeployment/service_error"
require "./marketplacedeployment/client"
{% if file_exists?(__DIR__ + "/marketplacedeployment/endpoint_resolver.cr") %}
  require "./marketplacedeployment/endpoint_resolver"
{% end %}
require "./marketplacedeployment/shapes"
require "./marketplacedeployment/paginators"

module AWS::MarketplaceDeployment
  Log = AWS::Log.for(self)

  VERSION = "2023-01-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MarketplaceDeployment::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/marketplacedeployment/marketplacedeployment.cr") %}
  require "./customizations/marketplacedeployment/marketplacedeployment"
{% end %}
