require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./connectcases/service_error"
require "./connectcases/client"
{% if file_exists?(__DIR__ + "/connectcases/endpoint_resolver.cr") %}
  require "./connectcases/endpoint_resolver"
{% end %}
require "./connectcases/shapes"
require "./connectcases/paginators"

module AWS::ConnectCases
  Log = AWS::Log.for(self)

  VERSION = "2022-10-03"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ConnectCases::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/connectcases/connectcases.cr") %}
  require "./customizations/connectcases/connectcases"
{% end %}
