require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./simpledbv2/service_error"
require "./simpledbv2/client"
{% if file_exists?(__DIR__ + "/simpledbv2/endpoint_resolver.cr") %}
  require "./simpledbv2/endpoint_resolver"
{% end %}
require "./simpledbv2/shapes"
require "./simpledbv2/paginators"

module AWS::SimpleDBv2
  Log = AWS::Log.for(self)

  VERSION = "2025-09-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SimpleDBv2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/simpledbv2/simpledbv2.cr") %}
  require "./customizations/simpledbv2/simpledbv2"
{% end %}
