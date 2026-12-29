require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./codegurureviewer/service_error"
require "./codegurureviewer/client"
{% if file_exists?(__DIR__ + "/codegurureviewer/endpoint_resolver.cr") %}
  require "./codegurureviewer/endpoint_resolver"
{% end %}
require "./codegurureviewer/shapes"
require "./codegurureviewer/paginators"

module AWS::CodeGuruReviewer
  Log = AWS::Log.for(self)

  VERSION = "2019-09-19"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CodeGuruReviewer::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/codegurureviewer/codegurureviewer.cr") %}
  require "./customizations/codegurureviewer/codegurureviewer"
{% end %}
