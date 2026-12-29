require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./memorydb/service_error"
require "./memorydb/client"
{% if file_exists?(__DIR__ + "/memorydb/endpoint_resolver.cr") %}
  require "./memorydb/endpoint_resolver"
{% end %}
require "./memorydb/shapes"
require "./memorydb/paginators"

module AWS::MemoryDB
  Log = AWS::Log.for(self)

  VERSION = "2021-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MemoryDB::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/memorydb/memorydb.cr") %}
  require "./customizations/memorydb/memorydb"
{% end %}
