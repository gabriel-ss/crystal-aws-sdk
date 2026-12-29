require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./cloudextensions/service_error"
require "./cloudextensions/client"
{% if file_exists?(__DIR__ + "/cloudextensions/endpoint_resolver.cr") %}
  require "./cloudextensions/endpoint_resolver"
{% end %}
require "./cloudextensions/shapes"
require "./cloudextensions/paginators"

module AWS::CloudExtensions
  Log = AWS::Log.for(self)

  VERSION = "2026-11-29"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CloudExtensions::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/cloudextensions/cloudextensions.cr") %}
  require "./customizations/cloudextensions/cloudextensions"
{% end %}
