require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./amplifyuibuilder/service_error"
require "./amplifyuibuilder/client"
{% if file_exists?(__DIR__ + "/amplifyuibuilder/endpoint_resolver.cr") %}
  require "./amplifyuibuilder/endpoint_resolver"
{% end %}
require "./amplifyuibuilder/shapes"
require "./amplifyuibuilder/paginators"

module AWS::AmplifyUIBuilder
  Log = AWS::Log.for(self)

  VERSION = "2021-08-11"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AmplifyUIBuilder::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/amplifyuibuilder/amplifyuibuilder.cr") %}
  require "./customizations/amplifyuibuilder/amplifyuibuilder"
{% end %}
