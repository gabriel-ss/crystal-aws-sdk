require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./s3outposts/service_error"
require "./s3outposts/client"
{% if file_exists?(__DIR__ + "/s3outposts/endpoint_resolver.cr") %}
  require "./s3outposts/endpoint_resolver"
{% end %}
require "./s3outposts/shapes"
require "./s3outposts/paginators"

module AWS::S3Outposts
  Log = AWS::Log.for(self)

  VERSION = "2017-07-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::S3Outposts::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/s3outposts/s3outposts.cr") %}
  require "./customizations/s3outposts/s3outposts"
{% end %}
