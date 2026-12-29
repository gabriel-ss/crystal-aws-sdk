require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./route53globalresolver/service_error"
require "./route53globalresolver/client"
{% if file_exists?(__DIR__ + "/route53globalresolver/endpoint_resolver.cr") %}
  require "./route53globalresolver/endpoint_resolver"
{% end %}
require "./route53globalresolver/shapes"
require "./route53globalresolver/paginators"

module AWS::Route53GlobalResolver
  Log = AWS::Log.for(self)

  VERSION = "2022-09-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Route53GlobalResolver::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/route53globalresolver/route53globalresolver.cr") %}
  require "./customizations/route53globalresolver/route53globalresolver"
{% end %}
