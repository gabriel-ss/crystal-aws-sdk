require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./chimesdkmediapipelines/service_error"
require "./chimesdkmediapipelines/client"
{% if file_exists?(__DIR__ + "/chimesdkmediapipelines/endpoint_resolver.cr") %}
  require "./chimesdkmediapipelines/endpoint_resolver"
{% end %}
require "./chimesdkmediapipelines/shapes"
require "./chimesdkmediapipelines/paginators"

module AWS::ChimeSDKMediaPipelines
  Log = AWS::Log.for(self)

  VERSION = "2021-07-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ChimeSDKMediaPipelines::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/chimesdkmediapipelines/chimesdkmediapipelines.cr") %}
  require "./customizations/chimesdkmediapipelines/chimesdkmediapipelines"
{% end %}
