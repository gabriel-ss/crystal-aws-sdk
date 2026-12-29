require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./apigatewayv2/service_error"
require "./apigatewayv2/client"
{% if file_exists?(__DIR__ + "/apigatewayv2/endpoint_resolver.cr") %}
  require "./apigatewayv2/endpoint_resolver"
{% end %}
require "./apigatewayv2/shapes"
require "./apigatewayv2/paginators"

module AWS::ApiGatewayV2
  Log = AWS::Log.for(self)

  VERSION = "2018-11-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ApiGatewayV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/apigatewayv2/apigatewayv2.cr") %}
  require "./customizations/apigatewayv2/apigatewayv2"
{% end %}
