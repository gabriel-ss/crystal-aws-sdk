require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./dlm/service_error"
require "./dlm/client"
{% if file_exists?(__DIR__ + "/dlm/endpoint_resolver.cr") %}
  require "./dlm/endpoint_resolver"
{% end %}
require "./dlm/shapes"
require "./dlm/paginators"

module AWS::DLM
  Log = AWS::Log.for(self)

  VERSION = "2018-01-12"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DLM::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/dlm/dlm.cr") %}
  require "./customizations/dlm/dlm"
{% end %}
