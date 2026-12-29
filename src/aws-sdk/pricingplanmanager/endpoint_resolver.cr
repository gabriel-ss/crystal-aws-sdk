require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::PricingPlanManager::Client
  struct EndpointParams
    getter endpoint : ::String?
    getter region : ::String?

    def initialize(
      @endpoint : ::String? = nil,
      @region : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "Pricing Plan Manager")
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence

    if (!(param_endpoint).nil?) == true
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(param_endpoint, "Endpoint")}"),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "pricingplanmanager", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
      )
    end
    return ::AWS::Endpoints::ResolvedEndpoint.new(
      url: ::URI.parse("https://pricingplanmanager.us-east-1.api.aws"),
      headers: {} of ::String => ::Array(::String),
      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "pricingplanmanager", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
    )
  end
end
