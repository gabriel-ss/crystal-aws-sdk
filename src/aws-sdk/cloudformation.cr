require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudformation/service_error"
require "./cloudformation/client"
{% if file_exists?(__DIR__ + "/cloudformation/endpoint_resolver.cr") %}
  require "./cloudformation/endpoint_resolver"
{% end %}
require "./cloudformation/shapes"
require "./cloudformation/paginators"

module AWS::CloudFormation
  Log = AWS::Log.for(self)

  VERSION = "2010-05-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudFormation::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudformation/cloudformation.cr") %}
  require "./customizations/cloudformation/cloudformation"
{% end %}
