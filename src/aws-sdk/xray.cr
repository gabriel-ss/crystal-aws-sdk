require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./xray/service_error"
require "./xray/client"
{% if file_exists?(__DIR__ + "/xray/endpoint_resolver.cr") %}
  require "./xray/endpoint_resolver"
{% end %}
require "./xray/shapes"
require "./xray/paginators"

module AWS::XRay
  Log = AWS::Log.for(self)

  VERSION = "2016-04-12"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::XRay::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/xray/xray.cr") %}
  require "./customizations/xray/xray"
{% end %}
