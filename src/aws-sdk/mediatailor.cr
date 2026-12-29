require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mediatailor/service_error"
require "./mediatailor/client"
{% if file_exists?(__DIR__ + "/mediatailor/endpoint_resolver.cr") %}
  require "./mediatailor/endpoint_resolver"
{% end %}
require "./mediatailor/shapes"
require "./mediatailor/paginators"

module AWS::MediaTailor
  Log = AWS::Log.for(self)

  VERSION = "2018-04-23"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MediaTailor::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mediatailor/mediatailor.cr") %}
  require "./customizations/mediatailor/mediatailor"
{% end %}
