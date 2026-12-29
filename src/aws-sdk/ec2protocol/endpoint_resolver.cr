require "../core/endpoints/rule_set"
require "../core/endpoint_resolver"

class AWS::EC2Protocol::Client
  struct EndpointParams
    def initialize
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "EC2 Protocol")
    url = if __override_url
            ::URI.parse(__override_url)
          else
            ::AWS::EndpointResolver.new("ec2protocol", sdk_id: "EC2 Protocol").resolve_base(config)
          end
    ::AWS::Endpoints::ResolvedEndpoint.new(url: url)
  end
end
