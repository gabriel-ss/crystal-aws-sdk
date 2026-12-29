require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./wickr/service_error"
require "./wickr/client"
{% if file_exists?(__DIR__ + "/wickr/endpoint_resolver.cr") %}
  require "./wickr/endpoint_resolver"
{% end %}
require "./wickr/shapes"
require "./wickr/paginators"

module AWS::Wickr
  Log = AWS::Log.for(self)

  VERSION = "2024-02-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Wickr::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/wickr/wickr.cr") %}
  require "./customizations/wickr/wickr"
{% end %}
