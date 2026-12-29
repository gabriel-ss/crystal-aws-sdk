require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./acmpca/service_error"
require "./acmpca/client"
{% if file_exists?(__DIR__ + "/acmpca/endpoint_resolver.cr") %}
  require "./acmpca/endpoint_resolver"
{% end %}
require "./acmpca/shapes"
require "./acmpca/paginators"

module AWS::ACMPCA
  Log = AWS::Log.for(self)

  VERSION = "2017-08-22"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ACMPCA::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/acmpca/acmpca.cr") %}
  require "./customizations/acmpca/acmpca"
{% end %}
