require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./drs/service_error"
require "./drs/client"
{% if file_exists?(__DIR__ + "/drs/endpoint_resolver.cr") %}
  require "./drs/endpoint_resolver"
{% end %}
require "./drs/shapes"
require "./drs/paginators"

module AWS::Drs
  Log = AWS::Log.for(self)

  VERSION = "2020-02-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Drs::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/drs/drs.cr") %}
  require "./customizations/drs/drs"
{% end %}
