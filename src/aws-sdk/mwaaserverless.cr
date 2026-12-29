require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mwaaserverless/service_error"
require "./mwaaserverless/client"
{% if file_exists?(__DIR__ + "/mwaaserverless/endpoint_resolver.cr") %}
  require "./mwaaserverless/endpoint_resolver"
{% end %}
require "./mwaaserverless/shapes"
require "./mwaaserverless/paginators"

module AWS::MWAAServerless
  Log = AWS::Log.for(self)

  VERSION = "2024-07-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MWAAServerless::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mwaaserverless/mwaaserverless.cr") %}
  require "./customizations/mwaaserverless/mwaaserverless"
{% end %}
