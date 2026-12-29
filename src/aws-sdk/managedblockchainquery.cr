require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./managedblockchainquery/service_error"
require "./managedblockchainquery/client"
{% if file_exists?(__DIR__ + "/managedblockchainquery/endpoint_resolver.cr") %}
  require "./managedblockchainquery/endpoint_resolver"
{% end %}
require "./managedblockchainquery/shapes"
require "./managedblockchainquery/paginators"

module AWS::ManagedBlockchainQuery
  Log = AWS::Log.for(self)

  VERSION = "2023-05-04"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ManagedBlockchainQuery::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/managedblockchainquery/managedblockchainquery.cr") %}
  require "./customizations/managedblockchainquery/managedblockchainquery"
{% end %}
