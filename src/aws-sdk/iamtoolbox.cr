require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./iamtoolbox/service_error"
require "./iamtoolbox/client"
{% if file_exists?(__DIR__ + "/iamtoolbox/endpoint_resolver.cr") %}
  require "./iamtoolbox/endpoint_resolver"
{% end %}
require "./iamtoolbox/shapes"
require "./iamtoolbox/paginators"

module AWS::IAMToolbox
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::IAMToolbox::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/iamtoolbox/iamtoolbox.cr") %}
  require "./customizations/iamtoolbox/iamtoolbox"
{% end %}
