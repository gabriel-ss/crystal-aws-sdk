require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./connectparticipant/service_error"
require "./connectparticipant/client"
{% if file_exists?(__DIR__ + "/connectparticipant/endpoint_resolver.cr") %}
  require "./connectparticipant/endpoint_resolver"
{% end %}
require "./connectparticipant/shapes"
require "./connectparticipant/paginators"

module AWS::ConnectParticipant
  Log = AWS::Log.for(self)

  VERSION = "2018-09-07"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ConnectParticipant::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/connectparticipant/connectparticipant.cr") %}
  require "./customizations/connectparticipant/connectparticipant"
{% end %}
