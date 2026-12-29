require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./inspector/service_error"
require "./inspector/client"
{% if file_exists?(__DIR__ + "/inspector/endpoint_resolver.cr") %}
  require "./inspector/endpoint_resolver"
{% end %}
require "./inspector/shapes"
require "./inspector/paginators"

module AWS::Inspector
  Log = AWS::Log.for(self)

  VERSION = "2016-02-16"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Inspector::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/inspector/inspector.cr") %}
  require "./customizations/inspector/inspector"
{% end %}
