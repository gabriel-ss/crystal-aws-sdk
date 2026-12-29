require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./applicationsignals/service_error"
require "./applicationsignals/client"
{% if file_exists?(__DIR__ + "/applicationsignals/endpoint_resolver.cr") %}
  require "./applicationsignals/endpoint_resolver"
{% end %}
require "./applicationsignals/shapes"
require "./applicationsignals/paginators"

module AWS::ApplicationSignals
  Log = AWS::Log.for(self)

  VERSION = "2024-04-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ApplicationSignals::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/applicationsignals/applicationsignals.cr") %}
  require "./customizations/applicationsignals/applicationsignals"
{% end %}
