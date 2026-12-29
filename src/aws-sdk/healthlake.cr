require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./healthlake/service_error"
require "./healthlake/client"
{% if file_exists?(__DIR__ + "/healthlake/endpoint_resolver.cr") %}
  require "./healthlake/endpoint_resolver"
{% end %}
require "./healthlake/shapes"
require "./healthlake/paginators"

module AWS::HealthLake
  Log = AWS::Log.for(self)

  VERSION = "2017-07-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::HealthLake::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/healthlake/healthlake.cr") %}
  require "./customizations/healthlake/healthlake"
{% end %}
