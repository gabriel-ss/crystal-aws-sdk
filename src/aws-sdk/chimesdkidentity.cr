require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./chimesdkidentity/service_error"
require "./chimesdkidentity/client"
{% if file_exists?(__DIR__ + "/chimesdkidentity/endpoint_resolver.cr") %}
  require "./chimesdkidentity/endpoint_resolver"
{% end %}
require "./chimesdkidentity/shapes"
require "./chimesdkidentity/paginators"

module AWS::ChimeSDKIdentity
  Log = AWS::Log.for(self)

  VERSION = "2021-04-20"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ChimeSDKIdentity::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/chimesdkidentity/chimesdkidentity.cr") %}
  require "./customizations/chimesdkidentity/chimesdkidentity"
{% end %}
