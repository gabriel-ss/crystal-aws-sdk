require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mediapackage/service_error"
require "./mediapackage/client"
{% if file_exists?(__DIR__ + "/mediapackage/endpoint_resolver.cr") %}
  require "./mediapackage/endpoint_resolver"
{% end %}
require "./mediapackage/shapes"
require "./mediapackage/paginators"

module AWS::MediaPackage
  Log = AWS::Log.for(self)

  VERSION = "2017-10-12"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MediaPackage::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mediapackage/mediapackage.cr") %}
  require "./customizations/mediapackage/mediapackage"
{% end %}
