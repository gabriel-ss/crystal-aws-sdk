require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./timestreamwrite/service_error"
require "./timestreamwrite/client"
{% if file_exists?(__DIR__ + "/timestreamwrite/endpoint_resolver.cr") %}
  require "./timestreamwrite/endpoint_resolver"
{% end %}
require "./timestreamwrite/shapes"
require "./timestreamwrite/paginators"

module AWS::TimestreamWrite
  Log = AWS::Log.for(self)

  VERSION = "2018-11-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::TimestreamWrite::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/timestreamwrite/timestreamwrite.cr") %}
  require "./customizations/timestreamwrite/timestreamwrite"
{% end %}
