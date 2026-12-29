require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kinesisanalyticsv2/service_error"
require "./kinesisanalyticsv2/client"
{% if file_exists?(__DIR__ + "/kinesisanalyticsv2/endpoint_resolver.cr") %}
  require "./kinesisanalyticsv2/endpoint_resolver"
{% end %}
require "./kinesisanalyticsv2/shapes"
require "./kinesisanalyticsv2/paginators"

module AWS::KinesisAnalyticsV2
  Log = AWS::Log.for(self)

  VERSION = "2018-05-23"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KinesisAnalyticsV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kinesisanalyticsv2/kinesisanalyticsv2.cr") %}
  require "./customizations/kinesisanalyticsv2/kinesisanalyticsv2"
{% end %}
