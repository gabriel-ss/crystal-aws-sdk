require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./connectcampaigns/service_error"
require "./connectcampaigns/client"
{% if file_exists?(__DIR__ + "/connectcampaigns/endpoint_resolver.cr") %}
  require "./connectcampaigns/endpoint_resolver"
{% end %}
require "./connectcampaigns/shapes"
require "./connectcampaigns/paginators"

module AWS::ConnectCampaigns
  Log = AWS::Log.for(self)

  VERSION = "2021-01-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ConnectCampaigns::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/connectcampaigns/connectcampaigns.cr") %}
  require "./customizations/connectcampaigns/connectcampaigns"
{% end %}
