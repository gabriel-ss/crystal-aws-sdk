require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./databasemigrationservice/service_error"
require "./databasemigrationservice/client"
{% if file_exists?(__DIR__ + "/databasemigrationservice/endpoint_resolver.cr") %}
  require "./databasemigrationservice/endpoint_resolver"
{% end %}
require "./databasemigrationservice/shapes"
require "./databasemigrationservice/paginators"

module AWS::DatabaseMigrationService
  Log = AWS::Log.for(self)

  VERSION = "2016-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DatabaseMigrationService::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/databasemigrationservice/databasemigrationservice.cr") %}
  require "./customizations/databasemigrationservice/databasemigrationservice"
{% end %}
