require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ec2protocol/service_error"
require "./ec2protocol/client"
{% if file_exists?(__DIR__ + "/ec2protocol/endpoint_resolver.cr") %}
  require "./ec2protocol/endpoint_resolver"
{% end %}
require "./ec2protocol/shapes"
require "./ec2protocol/paginators"

module AWS::EC2Protocol
  Log = AWS::Log.for(self)

  VERSION = "2020-01-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EC2Protocol::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ec2protocol/ec2protocol.cr") %}
  require "./customizations/ec2protocol/ec2protocol"
{% end %}
