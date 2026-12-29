require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./connectscheduling/service_error"
require "./connectscheduling/client"
{% if file_exists?(__DIR__ + "/connectscheduling/endpoint_resolver.cr") %}
  require "./connectscheduling/endpoint_resolver"
{% end %}
require "./connectscheduling/shapes"
require "./connectscheduling/paginators"

module AWS::ConnectScheduling
  Log = AWS::Log.for(self)

  VERSION = "2026-07-16"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ConnectScheduling::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/connectscheduling/connectscheduling.cr") %}
  require "./customizations/connectscheduling/connectscheduling"
{% end %}
