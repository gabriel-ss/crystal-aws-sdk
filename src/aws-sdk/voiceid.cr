require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./voiceid/service_error"
require "./voiceid/client"
{% if file_exists?(__DIR__ + "/voiceid/endpoint_resolver.cr") %}
  require "./voiceid/endpoint_resolver"
{% end %}
require "./voiceid/shapes"
require "./voiceid/paginators"

module AWS::VoiceID
  Log = AWS::Log.for(self)

  VERSION = "2021-09-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::VoiceID::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/voiceid/voiceid.cr") %}
  require "./customizations/voiceid/voiceid"
{% end %}
