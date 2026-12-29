require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cognitoidentityprovider/service_error"
require "./cognitoidentityprovider/client"
{% if file_exists?(__DIR__ + "/cognitoidentityprovider/endpoint_resolver.cr") %}
  require "./cognitoidentityprovider/endpoint_resolver"
{% end %}
require "./cognitoidentityprovider/shapes"
require "./cognitoidentityprovider/paginators"

module AWS::CognitoIdentityProvider
  Log = AWS::Log.for(self)

  VERSION = "2016-04-18"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CognitoIdentityProvider::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cognitoidentityprovider/cognitoidentityprovider.cr") %}
  require "./customizations/cognitoidentityprovider/cognitoidentityprovider"
{% end %}
