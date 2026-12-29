require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./omics/service_error"
require "./omics/client"
{% if file_exists?(__DIR__ + "/omics/endpoint_resolver.cr") %}
  require "./omics/endpoint_resolver"
{% end %}
require "./omics/shapes"
require "./omics/paginators"

module AWS::Omics
  Log = AWS::Log.for(self)

  VERSION = "2022-11-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Omics::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/omics/omics.cr") %}
  require "./customizations/omics/omics"
{% end %}
