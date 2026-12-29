require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./shield/service_error"
require "./shield/client"
{% if file_exists?(__DIR__ + "/shield/endpoint_resolver.cr") %}
  require "./shield/endpoint_resolver"
{% end %}
require "./shield/shapes"
require "./shield/paginators"

module AWS::Shield
  Log = AWS::Log.for(self)

  VERSION = "2016-06-02"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Shield::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/shield/shield.cr") %}
  require "./customizations/shield/shield"
{% end %}
