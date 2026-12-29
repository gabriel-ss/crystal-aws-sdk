require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./timestreaminfluxdb/service_error"
require "./timestreaminfluxdb/client"
{% if file_exists?(__DIR__ + "/timestreaminfluxdb/endpoint_resolver.cr") %}
  require "./timestreaminfluxdb/endpoint_resolver"
{% end %}
require "./timestreaminfluxdb/shapes"
require "./timestreaminfluxdb/paginators"

module AWS::TimestreamInfluxDB
  Log = AWS::Log.for(self)

  VERSION = "2023-01-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::TimestreamInfluxDB::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/timestreaminfluxdb/timestreaminfluxdb.cr") %}
  require "./customizations/timestreaminfluxdb/timestreaminfluxdb"
{% end %}
