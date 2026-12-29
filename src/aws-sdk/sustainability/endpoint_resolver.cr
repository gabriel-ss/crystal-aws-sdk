require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::Sustainability::Client
  struct EndpointParams
    getter use_fips : ::Bool?
    getter endpoint : ::String?
    getter region : ::String?

    def initialize(
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @region : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "Sustainability")
    param_use_fips = static_endpoint_params.use_fips
    param_use_fips = endpoint_params.use_fips if param_use_fips.nil?
    param_use_fips = config.use_fips? if param_use_fips.nil?
    param_use_fips = false if param_use_fips.nil?
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence

    if (!(param_endpoint).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS and custom endpoint are not supported")
      end
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse(((param_endpoint) || raise ::AWS::Endpoints::ResolutionError.new("endpoint string expression resolved to nil"))),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4")] of ::AWS::Endpoints::AuthScheme,
      )
    end
    if (!(param_region).nil?) == true
      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://api.sustainability.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
            )
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://sustainability.us-gov.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "us-gov-west-1")] of ::AWS::Endpoints::AuthScheme,
            )
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://sustainability-fips.us-gov.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "us-gov-west-1")] of ::AWS::Endpoints::AuthScheme,
            )
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://sustainability-fips.global.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}")] of ::AWS::Endpoints::AuthScheme,
          )
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://sustainability.global.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}")] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end

class AWS::Sustainability::Client
  # The model offers SigV4a: `auth_scheme_preference` can select it.
  SIGV4A_DECLARED = true
end
