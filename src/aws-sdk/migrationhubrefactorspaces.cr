require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./migrationhubrefactorspaces/service_error"
require "./migrationhubrefactorspaces/client"
{% if file_exists?(__DIR__ + "/migrationhubrefactorspaces/endpoint_resolver.cr") %}
  require "./migrationhubrefactorspaces/endpoint_resolver"
{% end %}
require "./migrationhubrefactorspaces/shapes"
require "./migrationhubrefactorspaces/paginators"

module AWS::MigrationHubRefactorSpaces
  Log = AWS::Log.for(self)

  VERSION = "2021-10-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MigrationHubRefactorSpaces::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/migrationhubrefactorspaces/migrationhubrefactorspaces.cr") %}
  require "./customizations/migrationhubrefactorspaces/migrationhubrefactorspaces"
{% end %}
