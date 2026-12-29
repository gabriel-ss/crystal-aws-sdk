require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./pi/service_error"
require "./pi/client"
{% if file_exists?(__DIR__ + "/pi/endpoint_resolver.cr") %}
  require "./pi/endpoint_resolver"
{% end %}
require "./pi/shapes"
require "./pi/paginators"

module AWS::PI
  Log = AWS::Log.for(self)

  VERSION = "2018-02-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PI::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/pi/pi.cr") %}
  require "./customizations/pi/pi"
{% end %}
