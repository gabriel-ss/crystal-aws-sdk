require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codecatalyst/service_error"
require "./codecatalyst/client"
{% if file_exists?(__DIR__ + "/codecatalyst/endpoint_resolver.cr") %}
  require "./codecatalyst/endpoint_resolver"
{% end %}
require "./codecatalyst/shapes"
require "./codecatalyst/paginators"

module AWS::CodeCatalyst
  Log = AWS::Log.for(self)

  VERSION = "2022-09-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CodeCatalyst::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codecatalyst/codecatalyst.cr") %}
  require "./customizations/codecatalyst/codecatalyst"
{% end %}
