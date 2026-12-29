require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./emrcontainers/service_error"
require "./emrcontainers/client"
{% if file_exists?(__DIR__ + "/emrcontainers/endpoint_resolver.cr") %}
  require "./emrcontainers/endpoint_resolver"
{% end %}
require "./emrcontainers/shapes"
require "./emrcontainers/paginators"

module AWS::EMRContainers
  Log = AWS::Log.for(self)

  VERSION = "2020-10-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EMRContainers::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/emrcontainers/emrcontainers.cr") %}
  require "./customizations/emrcontainers/emrcontainers"
{% end %}
