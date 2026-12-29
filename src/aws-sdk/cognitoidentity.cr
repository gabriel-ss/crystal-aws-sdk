require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cognitoidentity/service_error"
require "./cognitoidentity/client"
{% if file_exists?(__DIR__ + "/cognitoidentity/endpoint_resolver.cr") %}
  require "./cognitoidentity/endpoint_resolver"
{% end %}
require "./cognitoidentity/shapes"
require "./cognitoidentity/paginators"

module AWS::CognitoIdentity
  Log = AWS::Log.for(self)

  VERSION = "2014-06-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CognitoIdentity::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cognitoidentity/cognitoidentity.cr") %}
  require "./customizations/cognitoidentity/cognitoidentity"
{% end %}
