require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./route53resolver/service_error"
require "./route53resolver/client"
{% if file_exists?(__DIR__ + "/route53resolver/endpoint_resolver.cr") %}
  require "./route53resolver/endpoint_resolver"
{% end %}
require "./route53resolver/shapes"
require "./route53resolver/paginators"

module AWS::Route53Resolver
  Log = AWS::Log.for(self)

  VERSION = "2018-04-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Route53Resolver::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/route53resolver/route53resolver.cr") %}
  require "./customizations/route53resolver/route53resolver"
{% end %}
