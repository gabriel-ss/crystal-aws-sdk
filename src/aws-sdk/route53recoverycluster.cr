require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./route53recoverycluster/service_error"
require "./route53recoverycluster/client"
{% if file_exists?(__DIR__ + "/route53recoverycluster/endpoint_resolver.cr") %}
  require "./route53recoverycluster/endpoint_resolver"
{% end %}
require "./route53recoverycluster/shapes"
require "./route53recoverycluster/paginators"

module AWS::Route53RecoveryCluster
  Log = AWS::Log.for(self)

  VERSION = "2019-12-02"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Route53RecoveryCluster::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/route53recoverycluster/route53recoverycluster.cr") %}
  require "./customizations/route53recoverycluster/route53recoverycluster"
{% end %}
