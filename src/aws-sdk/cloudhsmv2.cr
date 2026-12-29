require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudhsmv2/service_error"
require "./cloudhsmv2/client"
{% if file_exists?(__DIR__ + "/cloudhsmv2/endpoint_resolver.cr") %}
  require "./cloudhsmv2/endpoint_resolver"
{% end %}
require "./cloudhsmv2/shapes"
require "./cloudhsmv2/paginators"

module AWS::CloudHSMV2
  Log = AWS::Log.for(self)

  VERSION = "2017-04-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudHSMV2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudhsmv2/cloudhsmv2.cr") %}
  require "./customizations/cloudhsmv2/cloudhsmv2"
{% end %}
