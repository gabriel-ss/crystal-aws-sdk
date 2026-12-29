require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./snowball/service_error"
require "./snowball/client"
{% if file_exists?(__DIR__ + "/snowball/endpoint_resolver.cr") %}
  require "./snowball/endpoint_resolver"
{% end %}
require "./snowball/shapes"
require "./snowball/paginators"

module AWS::Snowball
  Log = AWS::Log.for(self)

  VERSION = "2016-06-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Snowball::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/snowball/snowball.cr") %}
  require "./customizations/snowball/snowball"
{% end %}
