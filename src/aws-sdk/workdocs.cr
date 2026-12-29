require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./workdocs/service_error"
require "./workdocs/client"
{% if file_exists?(__DIR__ + "/workdocs/endpoint_resolver.cr") %}
  require "./workdocs/endpoint_resolver"
{% end %}
require "./workdocs/shapes"
require "./workdocs/paginators"

module AWS::WorkDocs
  Log = AWS::Log.for(self)

  VERSION = "2016-05-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::WorkDocs::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/workdocs/workdocs.cr") %}
  require "./customizations/workdocs/workdocs"
{% end %}
