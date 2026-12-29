require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sesv2/service_error"
require "./sesv2/client"
{% if file_exists?(__DIR__ + "/sesv2/endpoint_resolver.cr") %}
  require "./sesv2/endpoint_resolver"
{% end %}
require "./sesv2/shapes"
require "./sesv2/paginators"

module AWS::SESV2
  Log = AWS::Log.for(self)

  VERSION = "2019-09-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SESV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sesv2/sesv2.cr") %}
  require "./customizations/sesv2/sesv2"
{% end %}
