require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./secretsmanager/service_error"
require "./secretsmanager/client"
{% if file_exists?(__DIR__ + "/secretsmanager/endpoint_resolver.cr") %}
  require "./secretsmanager/endpoint_resolver"
{% end %}
require "./secretsmanager/shapes"
require "./secretsmanager/paginators"

module AWS::SecretsManager
  Log = AWS::Log.for(self)

  VERSION = "2017-10-17"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SecretsManager::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/secretsmanager/secretsmanager.cr") %}
  require "./customizations/secretsmanager/secretsmanager"
{% end %}
