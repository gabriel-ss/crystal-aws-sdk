require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./fms/service_error"
require "./fms/client"
{% if file_exists?(__DIR__ + "/fms/endpoint_resolver.cr") %}
  require "./fms/endpoint_resolver"
{% end %}
require "./fms/shapes"
require "./fms/paginators"

module AWS::FMS
  Log = AWS::Log.for(self)

  VERSION = "2018-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::FMS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/fms/fms.cr") %}
  require "./customizations/fms/fms"
{% end %}
