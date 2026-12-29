require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./groundstation/service_error"
require "./groundstation/client"
{% if file_exists?(__DIR__ + "/groundstation/endpoint_resolver.cr") %}
  require "./groundstation/endpoint_resolver"
{% end %}
require "./groundstation/shapes"
require "./groundstation/paginators"

module AWS::GroundStation
  Log = AWS::Log.for(self)

  VERSION = "2019-05-23"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::GroundStation::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/groundstation/groundstation.cr") %}
  require "./customizations/groundstation/groundstation"
{% end %}
