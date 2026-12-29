require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./mediastore/service_error"
require "./mediastore/client"
{% if file_exists?(__DIR__ + "/mediastore/endpoint_resolver.cr") %}
  require "./mediastore/endpoint_resolver"
{% end %}
require "./mediastore/shapes"
require "./mediastore/paginators"

module AWS::MediaStore
  Log = AWS::Log.for(self)

  VERSION = "2017-09-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::MediaStore::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/mediastore/mediastore.cr") %}
  require "./customizations/mediastore/mediastore"
{% end %}
