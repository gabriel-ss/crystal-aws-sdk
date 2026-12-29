require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./elasticloadbalancingv2/service_error"
require "./elasticloadbalancingv2/client"
{% if file_exists?(__DIR__ + "/elasticloadbalancingv2/endpoint_resolver.cr") %}
  require "./elasticloadbalancingv2/endpoint_resolver"
{% end %}
require "./elasticloadbalancingv2/shapes"
require "./elasticloadbalancingv2/paginators"

module AWS::ElasticLoadBalancingV2
  Log = AWS::Log.for(self)

  VERSION = "2015-12-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ElasticLoadBalancingV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/elasticloadbalancingv2/elasticloadbalancingv2.cr") %}
  require "./customizations/elasticloadbalancingv2/elasticloadbalancingv2"
{% end %}
