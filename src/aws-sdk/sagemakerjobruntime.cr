require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakerjobruntime/service_error"
require "./sagemakerjobruntime/client"
{% if file_exists?(__DIR__ + "/sagemakerjobruntime/endpoint_resolver.cr") %}
  require "./sagemakerjobruntime/endpoint_resolver"
{% end %}
require "./sagemakerjobruntime/shapes"
require "./sagemakerjobruntime/paginators"

module AWS::SagemakerJobRuntime
  Log = AWS::Log.for(self)

  VERSION = "2026-02-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SagemakerJobRuntime::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakerjobruntime/sagemakerjobruntime.cr") %}
  require "./customizations/sagemakerjobruntime/sagemakerjobruntime"
{% end %}
