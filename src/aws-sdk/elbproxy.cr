require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./elbproxy/service_error"
require "./elbproxy/client"
{% if file_exists?(__DIR__ + "/elbproxy/endpoint_resolver.cr") %}
  require "./elbproxy/endpoint_resolver"
{% end %}
require "./elbproxy/shapes"
require "./elbproxy/paginators"

module AWS::ELBProxy
  Log = AWS::Log.for(self)

  VERSION = "2026-11-20"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ELBProxy::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/elbproxy/elbproxy.cr") %}
  require "./customizations/elbproxy/elbproxy"
{% end %}
