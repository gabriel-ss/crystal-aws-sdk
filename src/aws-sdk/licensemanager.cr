require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./licensemanager/service_error"
require "./licensemanager/client"
{% if file_exists?(__DIR__ + "/licensemanager/endpoint_resolver.cr") %}
  require "./licensemanager/endpoint_resolver"
{% end %}
require "./licensemanager/shapes"
require "./licensemanager/paginators"

module AWS::LicenseManager
  Log = AWS::Log.for(self)

  VERSION = "2018-08-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::LicenseManager::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/licensemanager/licensemanager.cr") %}
  require "./customizations/licensemanager/licensemanager"
{% end %}
