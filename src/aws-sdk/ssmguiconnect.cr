require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ssmguiconnect/service_error"
require "./ssmguiconnect/client"
{% if file_exists?(__DIR__ + "/ssmguiconnect/endpoint_resolver.cr") %}
  require "./ssmguiconnect/endpoint_resolver"
{% end %}
require "./ssmguiconnect/shapes"
require "./ssmguiconnect/paginators"

module AWS::SSMGuiConnect
  Log = AWS::Log.for(self)

  VERSION = "2021-05-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SSMGuiConnect::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ssmguiconnect/ssmguiconnect.cr") %}
  require "./customizations/ssmguiconnect/ssmguiconnect"
{% end %}
