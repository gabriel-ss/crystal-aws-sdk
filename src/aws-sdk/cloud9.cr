require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloud9/service_error"
require "./cloud9/client"
{% if file_exists?(__DIR__ + "/cloud9/endpoint_resolver.cr") %}
  require "./cloud9/endpoint_resolver"
{% end %}
require "./cloud9/shapes"
require "./cloud9/paginators"

module AWS::Cloud9
  Log = AWS::Log.for(self)

  VERSION = "2017-09-23"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Cloud9::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloud9/cloud9.cr") %}
  require "./customizations/cloud9/cloud9"
{% end %}
