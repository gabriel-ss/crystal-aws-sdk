require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kinesisvideowebrtcstorage/service_error"
require "./kinesisvideowebrtcstorage/client"
{% if file_exists?(__DIR__ + "/kinesisvideowebrtcstorage/endpoint_resolver.cr") %}
  require "./kinesisvideowebrtcstorage/endpoint_resolver"
{% end %}
require "./kinesisvideowebrtcstorage/shapes"
require "./kinesisvideowebrtcstorage/paginators"

module AWS::KinesisVideoWebRTCStorage
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KinesisVideoWebRTCStorage::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kinesisvideowebrtcstorage/kinesisvideowebrtcstorage.cr") %}
  require "./customizations/kinesisvideowebrtcstorage/kinesisvideowebrtcstorage"
{% end %}
