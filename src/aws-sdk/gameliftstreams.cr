require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./gameliftstreams/service_error"
require "./gameliftstreams/client"
{% if file_exists?(__DIR__ + "/gameliftstreams/endpoint_resolver.cr") %}
  require "./gameliftstreams/endpoint_resolver"
{% end %}
require "./gameliftstreams/shapes"
require "./gameliftstreams/paginators"

module AWS::GameLiftStreams
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::GameLiftStreams::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/gameliftstreams/gameliftstreams.cr") %}
  require "./customizations/gameliftstreams/gameliftstreams"
{% end %}
