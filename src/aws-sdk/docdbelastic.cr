require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./docdbelastic/service_error"
require "./docdbelastic/client"
{% if file_exists?(__DIR__ + "/docdbelastic/endpoint_resolver.cr") %}
  require "./docdbelastic/endpoint_resolver"
{% end %}
require "./docdbelastic/shapes"
require "./docdbelastic/paginators"

module AWS::DocDBElastic
  Log = AWS::Log.for(self)

  VERSION = "2022-11-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DocDBElastic::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/docdbelastic/docdbelastic.cr") %}
  require "./customizations/docdbelastic/docdbelastic"
{% end %}
