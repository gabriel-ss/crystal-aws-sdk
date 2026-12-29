require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::S3Control::Client
  struct EndpointParams
    getter region : ::String?
    getter use_fips : ::Bool?
    getter use_dual_stack : ::Bool?
    getter endpoint : ::String?
    getter account_id : ::String?
    getter requires_account_id : ::Bool?
    getter outpost_id : ::String?
    getter bucket : ::String?
    getter access_point_name : ::String?
    getter use_arn_region : ::Bool?
    getter resource_arn : ::String?
    getter use_s3_express_control_endpoint : ::Bool?

    def initialize(
      @region : ::String? = nil,
      @use_fips : ::Bool? = nil,
      @use_dual_stack : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @account_id : ::String? = nil,
      @requires_account_id : ::Bool? = nil,
      @outpost_id : ::String? = nil,
      @bucket : ::String? = nil,
      @access_point_name : ::String? = nil,
      @use_arn_region : ::Bool? = nil,
      @resource_arn : ::String? = nil,
      @use_s3_express_control_endpoint : ::Bool? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "S3 Control")
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
    param_use_fips = static_endpoint_params.use_fips
    param_use_fips = endpoint_params.use_fips if param_use_fips.nil?
    param_use_fips = config.use_fips? if param_use_fips.nil?
    param_use_fips = false if param_use_fips.nil?
    param_use_dual_stack = static_endpoint_params.use_dual_stack
    param_use_dual_stack = endpoint_params.use_dual_stack if param_use_dual_stack.nil?
    param_use_dual_stack = config.use_dualstack? if param_use_dual_stack.nil?
    param_use_dual_stack = false if param_use_dual_stack.nil?
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url
    param_account_id = static_endpoint_params.account_id
    param_account_id ||= endpoint_params.account_id
    param_requires_account_id = static_endpoint_params.requires_account_id
    param_requires_account_id = endpoint_params.requires_account_id if param_requires_account_id.nil?
    param_outpost_id = static_endpoint_params.outpost_id
    param_outpost_id ||= endpoint_params.outpost_id
    param_bucket = static_endpoint_params.bucket
    param_bucket ||= endpoint_params.bucket
    param_access_point_name = static_endpoint_params.access_point_name
    param_access_point_name ||= endpoint_params.access_point_name
    param_use_arn_region = static_endpoint_params.use_arn_region
    param_use_arn_region = endpoint_params.use_arn_region if param_use_arn_region.nil?
    param_use_arn_region = config.use_arn_region if param_use_arn_region.nil?
    param_resource_arn = static_endpoint_params.resource_arn
    param_resource_arn ||= endpoint_params.resource_arn
    param_use_s3_express_control_endpoint = static_endpoint_params.use_s3_express_control_endpoint
    param_use_s3_express_control_endpoint = endpoint_params.use_s3_express_control_endpoint if param_use_s3_express_control_endpoint.nil?

    if (!(param_region).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn")) == true
            raise ::AWS::Endpoints::ResolutionError.new("Partition does not support FIPS")
          end
        end
      end
      if (!(param_outpost_id).nil?) == true
        if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
          if (!(param_requires_account_id).nil?) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_requires_account_id, true)) == true
              if (!(!(param_account_id).nil?)) == true
                raise ::AWS::Endpoints::ResolutionError.new("AccountId is required but not set")
              end
            end
          end
          if (!(param_account_id).nil?) == true
            if (!(::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false))) == true
              raise ::AWS::Endpoints::ResolutionError.new("AccountId must only contain a-z, A-Z, 0-9 and `-`.")
            end
          end
          if (!(::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_outpost_id, false))) == true
            raise ::AWS::Endpoints::ResolutionError.new("OutpostId must only contain a-z, A-Z, 0-9 and `-`.")
          end
          if (!(param_endpoint).nil?) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: DualStack and custom endpoint are not supported")
            end
          end
          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, true)) == true
            if (!(param_endpoint).nil?) == true
              if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://s3-outposts-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "partitionResult#dualStackDnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://s3-outposts-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dualStackDnsSuffix], "partitionResult#dualStackDnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
            )
          end
          raise ::AWS::Endpoints::ResolutionError.new("Invalid region: region was not a valid DNS name.")
        end
      end
      if (!(param_resource_arn).nil?) == true
        if bound_resource_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_resource_arn)
          if (::AWS::Endpoints::Builtins.equals_typed((bound_resource_arn)[:service], "s3express")) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if bound_arn_partition = ::AWS::Endpoints::Builtins.aws_partition_typed((bound_resource_arn)[:region])
                if (::AWS::Endpoints::Builtins.equals_typed((bound_arn_partition)[:name], (bound_partition_result)[:name])) == true
                  if (!(param_use_arn_region).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_arn_region, false)) == true
                      if (!(::AWS::Endpoints::Builtins.equals_typed((bound_resource_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}"))) == true
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid configuration: region from ARN `#{::AWS::Endpoints::Builtins.typed_template_string(bound_resource_arn[:region], "resourceArn#region")}` does not match client region `#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}` and UseArnRegion is `false`")
                      end
                    end
                  end
                  if (!(param_endpoint).nil?) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: DualStack and custom endpoint are not supported")
                    end
                  end
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                    raise ::AWS::Endpoints::ResolutionError.new("S3Express does not support Dual-stack.")
                  end
                  if (!(param_endpoint).nil?) == true
                    if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}` but ARN has `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:name], "arnPartition#name")}`")
              end
            end
          end
        end
      end
      if (!(param_access_point_name).nil?) == true
        if bound_access_point_suffix = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 0, 7, true)
          if (::AWS::Endpoints::Builtins.equals_typed(bound_access_point_suffix, "--xa-s3")) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (!(param_endpoint).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: DualStack and custom endpoint are not supported")
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                raise ::AWS::Endpoints::ResolutionError.new("S3Express does not support Dual-stack.")
              end
              if (!(param_endpoint).nil?) == true
                if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                  )
                end
              end
              if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 7, 15, true)
                if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 15, 17, true)
                  if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
              if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 7, 16, true)
                if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 16, 18, true)
                  if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
              if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 7, 20, true)
                if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 20, 22, true)
                  if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
              if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 7, 21, true)
                if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 21, 23, true)
                  if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
              if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 7, 27, true)
                if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_access_point_name, 27, 29, true)
                  if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
              raise ::AWS::Endpoints::ResolutionError.new("Unrecognized S3Express Access Point name format.")
            end
          end
        end
      end
      if (!(param_use_s3_express_control_endpoint).nil?) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_s3_express_control_endpoint, true)) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (!(param_endpoint).nil?) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: DualStack and custom endpoint are not supported")
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              raise ::AWS::Endpoints::ResolutionError.new("S3Express does not support Dual-stack.")
            end
            if (!(param_endpoint).nil?) == true
              if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                )
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
            return ::AWS::Endpoints::ResolvedEndpoint.new(
              url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
              headers: {} of ::String => ::Array(::String),
              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
            )
          end
        end
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_region, "snow")) == true
        if (!(param_endpoint).nil?) == true
          if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                raise ::AWS::Endpoints::ResolutionError.new("S3 Snow does not support DualStack")
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                raise ::AWS::Endpoints::ResolutionError.new("S3 Snow does not support FIPS")
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
        end
      end
      if (!(param_access_point_name).nil?) == true
        if bound_access_point_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_access_point_name)
          if bound_arn_type = (bound_access_point_arn)[:resourceId][0]?
            if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
              if (::AWS::Endpoints::Builtins.equals_typed((bound_access_point_arn)[:service], "s3-outposts")) == true
                if bound_outpost_id = (bound_access_point_arn)[:resourceId][1]?
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_outpost_id, false)) == true
                    if (!(param_endpoint).nil?) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: DualStack and custom endpoint are not supported")
                      end
                    end
                    if (!(param_use_arn_region).nil?) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_arn_region, false)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_access_point_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}"))) == true
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid configuration: region from ARN `#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}` does not match client region `#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}` and UseArnRegion is `false`")
                        end
                      end
                    end
                    if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                      if bound_arn_partition = ::AWS::Endpoints::Builtins.aws_partition_typed((bound_access_point_arn)[:region])
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_arn_partition)[:name], (bound_partition_result)[:name])) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_access_point_arn)[:region], true)) == true
                            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_access_point_arn)[:accountId], ""))) == true
                              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_access_point_arn)[:accountId], false)) == true
                                if (!(param_account_id).nil?) == true
                                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id, "#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:accountId], "accessPointArn#accountId")}"))) == true
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: the accountId specified in the ARN (`#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:accountId], "accessPointArn#accountId")}`) does not match the parameter (`#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}`)")
                                  end
                                end
                                if bound_outpost_type = (bound_access_point_arn)[:resourceId][2]?
                                  if bound_access_point_name = (bound_access_point_arn)[:resourceId][3]?
                                    if (::AWS::Endpoints::Builtins.equals_typed(bound_outpost_type, "accesspoint")) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://s3-outposts-fips.#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:dualStackDnsSuffix], "arnPartition#dualStackDnsSuffix")}"),
                                            headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:accountId], "accessPointArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://s3-outposts-fips.#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:dnsSuffix], "arnPartition#dnsSuffix")}"),
                                          headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:accountId], "accessPointArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:dualStackDnsSuffix], "arnPartition#dualStackDnsSuffix")}"),
                                          headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:accountId], "accessPointArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      if (!(param_endpoint).nil?) == true
                                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                            headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:accountId], "accessPointArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                      end
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:dnsSuffix], "arnPartition#dnsSuffix")}"),
                                        headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:accountId], "accessPointArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("Expected an outpost type `accesspoint`, found `#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_type, "outpostType")}`")
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: expected an access point name")
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Expected a 4-component resource")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The account id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:accountId], "accessPointArn#accountId")}`")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: missing account ID")
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid region in ARN: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_arn[:region], "accessPointArn#region")}` (invalid DNS name)")
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}` but ARN has `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:name], "arnPartition#name")}`")
                      end
                    end
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The outpost Id must only contain a-z, A-Z, 0-9 and `-`., found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}`")
                end
                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The Outpost Id was not set")
              end
            end
          end
          raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: No ARN type specified")
        end
      end
      if (!(param_bucket).nil?) == true
        if bound_bucket_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_bucket)
          if bound_arn_type = (bound_bucket_arn)[:resourceId][0]?
            if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
              if (::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:service], "s3-outposts")) == true
                if bound_outpost_id = (bound_bucket_arn)[:resourceId][1]?
                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_outpost_id, false)) == true
                    if (!(param_endpoint).nil?) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: DualStack and custom endpoint are not supported")
                      end
                    end
                    if (!(param_use_arn_region).nil?) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_arn_region, false)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}"))) == true
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid configuration: region from ARN `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}` does not match client region `#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}` and UseArnRegion is `false`")
                        end
                      end
                    end
                    if bound_arn_partition = ::AWS::Endpoints::Builtins.aws_partition_typed((bound_bucket_arn)[:region])
                      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_arn_partition)[:name], (bound_partition_result)[:name])) == true
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_bucket_arn)[:region], true)) == true
                            if (!(::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:accountId], ""))) == true
                              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_bucket_arn)[:accountId], false)) == true
                                if (!(param_account_id).nil?) == true
                                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_account_id, "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}"))) == true
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: the accountId specified in the ARN (`#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}`) does not match the parameter (`#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}`)")
                                  end
                                end
                                if bound_outpost_type = (bound_bucket_arn)[:resourceId][2]?
                                  if bound_bucket_name = (bound_bucket_arn)[:resourceId][3]?
                                    if (::AWS::Endpoints::Builtins.equals_typed(bound_outpost_type, "bucket")) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://s3-outposts-fips.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:dualStackDnsSuffix], "arnPartition#dualStackDnsSuffix")}"),
                                            headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://s3-outposts-fips.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:dnsSuffix], "arnPartition#dnsSuffix")}"),
                                          headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:dualStackDnsSuffix], "arnPartition#dualStackDnsSuffix")}"),
                                          headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      if (!(param_endpoint).nil?) == true
                                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                            headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                      end
                                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                                        url: ::URI.parse("https://s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:dnsSuffix], "arnPartition#dnsSuffix")}"),
                                        headers: {"x-amz-account-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}"] of ::String, "x-amz-outpost-id" => ["#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}"] of ::String} of ::String => ::Array(::String),
                                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                      )
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Expected an outpost type `bucket`, found `#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_type, "outpostType")}`")
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: expected a bucket name")
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Expected a 4-component resource")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The account id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}`")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: missing account ID")
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid region in ARN: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}` (invalid DNS name)")
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}` but ARN has `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_partition[:name], "arnPartition#name")}`")
                      end
                    end
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The outpost Id must only contain a-z, A-Z, 0-9 and `-`., found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}`")
                end
                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The Outpost Id was not set")
              end
            end
          end
          raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: No ARN type specified")
        end
      end
      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
        if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, true)) == true
          if (!(param_requires_account_id).nil?) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_requires_account_id, true)) == true
              if (!(!(param_account_id).nil?)) == true
                raise ::AWS::Endpoints::ResolutionError.new("AccountId is required but not set")
              end
            end
          end
          if (!(param_account_id).nil?) == true
            if (!(::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_account_id, false))) == true
              raise ::AWS::Endpoints::ResolutionError.new("AccountId must only contain a-z, A-Z, 0-9 and `-`.")
            end
          end
          if (!(param_endpoint).nil?) == true
            if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: DualStack and custom endpoint are not supported")
              end
              if (!(param_requires_account_id).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_requires_account_id, true)) == true
                  if (!(param_account_id).nil?) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              if (!(param_requires_account_id).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_requires_account_id, true)) == true
                  if (!(param_account_id).nil?) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.s3-control-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://s3-control-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
              if (!(param_requires_account_id).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_requires_account_id, true)) == true
                  if (!(param_account_id).nil?) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.s3-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://s3-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              if (!(param_requires_account_id).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_requires_account_id, true)) == true
                  if (!(param_account_id).nil?) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.s3-control.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://s3-control.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
              if (!(param_requires_account_id).nil?) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_requires_account_id, true)) == true
                  if (!(param_account_id).nil?) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_account_id, "AccountId")}.s3-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
            end
          end
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://s3-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
          end
        end
        raise ::AWS::Endpoints::ResolutionError.new("Invalid region: region was not a valid DNS name.")
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("Region must be set")
  end
end
