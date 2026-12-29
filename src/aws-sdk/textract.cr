require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./textract/service_error"
require "./textract/client"
{% if file_exists?(__DIR__ + "/textract/endpoint_resolver.cr") %}
  require "./textract/endpoint_resolver"
{% end %}
require "./textract/shapes"
require "./textract/paginators"

module AWS::Textract
  Log = AWS::Log.for(self)

  VERSION = "2018-06-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Textract::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/textract/textract.cr") %}
  require "./customizations/textract/textract"
{% end %}
