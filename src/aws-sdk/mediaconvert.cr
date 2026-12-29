require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mediaconvert/service_error"
require "./mediaconvert/client"
{% if file_exists?(__DIR__ + "/mediaconvert/endpoint_resolver.cr") %}
  require "./mediaconvert/endpoint_resolver"
{% end %}
require "./mediaconvert/shapes"
require "./mediaconvert/paginators"

module AWS::MediaConvert
  Log = AWS::Log.for(self)

  VERSION = "2017-08-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MediaConvert::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mediaconvert/mediaconvert.cr") %}
  require "./customizations/mediaconvert/mediaconvert"
{% end %}
