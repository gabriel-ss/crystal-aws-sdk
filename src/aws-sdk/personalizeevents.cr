require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./personalizeevents/service_error"
require "./personalizeevents/client"
{% if file_exists?(__DIR__ + "/personalizeevents/endpoint_resolver.cr") %}
  require "./personalizeevents/endpoint_resolver"
{% end %}
require "./personalizeevents/shapes"
require "./personalizeevents/paginators"

module AWS::PersonalizeEvents
  Log = AWS::Log.for(self)

  VERSION = "2018-03-22"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PersonalizeEvents::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/personalizeevents/personalizeevents.cr") %}
  require "./customizations/personalizeevents/personalizeevents"
{% end %}
