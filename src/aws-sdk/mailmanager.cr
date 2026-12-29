require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mailmanager/service_error"
require "./mailmanager/client"
{% if file_exists?(__DIR__ + "/mailmanager/endpoint_resolver.cr") %}
  require "./mailmanager/endpoint_resolver"
{% end %}
require "./mailmanager/shapes"
require "./mailmanager/paginators"

module AWS::MailManager
  Log = AWS::Log.for(self)

  VERSION = "2023-10-17"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MailManager::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mailmanager/mailmanager.cr") %}
  require "./customizations/mailmanager/mailmanager"
{% end %}
