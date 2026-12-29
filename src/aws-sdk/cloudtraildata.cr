require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudtraildata/service_error"
require "./cloudtraildata/client"
{% if file_exists?(__DIR__ + "/cloudtraildata/endpoint_resolver.cr") %}
  require "./cloudtraildata/endpoint_resolver"
{% end %}
require "./cloudtraildata/shapes"
require "./cloudtraildata/paginators"

module AWS::CloudTrailData
  Log = AWS::Log.for(self)

  VERSION = "2021-08-11"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudTrailData::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudtraildata/cloudtraildata.cr") %}
  require "./customizations/cloudtraildata/cloudtraildata"
{% end %}
