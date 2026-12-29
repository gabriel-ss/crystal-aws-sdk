require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./bcmdataexports/service_error"
require "./bcmdataexports/client"
{% if file_exists?(__DIR__ + "/bcmdataexports/endpoint_resolver.cr") %}
  require "./bcmdataexports/endpoint_resolver"
{% end %}
require "./bcmdataexports/shapes"
require "./bcmdataexports/paginators"

module AWS::BCMDataExports
  Log = AWS::Log.for(self)

  VERSION = "2023-11-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BCMDataExports::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/bcmdataexports/bcmdataexports.cr") %}
  require "./customizations/bcmdataexports/bcmdataexports"
{% end %}
