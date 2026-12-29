require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./lambda/service_error"
require "./lambda/client"
{% if file_exists?(__DIR__ + "/lambda/endpoint_resolver.cr") %}
  require "./lambda/endpoint_resolver"
{% end %}
require "./lambda/shapes"
require "./lambda/paginators"

module AWS::Lambda
  Log = AWS::Log.for(self)

  VERSION = "2015-03-31"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Lambda::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/lambda/lambda.cr") %}
  require "./customizations/lambda/lambda"
{% end %}
