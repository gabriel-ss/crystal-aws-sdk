require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./b2bi/service_error"
require "./b2bi/client"
{% if file_exists?(__DIR__ + "/b2bi/endpoint_resolver.cr") %}
  require "./b2bi/endpoint_resolver"
{% end %}
require "./b2bi/shapes"
require "./b2bi/paginators"

module AWS::B2bi
  Log = AWS::Log.for(self)

  VERSION = "2022-06-23"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::B2bi::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/b2bi/b2bi.cr") %}
  require "./customizations/b2bi/b2bi"
{% end %}
