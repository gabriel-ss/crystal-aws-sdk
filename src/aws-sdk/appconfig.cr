require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./appconfig/service_error"
require "./appconfig/client"
{% if file_exists?(__DIR__ + "/appconfig/endpoint_resolver.cr") %}
  require "./appconfig/endpoint_resolver"
{% end %}
require "./appconfig/shapes"
require "./appconfig/paginators"

module AWS::AppConfig
  Log = AWS::Log.for(self)

  VERSION = "2019-10-09"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AppConfig::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/appconfig/appconfig.cr") %}
  require "./customizations/appconfig/appconfig"
{% end %}
