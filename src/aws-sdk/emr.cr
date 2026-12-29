require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./emr/service_error"
require "./emr/client"
{% if file_exists?(__DIR__ + "/emr/endpoint_resolver.cr") %}
  require "./emr/endpoint_resolver"
{% end %}
require "./emr/shapes"
require "./emr/paginators"

module AWS::EMR
  Log = AWS::Log.for(self)

  VERSION = "2009-03-31"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::EMR::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/emr/emr.cr") %}
  require "./customizations/emr/emr"
{% end %}
