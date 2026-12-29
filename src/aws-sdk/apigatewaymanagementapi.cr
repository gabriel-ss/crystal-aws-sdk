require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./apigatewaymanagementapi/service_error"
require "./apigatewaymanagementapi/client"
{% if file_exists?(__DIR__ + "/apigatewaymanagementapi/endpoint_resolver.cr") %}
  require "./apigatewaymanagementapi/endpoint_resolver"
{% end %}
require "./apigatewaymanagementapi/shapes"
require "./apigatewaymanagementapi/paginators"

module AWS::ApiGatewayManagementApi
  Log = AWS::Log.for(self)

  VERSION = "2018-11-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ApiGatewayManagementApi::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/apigatewaymanagementapi/apigatewaymanagementapi.cr") %}
  require "./customizations/apigatewaymanagementapi/apigatewaymanagementapi"
{% end %}
