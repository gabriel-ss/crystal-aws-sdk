require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./coda/service_error"
require "./coda/client"
{% if file_exists?(__DIR__ + "/coda/endpoint_resolver.cr") %}
  require "./coda/endpoint_resolver"
{% end %}
require "./coda/shapes"
require "./coda/paginators"

module AWS::CODA
  Log = AWS::Log.for(self)

  VERSION = "2026-10-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CODA::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/coda/coda.cr") %}
  require "./customizations/coda/coda"
{% end %}
