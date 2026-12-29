require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./deadline/service_error"
require "./deadline/client"
{% if file_exists?(__DIR__ + "/deadline/endpoint_resolver.cr") %}
  require "./deadline/endpoint_resolver"
{% end %}
require "./deadline/shapes"
require "./deadline/paginators"

module AWS::Deadline
  Log = AWS::Log.for(self)

  VERSION = "2023-10-12"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Deadline::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/deadline/deadline.cr") %}
  require "./customizations/deadline/deadline"
{% end %}
