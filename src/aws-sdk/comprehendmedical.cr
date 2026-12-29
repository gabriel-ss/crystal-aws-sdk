require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./comprehendmedical/service_error"
require "./comprehendmedical/client"
{% if file_exists?(__DIR__ + "/comprehendmedical/endpoint_resolver.cr") %}
  require "./comprehendmedical/endpoint_resolver"
{% end %}
require "./comprehendmedical/shapes"
require "./comprehendmedical/paginators"

module AWS::ComprehendMedical
  Log = AWS::Log.for(self)

  VERSION = "2018-10-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ComprehendMedical::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/comprehendmedical/comprehendmedical.cr") %}
  require "./customizations/comprehendmedical/comprehendmedical"
{% end %}
