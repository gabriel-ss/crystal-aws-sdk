require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./computeoptimizerautomation/service_error"
require "./computeoptimizerautomation/client"
{% if file_exists?(__DIR__ + "/computeoptimizerautomation/endpoint_resolver.cr") %}
  require "./computeoptimizerautomation/endpoint_resolver"
{% end %}
require "./computeoptimizerautomation/shapes"
require "./computeoptimizerautomation/paginators"

module AWS::ComputeOptimizerAutomation
  Log = AWS::Log.for(self)

  VERSION = "2025-09-22"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ComputeOptimizerAutomation::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/computeoptimizerautomation/computeoptimizerautomation.cr") %}
  require "./customizations/computeoptimizerautomation/computeoptimizerautomation"
{% end %}
