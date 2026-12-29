require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./agentregistry/service_error"
require "./agentregistry/client"
{% if file_exists?(__DIR__ + "/agentregistry/endpoint_resolver.cr") %}
  require "./agentregistry/endpoint_resolver"
{% end %}
require "./agentregistry/shapes"
require "./agentregistry/paginators"

module AWS::AgentRegistry
  Log = AWS::Log.for(self)

  VERSION = "2025-12-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AgentRegistry::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/agentregistry/agentregistry.cr") %}
  require "./customizations/agentregistry/agentregistry"
{% end %}
