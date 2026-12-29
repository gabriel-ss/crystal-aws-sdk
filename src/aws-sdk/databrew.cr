require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./databrew/service_error"
require "./databrew/client"
{% if file_exists?(__DIR__ + "/databrew/endpoint_resolver.cr") %}
  require "./databrew/endpoint_resolver"
{% end %}
require "./databrew/shapes"
require "./databrew/paginators"

module AWS::DataBrew
  Log = AWS::Log.for(self)

  VERSION = "2017-07-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DataBrew::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/databrew/databrew.cr") %}
  require "./customizations/databrew/databrew"
{% end %}
