require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./greengrassv2/service_error"
require "./greengrassv2/client"
{% if file_exists?(__DIR__ + "/greengrassv2/endpoint_resolver.cr") %}
  require "./greengrassv2/endpoint_resolver"
{% end %}
require "./greengrassv2/shapes"
require "./greengrassv2/paginators"

module AWS::GreengrassV2
  Log = AWS::Log.for(self)

  VERSION = "2020-11-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::GreengrassV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/greengrassv2/greengrassv2.cr") %}
  require "./customizations/greengrassv2/greengrassv2"
{% end %}
