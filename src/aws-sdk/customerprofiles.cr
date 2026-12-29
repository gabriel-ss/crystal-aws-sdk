require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./customerprofiles/service_error"
require "./customerprofiles/client"
{% if file_exists?(__DIR__ + "/customerprofiles/endpoint_resolver.cr") %}
  require "./customerprofiles/endpoint_resolver"
{% end %}
require "./customerprofiles/shapes"
require "./customerprofiles/paginators"

module AWS::CustomerProfiles
  Log = AWS::Log.for(self)

  VERSION = "2020-08-15"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CustomerProfiles::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/customerprofiles/customerprofiles.cr") %}
  require "./customizations/customerprofiles/customerprofiles"
{% end %}
