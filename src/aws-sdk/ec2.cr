require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ec2/service_error"
require "./ec2/client"
{% if file_exists?(__DIR__ + "/ec2/endpoint_resolver.cr") %}
  require "./ec2/endpoint_resolver"
{% end %}
require "./ec2/shapes"
require "./ec2/paginators"

module AWS::EC2
  Log = AWS::Log.for(self)

  VERSION = "2016-11-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EC2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ec2/ec2.cr") %}
  require "./customizations/ec2/ec2"
{% end %}
