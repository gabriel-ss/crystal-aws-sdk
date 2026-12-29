require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./controlcatalog/service_error"
require "./controlcatalog/client"
{% if file_exists?(__DIR__ + "/controlcatalog/endpoint_resolver.cr") %}
  require "./controlcatalog/endpoint_resolver"
{% end %}
require "./controlcatalog/shapes"
require "./controlcatalog/paginators"

module AWS::ControlCatalog
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ControlCatalog::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/controlcatalog/controlcatalog.cr") %}
  require "./customizations/controlcatalog/controlcatalog"
{% end %}
