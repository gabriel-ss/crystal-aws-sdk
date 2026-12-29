require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./fsx/service_error"
require "./fsx/client"
{% if file_exists?(__DIR__ + "/fsx/endpoint_resolver.cr") %}
  require "./fsx/endpoint_resolver"
{% end %}
require "./fsx/shapes"
require "./fsx/paginators"

module AWS::FSx
  Log = AWS::Log.for(self)

  VERSION = "2018-03-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::FSx::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/fsx/fsx.cr") %}
  require "./customizations/fsx/fsx"
{% end %}
