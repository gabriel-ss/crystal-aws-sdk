require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./quicksight/service_error"
require "./quicksight/client"
{% if file_exists?(__DIR__ + "/quicksight/endpoint_resolver.cr") %}
  require "./quicksight/endpoint_resolver"
{% end %}
require "./quicksight/shapes"
require "./quicksight/paginators"

module AWS::QuickSight
  Log = AWS::Log.for(self)

  VERSION = "2018-04-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::QuickSight::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/quicksight/quicksight.cr") %}
  require "./customizations/quicksight/quicksight"
{% end %}
