require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./applicationdiscoveryservice/service_error"
require "./applicationdiscoveryservice/client"
{% if file_exists?(__DIR__ + "/applicationdiscoveryservice/endpoint_resolver.cr") %}
  require "./applicationdiscoveryservice/endpoint_resolver"
{% end %}
require "./applicationdiscoveryservice/shapes"
require "./applicationdiscoveryservice/paginators"

module AWS::ApplicationDiscoveryService
  Log = AWS::Log.for(self)

  VERSION = "2015-11-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ApplicationDiscoveryService::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/applicationdiscoveryservice/applicationdiscoveryservice.cr") %}
  require "./customizations/applicationdiscoveryservice/applicationdiscoveryservice"
{% end %}
