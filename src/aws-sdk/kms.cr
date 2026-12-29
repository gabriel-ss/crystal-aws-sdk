require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./kms/service_error"
require "./kms/client"
{% if file_exists?(__DIR__ + "/kms/endpoint_resolver.cr") %}
  require "./kms/endpoint_resolver"
{% end %}
require "./kms/shapes"
require "./kms/paginators"

module AWS::KMS
  Log = AWS::Log.for(self)

  VERSION = "2014-11-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::KMS::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/kms/kms.cr") %}
  require "./customizations/kms/kms"
{% end %}
