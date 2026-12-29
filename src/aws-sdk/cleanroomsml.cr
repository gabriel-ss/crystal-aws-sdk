require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cleanroomsml/service_error"
require "./cleanroomsml/client"
{% if file_exists?(__DIR__ + "/cleanroomsml/endpoint_resolver.cr") %}
  require "./cleanroomsml/endpoint_resolver"
{% end %}
require "./cleanroomsml/shapes"
require "./cleanroomsml/paginators"

module AWS::CleanRoomsML
  Log = AWS::Log.for(self)

  VERSION = "2023-09-06"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CleanRoomsML::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cleanroomsml/cleanroomsml.cr") %}
  require "./customizations/cleanroomsml/cleanroomsml"
{% end %}
