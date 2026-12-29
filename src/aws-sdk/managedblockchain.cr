require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./managedblockchain/service_error"
require "./managedblockchain/client"
{% if file_exists?(__DIR__ + "/managedblockchain/endpoint_resolver.cr") %}
  require "./managedblockchain/endpoint_resolver"
{% end %}
require "./managedblockchain/shapes"
require "./managedblockchain/paginators"

module AWS::ManagedBlockchain
  Log = AWS::Log.for(self)

  VERSION = "2018-09-24"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ManagedBlockchain::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/managedblockchain/managedblockchain.cr") %}
  require "./customizations/managedblockchain/managedblockchain"
{% end %}
