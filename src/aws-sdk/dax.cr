require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./dax/service_error"
require "./dax/client"
{% if file_exists?(__DIR__ + "/dax/endpoint_resolver.cr") %}
  require "./dax/endpoint_resolver"
{% end %}
require "./dax/shapes"
require "./dax/paginators"

module AWS::DAX
  Log = AWS::Log.for(self)

  VERSION = "2017-04-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DAX::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/dax/dax.cr") %}
  require "./customizations/dax/dax"
{% end %}
