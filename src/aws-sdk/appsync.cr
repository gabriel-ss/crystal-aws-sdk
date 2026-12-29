require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./appsync/service_error"
require "./appsync/client"
{% if file_exists?(__DIR__ + "/appsync/endpoint_resolver.cr") %}
  require "./appsync/endpoint_resolver"
{% end %}
require "./appsync/shapes"
require "./appsync/paginators"

module AWS::AppSync
  Log = AWS::Log.for(self)

  VERSION = "2017-07-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AppSync::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/appsync/appsync.cr") %}
  require "./customizations/appsync/appsync"
{% end %}
