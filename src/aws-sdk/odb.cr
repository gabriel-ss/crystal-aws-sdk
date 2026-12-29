require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./odb/service_error"
require "./odb/client"
{% if file_exists?(__DIR__ + "/odb/endpoint_resolver.cr") %}
  require "./odb/endpoint_resolver"
{% end %}
require "./odb/shapes"
require "./odb/paginators"

module AWS::Odb
  Log = AWS::Log.for(self)

  VERSION = "2024-08-20"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Odb::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/odb/odb.cr") %}
  require "./customizations/odb/odb"
{% end %}
