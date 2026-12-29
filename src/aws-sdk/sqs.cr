require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sqs/service_error"
require "./sqs/client"
{% if file_exists?(__DIR__ + "/sqs/endpoint_resolver.cr") %}
  require "./sqs/endpoint_resolver"
{% end %}
require "./sqs/shapes"
require "./sqs/paginators"

module AWS::SQS
  Log = AWS::Log.for(self)

  VERSION = "2012-11-05"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SQS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sqs/sqs.cr") %}
  require "./customizations/sqs/sqs"
{% end %}
