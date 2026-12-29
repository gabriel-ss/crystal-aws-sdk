require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./partnercentralaccount/service_error"
require "./partnercentralaccount/client"
{% if file_exists?(__DIR__ + "/partnercentralaccount/endpoint_resolver.cr") %}
  require "./partnercentralaccount/endpoint_resolver"
{% end %}
require "./partnercentralaccount/shapes"
require "./partnercentralaccount/paginators"

module AWS::PartnerCentralAccount
  Log = AWS::Log.for(self)

  VERSION = "2025-04-04"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PartnerCentralAccount::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/partnercentralaccount/partnercentralaccount.cr") %}
  require "./customizations/partnercentralaccount/partnercentralaccount"
{% end %}
