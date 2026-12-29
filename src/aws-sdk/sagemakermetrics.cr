require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakermetrics/service_error"
require "./sagemakermetrics/client"
{% if file_exists?(__DIR__ + "/sagemakermetrics/endpoint_resolver.cr") %}
  require "./sagemakermetrics/endpoint_resolver"
{% end %}
require "./sagemakermetrics/shapes"
require "./sagemakermetrics/paginators"

module AWS::SageMakerMetrics
  Log = AWS::Log.for(self)

  VERSION = "2022-09-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMakerMetrics::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakermetrics/sagemakermetrics.cr") %}
  require "./customizations/sagemakermetrics/sagemakermetrics"
{% end %}
