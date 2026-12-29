require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./lookoutequipment/service_error"
require "./lookoutequipment/client"
{% if file_exists?(__DIR__ + "/lookoutequipment/endpoint_resolver.cr") %}
  require "./lookoutequipment/endpoint_resolver"
{% end %}
require "./lookoutequipment/shapes"
require "./lookoutequipment/paginators"

module AWS::LookoutEquipment
  Log = AWS::Log.for(self)

  VERSION = "2020-12-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::LookoutEquipment::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/lookoutequipment/lookoutequipment.cr") %}
  require "./customizations/lookoutequipment/lookoutequipment"
{% end %}
