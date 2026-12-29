require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./fis/service_error"
require "./fis/client"
{% if file_exists?(__DIR__ + "/fis/endpoint_resolver.cr") %}
  require "./fis/endpoint_resolver"
{% end %}
require "./fis/shapes"
require "./fis/paginators"

module AWS::FIS
  Log = AWS::Log.for(self)

  VERSION = "2020-12-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::FIS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/fis/fis.cr") %}
  require "./customizations/fis/fis"
{% end %}
