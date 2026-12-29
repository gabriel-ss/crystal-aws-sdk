require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./signer/service_error"
require "./signer/client"
{% if file_exists?(__DIR__ + "/signer/endpoint_resolver.cr") %}
  require "./signer/endpoint_resolver"
{% end %}
require "./signer/shapes"
require "./signer/paginators"

module AWS::Signer
  Log = AWS::Log.for(self)

  VERSION = "2017-08-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Signer::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/signer/signer.cr") %}
  require "./customizations/signer/signer"
{% end %}
