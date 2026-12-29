require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sso/service_error"
require "./sso/client"
{% if file_exists?(__DIR__ + "/sso/endpoint_resolver.cr") %}
  require "./sso/endpoint_resolver"
{% end %}
require "./sso/shapes"
require "./sso/paginators"

module AWS::SSO
  Log = AWS::Log.for(self)

  VERSION = "2019-06-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SSO::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sso/sso.cr") %}
  require "./customizations/sso/sso"
{% end %}
