require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./schemas/service_error"
require "./schemas/client"
{% if file_exists?(__DIR__ + "/schemas/endpoint_resolver.cr") %}
  require "./schemas/endpoint_resolver"
{% end %}
require "./schemas/shapes"
require "./schemas/paginators"

module AWS::Schemas
  Log = AWS::Log.for(self)

  VERSION = "2019-12-02"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Schemas::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/schemas/schemas.cr") %}
  require "./customizations/schemas/schemas"
{% end %}
