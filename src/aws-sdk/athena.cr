require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./athena/service_error"
require "./athena/client"
{% if file_exists?(__DIR__ + "/athena/endpoint_resolver.cr") %}
  require "./athena/endpoint_resolver"
{% end %}
require "./athena/shapes"
require "./athena/paginators"

module AWS::Athena
  Log = AWS::Log.for(self)

  VERSION = "2017-05-18"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Athena::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/athena/athena.cr") %}
  require "./customizations/athena/athena"
{% end %}
