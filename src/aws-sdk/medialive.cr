require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./medialive/service_error"
require "./medialive/client"
{% if file_exists?(__DIR__ + "/medialive/endpoint_resolver.cr") %}
  require "./medialive/endpoint_resolver"
{% end %}
require "./medialive/shapes"
require "./medialive/paginators"

module AWS::MediaLive
  Log = AWS::Log.for(self)

  VERSION = "2017-10-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MediaLive::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/medialive/medialive.cr") %}
  require "./customizations/medialive/medialive"
{% end %}
