require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./novaact/service_error"
require "./novaact/client"
{% if file_exists?(__DIR__ + "/novaact/endpoint_resolver.cr") %}
  require "./novaact/endpoint_resolver"
{% end %}
require "./novaact/shapes"
require "./novaact/paginators"

module AWS::NovaAct
  Log = AWS::Log.for(self)

  VERSION = "2025-08-22"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::NovaAct::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/novaact/novaact.cr") %}
  require "./customizations/novaact/novaact"
{% end %}
