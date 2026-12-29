require "./core/*"
# `core/*` doesn't recurse; `mock_for` below needs this.
require "./core/testing/mock"
# Order matters: `client` pulls in the macros the shapes use;
# `endpoint_resolver` reopens `Client`; paginators include
# `Iterator(<Response>)`, so the shapes must already be defined.
require "./route53recoverycontrolconfig/service_error"
require "./route53recoverycontrolconfig/client"
{% if file_exists?(__DIR__ + "/route53recoverycontrolconfig/endpoint_resolver.cr") %}
  require "./route53recoverycontrolconfig/endpoint_resolver"
{% end %}
require "./route53recoverycontrolconfig/shapes"
require "./route53recoverycontrolconfig/paginators"

module AWS::Route53RecoveryControlConfig
  Log = AWS::Log.for(self)

  VERSION = "2020-11-02"
end

# A no-op unless `aws-sdk/testing` is required, which adds stubbing
# to the client. Placed after the shapes so their types resolve.
AWS::Core::Testing.mock_for ::AWS::Route53RecoveryControlConfig::Client

# Hand-written customizations for this service, if any.
{% if file_exists?(__DIR__ + "/customizations/route53recoverycontrolconfig/route53recoverycontrolconfig.cr") %}
  require "./customizations/route53recoverycontrolconfig/route53recoverycontrolconfig"
{% end %}
