require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./sagemakeredge/service_error"
require "./sagemakeredge/client"
{% if file_exists?(__DIR__ + "/sagemakeredge/endpoint_resolver.cr") %}
  require "./sagemakeredge/endpoint_resolver"
{% end %}
require "./sagemakeredge/shapes"
require "./sagemakeredge/paginators"

module AWS::SagemakerEdge
  Log = AWS::Log.for(self)

  VERSION = "2020-09-23"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SagemakerEdge::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/sagemakeredge/sagemakeredge.cr") %}
  require "./customizations/sagemakeredge/sagemakeredge"
{% end %}
