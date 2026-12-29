require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kinesisvideo/service_error"
require "./kinesisvideo/client"
{% if file_exists?(__DIR__ + "/kinesisvideo/endpoint_resolver.cr") %}
  require "./kinesisvideo/endpoint_resolver"
{% end %}
require "./kinesisvideo/shapes"
require "./kinesisvideo/paginators"

module AWS::KinesisVideo
  Log = AWS::Log.for(self)

  VERSION = "2017-09-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KinesisVideo::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kinesisvideo/kinesisvideo.cr") %}
  require "./customizations/kinesisvideo/kinesisvideo"
{% end %}
