require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./keyspaces/service_error"
require "./keyspaces/client"
{% if file_exists?(__DIR__ + "/keyspaces/endpoint_resolver.cr") %}
  require "./keyspaces/endpoint_resolver"
{% end %}
require "./keyspaces/shapes"
require "./keyspaces/paginators"

module AWS::Keyspaces
  Log = AWS::Log.for(self)

  VERSION = "2022-02-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Keyspaces::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/keyspaces/keyspaces.cr") %}
  require "./customizations/keyspaces/keyspaces"
{% end %}
