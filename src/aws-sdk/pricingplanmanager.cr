require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./pricingplanmanager/service_error"
require "./pricingplanmanager/client"
{% if file_exists?(__DIR__ + "/pricingplanmanager/endpoint_resolver.cr") %}
  require "./pricingplanmanager/endpoint_resolver"
{% end %}
require "./pricingplanmanager/shapes"
require "./pricingplanmanager/paginators"

module AWS::PricingPlanManager
  Log = AWS::Log.for(self)

  VERSION = "2025-08-05"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PricingPlanManager::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/pricingplanmanager/pricingplanmanager.cr") %}
  require "./customizations/pricingplanmanager/pricingplanmanager"
{% end %}
