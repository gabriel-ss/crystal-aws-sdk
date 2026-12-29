require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./applicationinsights/service_error"
require "./applicationinsights/client"
{% if file_exists?(__DIR__ + "/applicationinsights/endpoint_resolver.cr") %}
  require "./applicationinsights/endpoint_resolver"
{% end %}
require "./applicationinsights/shapes"
require "./applicationinsights/paginators"

module AWS::ApplicationInsights
  Log = AWS::Log.for(self)

  VERSION = "2018-11-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ApplicationInsights::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/applicationinsights/applicationinsights.cr") %}
  require "./customizations/applicationinsights/applicationinsights"
{% end %}
