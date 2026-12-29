require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./batch/service_error"
require "./batch/client"
{% if file_exists?(__DIR__ + "/batch/endpoint_resolver.cr") %}
  require "./batch/endpoint_resolver"
{% end %}
require "./batch/shapes"
require "./batch/paginators"

module AWS::Batch
  Log = AWS::Log.for(self)

  VERSION = "2016-08-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Batch::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/batch/batch.cr") %}
  require "./customizations/batch/batch"
{% end %}
