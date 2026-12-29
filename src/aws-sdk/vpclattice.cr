require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./vpclattice/service_error"
require "./vpclattice/client"
{% if file_exists?(__DIR__ + "/vpclattice/endpoint_resolver.cr") %}
  require "./vpclattice/endpoint_resolver"
{% end %}
require "./vpclattice/shapes"
require "./vpclattice/paginators"

module AWS::VPCLattice
  Log = AWS::Log.for(self)

  VERSION = "2022-11-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::VPCLattice::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/vpclattice/vpclattice.cr") %}
  require "./customizations/vpclattice/vpclattice"
{% end %}
