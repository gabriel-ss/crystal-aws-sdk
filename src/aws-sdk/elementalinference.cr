require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./elementalinference/service_error"
require "./elementalinference/client"
{% if file_exists?(__DIR__ + "/elementalinference/endpoint_resolver.cr") %}
  require "./elementalinference/endpoint_resolver"
{% end %}
require "./elementalinference/shapes"
require "./elementalinference/paginators"

module AWS::ElementalInference
  Log = AWS::Log.for(self)

  VERSION = "2018-11-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ElementalInference::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/elementalinference/elementalinference.cr") %}
  require "./customizations/elementalinference/elementalinference"
{% end %}
