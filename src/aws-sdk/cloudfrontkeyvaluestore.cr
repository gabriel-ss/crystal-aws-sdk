require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudfrontkeyvaluestore/service_error"
require "./cloudfrontkeyvaluestore/client"
{% if file_exists?(__DIR__ + "/cloudfrontkeyvaluestore/endpoint_resolver.cr") %}
  require "./cloudfrontkeyvaluestore/endpoint_resolver"
{% end %}
require "./cloudfrontkeyvaluestore/shapes"
require "./cloudfrontkeyvaluestore/paginators"

module AWS::CloudFrontKeyValueStore
  Log = AWS::Log.for(self)

  VERSION = "2022-07-26"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudFrontKeyValueStore::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudfrontkeyvaluestore/cloudfrontkeyvaluestore.cr") %}
  require "./customizations/cloudfrontkeyvaluestore/cloudfrontkeyvaluestore"
{% end %}
