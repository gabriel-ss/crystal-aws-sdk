require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./s3vectors/service_error"
require "./s3vectors/client"
{% if file_exists?(__DIR__ + "/s3vectors/endpoint_resolver.cr") %}
  require "./s3vectors/endpoint_resolver"
{% end %}
require "./s3vectors/shapes"
require "./s3vectors/paginators"

module AWS::S3Vectors
  Log = AWS::Log.for(self)

  VERSION = "2025-07-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::S3Vectors::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/s3vectors/s3vectors.cr") %}
  require "./customizations/s3vectors/s3vectors"
{% end %}
