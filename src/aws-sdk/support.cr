require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./support/service_error"
require "./support/client"
{% if file_exists?(__DIR__ + "/support/endpoint_resolver.cr") %}
  require "./support/endpoint_resolver"
{% end %}
require "./support/shapes"
require "./support/paginators"

module AWS::Support
  Log = AWS::Log.for(self)

  VERSION = "2013-04-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Support::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/support/support.cr") %}
  require "./customizations/support/support"
{% end %}
