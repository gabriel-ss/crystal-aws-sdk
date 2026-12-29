require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./partnercentralmarketing/service_error"
require "./partnercentralmarketing/client"
{% if file_exists?(__DIR__ + "/partnercentralmarketing/endpoint_resolver.cr") %}
  require "./partnercentralmarketing/endpoint_resolver"
{% end %}
require "./partnercentralmarketing/shapes"
require "./partnercentralmarketing/paginators"

module AWS::PartnerCentralMarketing
  Log = AWS::Log.for(self)

  VERSION = "2026-05-31"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PartnerCentralMarketing::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/partnercentralmarketing/partnercentralmarketing.cr") %}
  require "./customizations/partnercentralmarketing/partnercentralmarketing"
{% end %}
