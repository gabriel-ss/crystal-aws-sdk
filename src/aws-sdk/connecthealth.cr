require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./connecthealth/service_error"
require "./connecthealth/client"
{% if file_exists?(__DIR__ + "/connecthealth/endpoint_resolver.cr") %}
  require "./connecthealth/endpoint_resolver"
{% end %}
require "./connecthealth/shapes"
require "./connecthealth/paginators"

module AWS::ConnectHealth
  Log = AWS::Log.for(self)

  VERSION = "2025-01-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ConnectHealth::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/connecthealth/connecthealth.cr") %}
  require "./customizations/connecthealth/connecthealth"
{% end %}
