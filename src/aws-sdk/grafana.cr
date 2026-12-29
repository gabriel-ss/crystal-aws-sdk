require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./grafana/service_error"
require "./grafana/client"
{% if file_exists?(__DIR__ + "/grafana/endpoint_resolver.cr") %}
  require "./grafana/endpoint_resolver"
{% end %}
require "./grafana/shapes"
require "./grafana/paginators"

module AWS::Grafana
  Log = AWS::Log.for(self)

  VERSION = "2020-08-18"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Grafana::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/grafana/grafana.cr") %}
  require "./customizations/grafana/grafana"
{% end %}
