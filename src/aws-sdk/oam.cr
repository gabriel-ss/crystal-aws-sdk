require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./oam/service_error"
require "./oam/client"
{% if file_exists?(__DIR__ + "/oam/endpoint_resolver.cr") %}
  require "./oam/endpoint_resolver"
{% end %}
require "./oam/shapes"
require "./oam/paginators"

module AWS::OAM
  Log = AWS::Log.for(self)

  VERSION = "2022-06-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::OAM::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/oam/oam.cr") %}
  require "./customizations/oam/oam"
{% end %}
