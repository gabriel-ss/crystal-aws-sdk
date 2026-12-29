require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::KiroAdmin::Client
  struct EndpointParams
    getter region : ::String?
    getter endpoint : ::String?
    getter use_dual_stack : ::Bool?

    def initialize(
      @region : ::String? = nil,
      @endpoint : ::String? = nil,
      @use_dual_stack : ::Bool? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "Kiro Admin")
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url
    param_use_dual_stack = static_endpoint_params.use_dual_stack
    param_use_dual_stack = endpoint_params.use_dual_stack if param_use_dual_stack.nil?
    param_use_dual_stack = config.use_dualstack? if param_use_dual_stack.nil?
    param_use_dual_stack = false if param_use_dual_stack.nil?

    if (!(param_endpoint).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Dualstack and custom endpoint are not supported")
      end
    end
    if (!(param_endpoint).nil?) == true
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse(((param_endpoint) || raise ::AWS::Endpoints::ResolutionError.new("endpoint string expression resolved to nil"))),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    if (!(param_region).nil?) == true
      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-eusc")) == true
          raise ::AWS::Endpoints::ResolutionError.new("Kiro Admin is not available in the aws-eusc partition")
        end
      end
    end
    if (!(param_region).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://dualstack.management.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.kiro.dev"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "eu-central-1")) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://dualstack.management.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.kiro.dev"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but is not supported in this Region")
      end
    end
    if (!(param_region).nil?) == true
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse("https://management.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.kiro.dev"),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end
