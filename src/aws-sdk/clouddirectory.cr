require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./clouddirectory/service_error"
require "./clouddirectory/client"
{% if file_exists?(__DIR__ + "/clouddirectory/endpoint_resolver.cr") %}
  require "./clouddirectory/endpoint_resolver"
{% end %}
require "./clouddirectory/shapes"
require "./clouddirectory/paginators"

module AWS::CloudDirectory
  Log = AWS::Log.for(self)

  VERSION = "2017-01-11"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudDirectory::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/clouddirectory/clouddirectory.cr") %}
  require "./customizations/clouddirectory/clouddirectory"
{% end %}
