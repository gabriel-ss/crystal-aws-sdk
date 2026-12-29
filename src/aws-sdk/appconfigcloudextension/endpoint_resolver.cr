require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::AppConfigCloudExtension::Client
  struct EndpointParams
    getter endpoint : ::String?

    def initialize(
      @endpoint : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "AppConfigCloudExtension")
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url

    if (!(param_endpoint).nil?) == true
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse(((param_endpoint) || raise ::AWS::Endpoints::ResolutionError.new("endpoint string expression resolved to nil"))),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    return ::AWS::Endpoints::ResolvedEndpoint.new(
      url: ::URI.parse("http://localhost:5333/appconfig"),
      headers: {} of ::String => ::Array(::String),
      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
    )
  end
end
