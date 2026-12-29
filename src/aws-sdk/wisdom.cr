require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./wisdom/service_error"
require "./wisdom/client"
{% if file_exists?(__DIR__ + "/wisdom/endpoint_resolver.cr") %}
  require "./wisdom/endpoint_resolver"
{% end %}
require "./wisdom/shapes"
require "./wisdom/paginators"

module AWS::Wisdom
  Log = AWS::Log.for(self)

  VERSION = "2020-10-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Wisdom::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/wisdom/wisdom.cr") %}
  require "./customizations/wisdom/wisdom"
{% end %}
