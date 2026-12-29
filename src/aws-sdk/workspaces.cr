require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./workspaces/service_error"
require "./workspaces/client"
{% if file_exists?(__DIR__ + "/workspaces/endpoint_resolver.cr") %}
  require "./workspaces/endpoint_resolver"
{% end %}
require "./workspaces/shapes"
require "./workspaces/paginators"

module AWS::WorkSpaces
  Log = AWS::Log.for(self)

  VERSION = "2015-04-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WorkSpaces::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/workspaces/workspaces.cr") %}
  require "./customizations/workspaces/workspaces"
{% end %}
