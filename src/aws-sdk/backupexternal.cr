require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./backupexternal/service_error"
require "./backupexternal/client"
{% if file_exists?(__DIR__ + "/backupexternal/endpoint_resolver.cr") %}
  require "./backupexternal/endpoint_resolver"
{% end %}
require "./backupexternal/shapes"
require "./backupexternal/paginators"

module AWS::BackupExternal
  Log = AWS::Log.for(self)

  VERSION = "2026-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::BackupExternal::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/backupexternal/backupexternal.cr") %}
  require "./customizations/backupexternal/backupexternal"
{% end %}
