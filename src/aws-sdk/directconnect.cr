require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./directconnect/service_error"
require "./directconnect/client"
{% if file_exists?(__DIR__ + "/directconnect/endpoint_resolver.cr") %}
  require "./directconnect/endpoint_resolver"
{% end %}
require "./directconnect/shapes"
require "./directconnect/paginators"

module AWS::DirectConnect
  Log = AWS::Log.for(self)

  VERSION = "2012-10-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DirectConnect::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/directconnect/directconnect.cr") %}
  require "./customizations/directconnect/directconnect"
{% end %}
