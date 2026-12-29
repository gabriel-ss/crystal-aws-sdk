require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./workspacesthinclient/service_error"
require "./workspacesthinclient/client"
{% if file_exists?(__DIR__ + "/workspacesthinclient/endpoint_resolver.cr") %}
  require "./workspacesthinclient/endpoint_resolver"
{% end %}
require "./workspacesthinclient/shapes"
require "./workspacesthinclient/paginators"

module AWS::WorkSpacesThinClient
  Log = AWS::Log.for(self)

  VERSION = "2023-08-22"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WorkSpacesThinClient::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/workspacesthinclient/workspacesthinclient.cr") %}
  require "./customizations/workspacesthinclient/workspacesthinclient"
{% end %}
