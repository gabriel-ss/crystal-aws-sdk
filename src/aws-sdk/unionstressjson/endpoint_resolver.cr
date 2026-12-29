require "../core/endpoints/rule_set"
require "../core/endpoint_resolver"

class AWS::UnionStressJSON::Client
  struct EndpointParams
    def initialize
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "UnionStress JSON")
    url = if __override_url
            ::URI.parse(__override_url)
          else
            ::AWS::EndpointResolver.new("unionstressjson", sdk_id: "UnionStress JSON").resolve_base(config)
          end
    ::AWS::Endpoints::ResolvedEndpoint.new(url: url)
  end
end
