require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::FreeTier::Client
  struct EndpointParams
    getter region : ::String?
    getter use_fips : ::Bool?
    getter endpoint : ::String?

    def initialize(
      @region : ::String? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "FreeTier")
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
    param_use_fips = static_endpoint_params.use_fips
    param_use_fips = endpoint_params.use_fips if param_use_fips.nil?
    param_use_fips = config.use_fips? if param_use_fips.nil?
    param_use_fips = false if param_use_fips.nil?
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url

    if (!(param_endpoint).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS and custom endpoint are not supported")
      end
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse(((param_endpoint) || raise ::AWS::Endpoints::ResolutionError.new("endpoint string expression resolved to nil"))),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    if (!(param_region).nil?) == true
      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://freetier-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.api.aws"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://freetier.us-east-1.api.aws"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "freetier", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
          )
        end
        if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://freetier-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-cn-global")) == true
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://freetier.cn-northwest-1.api.amazonwebservices.com.cn"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "freetier", signing_region: "cn-northwest-1")] of ::AWS::Endpoints::AuthScheme,
            )
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://freetier.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://freetier-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-cn-global")) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://freetier.cn-northwest-1.api.amazonwebservices.com.cn"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "freetier", signing_region: "cn-northwest-1")] of ::AWS::Endpoints::AuthScheme,
          )
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://freetier.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end
