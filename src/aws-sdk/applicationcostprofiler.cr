require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./applicationcostprofiler/service_error"
require "./applicationcostprofiler/client"
{% if file_exists?(__DIR__ + "/applicationcostprofiler/endpoint_resolver.cr") %}
  require "./applicationcostprofiler/endpoint_resolver"
{% end %}
require "./applicationcostprofiler/shapes"
require "./applicationcostprofiler/paginators"

module AWS::ApplicationCostProfiler
  Log = AWS::Log.for(self)

  VERSION = "2020-09-10"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ApplicationCostProfiler::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/applicationcostprofiler/applicationcostprofiler.cr") %}
  require "./customizations/applicationcostprofiler/applicationcostprofiler"
{% end %}
