require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./opensearchmemory/service_error"
require "./opensearchmemory/client"
{% if file_exists?(__DIR__ + "/opensearchmemory/endpoint_resolver.cr") %}
  require "./opensearchmemory/endpoint_resolver"
{% end %}
require "./opensearchmemory/shapes"
require "./opensearchmemory/paginators"

module AWS::OpenSearchMemory
  Log = AWS::Log.for(self)

  VERSION = "2026-08-24"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::OpenSearchMemory::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/opensearchmemory/opensearchmemory.cr") %}
  require "./customizations/opensearchmemory/opensearchmemory"
{% end %}
