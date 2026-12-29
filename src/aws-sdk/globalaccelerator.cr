require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./globalaccelerator/service_error"
require "./globalaccelerator/client"
{% if file_exists?(__DIR__ + "/globalaccelerator/endpoint_resolver.cr") %}
  require "./globalaccelerator/endpoint_resolver"
{% end %}
require "./globalaccelerator/shapes"
require "./globalaccelerator/paginators"

module AWS::GlobalAccelerator
  Log = AWS::Log.for(self)

  VERSION = "2018-08-08"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::GlobalAccelerator::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/globalaccelerator/globalaccelerator.cr") %}
  require "./customizations/globalaccelerator/globalaccelerator"
{% end %}
