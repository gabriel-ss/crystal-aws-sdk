require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kafka/service_error"
require "./kafka/client"
{% if file_exists?(__DIR__ + "/kafka/endpoint_resolver.cr") %}
  require "./kafka/endpoint_resolver"
{% end %}
require "./kafka/shapes"
require "./kafka/paginators"

module AWS::Kafka
  Log = AWS::Log.for(self)

  VERSION = "2018-11-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Kafka::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kafka/kafka.cr") %}
  require "./customizations/kafka/kafka"
{% end %}
