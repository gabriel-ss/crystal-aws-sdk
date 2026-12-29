require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./acm/service_error"
require "./acm/client"
{% if file_exists?(__DIR__ + "/acm/endpoint_resolver.cr") %}
  require "./acm/endpoint_resolver"
{% end %}
require "./acm/shapes"
require "./acm/paginators"

module AWS::ACM
  Log = AWS::Log.for(self)

  VERSION = "2015-12-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ACM::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/acm/acm.cr") %}
  require "./customizations/acm/acm"
{% end %}
