require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./applicationautoscaling/service_error"
require "./applicationautoscaling/client"
{% if file_exists?(__DIR__ + "/applicationautoscaling/endpoint_resolver.cr") %}
  require "./applicationautoscaling/endpoint_resolver"
{% end %}
require "./applicationautoscaling/shapes"
require "./applicationautoscaling/paginators"

module AWS::ApplicationAutoScaling
  Log = AWS::Log.for(self)

  VERSION = "2016-02-06"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ApplicationAutoScaling::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/applicationautoscaling/applicationautoscaling.cr") %}
  require "./customizations/applicationautoscaling/applicationautoscaling"
{% end %}
