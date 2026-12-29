require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./billingconductor/service_error"
require "./billingconductor/client"
{% if file_exists?(__DIR__ + "/billingconductor/endpoint_resolver.cr") %}
  require "./billingconductor/endpoint_resolver"
{% end %}
require "./billingconductor/shapes"
require "./billingconductor/paginators"

module AWS::BillingConductor
  Log = AWS::Log.for(self)

  VERSION = "2021-07-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BillingConductor::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/billingconductor/billingconductor.cr") %}
  require "./customizations/billingconductor/billingconductor"
{% end %}
