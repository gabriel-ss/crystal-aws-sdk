require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./connectcontactlens/service_error"
require "./connectcontactlens/client"
{% if file_exists?(__DIR__ + "/connectcontactlens/endpoint_resolver.cr") %}
  require "./connectcontactlens/endpoint_resolver"
{% end %}
require "./connectcontactlens/shapes"
require "./connectcontactlens/paginators"

module AWS::ConnectContactLens
  Log = AWS::Log.for(self)

  VERSION = "2020-08-21"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ConnectContactLens::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/connectcontactlens/connectcontactlens.cr") %}
  require "./customizations/connectcontactlens/connectcontactlens"
{% end %}
