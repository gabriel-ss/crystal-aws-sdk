require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./s3/service_error"
require "./s3/client"
{% if file_exists?(__DIR__ + "/s3/endpoint_resolver.cr") %}
  require "./s3/endpoint_resolver"
{% end %}
require "./s3/shapes"
require "./s3/paginators"

module AWS::S3
  Log = AWS::Log.for(self)

  VERSION = "2006-03-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::S3::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/s3/s3.cr") %}
  require "./customizations/s3/s3"
{% end %}
