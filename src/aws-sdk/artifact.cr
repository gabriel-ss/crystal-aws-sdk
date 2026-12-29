require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./artifact/service_error"
require "./artifact/client"
{% if file_exists?(__DIR__ + "/artifact/endpoint_resolver.cr") %}
  require "./artifact/endpoint_resolver"
{% end %}
require "./artifact/shapes"
require "./artifact/paginators"

module AWS::Artifact
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Artifact::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/artifact/artifact.cr") %}
  require "./customizations/artifact/artifact"
{% end %}
