require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./amplify/service_error"
require "./amplify/client"
{% if file_exists?(__DIR__ + "/amplify/endpoint_resolver.cr") %}
  require "./amplify/endpoint_resolver"
{% end %}
require "./amplify/shapes"
require "./amplify/paginators"

module AWS::Amplify
  Log = AWS::Log.for(self)

  VERSION = "2017-07-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Amplify::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/amplify/amplify.cr") %}
  require "./customizations/amplify/amplify"
{% end %}
