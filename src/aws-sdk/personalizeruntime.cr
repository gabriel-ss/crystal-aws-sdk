require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./personalizeruntime/service_error"
require "./personalizeruntime/client"
{% if file_exists?(__DIR__ + "/personalizeruntime/endpoint_resolver.cr") %}
  require "./personalizeruntime/endpoint_resolver"
{% end %}
require "./personalizeruntime/shapes"
require "./personalizeruntime/paginators"

module AWS::PersonalizeRuntime
  Log = AWS::Log.for(self)

  VERSION = "2018-05-22"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PersonalizeRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/personalizeruntime/personalizeruntime.cr") %}
  require "./customizations/personalizeruntime/personalizeruntime"
{% end %}
