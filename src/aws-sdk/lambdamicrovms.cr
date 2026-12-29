require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./lambdamicrovms/service_error"
require "./lambdamicrovms/client"
{% if file_exists?(__DIR__ + "/lambdamicrovms/endpoint_resolver.cr") %}
  require "./lambdamicrovms/endpoint_resolver"
{% end %}
require "./lambdamicrovms/shapes"
require "./lambdamicrovms/paginators"

module AWS::LambdaMicrovms
  Log = AWS::Log.for(self)

  VERSION = "2025-09-09"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::LambdaMicrovms::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/lambdamicrovms/lambdamicrovms.cr") %}
  require "./customizations/lambdamicrovms/lambdamicrovms"
{% end %}
