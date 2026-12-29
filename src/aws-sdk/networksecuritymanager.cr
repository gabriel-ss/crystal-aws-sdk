require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./networksecuritymanager/service_error"
require "./networksecuritymanager/client"
{% if file_exists?(__DIR__ + "/networksecuritymanager/endpoint_resolver.cr") %}
  require "./networksecuritymanager/endpoint_resolver"
{% end %}
require "./networksecuritymanager/shapes"
require "./networksecuritymanager/paginators"

module AWS::NetworkSecurityManager
  Log = AWS::Log.for(self)

  VERSION = "2025-10-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::NetworkSecurityManager::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/networksecuritymanager/networksecuritymanager.cr") %}
  require "./customizations/networksecuritymanager/networksecuritymanager"
{% end %}
