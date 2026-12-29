require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./workspacesinstances/service_error"
require "./workspacesinstances/client"
{% if file_exists?(__DIR__ + "/workspacesinstances/endpoint_resolver.cr") %}
  require "./workspacesinstances/endpoint_resolver"
{% end %}
require "./workspacesinstances/shapes"
require "./workspacesinstances/paginators"

module AWS::WorkspacesInstances
  Log = AWS::Log.for(self)

  VERSION = "2022-07-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WorkspacesInstances::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/workspacesinstances/workspacesinstances.cr") %}
  require "./customizations/workspacesinstances/workspacesinstances"
{% end %}
