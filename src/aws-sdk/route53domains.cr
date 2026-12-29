require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./route53domains/service_error"
require "./route53domains/client"
{% if file_exists?(__DIR__ + "/route53domains/endpoint_resolver.cr") %}
  require "./route53domains/endpoint_resolver"
{% end %}
require "./route53domains/shapes"
require "./route53domains/paginators"

module AWS::Route53Domains
  Log = AWS::Log.for(self)

  VERSION = "2014-05-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Route53Domains::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/route53domains/route53domains.cr") %}
  require "./customizations/route53domains/route53domains"
{% end %}
