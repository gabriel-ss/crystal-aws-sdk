require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./proton/service_error"
require "./proton/client"
{% if file_exists?(__DIR__ + "/proton/endpoint_resolver.cr") %}
  require "./proton/endpoint_resolver"
{% end %}
require "./proton/shapes"
require "./proton/paginators"

module AWS::Proton
  Log = AWS::Log.for(self)

  VERSION = "2020-07-20"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Proton::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/proton/proton.cr") %}
  require "./customizations/proton/proton"
{% end %}
