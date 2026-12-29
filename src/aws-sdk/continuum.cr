require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./continuum/service_error"
require "./continuum/client"
{% if file_exists?(__DIR__ + "/continuum/endpoint_resolver.cr") %}
  require "./continuum/endpoint_resolver"
{% end %}
require "./continuum/shapes"
require "./continuum/paginators"

module AWS::Continuum
  Log = AWS::Log.for(self)

  VERSION = "2022-07-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Continuum::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/continuum/continuum.cr") %}
  require "./customizations/continuum/continuum"
{% end %}
