require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudfront/service_error"
require "./cloudfront/client"
{% if file_exists?(__DIR__ + "/cloudfront/endpoint_resolver.cr") %}
  require "./cloudfront/endpoint_resolver"
{% end %}
require "./cloudfront/shapes"
require "./cloudfront/paginators"

module AWS::CloudFront
  Log = AWS::Log.for(self)

  VERSION = "2020-05-31"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudFront::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudfront/cloudfront.cr") %}
  require "./customizations/cloudfront/cloudfront"
{% end %}
