require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./wafv2/service_error"
require "./wafv2/client"
{% if file_exists?(__DIR__ + "/wafv2/endpoint_resolver.cr") %}
  require "./wafv2/endpoint_resolver"
{% end %}
require "./wafv2/shapes"
require "./wafv2/paginators"

module AWS::WAFV2
  Log = AWS::Log.for(self)

  VERSION = "2019-07-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WAFV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/wafv2/wafv2.cr") %}
  require "./customizations/wafv2/wafv2"
{% end %}
