require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mgn/service_error"
require "./mgn/client"
{% if file_exists?(__DIR__ + "/mgn/endpoint_resolver.cr") %}
  require "./mgn/endpoint_resolver"
{% end %}
require "./mgn/shapes"
require "./mgn/paginators"

module AWS::Mgn
  Log = AWS::Log.for(self)

  VERSION = "2020-02-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Mgn::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mgn/mgn.cr") %}
  require "./customizations/mgn/mgn"
{% end %}
