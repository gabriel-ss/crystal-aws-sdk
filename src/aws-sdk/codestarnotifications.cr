require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codestarnotifications/service_error"
require "./codestarnotifications/client"
{% if file_exists?(__DIR__ + "/codestarnotifications/endpoint_resolver.cr") %}
  require "./codestarnotifications/endpoint_resolver"
{% end %}
require "./codestarnotifications/shapes"
require "./codestarnotifications/paginators"

module AWS::CodeStarNotifications
  Log = AWS::Log.for(self)

  VERSION = "2019-10-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CodeStarNotifications::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codestarnotifications/codestarnotifications.cr") %}
  require "./customizations/codestarnotifications/codestarnotifications"
{% end %}
