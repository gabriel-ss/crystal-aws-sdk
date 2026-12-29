require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./scheduler/service_error"
require "./scheduler/client"
{% if file_exists?(__DIR__ + "/scheduler/endpoint_resolver.cr") %}
  require "./scheduler/endpoint_resolver"
{% end %}
require "./scheduler/shapes"
require "./scheduler/paginators"

module AWS::Scheduler
  Log = AWS::Log.for(self)

  VERSION = "2021-06-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Scheduler::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/scheduler/scheduler.cr") %}
  require "./customizations/scheduler/scheduler"
{% end %}
