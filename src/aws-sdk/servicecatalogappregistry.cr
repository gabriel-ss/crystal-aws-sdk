require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./servicecatalogappregistry/service_error"
require "./servicecatalogappregistry/client"
{% if file_exists?(__DIR__ + "/servicecatalogappregistry/endpoint_resolver.cr") %}
  require "./servicecatalogappregistry/endpoint_resolver"
{% end %}
require "./servicecatalogappregistry/shapes"
require "./servicecatalogappregistry/paginators"

module AWS::ServiceCatalogAppRegistry
  Log = AWS::Log.for(self)

  VERSION = "2020-06-24"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ServiceCatalogAppRegistry::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/servicecatalogappregistry/servicecatalogappregistry.cr") %}
  require "./customizations/servicecatalogappregistry/servicecatalogappregistry"
{% end %}
