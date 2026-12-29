require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./chime/service_error"
require "./chime/client"
{% if file_exists?(__DIR__ + "/chime/endpoint_resolver.cr") %}
  require "./chime/endpoint_resolver"
{% end %}
require "./chime/shapes"
require "./chime/paginators"

module AWS::Chime
  Log = AWS::Log.for(self)

  VERSION = "2018-05-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Chime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/chime/chime.cr") %}
  require "./customizations/chime/chime"
{% end %}
