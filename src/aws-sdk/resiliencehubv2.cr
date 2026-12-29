require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./resiliencehubv2/service_error"
require "./resiliencehubv2/client"
{% if file_exists?(__DIR__ + "/resiliencehubv2/endpoint_resolver.cr") %}
  require "./resiliencehubv2/endpoint_resolver"
{% end %}
require "./resiliencehubv2/shapes"
require "./resiliencehubv2/paginators"

module AWS::Resiliencehubv2
  Log = AWS::Log.for(self)

  VERSION = "2026-02-17"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Resiliencehubv2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/resiliencehubv2/resiliencehubv2.cr") %}
  require "./customizations/resiliencehubv2/resiliencehubv2"
{% end %}
