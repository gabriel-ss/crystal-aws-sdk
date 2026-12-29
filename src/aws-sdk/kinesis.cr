require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kinesis/service_error"
require "./kinesis/client"
{% if file_exists?(__DIR__ + "/kinesis/endpoint_resolver.cr") %}
  require "./kinesis/endpoint_resolver"
{% end %}
require "./kinesis/shapes"
require "./kinesis/paginators"

module AWS::Kinesis
  Log = AWS::Log.for(self)

  VERSION = "2013-12-02"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Kinesis::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kinesis/kinesis.cr") %}
  require "./customizations/kinesis/kinesis"
{% end %}
