require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./servicediscovery/service_error"
require "./servicediscovery/client"
{% if file_exists?(__DIR__ + "/servicediscovery/endpoint_resolver.cr") %}
  require "./servicediscovery/endpoint_resolver"
{% end %}
require "./servicediscovery/shapes"
require "./servicediscovery/paginators"

module AWS::ServiceDiscovery
  Log = AWS::Log.for(self)

  VERSION = "2017-03-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ServiceDiscovery::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/servicediscovery/servicediscovery.cr") %}
  require "./customizations/servicediscovery/servicediscovery"
{% end %}
