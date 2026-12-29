require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::CodeCatalyst::Client
  struct EndpointParams
    getter use_fips : ::Bool?
    getter region : ::String?
    getter endpoint : ::String?

    def initialize(
      @use_fips : ::Bool? = nil,
      @region : ::String? = nil,
      @endpoint : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "CodeCatalyst")
    param_use_fips = static_endpoint_params.use_fips
    param_use_fips = endpoint_params.use_fips if param_use_fips.nil?
    param_use_fips = config.use_fips? if param_use_fips.nil?
    param_use_fips = false if param_use_fips.nil?
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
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
    if (!(!(param_region).nil?)) == true
      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed("us-west-2")
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], false)) == true
            raise ::AWS::Endpoints::ResolutionError.new("Partition does not support FIPS.")
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://codecatalyst-fips.global.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://codecatalyst.global.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    if (!(param_region).nil?) == true
      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], false)) == true
            raise ::AWS::Endpoints::ResolutionError.new("Partition does not support FIPS.")
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://codecatalyst-fips.global.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://codecatalyst.global.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("no rule matched the given parameters")
  end
end
