require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mediastoredata/service_error"
require "./mediastoredata/client"
{% if file_exists?(__DIR__ + "/mediastoredata/endpoint_resolver.cr") %}
  require "./mediastoredata/endpoint_resolver"
{% end %}
require "./mediastoredata/shapes"
require "./mediastoredata/paginators"

module AWS::MediaStoreData
  Log = AWS::Log.for(self)

  VERSION = "2017-09-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MediaStoreData::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mediastoredata/mediastoredata.cr") %}
  require "./customizations/mediastoredata/mediastoredata"
{% end %}
