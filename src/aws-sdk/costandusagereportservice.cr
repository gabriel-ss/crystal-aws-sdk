require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./costandusagereportservice/service_error"
require "./costandusagereportservice/client"
{% if file_exists?(__DIR__ + "/costandusagereportservice/endpoint_resolver.cr") %}
  require "./costandusagereportservice/endpoint_resolver"
{% end %}
require "./costandusagereportservice/shapes"
require "./costandusagereportservice/paginators"

module AWS::CostandUsageReportService
  Log = AWS::Log.for(self)

  VERSION = "2017-01-06"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::CostandUsageReportService::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/costandusagereportservice/costandusagereportservice.cr") %}
  require "./customizations/costandusagereportservice/costandusagereportservice"
{% end %}
