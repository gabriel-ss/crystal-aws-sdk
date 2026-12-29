require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudwatchlogs/service_error"
require "./cloudwatchlogs/client"
{% if file_exists?(__DIR__ + "/cloudwatchlogs/endpoint_resolver.cr") %}
  require "./cloudwatchlogs/endpoint_resolver"
{% end %}
require "./cloudwatchlogs/shapes"
require "./cloudwatchlogs/paginators"

module AWS::CloudWatchLogs
  Log = AWS::Log.for(self)

  VERSION = "2014-03-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudWatchLogs::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudwatchlogs/cloudwatchlogs.cr") %}
  require "./customizations/cloudwatchlogs/cloudwatchlogs"
{% end %}
