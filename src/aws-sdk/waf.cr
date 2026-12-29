require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./waf/service_error"
require "./waf/client"
{% if file_exists?(__DIR__ + "/waf/endpoint_resolver.cr") %}
  require "./waf/endpoint_resolver"
{% end %}
require "./waf/shapes"
require "./waf/paginators"

module AWS::WAF
  Log = AWS::Log.for(self)

  VERSION = "2015-08-24"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WAF::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/waf/waf.cr") %}
  require "./customizations/waf/waf"
{% end %}
