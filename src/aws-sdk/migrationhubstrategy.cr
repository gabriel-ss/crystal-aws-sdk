require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./migrationhubstrategy/service_error"
require "./migrationhubstrategy/client"
{% if file_exists?(__DIR__ + "/migrationhubstrategy/endpoint_resolver.cr") %}
  require "./migrationhubstrategy/endpoint_resolver"
{% end %}
require "./migrationhubstrategy/shapes"
require "./migrationhubstrategy/paginators"

module AWS::MigrationHubStrategy
  Log = AWS::Log.for(self)

  VERSION = "2020-02-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MigrationHubStrategy::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/migrationhubstrategy/migrationhubstrategy.cr") %}
  require "./customizations/migrationhubstrategy/migrationhubstrategy"
{% end %}
