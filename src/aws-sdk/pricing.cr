require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./pricing/service_error"
require "./pricing/client"
{% if file_exists?(__DIR__ + "/pricing/endpoint_resolver.cr") %}
  require "./pricing/endpoint_resolver"
{% end %}
require "./pricing/shapes"
require "./pricing/paginators"

module AWS::Pricing
  Log = AWS::Log.for(self)

  VERSION = "2017-10-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Pricing::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/pricing/pricing.cr") %}
  require "./customizations/pricing/pricing"
{% end %}
