require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./apigateway/service_error"
require "./apigateway/client"
{% if file_exists?(__DIR__ + "/apigateway/endpoint_resolver.cr") %}
  require "./apigateway/endpoint_resolver"
{% end %}
require "./apigateway/shapes"
require "./apigateway/paginators"

module AWS::APIGateway
  Log = AWS::Log.for(self)

  VERSION = "2015-07-09"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::APIGateway::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/apigateway/apigateway.cr") %}
  require "./customizations/apigateway/apigateway"
{% end %}
