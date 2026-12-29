require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./inspector2/service_error"
require "./inspector2/client"
{% if file_exists?(__DIR__ + "/inspector2/endpoint_resolver.cr") %}
  require "./inspector2/endpoint_resolver"
{% end %}
require "./inspector2/shapes"
require "./inspector2/paginators"

module AWS::Inspector2
  Log = AWS::Log.for(self)

  VERSION = "2020-06-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Inspector2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/inspector2/inspector2.cr") %}
  require "./customizations/inspector2/inspector2"
{% end %}
