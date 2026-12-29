require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./pcs/service_error"
require "./pcs/client"
{% if file_exists?(__DIR__ + "/pcs/endpoint_resolver.cr") %}
  require "./pcs/endpoint_resolver"
{% end %}
require "./pcs/shapes"
require "./pcs/paginators"

module AWS::PCS
  Log = AWS::Log.for(self)

  VERSION = "2023-02-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PCS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/pcs/pcs.cr") %}
  require "./customizations/pcs/pcs"
{% end %}
