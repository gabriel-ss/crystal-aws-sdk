require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./polly/service_error"
require "./polly/client"
{% if file_exists?(__DIR__ + "/polly/endpoint_resolver.cr") %}
  require "./polly/endpoint_resolver"
{% end %}
require "./polly/shapes"
require "./polly/paginators"

module AWS::Polly
  Log = AWS::Log.for(self)

  VERSION = "2016-06-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Polly::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/polly/polly.cr") %}
  require "./customizations/polly/polly"
{% end %}
