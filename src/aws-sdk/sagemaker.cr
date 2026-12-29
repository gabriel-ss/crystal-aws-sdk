require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemaker/service_error"
require "./sagemaker/client"
{% if file_exists?(__DIR__ + "/sagemaker/endpoint_resolver.cr") %}
  require "./sagemaker/endpoint_resolver"
{% end %}
require "./sagemaker/shapes"
require "./sagemaker/paginators"

module AWS::SageMaker
  Log = AWS::Log.for(self)

  VERSION = "2017-07-24"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SageMaker::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemaker/sagemaker.cr") %}
  require "./customizations/sagemaker/sagemaker"
{% end %}
