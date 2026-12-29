require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ecs/service_error"
require "./ecs/client"
{% if file_exists?(__DIR__ + "/ecs/endpoint_resolver.cr") %}
  require "./ecs/endpoint_resolver"
{% end %}
require "./ecs/shapes"
require "./ecs/paginators"

module AWS::ECS
  Log = AWS::Log.for(self)

  VERSION = "2014-11-13"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ECS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ecs/ecs.cr") %}
  require "./customizations/ecs/ecs"
{% end %}
