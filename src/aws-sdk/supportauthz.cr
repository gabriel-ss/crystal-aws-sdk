require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./supportauthz/service_error"
require "./supportauthz/client"
{% if file_exists?(__DIR__ + "/supportauthz/endpoint_resolver.cr") %}
  require "./supportauthz/endpoint_resolver"
{% end %}
require "./supportauthz/shapes"
require "./supportauthz/paginators"

module AWS::SupportAuthZ
  Log = AWS::Log.for(self)

  VERSION = "2026-06-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SupportAuthZ::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/supportauthz/supportauthz.cr") %}
  require "./customizations/supportauthz/supportauthz"
{% end %}
