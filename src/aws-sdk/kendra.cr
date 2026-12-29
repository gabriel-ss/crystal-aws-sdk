require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kendra/service_error"
require "./kendra/client"
{% if file_exists?(__DIR__ + "/kendra/endpoint_resolver.cr") %}
  require "./kendra/endpoint_resolver"
{% end %}
require "./kendra/shapes"
require "./kendra/paginators"

module AWS::Kendra
  Log = AWS::Log.for(self)

  VERSION = "2019-02-03"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Kendra::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kendra/kendra.cr") %}
  require "./customizations/kendra/kendra"
{% end %}
