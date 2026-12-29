require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./servicequotas/service_error"
require "./servicequotas/client"
{% if file_exists?(__DIR__ + "/servicequotas/endpoint_resolver.cr") %}
  require "./servicequotas/endpoint_resolver"
{% end %}
require "./servicequotas/shapes"
require "./servicequotas/paginators"

module AWS::ServiceQuotas
  Log = AWS::Log.for(self)

  VERSION = "2019-06-24"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ServiceQuotas::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/servicequotas/servicequotas.cr") %}
  require "./customizations/servicequotas/servicequotas"
{% end %}
