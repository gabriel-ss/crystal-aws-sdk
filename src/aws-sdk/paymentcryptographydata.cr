require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./paymentcryptographydata/service_error"
require "./paymentcryptographydata/client"
{% if file_exists?(__DIR__ + "/paymentcryptographydata/endpoint_resolver.cr") %}
  require "./paymentcryptographydata/endpoint_resolver"
{% end %}
require "./paymentcryptographydata/shapes"
require "./paymentcryptographydata/paginators"

module AWS::PaymentCryptographyData
  Log = AWS::Log.for(self)

  VERSION = "2022-02-03"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PaymentCryptographyData::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/paymentcryptographydata/paymentcryptographydata.cr") %}
  require "./customizations/paymentcryptographydata/paymentcryptographydata"
{% end %}
