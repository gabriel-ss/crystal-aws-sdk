require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./signerdata/service_error"
require "./signerdata/client"
{% if file_exists?(__DIR__ + "/signerdata/endpoint_resolver.cr") %}
  require "./signerdata/endpoint_resolver"
{% end %}
require "./signerdata/shapes"
require "./signerdata/paginators"

module AWS::SignerData
  Log = AWS::Log.for(self)

  VERSION = "2017-08-25"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SignerData::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/signerdata/signerdata.cr") %}
  require "./customizations/signerdata/signerdata"
{% end %}
