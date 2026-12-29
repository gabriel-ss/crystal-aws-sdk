require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./health/service_error"
require "./health/client"
{% if file_exists?(__DIR__ + "/health/endpoint_resolver.cr") %}
  require "./health/endpoint_resolver"
{% end %}
require "./health/shapes"
require "./health/paginators"

module AWS::Health
  Log = AWS::Log.for(self)

  VERSION = "2016-08-04"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Health::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/health/health.cr") %}
  require "./customizations/health/health"
{% end %}
