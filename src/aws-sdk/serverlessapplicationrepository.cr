require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./serverlessapplicationrepository/service_error"
require "./serverlessapplicationrepository/client"
{% if file_exists?(__DIR__ + "/serverlessapplicationrepository/endpoint_resolver.cr") %}
  require "./serverlessapplicationrepository/endpoint_resolver"
{% end %}
require "./serverlessapplicationrepository/shapes"
require "./serverlessapplicationrepository/paginators"

module AWS::ServerlessApplicationRepository
  Log = AWS::Log.for(self)

  VERSION = "2017-09-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ServerlessApplicationRepository::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/serverlessapplicationrepository/serverlessapplicationrepository.cr") %}
  require "./customizations/serverlessapplicationrepository/serverlessapplicationrepository"
{% end %}
