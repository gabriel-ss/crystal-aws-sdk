require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./timestreamquery/service_error"
require "./timestreamquery/client"
{% if file_exists?(__DIR__ + "/timestreamquery/endpoint_resolver.cr") %}
  require "./timestreamquery/endpoint_resolver"
{% end %}
require "./timestreamquery/shapes"
require "./timestreamquery/paginators"

module AWS::TimestreamQuery
  Log = AWS::Log.for(self)

  VERSION = "2018-11-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::TimestreamQuery::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/timestreamquery/timestreamquery.cr") %}
  require "./customizations/timestreamquery/timestreamquery"
{% end %}
