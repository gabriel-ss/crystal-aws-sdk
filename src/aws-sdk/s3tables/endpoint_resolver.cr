require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::S3Tables::Client
  struct EndpointParams
    getter use_dual_stack : ::Bool?
    getter use_fips : ::Bool?
    getter endpoint : ::String?
    getter region : ::String?
    getter is_put_rows_endpoint : ::Bool?
    getter table_resource_arn : ::String?

    def initialize(
      @use_dual_stack : ::Bool? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @region : ::String? = nil,
      @is_put_rows_endpoint : ::Bool? = nil,
      @table_resource_arn : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "S3Tables")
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
    param_is_put_rows_endpoint = static_endpoint_params.is_put_rows_endpoint
    param_is_put_rows_endpoint = endpoint_params.is_put_rows_endpoint if param_is_put_rows_endpoint.nil?
    param_table_resource_arn = static_endpoint_params.table_resource_arn
    param_table_resource_arn ||= endpoint_params.table_resource_arn

    if (!(param_endpoint).nil?) == true
      if (!(param_is_put_rows_endpoint).nil?) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_is_put_rows_endpoint, true)) == true
          if bound_parsed_endpoint = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
            if bound_override_authority_prefix = ::AWS::Endpoints::Builtins.substring_typed((bound_parsed_endpoint)[:authority], 0, 8, false)
              if (::AWS::Endpoints::Builtins.equals_typed(bound_override_authority_prefix, "putrows.")) == true
                if (!(param_table_resource_arn).nil?) == true
                  if bound_parsed_table_resource_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_table_resource_arn)
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_table_resource_arn)[:service], "s3tables")) == true
                      if bound_table_resource_account_id = (bound_parsed_table_resource_arn)[:accountId]
                        if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_table_resource_account_id, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_endpoint[:scheme], "ParsedEndpoint#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_table_resource_account_id, "TableResourceAccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_endpoint[:authority], "ParsedEndpoint#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_endpoint[:path], "ParsedEndpoint#path")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
                raise ::AWS::Endpoints::ResolutionError.new("The S3 Tables PutRows data-plane endpoint requires an s3tables ARN with a valid account ID")
              end
            end
          end
        end
      end
    end
    if (!(!(param_endpoint).nil?)) == true
      if (!(param_is_put_rows_endpoint).nil?) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_is_put_rows_endpoint, true)) == true
          if (!(param_region).nil?) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (!(param_table_resource_arn).nil?) == true
                if bound_parsed_table_resource_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_table_resource_arn)
                  if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_table_resource_arn)[:service], "s3tables")) == true
                    if bound_table_resource_account_id = (bound_parsed_table_resource_arn)[:accountId]
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_table_resource_account_id, false)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_parsed_table_resource_arn)[:partition], (bound_partition_result)[:name]))) == true
                          raise ::AWS::Endpoints::ResolutionError.new("The addressed ARN is in partition #{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_table_resource_arn[:partition], "ParsedTableResourceArn#partition")} but the client resolves to #{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "PartitionResult#name")}")
                        end
                        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_parsed_table_resource_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}"))) == true
                          raise ::AWS::Endpoints::ResolutionError.new("The addressed ARN is in region #{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_table_resource_arn[:region], "ParsedTableResourceArn#region")} but the client is configured for #{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")
                        end
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_table_resource_account_id, "TableResourceAccountId")}.putrows.s3tables-data-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3tables", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_table_resource_account_id, "TableResourceAccountId")}.putrows.s3tables-data.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3tables", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}")] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              raise ::AWS::Endpoints::ResolutionError.new("The S3 Tables PutRows data-plane endpoint requires an s3tables ARN with a valid account ID")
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
                  url: ::URI.parse("https://s3tables-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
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
                url: ::URI.parse("https://s3tables-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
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
                url: ::URI.parse("https://s3tables.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "PartitionResult#dualStackDnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
              )
            end
            raise ::AWS::Endpoints::ResolutionError.new("DualStack is enabled but this partition does not support DualStack")
          end
        end
        return ::AWS::Endpoints::ResolvedEndpoint.new(
          url: ::URI.parse("https://s3tables.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}"),
          headers: {} of ::String => ::Array(::String),
          auth_schemes: [] of ::AWS::Endpoints::AuthScheme,
        )
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: Missing Region")
  end
end
