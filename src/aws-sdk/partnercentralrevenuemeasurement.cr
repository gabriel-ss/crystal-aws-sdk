require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./partnercentralrevenuemeasurement/service_error"
require "./partnercentralrevenuemeasurement/client"
{% if file_exists?(__DIR__ + "/partnercentralrevenuemeasurement/endpoint_resolver.cr") %}
  require "./partnercentralrevenuemeasurement/endpoint_resolver"
{% end %}
require "./partnercentralrevenuemeasurement/shapes"
require "./partnercentralrevenuemeasurement/paginators"

module AWS::PartnerCentralRevenueMeasurement
  Log = AWS::Log.for(self)

  VERSION = "2022-07-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PartnerCentralRevenueMeasurement::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/partnercentralrevenuemeasurement/partnercentralrevenuemeasurement.cr") %}
  require "./customizations/partnercentralrevenuemeasurement/partnercentralrevenuemeasurement"
{% end %}
