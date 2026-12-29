require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::EventBridgeV2::Client
  struct EndpointParams
    getter region : ::String?
    getter endpoint : ::String?
    getter use_fips : ::Bool?
    getter use_dual_stack : ::Bool?
    getter account_id : ::String?
    getter event_bus_arn : ::String?
    getter account_id_endpoint_mode : ::String?

    def initialize(
      @region : ::String? = nil,
      @endpoint : ::String? = nil,
      @use_fips : ::Bool? = nil,
      @use_dual_stack : ::Bool? = nil,
      @account_id : ::String? = nil,
      @event_bus_arn : ::String? = nil,
      @account_id_endpoint_mode : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "EventBridgeV2")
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
    param_account_id = static_endpoint_params.account_id
    param_account_id ||= endpoint_params.account_id
    __effective_mode = static_endpoint_params.account_id_endpoint_mode
    __effective_mode ||= endpoint_params.account_id_endpoint_mode
    __effective_mode ||= config.account_id_endpoint_mode.try(&.to_wire)
    if param_account_id.nil? && __effective_mode != "disabled"
      param_account_id = config.account_id.try(&.presence)
      if param_account_id.nil? && !unsigned && !config.credentials_provider.anonymous?
        begin
          param_account_id = config.credentials_provider.credentials.account_id.try(&.presence)
        rescue ex
          raise ex if __effective_mode == "required"
        end
      end
    end
    param_event_bus_arn = static_endpoint_params.event_bus_arn
    param_event_bus_arn ||= endpoint_params.event_bus_arn
    param_account_id_endpoint_mode = static_endpoint_params.account_id_endpoint_mode
    param_account_id_endpoint_mode ||= endpoint_params.account_id_endpoint_mode
    param_account_id_endpoint_mode ||= config.account_id_endpoint_mode.try(&.to_wire)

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
    if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
      if (!(param_account_id_endpoint_mode).nil?) == true
        if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
          if (!(param_event_bus_arn).nil?) == true
            if bound_parsed_bus_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_event_bus_arn)
              if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_bus_arn)[:service], "events")) == true
                if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_bus_arn)[:accountId], false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_bus_arn[:accountId], "ParsedBusArn#accountId")}.eventsv2-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("FIPS and DualStack are enabled, but this partition does not support one or both")
                    end
                  end
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_bus_arn[:accountId], "ParsedBusArn#accountId")}.eventsv2-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                        extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                      )
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                  end
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_bus_arn[:accountId], "ParsedBusArn#accountId")}.eventsv2.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                        extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                      )
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                  end
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_bus_arn[:accountId], "ParsedBusArn#accountId")}.eventsv2.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
              end
            end
          end
        end
      end
      if (!(param_account_id_endpoint_mode).nil?) == true
        if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
          if (!(param_account_id).nil?) == true
            if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.eventsv2-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                        extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                      )
                    end
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("FIPS and DualStack are enabled, but this partition does not support one or both")
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.eventsv2-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.eventsv2.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.eventsv2.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
              )
            end
            raise ::AWS::Endpoints::ResolutionError.new("Credentials-sourced account ID parameter is invalid")
          end
        end
      end
      if (!(param_account_id_endpoint_mode).nil?) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
          raise ::AWS::Endpoints::ResolutionError.new("AccountIdEndpointMode is required but no AccountID was provided or able to be loaded")
        end
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
            if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://eventsv2-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
          raise ::AWS::Endpoints::ResolutionError.new("FIPS and DualStack are enabled, but this partition does not support one or both")
        end
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://eventsv2-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://eventsv2.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
      end
      return ::AWS::Endpoints::ResolvedEndpoint.new(
        url: ::URI.parse("https://eventsv2.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    raise ::AWS::Endpoints::ResolutionError.new("no rule matched the given parameters")
  end
end
