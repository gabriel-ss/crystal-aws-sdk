require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./credentialbroker/service_error"
require "./credentialbroker/client"
{% if file_exists?(__DIR__ + "/credentialbroker/endpoint_resolver.cr") %}
  require "./credentialbroker/endpoint_resolver"
{% end %}
require "./credentialbroker/shapes"
require "./credentialbroker/paginators"

module AWS::CredentialBroker
  Log = AWS::Log.for(self)

  VERSION = "2026-07-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CredentialBroker::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/credentialbroker/credentialbroker.cr") %}
  require "./customizations/credentialbroker/credentialbroker"
{% end %}
