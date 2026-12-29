require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudwatchevents/service_error"
require "./cloudwatchevents/client"
{% if file_exists?(__DIR__ + "/cloudwatchevents/endpoint_resolver.cr") %}
  require "./cloudwatchevents/endpoint_resolver"
{% end %}
require "./cloudwatchevents/shapes"
require "./cloudwatchevents/paginators"

module AWS::CloudWatchEvents
  Log = AWS::Log.for(self)

  VERSION = "2015-10-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudWatchEvents::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudwatchevents/cloudwatchevents.cr") %}
  require "./customizations/cloudwatchevents/cloudwatchevents"
{% end %}
