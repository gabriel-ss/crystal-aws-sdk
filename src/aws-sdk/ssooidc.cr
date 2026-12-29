require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ssooidc/service_error"
require "./ssooidc/client"
{% if file_exists?(__DIR__ + "/ssooidc/endpoint_resolver.cr") %}
  require "./ssooidc/endpoint_resolver"
{% end %}
require "./ssooidc/shapes"
require "./ssooidc/paginators"

module AWS::SSOOIDC
  Log = AWS::Log.for(self)

  VERSION = "2019-06-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SSOOIDC::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ssooidc/ssooidc.cr") %}
  require "./customizations/ssooidc/ssooidc"
{% end %}
