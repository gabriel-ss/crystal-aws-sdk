require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cleanrooms/service_error"
require "./cleanrooms/client"
{% if file_exists?(__DIR__ + "/cleanrooms/endpoint_resolver.cr") %}
  require "./cleanrooms/endpoint_resolver"
{% end %}
require "./cleanrooms/shapes"
require "./cleanrooms/paginators"

module AWS::CleanRooms
  Log = AWS::Log.for(self)

  VERSION = "2022-02-17"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CleanRooms::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cleanrooms/cleanrooms.cr") %}
  require "./customizations/cleanrooms/cleanrooms"
{% end %}
