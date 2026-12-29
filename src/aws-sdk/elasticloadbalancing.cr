require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./elasticloadbalancing/service_error"
require "./elasticloadbalancing/client"
{% if file_exists?(__DIR__ + "/elasticloadbalancing/endpoint_resolver.cr") %}
  require "./elasticloadbalancing/endpoint_resolver"
{% end %}
require "./elasticloadbalancing/shapes"
require "./elasticloadbalancing/paginators"

module AWS::ElasticLoadBalancing
  Log = AWS::Log.for(self)

  VERSION = "2012-06-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ElasticLoadBalancing::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/elasticloadbalancing/elasticloadbalancing.cr") %}
  require "./customizations/elasticloadbalancing/elasticloadbalancing"
{% end %}
