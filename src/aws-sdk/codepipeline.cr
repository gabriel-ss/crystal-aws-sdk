require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codepipeline/service_error"
require "./codepipeline/client"
{% if file_exists?(__DIR__ + "/codepipeline/endpoint_resolver.cr") %}
  require "./codepipeline/endpoint_resolver"
{% end %}
require "./codepipeline/shapes"
require "./codepipeline/paginators"

module AWS::CodePipeline
  Log = AWS::Log.for(self)

  VERSION = "2015-07-09"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CodePipeline::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codepipeline/codepipeline.cr") %}
  require "./customizations/codepipeline/codepipeline"
{% end %}
