require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kendraranking/service_error"
require "./kendraranking/client"
{% if file_exists?(__DIR__ + "/kendraranking/endpoint_resolver.cr") %}
  require "./kendraranking/endpoint_resolver"
{% end %}
require "./kendraranking/shapes"
require "./kendraranking/paginators"

module AWS::KendraRanking
  Log = AWS::Log.for(self)

  VERSION = "2022-10-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KendraRanking::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kendraranking/kendraranking.cr") %}
  require "./customizations/kendraranking/kendraranking"
{% end %}
