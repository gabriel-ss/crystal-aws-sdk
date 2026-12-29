require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./configservice/service_error"
require "./configservice/client"
{% if file_exists?(__DIR__ + "/configservice/endpoint_resolver.cr") %}
  require "./configservice/endpoint_resolver"
{% end %}
require "./configservice/shapes"
require "./configservice/paginators"

module AWS::ConfigService
  Log = AWS::Log.for(self)

  VERSION = "2014-11-12"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ConfigService::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/configservice/configservice.cr") %}
  require "./customizations/configservice/configservice"
{% end %}
