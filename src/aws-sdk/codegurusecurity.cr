require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codegurusecurity/service_error"
require "./codegurusecurity/client"
{% if file_exists?(__DIR__ + "/codegurusecurity/endpoint_resolver.cr") %}
  require "./codegurusecurity/endpoint_resolver"
{% end %}
require "./codegurusecurity/shapes"
require "./codegurusecurity/paginators"

module AWS::CodeGuruSecurity
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CodeGuruSecurity::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codegurusecurity/codegurusecurity.cr") %}
  require "./customizations/codegurusecurity/codegurusecurity"
{% end %}
