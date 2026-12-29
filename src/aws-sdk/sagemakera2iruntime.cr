require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakera2iruntime/service_error"
require "./sagemakera2iruntime/client"
{% if file_exists?(__DIR__ + "/sagemakera2iruntime/endpoint_resolver.cr") %}
  require "./sagemakera2iruntime/endpoint_resolver"
{% end %}
require "./sagemakera2iruntime/shapes"
require "./sagemakera2iruntime/paginators"

module AWS::SageMakerA2IRuntime
  Log = AWS::Log.for(self)

  VERSION = "2019-11-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMakerA2IRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakera2iruntime/sagemakera2iruntime.cr") %}
  require "./customizations/sagemakera2iruntime/sagemakera2iruntime"
{% end %}
