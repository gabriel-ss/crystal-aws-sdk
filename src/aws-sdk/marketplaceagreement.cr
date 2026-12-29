require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./marketplaceagreement/service_error"
require "./marketplaceagreement/client"
{% if file_exists?(__DIR__ + "/marketplaceagreement/endpoint_resolver.cr") %}
  require "./marketplaceagreement/endpoint_resolver"
{% end %}
require "./marketplaceagreement/shapes"
require "./marketplaceagreement/paginators"

module AWS::MarketplaceAgreement
  Log = AWS::Log.for(self)

  VERSION = "2020-03-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MarketplaceAgreement::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/marketplaceagreement/marketplaceagreement.cr") %}
  require "./customizations/marketplaceagreement/marketplaceagreement"
{% end %}
