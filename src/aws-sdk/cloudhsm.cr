require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudhsm/service_error"
require "./cloudhsm/client"
{% if file_exists?(__DIR__ + "/cloudhsm/endpoint_resolver.cr") %}
  require "./cloudhsm/endpoint_resolver"
{% end %}
require "./cloudhsm/shapes"
require "./cloudhsm/paginators"

module AWS::CloudHSM
  Log = AWS::Log.for(self)

  VERSION = "2014-05-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudHSM::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudhsm/cloudhsm.cr") %}
  require "./customizations/cloudhsm/cloudhsm"
{% end %}
