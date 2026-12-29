require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./lambdacore/service_error"
require "./lambdacore/client"
{% if file_exists?(__DIR__ + "/lambdacore/endpoint_resolver.cr") %}
  require "./lambdacore/endpoint_resolver"
{% end %}
require "./lambdacore/shapes"
require "./lambdacore/paginators"

module AWS::LambdaCore
  Log = AWS::Log.for(self)

  VERSION = "2026-04-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::LambdaCore::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/lambdacore/lambdacore.cr") %}
  require "./customizations/lambdacore/lambdacore"
{% end %}
