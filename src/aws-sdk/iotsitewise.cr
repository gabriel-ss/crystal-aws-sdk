require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iotsitewise/service_error"
require "./iotsitewise/client"
{% if file_exists?(__DIR__ + "/iotsitewise/endpoint_resolver.cr") %}
  require "./iotsitewise/endpoint_resolver"
{% end %}
require "./iotsitewise/shapes"
require "./iotsitewise/paginators"

module AWS::IoTSiteWise
  Log = AWS::Log.for(self)

  VERSION = "2019-12-02"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IoTSiteWise::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iotsitewise/iotsitewise.cr") %}
  require "./customizations/iotsitewise/iotsitewise"
{% end %}
