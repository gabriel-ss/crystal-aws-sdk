require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./opensearchserverless/service_error"
require "./opensearchserverless/client"
{% if file_exists?(__DIR__ + "/opensearchserverless/endpoint_resolver.cr") %}
  require "./opensearchserverless/endpoint_resolver"
{% end %}
require "./opensearchserverless/shapes"
require "./opensearchserverless/paginators"

module AWS::OpenSearchServerless
  Log = AWS::Log.for(self)

  VERSION = "2021-11-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::OpenSearchServerless::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/opensearchserverless/opensearchserverless.cr") %}
  require "./customizations/opensearchserverless/opensearchserverless"
{% end %}
