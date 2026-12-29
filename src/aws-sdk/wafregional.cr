require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./wafregional/service_error"
require "./wafregional/client"
{% if file_exists?(__DIR__ + "/wafregional/endpoint_resolver.cr") %}
  require "./wafregional/endpoint_resolver"
{% end %}
require "./wafregional/shapes"
require "./wafregional/paginators"

module AWS::WAFRegional
  Log = AWS::Log.for(self)

  VERSION = "2016-11-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WAFRegional::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/wafregional/wafregional.cr") %}
  require "./customizations/wafregional/wafregional"
{% end %}
