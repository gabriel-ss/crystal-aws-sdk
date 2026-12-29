require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./partnercentralanalytics/service_error"
require "./partnercentralanalytics/client"
{% if file_exists?(__DIR__ + "/partnercentralanalytics/endpoint_resolver.cr") %}
  require "./partnercentralanalytics/endpoint_resolver"
{% end %}
require "./partnercentralanalytics/shapes"
require "./partnercentralanalytics/paginators"

module AWS::PartnerCentralAnalytics
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PartnerCentralAnalytics::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/partnercentralanalytics/partnercentralanalytics.cr") %}
  require "./customizations/partnercentralanalytics/partnercentralanalytics"
{% end %}
