require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./transcribestreaming/service_error"
require "./transcribestreaming/client"
{% if file_exists?(__DIR__ + "/transcribestreaming/endpoint_resolver.cr") %}
  require "./transcribestreaming/endpoint_resolver"
{% end %}
require "./transcribestreaming/shapes"
require "./transcribestreaming/paginators"

module AWS::TranscribeStreaming
  Log = AWS::Log.for(self)

  VERSION = "2017-10-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::TranscribeStreaming::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/transcribestreaming/transcribestreaming.cr") %}
  require "./customizations/transcribestreaming/transcribestreaming"
{% end %}
