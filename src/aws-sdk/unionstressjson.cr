require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./unionstressjson/service_error"
require "./unionstressjson/client"
{% if file_exists?(__DIR__ + "/unionstressjson/endpoint_resolver.cr") %}
  require "./unionstressjson/endpoint_resolver"
{% end %}
require "./unionstressjson/shapes"
require "./unionstressjson/paginators"

module AWS::UnionStressJSON
  Log = AWS::Log.for(self)

  VERSION = "2024-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::UnionStressJSON::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/unionstressjson/unionstressjson.cr") %}
  require "./customizations/unionstressjson/unionstressjson"
{% end %}
