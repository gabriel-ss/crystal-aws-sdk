require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./guardduty/service_error"
require "./guardduty/client"
{% if file_exists?(__DIR__ + "/guardduty/endpoint_resolver.cr") %}
  require "./guardduty/endpoint_resolver"
{% end %}
require "./guardduty/shapes"
require "./guardduty/paginators"

module AWS::GuardDuty
  Log = AWS::Log.for(self)

  VERSION = "2017-11-28"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::GuardDuty::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/guardduty/guardduty.cr") %}
  require "./customizations/guardduty/guardduty"
{% end %}
