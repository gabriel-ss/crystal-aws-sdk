require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./accessanalyzer/service_error"
require "./accessanalyzer/client"
{% if file_exists?(__DIR__ + "/accessanalyzer/endpoint_resolver.cr") %}
  require "./accessanalyzer/endpoint_resolver"
{% end %}
require "./accessanalyzer/shapes"
require "./accessanalyzer/paginators"

module AWS::AccessAnalyzer
  Log = AWS::Log.for(self)

  VERSION = "2019-11-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AccessAnalyzer::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/accessanalyzer/accessanalyzer.cr") %}
  require "./customizations/accessanalyzer/accessanalyzer"
{% end %}
