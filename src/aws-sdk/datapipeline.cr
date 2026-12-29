require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./datapipeline/service_error"
require "./datapipeline/client"
{% if file_exists?(__DIR__ + "/datapipeline/endpoint_resolver.cr") %}
  require "./datapipeline/endpoint_resolver"
{% end %}
require "./datapipeline/shapes"
require "./datapipeline/paginators"

module AWS::DataPipeline
  Log = AWS::Log.for(self)

  VERSION = "2012-10-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DataPipeline::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/datapipeline/datapipeline.cr") %}
  require "./customizations/datapipeline/datapipeline"
{% end %}
