require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./eksauth/service_error"
require "./eksauth/client"
{% if file_exists?(__DIR__ + "/eksauth/endpoint_resolver.cr") %}
  require "./eksauth/endpoint_resolver"
{% end %}
require "./eksauth/shapes"
require "./eksauth/paginators"

module AWS::EKSAuth
  Log = AWS::Log.for(self)

  VERSION = "2023-11-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EKSAuth::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/eksauth/eksauth.cr") %}
  require "./customizations/eksauth/eksauth"
{% end %}
