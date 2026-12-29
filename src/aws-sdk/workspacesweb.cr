require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./workspacesweb/service_error"
require "./workspacesweb/client"
{% if file_exists?(__DIR__ + "/workspacesweb/endpoint_resolver.cr") %}
  require "./workspacesweb/endpoint_resolver"
{% end %}
require "./workspacesweb/shapes"
require "./workspacesweb/paginators"

module AWS::WorkSpacesWeb
  Log = AWS::Log.for(self)

  VERSION = "2020-07-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WorkSpacesWeb::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/workspacesweb/workspacesweb.cr") %}
  require "./customizations/workspacesweb/workspacesweb"
{% end %}
