require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ssmcontacts/service_error"
require "./ssmcontacts/client"
{% if file_exists?(__DIR__ + "/ssmcontacts/endpoint_resolver.cr") %}
  require "./ssmcontacts/endpoint_resolver"
{% end %}
require "./ssmcontacts/shapes"
require "./ssmcontacts/paginators"

module AWS::SSMContacts
  Log = AWS::Log.for(self)

  VERSION = "2021-05-03"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::SSMContacts::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ssmcontacts/ssmcontacts.cr") %}
  require "./customizations/ssmcontacts/ssmcontacts"
{% end %}
