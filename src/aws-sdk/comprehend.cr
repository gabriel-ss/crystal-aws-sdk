require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./comprehend/service_error"
require "./comprehend/client"
{% if file_exists?(__DIR__ + "/comprehend/endpoint_resolver.cr") %}
  require "./comprehend/endpoint_resolver"
{% end %}
require "./comprehend/shapes"
require "./comprehend/paginators"

module AWS::Comprehend
  Log = AWS::Log.for(self)

  VERSION = "2017-11-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Comprehend::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/comprehend/comprehend.cr") %}
  require "./customizations/comprehend/comprehend"
{% end %}
