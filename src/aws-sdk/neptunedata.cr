require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./neptunedata/service_error"
require "./neptunedata/client"
{% if file_exists?(__DIR__ + "/neptunedata/endpoint_resolver.cr") %}
  require "./neptunedata/endpoint_resolver"
{% end %}
require "./neptunedata/shapes"
require "./neptunedata/paginators"

module AWS::Neptunedata
  Log = AWS::Log.for(self)

  VERSION = "2023-08-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Neptunedata::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/neptunedata/neptunedata.cr") %}
  require "./customizations/neptunedata/neptunedata"
{% end %}
