require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./rds/service_error"
require "./rds/client"
{% if file_exists?(__DIR__ + "/rds/endpoint_resolver.cr") %}
  require "./rds/endpoint_resolver"
{% end %}
require "./rds/shapes"
require "./rds/paginators"

module AWS::RDS
  Log = AWS::Log.for(self)

  VERSION = "2014-10-31"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::RDS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/rds/rds.cr") %}
  require "./customizations/rds/rds"
{% end %}
