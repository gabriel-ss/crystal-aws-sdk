require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::OpenSearchMemory::Client
  struct EndpointParams
    getter region : ::String?
    getter endpoint : ::String?
    getter space_id : ::String?
    getter use_fips : ::Bool?

    def initialize(
      @region : ::String? = nil,
      @endpoint : ::String? = nil,
      @space_id : ::String? = nil,
      @use_fips : ::Bool? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "OpenSearchMemory")
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url
    param_space_id = static_endpoint_params.space_id
    param_space_id ||= endpoint_params.space_id
    param_use_fips = static_endpoint_params.use_fips
    param_use_fips = endpoint_params.use_fips if param_use_fips.nil?
    param_use_fips = config.use_fips? if param_use_fips.nil?
    param_use_fips = false if param_use_fips.nil?

    if (!(param_endpoint).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS and custom endpoint are not supported")
      end
    end
    if (!(param_endpoint).nil?) == true
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(param_endpoint, "Endpoint")}"),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS is not supported with OpenSearch Memory.")
    end
    if (!(::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, true))) == true
      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Region must be a valid host label")
    end
    if (!(param_space_id).nil?) == true
      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_space_id, false)) == true
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_space_id, "SpaceId")}.osm.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.on.aws"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    if (!(param_space_id).nil?) == true
      raise ::AWS::Endpoints::ResolutionError.new("Invalid SpaceId: must be a valid host label")
    end
    return ::AWS::Endpoints::ResolvedEndpoint.new(
      url: ::URI.parse("https://osm.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.api.aws"),
      headers: {} of ::String => ::Array(::String),
      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
    )
  end
end
