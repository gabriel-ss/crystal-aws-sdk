require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./lexruntimeservice/service_error"
require "./lexruntimeservice/client"
{% if file_exists?(__DIR__ + "/lexruntimeservice/endpoint_resolver.cr") %}
  require "./lexruntimeservice/endpoint_resolver"
{% end %}
require "./lexruntimeservice/shapes"
require "./lexruntimeservice/paginators"

module AWS::LexRuntimeService
  Log = AWS::Log.for(self)

  VERSION = "2016-11-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::LexRuntimeService::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/lexruntimeservice/lexruntimeservice.cr") %}
  require "./customizations/lexruntimeservice/lexruntimeservice"
{% end %}
