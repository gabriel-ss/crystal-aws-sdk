require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ec2instanceconnect/service_error"
require "./ec2instanceconnect/client"
{% if file_exists?(__DIR__ + "/ec2instanceconnect/endpoint_resolver.cr") %}
  require "./ec2instanceconnect/endpoint_resolver"
{% end %}
require "./ec2instanceconnect/shapes"
require "./ec2instanceconnect/paginators"

module AWS::EC2InstanceConnect
  Log = AWS::Log.for(self)

  VERSION = "2018-04-02"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EC2InstanceConnect::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ec2instanceconnect/ec2instanceconnect.cr") %}
  require "./customizations/ec2instanceconnect/ec2instanceconnect"
{% end %}
