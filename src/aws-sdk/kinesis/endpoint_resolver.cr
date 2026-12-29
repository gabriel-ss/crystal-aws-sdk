require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::Kinesis::Client
  struct EndpointParams
    getter region : ::String?
    getter use_dual_stack : ::Bool?
    getter use_fips : ::Bool?
    getter endpoint : ::String?
    getter operation_type : ::String?
    getter stream_id : ::String?
    getter stream_arn : ::String?
    getter consumer_arn : ::String?
    getter resource_arn : ::String?
    getter channel_arn : ::String?
    getter queue_arn : ::String?
    getter resource_type : ::String?
    getter account_id : ::String?
    getter account_id_endpoint_mode : ::String?

    def initialize(
      @region : ::String? = nil,
      @use_dual_stack : ::Bool? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @operation_type : ::String? = nil,
      @stream_id : ::String? = nil,
      @stream_arn : ::String? = nil,
      @consumer_arn : ::String? = nil,
      @resource_arn : ::String? = nil,
      @channel_arn : ::String? = nil,
      @queue_arn : ::String? = nil,
      @resource_type : ::String? = nil,
      @account_id : ::String? = nil,
      @account_id_endpoint_mode : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "Kinesis")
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
    param_operation_type = static_endpoint_params.operation_type
    param_operation_type ||= endpoint_params.operation_type
    param_stream_id = static_endpoint_params.stream_id
    param_stream_id ||= endpoint_params.stream_id
    param_stream_arn = static_endpoint_params.stream_arn
    param_stream_arn ||= endpoint_params.stream_arn
    param_consumer_arn = static_endpoint_params.consumer_arn
    param_consumer_arn ||= endpoint_params.consumer_arn
    param_resource_arn = static_endpoint_params.resource_arn
    param_resource_arn ||= endpoint_params.resource_arn
    param_channel_arn = static_endpoint_params.channel_arn
    param_channel_arn ||= endpoint_params.channel_arn
    param_queue_arn = static_endpoint_params.queue_arn
    param_queue_arn ||= endpoint_params.queue_arn
    param_resource_type = static_endpoint_params.resource_type
    param_resource_type ||= endpoint_params.resource_type
    param_resource_type ||= ""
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

    if (!(param_stream_id).nil?) == true
      if bound_stream_id_delimiter_value = ::AWS::Endpoints::Builtins.substring_typed(param_stream_id, 20, 21, false)
        if (::AWS::Endpoints::Builtins.equals_typed(bound_stream_id_delimiter_value, "-")) == true
          if bound_stream_id_delimiter_reversed_value = ::AWS::Endpoints::Builtins.substring_typed(param_stream_id, 3, 4, true)
            if (::AWS::Endpoints::Builtins.equals_typed(bound_stream_id_delimiter_reversed_value, "-")) == true
              if bound_stream_id_prefix_value = ::AWS::Endpoints::Builtins.substring_typed(param_stream_id, 0, 20, false)
                if bound_stream_id_suffix_value = ::AWS::Endpoints::Builtins.substring_typed(param_stream_id, 21, 24, false)
                  if (!(param_region).nil?) == true
                    if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                      if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso"))) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b"))) == true
                          if (!(param_operation_type).nil?) == true
                            if (!(param_endpoint).nil?) == true
                              if bound_https_custom_endpoint_delimiter_value = ::AWS::Endpoints::Builtins.substring_typed(param_endpoint, 15, 16, false)
                                if (::AWS::Endpoints::Builtins.equals_typed(bound_https_custom_endpoint_delimiter_value, "-")) == true
                                  if bound_https_endpoint_delimiter_value = ::AWS::Endpoints::Builtins.substring_typed(param_endpoint, 20, 21, false)
                                    if (::AWS::Endpoints::Builtins.equals_typed(bound_https_endpoint_delimiter_value, ".")) == true
                                      if bound_https_custom_endpoint_suffix_value = ::AWS::Endpoints::Builtins.substring_typed(param_endpoint, 15, 20, false)
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis#{::AWS::Endpoints::Builtins.typed_template_string(bound_https_custom_endpoint_suffix_value, "HttpsCustomEndpointSuffixValue")}-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                                  headers: {} of ::String => ::Array(::String),
                                                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                                )
                                              end
                                              raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                            end
                                            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                          end
                                        end
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis#{::AWS::Endpoints::Builtins.typed_template_string(bound_https_custom_endpoint_suffix_value, "HttpsCustomEndpointSuffixValue")}-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                        end
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis#{::AWS::Endpoints::Builtins.typed_template_string(bound_https_custom_endpoint_suffix_value, "HttpsCustomEndpointSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                        end
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis#{::AWS::Endpoints::Builtins.typed_template_string(bound_https_custom_endpoint_suffix_value, "HttpsCustomEndpointSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                          headers: {} of ::String => ::Array(::String),
                                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                    end
                                  end
                                end
                              end
                            end
                            if (!(param_endpoint).nil?) == true
                              if bound_plain_custom_endpoint_delimiter_value = ::AWS::Endpoints::Builtins.substring_typed(param_endpoint, 7, 8, false)
                                if (::AWS::Endpoints::Builtins.equals_typed(bound_plain_custom_endpoint_delimiter_value, "-")) == true
                                  if bound_plain_endpoint_delimiter_value = ::AWS::Endpoints::Builtins.substring_typed(param_endpoint, 12, 13, false)
                                    if (::AWS::Endpoints::Builtins.equals_typed(bound_plain_endpoint_delimiter_value, ".")) == true
                                      if bound_plain_custom_endpoint_suffix_value = ::AWS::Endpoints::Builtins.substring_typed(param_endpoint, 7, 12, false)
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis#{::AWS::Endpoints::Builtins.typed_template_string(bound_plain_custom_endpoint_suffix_value, "PlainCustomEndpointSuffixValue")}-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                                  headers: {} of ::String => ::Array(::String),
                                                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                                )
                                              end
                                              raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                            end
                                            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                          end
                                        end
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis#{::AWS::Endpoints::Builtins.typed_template_string(bound_plain_custom_endpoint_suffix_value, "PlainCustomEndpointSuffixValue")}-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                        end
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis#{::AWS::Endpoints::Builtins.typed_template_string(bound_plain_custom_endpoint_suffix_value, "PlainCustomEndpointSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                        end
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis#{::AWS::Endpoints::Builtins.typed_template_string(bound_plain_custom_endpoint_suffix_value, "PlainCustomEndpointSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                          headers: {} of ::String => ::Array(::String),
                                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                    end
                                  end
                                end
                              end
                            end
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                  if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                      headers: {} of ::String => ::Array(::String),
                                      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                    )
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                              end
                            end
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                            end
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                            end
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_prefix_value, "StreamIdPrefixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_stream_id_suffix_value, "StreamIdSuffixValue")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Operation Type is not set. Please contact service team for resolution.")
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
    end
    if (!(param_stream_arn).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b"))) == true
                if bound_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_stream_arn)
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:accountId], false)) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:region], false)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_arn)[:service], "kinesis")) == true
                        if bound_arn_type = (bound_arn)[:resourceId][0]?
                          if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "stream")) == true
                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")}")) == true
                                if (!(param_operation_type).nil?) == true
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                    end
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                  end
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                  )
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("Operation Type is not set. Please contact service team for resolution.")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Partition: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")} from ARN doesn't match with partition name: #{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "PartitionResult#name")}.")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Kinesis ARNs don't support `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_type, "arnType")}` arn types.")
                          end
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: No ARN type specified")
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN was not for the Kinesis service, found: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:service], "arn#service")}.")
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid region.")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid account id.")
                end
                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Failed to parse ARN.")
              end
            end
          end
        end
      end
    end
    if (!(param_consumer_arn).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b"))) == true
                if bound_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_consumer_arn)
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:accountId], false)) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:region], false)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_arn)[:service], "kinesis")) == true
                        if bound_arn_type = (bound_arn)[:resourceId][0]?
                          if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "stream")) == true
                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")}")) == true
                                if (!(param_operation_type).nil?) == true
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                    end
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                  end
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                  )
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("Operation Type is not set. Please contact service team for resolution.")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Partition: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")} from ARN doesn't match with partition name: #{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "PartitionResult#name")}.")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Kinesis ARNs don't support `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_type, "arnType")}` arn types.")
                          end
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: No ARN type specified")
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN was not for the Kinesis service, found: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:service], "arn#service")}.")
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid region.")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid account id.")
                end
                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Failed to parse ARN.")
              end
            end
          end
        end
      end
    end
    if (!(param_resource_arn).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b"))) == true
                if bound_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_resource_arn)
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:accountId], false)) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:region], false)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_arn)[:service], "kinesis")) == true
                        if bound_arn_type = (bound_arn)[:resourceId][0]?
                          if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
                            if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "stream"))) == true
                              if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "channel"))) == true
                                if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "queue"))) == true
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Unsupported resource type `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_type, "arnType")}`. Expected: stream, channel, or queue.")
                                end
                              end
                            end
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")}")) == true
                              if (!(param_operation_type).nil?) == true
                                if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "stream")) == true
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                    end
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                  end
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:accountId], "arn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                  )
                                end
                                if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "channel")) == true
                                  if bound_resource_id = (bound_arn)[:resourceId][1]?
                                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_resource_id, false)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_id, "resourceId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                                headers: {} of ::String => ::Array(::String),
                                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                              )
                                            end
                                            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                        end
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_id, "resourceId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_id, "resourceId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                      end
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_id, "resourceId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid channel id.")
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Missing channel id.")
                                end
                                if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "queue")) == true
                                  if bound_resource_id = (bound_arn)[:resourceId][1]?
                                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_resource_id, false)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_id, "resourceId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                                headers: {} of ::String => ::Array(::String),
                                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                              )
                                            end
                                            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                        end
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_id, "resourceId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_id, "resourceId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                      end
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_id, "resourceId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid queue id.")
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Missing queue id.")
                                end
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Operation Type is not set. Please contact service team for resolution.")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Partition: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")} from ARN doesn't match with partition name: #{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "PartitionResult#name")}.")
                          end
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: No ARN type specified")
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN was not for the Kinesis service, found: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:service], "arn#service")}.")
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid region.")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid account id.")
                end
                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Failed to parse ARN.")
              end
            end
          end
        end
      end
    end
    if (!(param_resource_arn).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if bound_iso_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_resource_arn)
              if bound_iso_arn_type = (bound_iso_arn)[:resourceId][0]?
                if (::AWS::Endpoints::Builtins.equals_typed(bound_iso_arn_type, "queue")) == true
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_iso_arn)[:accountId], false)) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_iso_arn)[:region], false)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_iso_arn)[:service], "kinesis")) == true
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_iso_arn[:partition], "isoArn#partition")}")) == true
                          if (!(param_operation_type).nil?) == true
                            if bound_iso_resource_id = (bound_iso_arn)[:resourceId][1]?
                              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_iso_resource_id, false)) == true
                                if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso")) == true
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                    end
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                  end
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                  )
                                end
                                if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b")) == true
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                    end
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                  end
                                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                  end
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                  )
                                end
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid queue id.")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Missing queue id.")
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Operation Type is not set. Please contact service team for resolution.")
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Partition: #{::AWS::Endpoints::Builtins.typed_template_string(bound_iso_arn[:partition], "isoArn#partition")} from ARN doesn't match with partition name: #{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "PartitionResult#name")}.")
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN was not for the Kinesis service, found: #{::AWS::Endpoints::Builtins.typed_template_string(bound_iso_arn[:service], "isoArn#service")}.")
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid region.")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid account id.")
                end
              end
            end
          end
        end
      end
    end
    if (!(param_channel_arn).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso"))) == true
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b"))) == true
                if bound_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_channel_arn)
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:accountId], false)) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:region], false)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed((bound_arn)[:service], "kinesis")) == true
                        if bound_arn_type = (bound_arn)[:resourceId][0]?
                          if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "channel")) == true
                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")}")) == true
                                if (!(param_operation_type).nil?) == true
                                  if bound_channel_id = (bound_arn)[:resourceId][1]?
                                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_channel_id, false)) == true
                                      if (!(::AWS::Endpoints::Builtins.equals_typed(param_operation_type, "data"))) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_channel_id, "channelId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                                  headers: {} of ::String => ::Array(::String),
                                                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                                )
                                              end
                                              raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                            end
                                            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                          end
                                        end
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_channel_id, "channelId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                        end
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_channel_id, "channelId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                        end
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_channel_id, "channelId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                          headers: {} of ::String => ::Array(::String),
                                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("ChannelARN does not support the `data` operation type.")
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid channel id.")
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Missing channel id.")
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("Operation Type is not set. Please contact service team for resolution.")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Partition: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")} from ARN doesn't match with partition name: #{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "PartitionResult#name")}.")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: ChannelARN only supports `channel` arn types, found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_type, "arnType")}`.")
                          end
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: No ARN type specified")
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN was not for the Kinesis service, found: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:service], "arn#service")}.")
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid region.")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid account id.")
                end
                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Failed to parse ARN.")
              end
            end
          end
        end
      end
    end
    if (!(param_queue_arn).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (::AWS::Endpoints::Builtins.equals_typed(param_resource_type, "queue")) == true
              if bound_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_queue_arn)
                if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:accountId], false)) == true
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_arn)[:region], false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_arn)[:service], "kinesis")) == true
                      if bound_arn_type = (bound_arn)[:resourceId][0]?
                        if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "queue")) == true
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")}")) == true
                              if (!(param_operation_type).nil?) == true
                                if bound_queue_id = (bound_arn)[:resourceId][1]?
                                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_queue_id, false)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso")) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                                headers: {} of ::String => ::Array(::String),
                                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                              )
                                            end
                                            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                        end
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                      end
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b")) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                                headers: {} of ::String => ::Array(::String),
                                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                              )
                                            end
                                            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                        end
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                      end
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                        headers: {} of ::String => ::Array(::String),
                                        auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_queue_id, "queueId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                                      end
                                    end
                                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_queue_id, "queueId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                          headers: {} of ::String => ::Array(::String),
                                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                                    end
                                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_queue_id, "queueId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                          headers: {} of ::String => ::Array(::String),
                                          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                                    end
                                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_queue_id, "queueId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                      headers: {} of ::String => ::Array(::String),
                                      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                    )
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid queue id.")
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Missing queue id.")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Operation Type is not set. Please contact service team for resolution.")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Partition: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:partition], "arn#partition")} from ARN doesn't match with partition name: #{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "PartitionResult#name")}.")
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: QueueARN only supports `queue` ARN types, found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_type, "arnType")}`.")
                        end
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: No ARN type specified")
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN was not for the Kinesis service, found: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn[:service], "arn#service")}.")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid region.")
                end
                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Invalid account id.")
              end
              raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Failed to parse ARN.")
            end
          end
        end
      end
    end
    if (!(param_queue_arn).nil?) == true
      if (!(!(param_endpoint).nil?)) == true
        if (!(::AWS::Endpoints::Builtins.equals_typed(param_resource_type, "queue"))) == true
          raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: ResourceType must be \"queue\" when QueueARN is set.")
        end
      end
    end
    if (!(!(param_endpoint).nil?)) == true
      if (!(param_account_id_endpoint_mode).nil?) == true
        if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "disabled"))) == true
          if (!(param_account_id).nil?) == true
            if (!(param_region).nil?) == true
              if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso"))) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b"))) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false)) == true
                      if (!(param_operation_type).nil?) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_resource_type, "queue")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                    extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                                  )
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                          end
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_resource_type, "queue"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                                if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                    extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                                  )
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
                          end
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_operation_type, "OperationType")}-kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"metricValues" => ["O"] of ::String} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Operation Type is not set. Please contact service team for resolution.")
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid account id.")
                  end
                end
              end
            end
          end
        end
      end
    end
    if (!(!(param_endpoint).nil?)) == true
      if (!(param_account_id_endpoint_mode).nil?) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_account_id_endpoint_mode, "required")) == true
          if (!(param_region).nil?) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso"))) == true
                if (!(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-iso-b"))) == true
                  raise ::AWS::Endpoints::ResolutionError.new("AccountIdEndpointMode is required but no AccountID was provided or able to be loaded")
                end
              end
              raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this partition")
            end
          end
        end
      end
    end
    if (!(!(param_endpoint).nil?)) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_resource_type, "queue")) == true
        if (!(param_region).nil?) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled, but this partition does not support DualStack.")
                end
                raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled, but this partition does not support FIPS.")
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsFIPS], true)) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://kinesis-queues-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
              raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:supportsDualStack], true)) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                )
              end
              raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://kinesis-queues.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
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
                  url: ::URI.parse("https://kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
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
                url: ::URI.parse("https://kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.amazonaws.com"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://kinesis-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("FIPS is enabled but this partition does not support FIPS")
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
          if (::AWS::Endpoints::Builtins.equals_typed(true, (bound_partition_result)[:supportsDualStack])) == true
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://kinesis.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end
