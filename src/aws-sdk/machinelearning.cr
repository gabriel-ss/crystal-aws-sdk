require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./machinelearning/service_error"
require "./machinelearning/client"
{% if file_exists?(__DIR__ + "/machinelearning/endpoint_resolver.cr") %}
  require "./machinelearning/endpoint_resolver"
{% end %}
require "./machinelearning/shapes"
require "./machinelearning/paginators"

module AWS::MachineLearning
  Log = AWS::Log.for(self)

  VERSION = "2014-12-12"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MachineLearning::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/machinelearning/machinelearning.cr") %}
  require "./customizations/machinelearning/machinelearning"
{% end %}
