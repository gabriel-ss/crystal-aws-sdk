require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::Signin::Client
  struct EndpointParams
    getter use_dual_stack : ::Bool?
    getter use_fips : ::Bool?
    getter endpoint : ::String?
    getter region : ::String?
    getter is_control_plane : ::Bool?
    getter is_o_auth_endpoint : ::Bool?

    def initialize(
      @use_dual_stack : ::Bool? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @region : ::String? = nil,
      @is_control_plane : ::Bool? = nil,
      @is_o_auth_endpoint : ::Bool? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "Signin")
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
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
    param_is_control_plane = static_endpoint_params.is_control_plane
    param_is_control_plane = endpoint_params.is_control_plane if param_is_control_plane.nil?
    param_is_o_auth_endpoint = static_endpoint_params.is_o_auth_endpoint
    param_is_o_auth_endpoint = endpoint_params.is_o_auth_endpoint if param_is_o_auth_endpoint.nil?

    if (!(param_is_control_plane).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_is_control_plane, true)) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws")) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://signin.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.api.aws"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "signin", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
              )
            end
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn")) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://signin.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.api.amazonwebservices.com.cn"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "signin", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
              )
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://signin.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "signin", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
            )
          end
        end
      end
    end
    if (!(param_is_o_auth_endpoint).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_is_o_auth_endpoint, true)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          raise ::AWS::Endpoints::ResolutionError.new("FIPS endpoints are not supported for OAuth operations. Disable FIPS or use a non-OAuth operation.")
        end
      end
    end
    if (!(param_is_o_auth_endpoint).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_is_o_auth_endpoint, true)) == true
        if (!(param_region).nil?) == true
          if (!(!(param_endpoint).nil?)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.oauth.signin.aws"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "signin", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.aws.amazon.com"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.amazonaws.cn"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.amazonaws-us-gov.com"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.c2shome.ic.gov"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.sc2shome.sgov.gov"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-f")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.csphome.hci.ic.gov"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-e")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.csphome.adc-e.uk"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-eusc")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.amazonaws-eusc.eu"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-west-1")) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://signin-fips.amazonaws-us-gov.com"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin-fips.amazonaws-us-gov.com"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
          end
        end
      end
    end
    if (!(param_region).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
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
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.aws.amazon.com"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.amazonaws.cn"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.signin.amazonaws-us-gov.com"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://signin-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
            raise ::AWS::Endpoints::ResolutionError.new("FIPS and DualStack are enabled, but this partition does not support one or both")
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://signin-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://signin.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
          end
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://signin.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end
