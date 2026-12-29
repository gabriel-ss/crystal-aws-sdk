require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./rekognition/service_error"
require "./rekognition/client"
{% if file_exists?(__DIR__ + "/rekognition/endpoint_resolver.cr") %}
  require "./rekognition/endpoint_resolver"
{% end %}
require "./rekognition/shapes"
require "./rekognition/paginators"

module AWS::Rekognition
  Log = AWS::Log.for(self)

  VERSION = "2016-06-27"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Rekognition::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/rekognition/rekognition.cr") %}
  require "./customizations/rekognition/rekognition"
{% end %}
