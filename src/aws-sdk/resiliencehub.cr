require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./resiliencehub/service_error"
require "./resiliencehub/client"
{% if file_exists?(__DIR__ + "/resiliencehub/endpoint_resolver.cr") %}
  require "./resiliencehub/endpoint_resolver"
{% end %}
require "./resiliencehub/shapes"
require "./resiliencehub/paginators"

module AWS::ResilienceHub
  Log = AWS::Log.for(self)

  VERSION = "2020-04-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ResilienceHub::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/resiliencehub/resiliencehub.cr") %}
  require "./customizations/resiliencehub/resiliencehub"
{% end %}
