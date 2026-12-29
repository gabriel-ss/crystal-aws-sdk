require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./dataexchange/service_error"
require "./dataexchange/client"
{% if file_exists?(__DIR__ + "/dataexchange/endpoint_resolver.cr") %}
  require "./dataexchange/endpoint_resolver"
{% end %}
require "./dataexchange/shapes"
require "./dataexchange/paginators"

module AWS::DataExchange
  Log = AWS::Log.for(self)

  VERSION = "2017-07-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::DataExchange::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/dataexchange/dataexchange.cr") %}
  require "./customizations/dataexchange/dataexchange"
{% end %}
