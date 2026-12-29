require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iam/service_error"
require "./iam/client"
{% if file_exists?(__DIR__ + "/iam/endpoint_resolver.cr") %}
  require "./iam/endpoint_resolver"
{% end %}
require "./iam/shapes"
require "./iam/paginators"

module AWS::IAM
  Log = AWS::Log.for(self)

  VERSION = "2010-05-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IAM::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iam/iam.cr") %}
  require "./customizations/iam/iam"
{% end %}
