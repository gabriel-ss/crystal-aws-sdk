require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakergeospatial/service_error"
require "./sagemakergeospatial/client"
{% if file_exists?(__DIR__ + "/sagemakergeospatial/endpoint_resolver.cr") %}
  require "./sagemakergeospatial/endpoint_resolver"
{% end %}
require "./sagemakergeospatial/shapes"
require "./sagemakergeospatial/paginators"

module AWS::SageMakerGeospatial
  Log = AWS::Log.for(self)

  VERSION = "2020-05-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMakerGeospatial::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakergeospatial/sagemakergeospatial.cr") %}
  require "./customizations/sagemakergeospatial/sagemakergeospatial"
{% end %}
