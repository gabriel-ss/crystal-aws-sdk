require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./resourcegroups/service_error"
require "./resourcegroups/client"
{% if file_exists?(__DIR__ + "/resourcegroups/endpoint_resolver.cr") %}
  require "./resourcegroups/endpoint_resolver"
{% end %}
require "./resourcegroups/shapes"
require "./resourcegroups/paginators"

module AWS::ResourceGroups
  Log = AWS::Log.for(self)

  VERSION = "2017-11-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ResourceGroups::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/resourcegroups/resourcegroups.cr") %}
  require "./customizations/resourcegroups/resourcegroups"
{% end %}
