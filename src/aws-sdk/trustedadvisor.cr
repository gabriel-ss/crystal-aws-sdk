require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./trustedadvisor/service_error"
require "./trustedadvisor/client"
{% if file_exists?(__DIR__ + "/trustedadvisor/endpoint_resolver.cr") %}
  require "./trustedadvisor/endpoint_resolver"
{% end %}
require "./trustedadvisor/shapes"
require "./trustedadvisor/paginators"

module AWS::TrustedAdvisor
  Log = AWS::Log.for(self)

  VERSION = "2022-09-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::TrustedAdvisor::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/trustedadvisor/trustedadvisor.cr") %}
  require "./customizations/trustedadvisor/trustedadvisor"
{% end %}
