require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./redshiftdata/service_error"
require "./redshiftdata/client"
{% if file_exists?(__DIR__ + "/redshiftdata/endpoint_resolver.cr") %}
  require "./redshiftdata/endpoint_resolver"
{% end %}
require "./redshiftdata/shapes"
require "./redshiftdata/paginators"

module AWS::RedshiftData
  Log = AWS::Log.for(self)

  VERSION = "2019-12-20"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::RedshiftData::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/redshiftdata/redshiftdata.cr") %}
  require "./customizations/redshiftdata/redshiftdata"
{% end %}
