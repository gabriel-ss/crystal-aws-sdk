require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./abusesignal/service_error"
require "./abusesignal/client"
{% if file_exists?(__DIR__ + "/abusesignal/endpoint_resolver.cr") %}
  require "./abusesignal/endpoint_resolver"
{% end %}
require "./abusesignal/shapes"
require "./abusesignal/paginators"

module AWS::AbuseSignal
  Log = AWS::Log.for(self)

  VERSION = "2026-01-12"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::AbuseSignal::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/abusesignal/abusesignal.cr") %}
  require "./customizations/abusesignal/abusesignal"
{% end %}
