require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./evs/service_error"
require "./evs/client"
{% if file_exists?(__DIR__ + "/evs/endpoint_resolver.cr") %}
  require "./evs/endpoint_resolver"
{% end %}
require "./evs/shapes"
require "./evs/paginators"

module AWS::Evs
  Log = AWS::Log.for(self)

  VERSION = "2023-07-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Evs::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/evs/evs.cr") %}
  require "./customizations/evs/evs"
{% end %}
