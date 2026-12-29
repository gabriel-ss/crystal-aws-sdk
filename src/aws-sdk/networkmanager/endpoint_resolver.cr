require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::NetworkManager::Client
  struct EndpointParams
    getter region : ::String?
    getter use_dual_stack : ::Bool?
    getter use_fips : ::Bool?
    getter endpoint : ::String?
    getter network_agent_regional : ::Bool?
    getter operation_type : ::String?
    getter resource_arn : ::String?

    def initialize(
      @region : ::String? = nil,
      @use_dual_stack : ::Bool? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @network_agent_regional : ::Bool? = nil,
      @operation_type : ::String? = nil,
      @resource_arn : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "NetworkManager")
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
    param_network_agent_regional = static_endpoint_params.network_agent_regional
    param_network_agent_regional = endpoint_params.network_agent_regional if param_network_agent_regional.nil?
    param_operation_type = static_endpoint_params.operation_type
    param_operation_type ||= endpoint_params.operation_type
    param_resource_arn = static_endpoint_params.resource_arn
    param_resource_arn ||= endpoint_params.resource_arn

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
        if (!(param_network_agent_regional).nil?) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_network_agent_regional, true)) == true
            if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://networkmanager-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://networkmanager-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://networkmanager.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                end
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://networkmanager.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
              )
            end
            raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Region #{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")} is not a valid host label")
          end
        end
        if (!(param_operation_type).nil?) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_operation_type, "TAGGING")) == true
            if (!(param_resource_arn).nil?) == true
              if bound_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_resource_arn)
                if (::AWS::Endpoints::Builtins.equals_typed((bound_arn)[:service], "networkmanager")) == true
                  if bound_resource_type = (bound_arn)[:resourceId][0]?
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_resource_type, "network-scope")) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://networkmanager-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                          end
                        end
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://networkmanager-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                              )
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                          end
                        end
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://networkmanager.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                              )
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                          end
                        end
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://networkmanager.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Region #{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")} is not a valid host label")
                    end
                  end
                end
              end
            end
          end
        end
        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov"))) == true
          if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://networkmanager-fips.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}")] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                end
                raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://networkmanager-fips.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://networkmanager.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
              end
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://networkmanager.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:implicitGlobalRegion], "PartitionResult#implicitGlobalRegion")}")] of ::AWS::Endpoints::AuthScheme,
            )
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://networkmanager.us-gov-west-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "us-gov-west-1")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
              end
              raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://networkmanager.us-gov-west-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "us-gov-west-1")] of ::AWS::Endpoints::AuthScheme,
                )
              end
              raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://networkmanager.us-gov-west-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "us-gov-west-1")] of ::AWS::Endpoints::AuthScheme,
                )
              end
              raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
            end
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://networkmanager.us-gov-west-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "us-gov-west-1")] of ::AWS::Endpoints::AuthScheme,
          )
        end
        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://networkmanager-fips.us-west-2.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "us-west-2")] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
              end
              raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://networkmanager.us-west-2.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "us-west-2")] of ::AWS::Endpoints::AuthScheme,
                )
              end
              raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsFIPS])) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://networkmanager-fips.us-west-2.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "us-west-2")] of ::AWS::Endpoints::AuthScheme,
                )
              end
              raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
            end
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://networkmanager.us-west-2.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "networkmanager", signing_region: "us-west-2")] of ::AWS::Endpoints::AuthScheme,
          )
        end
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end
