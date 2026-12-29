require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::STS::Client
  struct EndpointParams
    getter region : ::String?
    getter use_dual_stack : ::Bool?
    getter use_fips : ::Bool?
    getter endpoint : ::String?
    getter use_global_endpoint : ::Bool?

    def initialize(
      @region : ::String? = nil,
      @use_dual_stack : ::Bool? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @use_global_endpoint : ::Bool? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "STS")
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
    param_use_dual_stack = static_endpoint_params.use_dual_stack
    param_use_dual_stack = endpoint_params.use_dual_stack if param_use_dual_stack.nil?
    param_use_dual_stack = config.use_dualstack? if param_use_dual_stack.nil?
    param_use_dual_stack = false if param_use_dual_stack.nil?
    param_use_fips = static_endpoint_params.use_fips
    param_use_fips = endpoint_params.use_fips if param_use_fips.nil?
    param_use_fips = config.use_fips? if param_use_fips.nil?
    param_use_fips = false if param_use_fips.nil?
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url
    param_use_global_endpoint = static_endpoint_params.use_global_endpoint
    param_use_global_endpoint = endpoint_params.use_global_endpoint if param_use_global_endpoint.nil?
    param_use_global_endpoint = config.sts_regional_endpoints.legacy? if param_use_global_endpoint.nil?
    param_use_global_endpoint = false if param_use_global_endpoint.nil?

    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
      if (!(!(param_endpoint).nil?)) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "ap-northeast-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "ap-south-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "ap-southeast-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "ap-southeast-2")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "ca-central-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "eu-central-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "eu-north-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "eu-west-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "eu-west-2")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "eu-west-3")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "sa-east-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-2")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-west-1")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-west-2")) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://sts.amazonaws.com"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://sts.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_endpoint).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS and custom endpoint are not supported")
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Dualstack and custom endpoint are not supported")
      end
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse(((param_endpoint) || raise ::AWS::Endpoints::ResolutionError.new("endpoint string expression resolved to nil"))),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    if (!(param_region).nil?) == true
      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://sts-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
            raise ::AWS::Endpoints::ResolutionError.new("FIPS and DualStack are enabled, but this partition does not support one or both")
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://sts.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.amazonaws.com"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://sts-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://sts.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://sts.amazonaws.com"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sts", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
          )
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://sts.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end

class AWS::STS::Client
  # The model offers SigV4a: `auth_scheme_preference` can select it.
  SIGV4A_DECLARED = true
end
