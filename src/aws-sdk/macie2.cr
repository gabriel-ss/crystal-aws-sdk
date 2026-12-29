require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./macie2/service_error"
require "./macie2/client"
{% if file_exists?(__DIR__ + "/macie2/endpoint_resolver.cr") %}
  require "./macie2/endpoint_resolver"
{% end %}
require "./macie2/shapes"
require "./macie2/paginators"

module AWS::Macie2
  Log = AWS::Log.for(self)

  VERSION = "2020-01-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Macie2::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/macie2/macie2.cr") %}
  require "./customizations/macie2/macie2"
{% end %}
