require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./appconfigcloudextension/service_error"
require "./appconfigcloudextension/client"
{% if file_exists?(__DIR__ + "/appconfigcloudextension/endpoint_resolver.cr") %}
  require "./appconfigcloudextension/endpoint_resolver"
{% end %}
require "./appconfigcloudextension/shapes"
require "./appconfigcloudextension/paginators"

module AWS::AppConfigCloudExtension
  Log = AWS::Log.for(self)

  VERSION = "2024-10-09"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AppConfigCloudExtension::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/appconfigcloudextension/appconfigcloudextension.cr") %}
  require "./customizations/appconfigcloudextension/appconfigcloudextension"
{% end %}
