require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./securityagent/service_error"
require "./securityagent/client"
{% if file_exists?(__DIR__ + "/securityagent/endpoint_resolver.cr") %}
  require "./securityagent/endpoint_resolver"
{% end %}
require "./securityagent/shapes"
require "./securityagent/paginators"

module AWS::SecurityAgent
  Log = AWS::Log.for(self)

  VERSION = "2025-09-06"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SecurityAgent::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/securityagent/securityagent.cr") %}
  require "./customizations/securityagent/securityagent"
{% end %}
