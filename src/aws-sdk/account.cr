require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./account/service_error"
require "./account/client"
{% if file_exists?(__DIR__ + "/account/endpoint_resolver.cr") %}
  require "./account/endpoint_resolver"
{% end %}
require "./account/shapes"
require "./account/paginators"

module AWS::Account
  Log = AWS::Log.for(self)

  VERSION = "2021-02-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Account::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/account/account.cr") %}
  require "./customizations/account/account"
{% end %}
