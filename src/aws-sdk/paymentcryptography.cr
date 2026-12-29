require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./paymentcryptography/service_error"
require "./paymentcryptography/client"
{% if file_exists?(__DIR__ + "/paymentcryptography/endpoint_resolver.cr") %}
  require "./paymentcryptography/endpoint_resolver"
{% end %}
require "./paymentcryptography/shapes"
require "./paymentcryptography/paginators"

module AWS::PaymentCryptography
  Log = AWS::Log.for(self)

  VERSION = "2021-09-14"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::PaymentCryptography::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/paymentcryptography/paymentcryptography.cr") %}
  require "./customizations/paymentcryptography/paymentcryptography"
{% end %}
