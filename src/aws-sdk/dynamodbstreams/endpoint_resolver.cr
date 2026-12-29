require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::DynamoDBStreams::Client
  struct EndpointParams
    getter region : ::String?
    getter use_dual_stack : ::Bool?
    getter use_fips : ::Bool?
    getter endpoint : ::String?
    getter account_id : ::String?
    getter account_id_endpoint_mode : ::String?
    getter stream_arn : ::String?
    getter shard_iterator : ::String?

    def initialize(
      @region : ::String? = nil,
      @use_dual_stack : ::Bool? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @account_id : ::String? = nil,
      @account_id_endpoint_mode : ::String? = nil,
      @stream_arn : ::String? = nil,
      @shard_iterator : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "DynamoDB Streams")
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
    param_stream_arn = static_endpoint_params.stream_arn
    param_stream_arn ||= endpoint_params.stream_arn
    param_shard_iterator = static_endpoint_params.shard_iterator
    param_shard_iterator ||= endpoint_params.shard_iterator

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
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn"))) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov"))) == true
                      if (!(param_account_id_endpoint_mode).nil?) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                        end
                      end
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://streams-dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-central-1")) == true
                  if (!(param_account_id_endpoint_mode).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                    end
                  end
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://streams-dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-south-1")) == true
                  if (!(param_account_id_endpoint_mode).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                    end
                  end
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://streams-dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                if (!(param_account_id_endpoint_mode).nil?) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
                    if (!(param_stream_arn).nil?) == true
                      if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_stream_arn)
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                )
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
                    if (!(param_shard_iterator).nil?) == true
                      if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_shard_iterator)
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                )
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
                    if (!(param_account_id).nil?) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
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
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://streams-dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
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
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn"))) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov"))) == true
                    if (!(param_account_id_endpoint_mode).nil?) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                      end
                    end
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://streams.dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-central-1")) == true
                if (!(param_account_id_endpoint_mode).nil?) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                  end
                end
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://streams.dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-south-1")) == true
                if (!(param_account_id_endpoint_mode).nil?) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                  end
                end
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://streams.dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
              if (!(param_account_id_endpoint_mode).nil?) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
                  if (!(param_stream_arn).nil?) == true
                    if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_stream_arn)
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                        if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                            if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                              )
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
                  if (!(param_shard_iterator).nil?) == true
                    if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_shard_iterator)
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                        if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                            if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                              )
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
                  if (!(param_account_id).nil?) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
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
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://streams.dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov"))) == true
                  if (!(param_account_id_endpoint_mode).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                    end
                  end
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://streams.dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                  )
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-central-1")) == true
              if (!(param_account_id_endpoint_mode).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                end
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://streams.dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-south-1")) == true
              if (!(param_account_id_endpoint_mode).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                end
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://streams.dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            if (!(param_account_id_endpoint_mode).nil?) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
                if (!(param_stream_arn).nil?) == true
                  if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_stream_arn)
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            )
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
                if (!(param_shard_iterator).nil?) == true
                  if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_shard_iterator)
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            )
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
                if (!(param_account_id).nil?) == true
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.streams-ddb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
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
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://streams.dynamodb-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov"))) == true
                  if (!(param_account_id_endpoint_mode).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                    end
                  end
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://streams-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                  )
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-central-1")) == true
              if (!(param_account_id_endpoint_mode).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                end
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://streams-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-south-1")) == true
              if (!(param_account_id_endpoint_mode).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                end
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://streams-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            if (!(param_account_id_endpoint_mode).nil?) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
                if (!(param_stream_arn).nil?) == true
                  if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_stream_arn)
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            )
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
                if (!(param_shard_iterator).nil?) == true
                  if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_shard_iterator)
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            )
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
                if (!(param_account_id).nil?) == true
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.streams-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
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
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://streams-dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
        end
        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws"))) == true
          if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn"))) == true
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-us-gov"))) == true
              if (!(param_account_id_endpoint_mode).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
                end
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://streams.dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-central-1")) == true
          if (!(param_account_id_endpoint_mode).nil?) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
              raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
            end
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://streams.dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "me-south-1")) == true
          if (!(param_account_id_endpoint_mode).nil?) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
              raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this region")
            end
          end
          return ::AWS::Endpoints::ResolvedEndpoint.new(
            url: ::URI.parse("https://streams.dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
            headers: {} of ::String => ::Array(::String),
            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
          )
        end
        if (!(param_account_id_endpoint_mode).nil?) == true
          if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
            if (!(param_stream_arn).nil?) == true
              if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_stream_arn)
                if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                        )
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
            if (!(param_shard_iterator).nil?) == true
              if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_shard_iterator)
                if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "dynamodb")) == true
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:region], false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")) == true
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_parsed_arn)[:accountId], false)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "ParsedArn#accountId")}.streams-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                        )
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
            if (!(param_account_id).nil?) == true
              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.streams-ddb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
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
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://streams.dynamodb.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end
