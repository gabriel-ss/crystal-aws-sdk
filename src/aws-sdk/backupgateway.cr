require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./backupgateway/service_error"
require "./backupgateway/client"
{% if file_exists?(__DIR__ + "/backupgateway/endpoint_resolver.cr") %}
  require "./backupgateway/endpoint_resolver"
{% end %}
require "./backupgateway/shapes"
require "./backupgateway/paginators"

module AWS::BackupGateway
  Log = AWS::Log.for(self)

  VERSION = "2021-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BackupGateway::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/backupgateway/backupgateway.cr") %}
  require "./customizations/backupgateway/backupgateway"
{% end %}
