require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudtrail/service_error"
require "./cloudtrail/client"
{% if file_exists?(__DIR__ + "/cloudtrail/endpoint_resolver.cr") %}
  require "./cloudtrail/endpoint_resolver"
{% end %}
require "./cloudtrail/shapes"
require "./cloudtrail/paginators"

module AWS::CloudTrail
  Log = AWS::Log.for(self)

  VERSION = "2013-11-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudTrail::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudtrail/cloudtrail.cr") %}
  require "./customizations/cloudtrail/cloudtrail"
{% end %}
