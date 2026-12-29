require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kinesisanalytics/service_error"
require "./kinesisanalytics/client"
{% if file_exists?(__DIR__ + "/kinesisanalytics/endpoint_resolver.cr") %}
  require "./kinesisanalytics/endpoint_resolver"
{% end %}
require "./kinesisanalytics/shapes"
require "./kinesisanalytics/paginators"

module AWS::KinesisAnalytics
  Log = AWS::Log.for(self)

  VERSION = "2015-08-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KinesisAnalytics::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kinesisanalytics/kinesisanalytics.cr") %}
  require "./customizations/kinesisanalytics/kinesisanalytics"
{% end %}
