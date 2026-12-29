require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./identitystore/service_error"
require "./identitystore/client"
{% if file_exists?(__DIR__ + "/identitystore/endpoint_resolver.cr") %}
  require "./identitystore/endpoint_resolver"
{% end %}
require "./identitystore/shapes"
require "./identitystore/paginators"

module AWS::IdentityStore
  Log = AWS::Log.for(self)

  VERSION = "2020-06-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IdentityStore::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/identitystore/identitystore.cr") %}
  require "./customizations/identitystore/identitystore"
{% end %}
