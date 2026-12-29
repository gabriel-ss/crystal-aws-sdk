require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codaaccess/service_error"
require "./codaaccess/client"
{% if file_exists?(__DIR__ + "/codaaccess/endpoint_resolver.cr") %}
  require "./codaaccess/endpoint_resolver"
{% end %}
require "./codaaccess/shapes"
require "./codaaccess/paginators"

module AWS::CODAAccess
  Log = AWS::Log.for(self)

  VERSION = "2026-10-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CODAAccess::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codaaccess/codaaccess.cr") %}
  require "./customizations/codaaccess/codaaccess"
{% end %}
