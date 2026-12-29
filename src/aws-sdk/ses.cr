require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ses/service_error"
require "./ses/client"
{% if file_exists?(__DIR__ + "/ses/endpoint_resolver.cr") %}
  require "./ses/endpoint_resolver"
{% end %}
require "./ses/shapes"
require "./ses/paginators"

module AWS::SES
  Log = AWS::Log.for(self)

  VERSION = "2010-12-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SES::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ses/ses.cr") %}
  require "./customizations/ses/ses"
{% end %}
