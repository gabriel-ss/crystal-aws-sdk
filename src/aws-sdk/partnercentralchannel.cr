require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./partnercentralchannel/service_error"
require "./partnercentralchannel/client"
{% if file_exists?(__DIR__ + "/partnercentralchannel/endpoint_resolver.cr") %}
  require "./partnercentralchannel/endpoint_resolver"
{% end %}
require "./partnercentralchannel/shapes"
require "./partnercentralchannel/paginators"

module AWS::PartnerCentralChannel
  Log = AWS::Log.for(self)

  VERSION = "2024-03-18"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PartnerCentralChannel::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/partnercentralchannel/partnercentralchannel.cr") %}
  require "./customizations/partnercentralchannel/partnercentralchannel"
{% end %}
