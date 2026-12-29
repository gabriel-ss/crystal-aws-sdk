require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./marketplacediscovery/service_error"
require "./marketplacediscovery/client"
{% if file_exists?(__DIR__ + "/marketplacediscovery/endpoint_resolver.cr") %}
  require "./marketplacediscovery/endpoint_resolver"
{% end %}
require "./marketplacediscovery/shapes"
require "./marketplacediscovery/paginators"

module AWS::MarketplaceDiscovery
  Log = AWS::Log.for(self)

  VERSION = "2026-02-05"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MarketplaceDiscovery::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/marketplacediscovery/marketplacediscovery.cr") %}
  require "./customizations/marketplacediscovery/marketplacediscovery"
{% end %}
