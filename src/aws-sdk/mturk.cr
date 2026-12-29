require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mturk/service_error"
require "./mturk/client"
{% if file_exists?(__DIR__ + "/mturk/endpoint_resolver.cr") %}
  require "./mturk/endpoint_resolver"
{% end %}
require "./mturk/shapes"
require "./mturk/paginators"

module AWS::MTurk
  Log = AWS::Log.for(self)

  VERSION = "2017-01-17"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MTurk::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mturk/mturk.cr") %}
  require "./customizations/mturk/mturk"
{% end %}
