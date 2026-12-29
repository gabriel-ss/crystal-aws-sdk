require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./qapps/service_error"
require "./qapps/client"
{% if file_exists?(__DIR__ + "/qapps/endpoint_resolver.cr") %}
  require "./qapps/endpoint_resolver"
{% end %}
require "./qapps/shapes"
require "./qapps/paginators"

module AWS::QApps
  Log = AWS::Log.for(self)

  VERSION = "2023-11-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::QApps::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/qapps/qapps.cr") %}
  require "./customizations/qapps/qapps"
{% end %}
