require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./resourceexplorer2/service_error"
require "./resourceexplorer2/client"
{% if file_exists?(__DIR__ + "/resourceexplorer2/endpoint_resolver.cr") %}
  require "./resourceexplorer2/endpoint_resolver"
{% end %}
require "./resourceexplorer2/shapes"
require "./resourceexplorer2/paginators"

module AWS::ResourceExplorer2
  Log = AWS::Log.for(self)

  VERSION = "2022-07-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ResourceExplorer2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/resourceexplorer2/resourceexplorer2.cr") %}
  require "./customizations/resourceexplorer2/resourceexplorer2"
{% end %}
