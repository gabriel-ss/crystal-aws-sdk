require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./amplifygen3/service_error"
require "./amplifygen3/client"
{% if file_exists?(__DIR__ + "/amplifygen3/endpoint_resolver.cr") %}
  require "./amplifygen3/endpoint_resolver"
{% end %}
require "./amplifygen3/shapes"
require "./amplifygen3/paginators"

module AWS::AmplifyGen3
  Log = AWS::Log.for(self)

  VERSION = "2025-09-18"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AmplifyGen3::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/amplifygen3/amplifygen3.cr") %}
  require "./customizations/amplifygen3/amplifygen3"
{% end %}
