require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ssmquicksetup/service_error"
require "./ssmquicksetup/client"
{% if file_exists?(__DIR__ + "/ssmquicksetup/endpoint_resolver.cr") %}
  require "./ssmquicksetup/endpoint_resolver"
{% end %}
require "./ssmquicksetup/shapes"
require "./ssmquicksetup/paginators"

module AWS::SSMQuickSetup
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SSMQuickSetup::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ssmquicksetup/ssmquicksetup.cr") %}
  require "./customizations/ssmquicksetup/ssmquicksetup"
{% end %}
