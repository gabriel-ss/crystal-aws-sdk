require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./s3tables/service_error"
require "./s3tables/client"
{% if file_exists?(__DIR__ + "/s3tables/endpoint_resolver.cr") %}
  require "./s3tables/endpoint_resolver"
{% end %}
require "./s3tables/shapes"
require "./s3tables/paginators"

module AWS::S3Tables
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::S3Tables::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/s3tables/s3tables.cr") %}
  require "./customizations/s3tables/s3tables"
{% end %}
