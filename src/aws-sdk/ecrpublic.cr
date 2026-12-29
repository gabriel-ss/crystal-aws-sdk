require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./ecrpublic/service_error"
require "./ecrpublic/client"
{% if file_exists?(__DIR__ + "/ecrpublic/endpoint_resolver.cr") %}
  require "./ecrpublic/endpoint_resolver"
{% end %}
require "./ecrpublic/shapes"
require "./ecrpublic/paginators"

module AWS::ECRPublic
  Log = AWS::Log.for(self)

  VERSION = "2020-10-30"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ECRPublic::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/ecrpublic/ecrpublic.cr") %}
  require "./customizations/ecrpublic/ecrpublic"
{% end %}
