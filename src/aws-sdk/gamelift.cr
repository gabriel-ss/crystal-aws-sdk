require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./gamelift/service_error"
require "./gamelift/client"
{% if file_exists?(__DIR__ + "/gamelift/endpoint_resolver.cr") %}
  require "./gamelift/endpoint_resolver"
{% end %}
require "./gamelift/shapes"
require "./gamelift/paginators"

module AWS::GameLift
  Log = AWS::Log.for(self)

  VERSION = "2015-10-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::GameLift::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/gamelift/gamelift.cr") %}
  require "./customizations/gamelift/gamelift"
{% end %}
