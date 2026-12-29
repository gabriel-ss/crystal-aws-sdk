require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./appflow/service_error"
require "./appflow/client"
{% if file_exists?(__DIR__ + "/appflow/endpoint_resolver.cr") %}
  require "./appflow/endpoint_resolver"
{% end %}
require "./appflow/shapes"
require "./appflow/paginators"

module AWS::Appflow
  Log = AWS::Log.for(self)

  VERSION = "2020-08-23"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Appflow::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/appflow/appflow.cr") %}
  require "./customizations/appflow/appflow"
{% end %}
