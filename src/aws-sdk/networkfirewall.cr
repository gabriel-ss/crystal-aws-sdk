require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./networkfirewall/service_error"
require "./networkfirewall/client"
{% if file_exists?(__DIR__ + "/networkfirewall/endpoint_resolver.cr") %}
  require "./networkfirewall/endpoint_resolver"
{% end %}
require "./networkfirewall/shapes"
require "./networkfirewall/paginators"

module AWS::NetworkFirewall
  Log = AWS::Log.for(self)

  VERSION = "2020-11-12"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::NetworkFirewall::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/networkfirewall/networkfirewall.cr") %}
  require "./customizations/networkfirewall/networkfirewall"
{% end %}
