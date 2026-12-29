require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mwaa/service_error"
require "./mwaa/client"
{% if file_exists?(__DIR__ + "/mwaa/endpoint_resolver.cr") %}
  require "./mwaa/endpoint_resolver"
{% end %}
require "./mwaa/shapes"
require "./mwaa/paginators"

module AWS::MWAA
  Log = AWS::Log.for(self)

  VERSION = "2020-07-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MWAA::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mwaa/mwaa.cr") %}
  require "./customizations/mwaa/mwaa"
{% end %}
