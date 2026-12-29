require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./personalize/service_error"
require "./personalize/client"
{% if file_exists?(__DIR__ + "/personalize/endpoint_resolver.cr") %}
  require "./personalize/endpoint_resolver"
{% end %}
require "./personalize/shapes"
require "./personalize/paginators"

module AWS::Personalize
  Log = AWS::Log.for(self)

  VERSION = "2018-05-22"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Personalize::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/personalize/personalize.cr") %}
  require "./customizations/personalize/personalize"
{% end %}
