require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kinesisvideoarchivedmedia/service_error"
require "./kinesisvideoarchivedmedia/client"
{% if file_exists?(__DIR__ + "/kinesisvideoarchivedmedia/endpoint_resolver.cr") %}
  require "./kinesisvideoarchivedmedia/endpoint_resolver"
{% end %}
require "./kinesisvideoarchivedmedia/shapes"
require "./kinesisvideoarchivedmedia/paginators"

module AWS::KinesisVideoArchivedMedia
  Log = AWS::Log.for(self)

  VERSION = "2017-09-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KinesisVideoArchivedMedia::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kinesisvideoarchivedmedia/kinesisvideoarchivedmedia.cr") %}
  require "./customizations/kinesisvideoarchivedmedia/kinesisvideoarchivedmedia"
{% end %}
