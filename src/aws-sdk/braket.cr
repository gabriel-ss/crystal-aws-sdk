require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./braket/service_error"
require "./braket/client"
{% if file_exists?(__DIR__ + "/braket/endpoint_resolver.cr") %}
  require "./braket/endpoint_resolver"
{% end %}
require "./braket/shapes"
require "./braket/paginators"

module AWS::Braket
  Log = AWS::Log.for(self)

  VERSION = "2019-09-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Braket::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/braket/braket.cr") %}
  require "./customizations/braket/braket"
{% end %}
