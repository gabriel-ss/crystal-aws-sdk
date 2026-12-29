require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./arcregionswitch/service_error"
require "./arcregionswitch/client"
{% if file_exists?(__DIR__ + "/arcregionswitch/endpoint_resolver.cr") %}
  require "./arcregionswitch/endpoint_resolver"
{% end %}
require "./arcregionswitch/shapes"
require "./arcregionswitch/paginators"

module AWS::ARCRegionswitch
  Log = AWS::Log.for(self)

  VERSION = "2022-07-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ARCRegionswitch::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/arcregionswitch/arcregionswitch.cr") %}
  require "./customizations/arcregionswitch/arcregionswitch"
{% end %}
