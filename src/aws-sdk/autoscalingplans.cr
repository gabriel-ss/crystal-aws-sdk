require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./autoscalingplans/service_error"
require "./autoscalingplans/client"
{% if file_exists?(__DIR__ + "/autoscalingplans/endpoint_resolver.cr") %}
  require "./autoscalingplans/endpoint_resolver"
{% end %}
require "./autoscalingplans/shapes"
require "./autoscalingplans/paginators"

module AWS::AutoScalingPlans
  Log = AWS::Log.for(self)

  VERSION = "2018-01-06"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AutoScalingPlans::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/autoscalingplans/autoscalingplans.cr") %}
  require "./customizations/autoscalingplans/autoscalingplans"
{% end %}
