require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./freetier/service_error"
require "./freetier/client"
{% if file_exists?(__DIR__ + "/freetier/endpoint_resolver.cr") %}
  require "./freetier/endpoint_resolver"
{% end %}
require "./freetier/shapes"
require "./freetier/paginators"

module AWS::FreeTier
  Log = AWS::Log.for(self)

  VERSION = "2023-09-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::FreeTier::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/freetier/freetier.cr") %}
  require "./customizations/freetier/freetier"
{% end %}
