require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./lambdaweb/service_error"
require "./lambdaweb/client"
{% if file_exists?(__DIR__ + "/lambdaweb/endpoint_resolver.cr") %}
  require "./lambdaweb/endpoint_resolver"
{% end %}
require "./lambdaweb/shapes"
require "./lambdaweb/paginators"

module AWS::LambdaWeb
  Log = AWS::Log.for(self)

  VERSION = "2025-03-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::LambdaWeb::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/lambdaweb/lambdaweb.cr") %}
  require "./customizations/lambdaweb/lambdaweb"
{% end %}
