require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./glue/service_error"
require "./glue/client"
{% if file_exists?(__DIR__ + "/glue/endpoint_resolver.cr") %}
  require "./glue/endpoint_resolver"
{% end %}
require "./glue/shapes"
require "./glue/paginators"

module AWS::Glue
  Log = AWS::Log.for(self)

  VERSION = "2017-03-31"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Glue::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/glue/glue.cr") %}
  require "./customizations/glue/glue"
{% end %}
