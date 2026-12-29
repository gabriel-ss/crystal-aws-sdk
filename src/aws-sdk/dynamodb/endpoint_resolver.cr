require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::DynamoDB::Client
  struct EndpointParams
    getter region : ::String?
    getter use_dual_stack : ::Bool?
    getter use_fips : ::Bool?
    getter endpoint : ::String?
    getter account_id : ::String?
    getter account_id_endpoint_mode : ::String?
    getter resource_arn : ::String?
    getter resource_arn_list : ::Array(::String)?
    getter is_search_operation : ::Bool?

    def initialize(
      @region : ::String? = nil,
      @use_dual_stack : ::Bool? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @account_id : ::String? = nil,
      @account_id_endpoint_mode : ::String? = nil,
      @resource_arn : ::String? = nil,
      @resource_arn_list : ::Array(::String)? = nil,
      @is_search_operation : ::Bool? = nil,
    )
    end

    def copy_with(
      region : ::String? = @region,
      use_dual_stack : ::Bool? = @use_dual_stack,
      use_fips : ::Bool? = @use_fips,
      endpoint : ::String? = @endpoint,
      account_id : ::String? = @account_id,
      account_id_endpoint_mode : ::String? = @account_id_endpoint_mode,
      resource_arn : ::String? = @resource_arn,
      resource_arn_list : ::Array(::String)? = @resource_arn_list,
      is_search_operation : ::Bool? = @is_search_operation,
    ) : self
      self.class.new(
        region: region,
        use_dual_stack: use_dual_stack,
        use_fips: use_fips,
        endpoint: endpoint,
        account_id: account_id,
        account_id_endpoint_mode: account_id_endpoint_mode,
        resource_arn: resource_arn,
        resource_arn_list: resource_arn_list,
        is_search_operation: is_search_operation
      )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "DynamoDB")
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
    param_account_id_endpoint_mode = static_endpoint_params.account_id_endpoint_mode
    param_account_id_endpoint_mode ||= endpoint_params.account_id_endpoint_mode
    param_account_id_endpoint_mode ||= config.account_id_endpoint_mode.try(&.to_wire)
    param_resource_arn = static_endpoint_params.resource_arn
    param_resource_arn ||= endpoint_params.resource_arn
    param_resource_arn_list = static_endpoint_params.resource_arn_list
    param_resource_arn_list ||= endpoint_params.resource_arn_list
    param_is_search_operation = static_endpoint_params.is_search_operation
    param_is_search_operation = endpoint_params.is_search_operation if param_is_search_operation.nil?

    if (!(param_endpoint).nil?) == true
      if (!(param_region).nil?) == true
        if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
          if bound_parsed_endpoint = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS and custom endpoint are not supported")
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Dualstack and custom endpoint are not supported")
            end
            if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_endpoint)[:authority], "dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}")) == true
              raise ::AWS::Endpoints::ResolutionError.new("Endpoint override is not supported for dual-stack endpoints. Please enable dual-stack functionality by enabling the configuration. For more details, see: https://docs.aws.amazon.com/sdkref/latest/guide/feature-endpoints.html")
            end
            if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_endpoint)[:authority], "search-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}")) == true
              raise ::AWS::Endpoints::ResolutionError.new("Endpoint override is not supported for dual-stack endpoints. Please enable dual-stack functionality by enabling the configuration. For more details, see: https://docs.aws.amazon.com/sdkref/latest/guide/feature-endpoints.html")
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(param_endpoint, "Endpoint")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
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
        url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(param_endpoint, "Endpoint")}"),
        headers: {} of ::String => ::Array(::String),
        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
      )
    end
    if (!(param_region).nil?) == true
      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "local")) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
            raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS and local endpoint are not supported")
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Dualstack and local endpoint are not supported")
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("http://localhost:8000"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "dynamodb", signing_region: "us-east-1")] of ::AWS::Endpoints::AuthScheme,
          )
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                if (!(param_account_id_endpoint_mode).nil?) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required and FIPS is enabled, but FIPS account endpoints are not supported")
                  end
                end
                if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-east-1"))) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-west-1"))) == true
                      if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-north-1"))) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-northwest-1"))) == true
                          if (!(param_is_search_operation).nil?) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://search-dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                              )
                            end
                          end
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
                if (!(param_is_search_operation).nil?) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://search-dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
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
            if (!(param_account_id_endpoint_mode).nil?) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required and FIPS is enabled, but FIPS account endpoints are not supported")
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov")) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-east-1"))) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-west-1"))) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-north-1"))) == true
                      if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-northwest-1"))) == true
                        if (!(param_is_search_operation).nil?) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://search-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (!(param_is_search_operation).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://search-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                  )
                end
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-east-1"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-west-1"))) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-north-1"))) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-northwest-1"))) == true
                      if (!(param_is_search_operation).nil?) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://search-dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
              end
            end
            if (!(param_is_search_operation).nil?) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://search-dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-east-1"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-west-1"))) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-north-1"))) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-northwest-1"))) == true
                      if (!(param_account_id_endpoint_mode).nil?) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                        end
                      end
                      if (!(param_is_search_operation).nil?) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://search-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
              end
            end
            if (!(param_account_id_endpoint_mode).nil?) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true))) == true
                  if (!(param_resource_arn).nil?) == true
                    if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_resource_arn)
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                        if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                            if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                              if (!(param_is_search_operation).nil?) == true
                                if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.search-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                    extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                                  )
                                end
                              end
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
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
                end
              end
            end
            if (!(param_account_id_endpoint_mode).nil?) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true))) == true
                  if (!(param_resource_arn_list).nil?) == true
                    if bound_first_arn = (param_resource_arn_list).try(&.[0]?)
                      if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(bound_first_arn)
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                                if (!(param_is_search_operation).nil?) == true
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.search-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                      headers: {} of ::String => ::Array(::String),
                                      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                                    )
                                  end
                                end
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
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
                  end
                end
              end
            end
            if (!(param_account_id_endpoint_mode).nil?) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true))) == true
                  if (!(param_account_id).nil?) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
                      if (!(param_is_search_operation).nil?) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.search-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                        extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                      )
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Credentials-sourced account ID parameter is invalid")
                  end
                end
              end
            end
            if (!(param_account_id_endpoint_mode).nil?) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                raise ::AWS::Endpoints::ResolutionError.new("AccountIdEndpointMode is required but no AccountID was provided or able to be loaded")
              end
            end
            if (!(param_is_search_operation).nil?) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://search-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
        end
        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
          if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-east-1"))) == true
            if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "us-gov-west-1"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-north-1"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "cn-northwest-1"))) == true
                  if (!(param_account_id_endpoint_mode).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                    end
                  end
                  if (!(param_is_search_operation).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://search-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                  )
                end
              end
            end
          end
        end
        if (!(param_account_id_endpoint_mode).nil?) == true
          if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
            if (!(::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true))) == true
              if (!(param_resource_arn).nil?) == true
                if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_resource_arn)
                  if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                        if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                          if (!(param_is_search_operation).nil?) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.search-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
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
            end
          end
        end
        if (!(param_account_id_endpoint_mode).nil?) == true
          if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
            if (!(::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true))) == true
              if (!(param_resource_arn_list).nil?) == true
                if bound_first_arn = (param_resource_arn_list).try(&.[0]?)
                  if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(bound_first_arn)
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                            if (!(param_is_search_operation).nil?) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.search-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                  extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                                )
                              end
                            end
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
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
              end
            end
          end
        end
        if (!(param_account_id_endpoint_mode).nil?) == true
          if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
            if (!(::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true))) == true
              if (!(param_account_id).nil?) == true
                if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
                  if (!(param_is_search_operation).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.search-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                        extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                      )
                    end
                  end
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("Credentials-sourced account ID parameter is invalid")
              end
            end
          end
        end
        if (!(param_account_id_endpoint_mode).nil?) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
            raise ::AWS::Endpoints::ResolutionError.new("AccountIdEndpointMode is required but no AccountID was provided or able to be loaded")
          end
        end
        if (!(param_is_search_operation).nil?) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_is_search_operation, true)) == true
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://search-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end
