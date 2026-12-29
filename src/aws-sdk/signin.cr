require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./signin/service_error"
require "./signin/client"
{% if file_exists?(__DIR__ + "/signin/endpoint_resolver.cr") %}
  require "./signin/endpoint_resolver"
{% end %}
require "./signin/shapes"
require "./signin/paginators"

module AWS::Signin
  Log = AWS::Log.for(self)

  VERSION = "2023-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Signin::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/signin/signin.cr") %}
  require "./customizations/signin/signin"
{% end %}
