require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kinesisvideosignaling/service_error"
require "./kinesisvideosignaling/client"
{% if file_exists?(__DIR__ + "/kinesisvideosignaling/endpoint_resolver.cr") %}
  require "./kinesisvideosignaling/endpoint_resolver"
{% end %}
require "./kinesisvideosignaling/shapes"
require "./kinesisvideosignaling/paginators"

module AWS::KinesisVideoSignaling
  Log = AWS::Log.for(self)

  VERSION = "2019-12-04"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KinesisVideoSignaling::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kinesisvideosignaling/kinesisvideosignaling.cr") %}
  require "./customizations/kinesisvideosignaling/kinesisvideosignaling"
{% end %}
