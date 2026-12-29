require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./osis/service_error"
require "./osis/client"
{% if file_exists?(__DIR__ + "/osis/endpoint_resolver.cr") %}
  require "./osis/endpoint_resolver"
{% end %}
require "./osis/shapes"
require "./osis/paginators"

module AWS::OSIS
  Log = AWS::Log.for(self)

  VERSION = "2022-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::OSIS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/osis/osis.cr") %}
  require "./customizations/osis/osis"
{% end %}
