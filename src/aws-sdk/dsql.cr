require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./dsql/service_error"
require "./dsql/client"
{% if file_exists?(__DIR__ + "/dsql/endpoint_resolver.cr") %}
  require "./dsql/endpoint_resolver"
{% end %}
require "./dsql/shapes"
require "./dsql/paginators"

module AWS::DSQL
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DSQL::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/dsql/dsql.cr") %}
  require "./customizations/dsql/dsql"
{% end %}
