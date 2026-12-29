require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codestarconnections/service_error"
require "./codestarconnections/client"
{% if file_exists?(__DIR__ + "/codestarconnections/endpoint_resolver.cr") %}
  require "./codestarconnections/endpoint_resolver"
{% end %}
require "./codestarconnections/shapes"
require "./codestarconnections/paginators"

module AWS::CodeStarconnections
  Log = AWS::Log.for(self)

  VERSION = "2019-12-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CodeStarconnections::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codestarconnections/codestarconnections.cr") %}
  require "./customizations/codestarconnections/codestarconnections"
{% end %}
