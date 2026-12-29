require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codecommit/service_error"
require "./codecommit/client"
{% if file_exists?(__DIR__ + "/codecommit/endpoint_resolver.cr") %}
  require "./codecommit/endpoint_resolver"
{% end %}
require "./codecommit/shapes"
require "./codecommit/paginators"

module AWS::CodeCommit
  Log = AWS::Log.for(self)

  VERSION = "2015-04-13"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CodeCommit::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codecommit/codecommit.cr") %}
  require "./customizations/codecommit/codecommit"
{% end %}
