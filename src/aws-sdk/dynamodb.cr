require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./dynamodb/service_error"
require "./dynamodb/client"
{% if file_exists?(__DIR__ + "/dynamodb/endpoint_resolver.cr") %}
  require "./dynamodb/endpoint_resolver"
{% end %}
require "./dynamodb/shapes"
require "./dynamodb/paginators"

module AWS::DynamoDB
  Log = AWS::Log.for(self)

  VERSION = "2012-08-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DynamoDB::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/dynamodb/dynamodb.cr") %}
  require "./customizations/dynamodb/dynamodb"
{% end %}
