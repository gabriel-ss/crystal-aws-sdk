require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./startups/service_error"
require "./startups/client"
{% if file_exists?(__DIR__ + "/startups/endpoint_resolver.cr") %}
  require "./startups/endpoint_resolver"
{% end %}
require "./startups/shapes"
require "./startups/paginators"

module AWS::Startups
  Log = AWS::Log.for(self)

  VERSION = "2026-05-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Startups::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/startups/startups.cr") %}
  require "./customizations/startups/startups"
{% end %}
