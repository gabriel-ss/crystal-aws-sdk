require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./appintegrations/service_error"
require "./appintegrations/client"
{% if file_exists?(__DIR__ + "/appintegrations/endpoint_resolver.cr") %}
  require "./appintegrations/endpoint_resolver"
{% end %}
require "./appintegrations/shapes"
require "./appintegrations/paginators"

module AWS::AppIntegrations
  Log = AWS::Log.for(self)

  VERSION = "2020-07-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AppIntegrations::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/appintegrations/appintegrations.cr") %}
  require "./customizations/appintegrations/appintegrations"
{% end %}
