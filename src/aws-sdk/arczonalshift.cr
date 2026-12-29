require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./arczonalshift/service_error"
require "./arczonalshift/client"
{% if file_exists?(__DIR__ + "/arczonalshift/endpoint_resolver.cr") %}
  require "./arczonalshift/endpoint_resolver"
{% end %}
require "./arczonalshift/shapes"
require "./arczonalshift/paginators"

module AWS::ARCZonalShift
  Log = AWS::Log.for(self)

  VERSION = "2022-10-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ARCZonalShift::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/arczonalshift/arczonalshift.cr") %}
  require "./customizations/arczonalshift/arczonalshift"
{% end %}
