require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./securityir/service_error"
require "./securityir/client"
{% if file_exists?(__DIR__ + "/securityir/endpoint_resolver.cr") %}
  require "./securityir/endpoint_resolver"
{% end %}
require "./securityir/shapes"
require "./securityir/paginators"

module AWS::SecurityIR
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SecurityIR::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/securityir/securityir.cr") %}
  require "./customizations/securityir/securityir"
{% end %}
