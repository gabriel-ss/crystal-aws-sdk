require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./apiportal/service_error"
require "./apiportal/client"
{% if file_exists?(__DIR__ + "/apiportal/endpoint_resolver.cr") %}
  require "./apiportal/endpoint_resolver"
{% end %}
require "./apiportal/shapes"
require "./apiportal/paginators"

module AWS::APIPortal
  Log = AWS::Log.for(self)

  VERSION = "2026-04-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::APIPortal::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/apiportal/apiportal.cr") %}
  require "./customizations/apiportal/apiportal"
{% end %}
