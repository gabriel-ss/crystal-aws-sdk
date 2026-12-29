require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./migrationhub/service_error"
require "./migrationhub/client"
{% if file_exists?(__DIR__ + "/migrationhub/endpoint_resolver.cr") %}
  require "./migrationhub/endpoint_resolver"
{% end %}
require "./migrationhub/shapes"
require "./migrationhub/paginators"

module AWS::MigrationHub
  Log = AWS::Log.for(self)

  VERSION = "2017-05-31"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MigrationHub::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/migrationhub/migrationhub.cr") %}
  require "./customizations/migrationhub/migrationhub"
{% end %}
