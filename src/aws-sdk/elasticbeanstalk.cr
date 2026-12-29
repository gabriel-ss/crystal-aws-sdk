require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./elasticbeanstalk/service_error"
require "./elasticbeanstalk/client"
{% if file_exists?(__DIR__ + "/elasticbeanstalk/endpoint_resolver.cr") %}
  require "./elasticbeanstalk/endpoint_resolver"
{% end %}
require "./elasticbeanstalk/shapes"
require "./elasticbeanstalk/paginators"

module AWS::ElasticBeanstalk
  Log = AWS::Log.for(self)

  VERSION = "2010-12-01"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::ElasticBeanstalk::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/elasticbeanstalk/elasticbeanstalk.cr") %}
  require "./customizations/elasticbeanstalk/elasticbeanstalk"
{% end %}
