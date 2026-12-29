require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./eks/service_error"
require "./eks/client"
{% if file_exists?(__DIR__ + "/eks/endpoint_resolver.cr") %}
  require "./eks/endpoint_resolver"
{% end %}
require "./eks/shapes"
require "./eks/paginators"

module AWS::EKS
  Log = AWS::Log.for(self)

  VERSION = "2017-11-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EKS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/eks/eks.cr") %}
  require "./customizations/eks/eks"
{% end %}
