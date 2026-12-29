require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./keyspacesstreams/service_error"
require "./keyspacesstreams/client"
{% if file_exists?(__DIR__ + "/keyspacesstreams/endpoint_resolver.cr") %}
  require "./keyspacesstreams/endpoint_resolver"
{% end %}
require "./keyspacesstreams/shapes"
require "./keyspacesstreams/paginators"

module AWS::KeyspacesStreams
  Log = AWS::Log.for(self)

  VERSION = "2024-09-09"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KeyspacesStreams::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/keyspacesstreams/keyspacesstreams.cr") %}
  require "./customizations/keyspacesstreams/keyspacesstreams"
{% end %}
