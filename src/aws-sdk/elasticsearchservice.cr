require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./elasticsearchservice/service_error"
require "./elasticsearchservice/client"
{% if file_exists?(__DIR__ + "/elasticsearchservice/endpoint_resolver.cr") %}
  require "./elasticsearchservice/endpoint_resolver"
{% end %}
require "./elasticsearchservice/shapes"
require "./elasticsearchservice/paginators"

module AWS::ElasticsearchService
  Log = AWS::Log.for(self)

  VERSION = "2015-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ElasticsearchService::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/elasticsearchservice/elasticsearchservice.cr") %}
  require "./customizations/elasticsearchservice/elasticsearchservice"
{% end %}
