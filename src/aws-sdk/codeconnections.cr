require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codeconnections/service_error"
require "./codeconnections/client"
{% if file_exists?(__DIR__ + "/codeconnections/endpoint_resolver.cr") %}
  require "./codeconnections/endpoint_resolver"
{% end %}
require "./codeconnections/shapes"
require "./codeconnections/paginators"

module AWS::CodeConnections
  Log = AWS::Log.for(self)

  VERSION = "2023-12-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CodeConnections::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codeconnections/codeconnections.cr") %}
  require "./customizations/codeconnections/codeconnections"
{% end %}
