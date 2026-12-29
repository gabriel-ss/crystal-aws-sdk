require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./s3files/service_error"
require "./s3files/client"
{% if file_exists?(__DIR__ + "/s3files/endpoint_resolver.cr") %}
  require "./s3files/endpoint_resolver"
{% end %}
require "./s3files/shapes"
require "./s3files/paginators"

module AWS::S3Files
  Log = AWS::Log.for(self)

  VERSION = "2025-05-05"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::S3Files::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/s3files/s3files.cr") %}
  require "./customizations/s3files/s3files"
{% end %}
