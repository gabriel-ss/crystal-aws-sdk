require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudwatch/service_error"
require "./cloudwatch/client"
{% if file_exists?(__DIR__ + "/cloudwatch/endpoint_resolver.cr") %}
  require "./cloudwatch/endpoint_resolver"
{% end %}
require "./cloudwatch/shapes"
require "./cloudwatch/paginators"

module AWS::CloudWatch
  Log = AWS::Log.for(self)

  VERSION = "2010-08-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudWatch::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudwatch/cloudwatch.cr") %}
  require "./customizations/cloudwatch/cloudwatch"
{% end %}
