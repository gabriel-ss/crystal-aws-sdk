require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./accountaccess/service_error"
require "./accountaccess/client"
{% if file_exists?(__DIR__ + "/accountaccess/endpoint_resolver.cr") %}
  require "./accountaccess/endpoint_resolver"
{% end %}
require "./accountaccess/shapes"
require "./accountaccess/paginators"

module AWS::AccountAccess
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AccountAccess::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/accountaccess/accountaccess.cr") %}
  require "./customizations/accountaccess/accountaccess"
{% end %}
