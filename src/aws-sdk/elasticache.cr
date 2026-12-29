require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./elasticache/service_error"
require "./elasticache/client"
{% if file_exists?(__DIR__ + "/elasticache/endpoint_resolver.cr") %}
  require "./elasticache/endpoint_resolver"
{% end %}
require "./elasticache/shapes"
require "./elasticache/paginators"

module AWS::ElastiCache
  Log = AWS::Log.for(self)

  VERSION = "2015-02-02"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ElastiCache::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/elasticache/elasticache.cr") %}
  require "./customizations/elasticache/elasticache"
{% end %}
