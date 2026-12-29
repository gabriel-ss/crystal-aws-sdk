require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./taxsettings/service_error"
require "./taxsettings/client"
{% if file_exists?(__DIR__ + "/taxsettings/endpoint_resolver.cr") %}
  require "./taxsettings/endpoint_resolver"
{% end %}
require "./taxsettings/shapes"
require "./taxsettings/paginators"

module AWS::TaxSettings
  Log = AWS::Log.for(self)

  VERSION = "2018-05-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::TaxSettings::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/taxsettings/taxsettings.cr") %}
  require "./customizations/taxsettings/taxsettings"
{% end %}
