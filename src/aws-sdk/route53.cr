require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./route53/service_error"
require "./route53/client"
{% if file_exists?(__DIR__ + "/route53/endpoint_resolver.cr") %}
  require "./route53/endpoint_resolver"
{% end %}
require "./route53/shapes"
require "./route53/paginators"

module AWS::Route53
  Log = AWS::Log.for(self)

  VERSION = "2013-04-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Route53::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/route53/route53.cr") %}
  require "./customizations/route53/route53"
{% end %}
