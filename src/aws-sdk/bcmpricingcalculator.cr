require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./bcmpricingcalculator/service_error"
require "./bcmpricingcalculator/client"
{% if file_exists?(__DIR__ + "/bcmpricingcalculator/endpoint_resolver.cr") %}
  require "./bcmpricingcalculator/endpoint_resolver"
{% end %}
require "./bcmpricingcalculator/shapes"
require "./bcmpricingcalculator/paginators"

module AWS::BCMPricingCalculator
  Log = AWS::Log.for(self)

  VERSION = "2024-06-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BCMPricingCalculator::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/bcmpricingcalculator/bcmpricingcalculator.cr") %}
  require "./customizations/bcmpricingcalculator/bcmpricingcalculator"
{% end %}
