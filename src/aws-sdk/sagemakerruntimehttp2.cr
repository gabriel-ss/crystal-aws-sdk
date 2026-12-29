require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakerruntimehttp2/service_error"
require "./sagemakerruntimehttp2/client"
{% if file_exists?(__DIR__ + "/sagemakerruntimehttp2/endpoint_resolver.cr") %}
  require "./sagemakerruntimehttp2/endpoint_resolver"
{% end %}
require "./sagemakerruntimehttp2/shapes"
require "./sagemakerruntimehttp2/paginators"

module AWS::SageMakerRuntimeHTTP2
  Log = AWS::Log.for(self)

  VERSION = "2025-10-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMakerRuntimeHTTP2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakerruntimehttp2/sagemakerruntimehttp2.cr") %}
  require "./customizations/sagemakerruntimehttp2/sagemakerruntimehttp2"
{% end %}
