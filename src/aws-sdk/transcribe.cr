require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./transcribe/service_error"
require "./transcribe/client"
{% if file_exists?(__DIR__ + "/transcribe/endpoint_resolver.cr") %}
  require "./transcribe/endpoint_resolver"
{% end %}
require "./transcribe/shapes"
require "./transcribe/paginators"

module AWS::Transcribe
  Log = AWS::Log.for(self)

  VERSION = "2017-10-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Transcribe::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/transcribe/transcribe.cr") %}
  require "./customizations/transcribe/transcribe"
{% end %}
