require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::ACM::Client
  struct EndpointParams
    getter region : ::String?
    getter endpoint : ::String?
    getter use_fips : ::Bool?
    getter use_dual_stack : ::Bool?
    getter service_type : ::String?

    def initialize(
      @region : ::String? = nil,
      @endpoint : ::String? = nil,
      @use_fips : ::Bool? = nil,
      @use_dual_stack : ::Bool? = nil,
      @service_type : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "ACM")
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url
    param_use_fips = static_endpoint_params.use_fips
    param_use_fips = endpoint_params.use_fips if param_use_fips.nil?
    param_use_fips = config.use_fips? if param_use_fips.nil?
    param_use_fips = false if param_use_fips.nil?
    param_use_dual_stack = static_endpoint_params.use_dual_stack
    param_use_dual_stack = endpoint_params.use_dual_stack if param_use_dual_stack.nil?
    param_use_dual_stack = config.use_dualstack? if param_use_dual_stack.nil?
    param_use_dual_stack = false if param_use_dual_stack.nil?
    param_service_type = static_endpoint_params.service_type
    param_service_type ||= endpoint_params.service_type
    raise ::AWS::Endpoints::ResolutionError.new("required endpoint parameter not provided: ServiceType") if param_service_type.nil?

    if (!(param_endpoint).nil?) == true
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(param_endpoint, "Endpoint")}"),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
      if (::AWS::Endpoints::Builtins.equals_typed(param_service_type, "ACM-ACME")) == true
        if (!(param_endpoint).nil?) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(param_endpoint, "Endpoint")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          raise ::AWS::Endpoints::ResolutionError.new("FIPS endpoints are not available for ACME operations")
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://acm-acme.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_service_type, "ACM-INVENTORY")) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://acm-inventory-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://acm-inventory.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://acm-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://acm.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.amazonaws.com"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://acm-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://acm.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse("https://acm.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    raise ::AWS::Endpoints::ResolutionError.new("Region must be set to resolve an endpoint.")
  end
end
