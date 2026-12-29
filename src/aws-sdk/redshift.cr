require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./redshift/service_error"
require "./redshift/client"
{% if file_exists?(__DIR__ + "/redshift/endpoint_resolver.cr") %}
  require "./redshift/endpoint_resolver"
{% end %}
require "./redshift/shapes"
require "./redshift/paginators"

module AWS::Redshift
  Log = AWS::Log.for(self)

  VERSION = "2012-12-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Redshift::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/redshift/redshift.cr") %}
  require "./customizations/redshift/redshift"
{% end %}
