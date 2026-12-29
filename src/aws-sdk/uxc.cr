require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./uxc/service_error"
require "./uxc/client"
{% if file_exists?(__DIR__ + "/uxc/endpoint_resolver.cr") %}
  require "./uxc/endpoint_resolver"
{% end %}
require "./uxc/shapes"
require "./uxc/paginators"

module AWS::Uxc
  Log = AWS::Log.for(self)

  VERSION = "2024-07-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Uxc::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/uxc/uxc.cr") %}
  require "./customizations/uxc/uxc"
{% end %}
