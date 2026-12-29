require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./resourcegroupstaggingapi/service_error"
require "./resourcegroupstaggingapi/client"
{% if file_exists?(__DIR__ + "/resourcegroupstaggingapi/endpoint_resolver.cr") %}
  require "./resourcegroupstaggingapi/endpoint_resolver"
{% end %}
require "./resourcegroupstaggingapi/shapes"
require "./resourcegroupstaggingapi/paginators"

module AWS::ResourceGroupsTaggingAPI
  Log = AWS::Log.for(self)

  VERSION = "2017-01-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ResourceGroupsTaggingAPI::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/resourcegroupstaggingapi/resourcegroupstaggingapi.cr") %}
  require "./customizations/resourcegroupstaggingapi/resourcegroupstaggingapi"
{% end %}
