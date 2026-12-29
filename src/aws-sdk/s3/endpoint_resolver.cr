require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::S3::Client
  struct EndpointParams
    getter bucket : ::String?
    getter region : ::String?
    getter use_fips : ::Bool?
    getter use_dual_stack : ::Bool?
    getter endpoint : ::String?
    getter force_path_style : ::Bool?
    getter accelerate : ::Bool?
    getter use_global_endpoint : ::Bool?
    getter use_object_lambda_endpoint : ::Bool?
    getter key : ::String?
    getter prefix : ::String?
    getter copy_source : ::String?
    getter disable_access_points : ::Bool?
    getter disable_multi_region_access_points : ::Bool?
    getter use_arn_region : ::Bool?
    getter use_s3_express_control_endpoint : ::Bool?
    getter disable_s3_express_session_auth : ::Bool?

    def initialize(
      @bucket : ::String? = nil,
      @region : ::String? = nil,
      @use_fips : ::Bool? = nil,
      @use_dual_stack : ::Bool? = nil,
      @endpoint : ::String? = nil,
      @force_path_style : ::Bool? = nil,
      @accelerate : ::Bool? = nil,
      @use_global_endpoint : ::Bool? = nil,
      @use_object_lambda_endpoint : ::Bool? = nil,
      @key : ::String? = nil,
      @prefix : ::String? = nil,
      @copy_source : ::String? = nil,
      @disable_access_points : ::Bool? = nil,
      @disable_multi_region_access_points : ::Bool? = nil,
      @use_arn_region : ::Bool? = nil,
      @use_s3_express_control_endpoint : ::Bool? = nil,
      @disable_s3_express_session_auth : ::Bool? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "S3")
    param_bucket = static_endpoint_params.bucket
    param_bucket ||= endpoint_params.bucket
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
    param_force_path_style = static_endpoint_params.force_path_style
    param_force_path_style = endpoint_params.force_path_style if param_force_path_style.nil?
    param_force_path_style = config.force_path_style? if param_force_path_style.nil?
    param_force_path_style = false if param_force_path_style.nil?
    param_accelerate = static_endpoint_params.accelerate
    param_accelerate = endpoint_params.accelerate if param_accelerate.nil?
    param_accelerate = config.use_accelerate? if param_accelerate.nil?
    param_accelerate = false if param_accelerate.nil?
    param_use_global_endpoint = static_endpoint_params.use_global_endpoint
    param_use_global_endpoint = endpoint_params.use_global_endpoint if param_use_global_endpoint.nil?
    param_use_global_endpoint = config.s3_us_east_1_regional_endpoint.legacy? if param_use_global_endpoint.nil?
    param_use_global_endpoint = false if param_use_global_endpoint.nil?
    param_use_object_lambda_endpoint = static_endpoint_params.use_object_lambda_endpoint
    param_use_object_lambda_endpoint = endpoint_params.use_object_lambda_endpoint if param_use_object_lambda_endpoint.nil?
    param_key = static_endpoint_params.key
    param_key ||= endpoint_params.key
    param_prefix = static_endpoint_params.prefix
    param_prefix ||= endpoint_params.prefix
    param_copy_source = static_endpoint_params.copy_source
    param_copy_source ||= endpoint_params.copy_source
    param_disable_access_points = static_endpoint_params.disable_access_points
    param_disable_access_points = endpoint_params.disable_access_points if param_disable_access_points.nil?
    param_disable_multi_region_access_points = static_endpoint_params.disable_multi_region_access_points
    param_disable_multi_region_access_points = endpoint_params.disable_multi_region_access_points if param_disable_multi_region_access_points.nil?
    param_disable_multi_region_access_points = config.disable_multi_region_access_points if param_disable_multi_region_access_points.nil?
    param_disable_multi_region_access_points = false if param_disable_multi_region_access_points.nil?
    param_use_arn_region = static_endpoint_params.use_arn_region
    param_use_arn_region = endpoint_params.use_arn_region if param_use_arn_region.nil?
    param_use_arn_region = config.use_arn_region if param_use_arn_region.nil?
    param_use_s3_express_control_endpoint = static_endpoint_params.use_s3_express_control_endpoint
    param_use_s3_express_control_endpoint = endpoint_params.use_s3_express_control_endpoint if param_use_s3_express_control_endpoint.nil?
    param_disable_s3_express_session_auth = static_endpoint_params.disable_s3_express_session_auth
    param_disable_s3_express_session_auth = endpoint_params.disable_s3_express_session_auth if param_disable_s3_express_session_auth.nil?
    param_disable_s3_express_session_auth = config.disable_s3_express_session_auth if param_disable_s3_express_session_auth.nil?

    if (!(param_region).nil?) == true
      if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          raise ::AWS::Endpoints::ResolutionError.new("Accelerate cannot be used with FIPS")
        end
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
        if (!(param_endpoint).nil?) == true
          raise ::AWS::Endpoints::ResolutionError.new("Cannot set dual-stack in combination with a custom endpoint.")
        end
      end
      if (!(param_endpoint).nil?) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
          raise ::AWS::Endpoints::ResolutionError.new("A custom endpoint cannot be combined with FIPS")
        end
      end
      if (!(param_endpoint).nil?) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
          raise ::AWS::Endpoints::ResolutionError.new("A custom endpoint cannot be combined with S3 Accelerate")
        end
      end
      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
        if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn")) == true
            raise ::AWS::Endpoints::ResolutionError.new("Partition does not support FIPS")
          end
        end
      end
      if (!(param_bucket).nil?) == true
        if bound_bucket_suffix = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 0, 6, true)
          if (::AWS::Endpoints::Builtins.equals_typed(bound_bucket_suffix, "--x-s3")) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
              raise ::AWS::Endpoints::ResolutionError.new("S3Express does not support S3 Accelerate.")
            end
            if (!(param_endpoint).nil?) == true
              if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                if (!(param_disable_s3_express_session_auth).nil?) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_disable_s3_express_session_auth, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], true)) == true
                      if bound_uri_encoded_bucket = ::AWS::Endpoints::Builtins.uri_encode_typed(param_bucket)
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                        )
                      end
                    end
                    if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, false)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                      )
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("S3Express bucket name is not a valid virtual hostable name.")
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], true)) == true
                  if bound_uri_encoded_bucket = ::AWS::Endpoints::Builtins.uri_encode_typed(param_bucket)
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                    )
                  end
                end
                if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, false)) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("S3Express bucket name is not a valid virtual hostable name.")
              end
            end
            if (!(param_use_s3_express_control_endpoint).nil?) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_s3_express_control_endpoint, true)) == true
                if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                  if bound_uri_encoded_bucket = ::AWS::Endpoints::Builtins.uri_encode_typed(param_bucket)
                    if (!(!(param_endpoint).nil?)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://s3express-control-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://s3express-control.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
              end
            end
            if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, false)) == true
              if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                if (!(param_disable_s3_express_session_auth).nil?) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_disable_s3_express_session_auth, true)) == true
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 14, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 14, 16, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 15, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 15, 17, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 19, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 19, 21, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 20, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 20, 22, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 26, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 26, 28, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Unrecognized S3Express bucket name format.")
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 14, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 14, 16, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 15, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 15, 17, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 19, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 19, 21, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 20, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 20, 22, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 6, 26, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 26, 28, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                raise ::AWS::Endpoints::ResolutionError.new("Unrecognized S3Express bucket name format.")
              end
            end
            raise ::AWS::Endpoints::ResolutionError.new("S3Express bucket name is not a valid virtual hostable name.")
          end
        end
      end
      if (!(param_bucket).nil?) == true
        if bound_access_point_suffix = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 0, 7, true)
          if (::AWS::Endpoints::Builtins.equals_typed(bound_access_point_suffix, "--xa-s3")) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
              raise ::AWS::Endpoints::ResolutionError.new("S3Express does not support S3 Accelerate.")
            end
            if (!(param_endpoint).nil?) == true
              if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                if (!(param_disable_s3_express_session_auth).nil?) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_disable_s3_express_session_auth, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], true)) == true
                      if bound_uri_encoded_bucket = ::AWS::Endpoints::Builtins.uri_encode_typed(param_bucket)
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                        )
                      end
                    end
                    if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, false)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                      )
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("S3Express bucket name is not a valid virtual hostable name.")
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], true)) == true
                  if bound_uri_encoded_bucket = ::AWS::Endpoints::Builtins.uri_encode_typed(param_bucket)
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                    )
                  end
                end
                if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, false)) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
                raise ::AWS::Endpoints::ResolutionError.new("S3Express bucket name is not a valid virtual hostable name.")
              end
            end
            if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, false)) == true
              if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                if (!(param_disable_s3_express_session_auth).nil?) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_disable_s3_express_session_auth, true)) == true
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 15, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 15, 17, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 16, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 16, 18, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 20, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 20, 22, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 21, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 21, 23, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 27, true)
                      if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 27, 29, true)
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                              )
                            end
                          end
                        end
                      end
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Unrecognized S3Express bucket name format.")
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 15, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 15, 17, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 16, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 16, 18, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 20, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 20, 22, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 21, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 21, 23, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                if bound_s3express_availability_zone_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 7, 27, true)
                  if bound_s3express_availability_zone_delim = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 27, 29, true)
                    if (::AWS::Endpoints::Builtins.equals_typed(bound_s3express_availability_zone_delim, "--")) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-fips-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3express-#{::AWS::Endpoints::Builtins.typed_template_string(bound_s3express_availability_zone_id, "s3expressAvailabilityZoneId")}.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4-s3express", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                          )
                        end
                      end
                    end
                  end
                end
                raise ::AWS::Endpoints::ResolutionError.new("Unrecognized S3Express bucket name format.")
              end
            end
            raise ::AWS::Endpoints::ResolutionError.new("S3Express bucket name is not a valid virtual hostable name.")
          end
        end
      end
      if (!(!(param_bucket).nil?)) == true
        if (!(param_use_s3_express_control_endpoint).nil?) == true
          if (::AWS::Endpoints::Builtins.equals_typed(param_use_s3_express_control_endpoint, true)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (!(param_endpoint).nil?) == true
                if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://s3express-control-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://s3express-control-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://s3express-control.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("https://s3express-control.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3express", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    extra_properties: {"backend" => "S3Express"} of ::String => (::String | ::Bool | ::Array(::String)),
                  )
                end
              end
            end
          end
        end
      end
      if (!(param_bucket).nil?) == true
        if bound_hardware_type = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 49, 50, true)
          if bound_region_prefix = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 8, 12, true)
            if bound_bucket_alias_suffix = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 0, 7, true)
              if bound_outpost_id = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 32, 49, true)
                if bound_region_partition = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                  if (::AWS::Endpoints::Builtins.equals_typed(bound_bucket_alias_suffix, "--op-s3")) == true
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_outpost_id, false)) == true
                      if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, false)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_hardware_type, "e")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(bound_region_prefix, "beta")) == true
                            if (!(!(param_endpoint).nil?)) == true
                              raise ::AWS::Endpoints::ResolutionError.new("Expected a endpoint to be specified but no endpoint was found")
                            end
                            if (!(param_endpoint).nil?) == true
                              if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.ec2.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "s3-outposts", disable_double_encoding: true, signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                            end
                          end
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.ec2.s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_region_partition[:dnsSuffix], "regionPartition#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "s3-outposts", disable_double_encoding: true, signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_hardware_type, "o")) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(bound_region_prefix, "beta")) == true
                            if (!(!(param_endpoint).nil?)) == true
                              raise ::AWS::Endpoints::ResolutionError.new("Expected a endpoint to be specified but no endpoint was found")
                            end
                            if (!(param_endpoint).nil?) == true
                              if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.op-#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "s3-outposts", disable_double_encoding: true, signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                            end
                          end
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.op-#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}.s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_region_partition[:dnsSuffix], "regionPartition#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "s3-outposts", disable_double_encoding: true, signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Unrecognized hardware type: \"Expected hardware type o or e but got #{::AWS::Endpoints::Builtins.typed_template_string(bound_hardware_type, "hardwareType")}\"")
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Outposts Bucket alias - it must be a valid bucket name.")
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The outpost Id must only contain a-z, A-Z, 0-9 and `-`.")
                  end
                end
              end
            end
          end
        end
      end
      if (!(param_bucket).nil?) == true
        if (!(param_endpoint).nil?) == true
          if (!(!(::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)).nil?)) == true
            raise ::AWS::Endpoints::ResolutionError.new("Custom endpoint `#{::AWS::Endpoints::Builtins.typed_template_string(param_endpoint, "Endpoint")}` was not a valid URI")
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_force_path_style, false)) == true
          if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, false)) == true
            if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, false)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws-cn")) == true
                    raise ::AWS::Endpoints::ResolutionError.new("S3 Accelerate cannot be used in this region")
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-fips.dualstack.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-fips.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-accelerate.dualstack.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-accelerate.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-accelerate.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3.dualstack.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(param_endpoint).nil?) == true
                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:normalizedPath], "url#normalizedPath")}#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                              )
                            end
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(param_endpoint).nil?) == true
                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], false)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                              )
                            end
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(param_endpoint).nil?) == true
                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], true)) == true
                            if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:normalizedPath], "url#normalizedPath")}#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                  )
                                end
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:normalizedPath], "url#normalizedPath")}#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(param_endpoint).nil?) == true
                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], false)) == true
                            if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                                if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                                    url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                    headers: {} of ::String => ::Array(::String),
                                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                  )
                                end
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(param_endpoint).nil?) == true
                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], true)) == true
                            if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:normalizedPath], "url#normalizedPath")}#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(param_endpoint).nil?) == true
                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:isIp], false)) == true
                            if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-accelerate.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-accelerate.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                              )
                            end
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-accelerate.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3-accelerate.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                              return ::AWS::Endpoints::ResolvedEndpoint.new(
                                url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                                headers: {} of ::String => ::Array(::String),
                                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                              )
                            end
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
                if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                      if (!(!(param_endpoint).nil?)) == true
                        if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.s3.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                        end
                      end
                    end
                  end
                end
              end
              raise ::AWS::Endpoints::ResolutionError.new("Invalid region: region was not a valid DNS name.")
            end
          end
        end
        if (!(param_endpoint).nil?) == true
          if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
            if (::AWS::Endpoints::Builtins.equals_typed((bound_url)[:scheme], "http")) == true
              if (::AWS::Endpoints::Builtins.aws_is_virtual_hostable_s3_bucket_typed(param_bucket, true)) == true
                if (::AWS::Endpoints::Builtins.equals_typed(param_force_path_style, false)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
                        if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, false)) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid region: region was not a valid DNS name.")
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_force_path_style, false)) == true
          if bound_bucket_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_bucket)
            if bound_arn_type = (bound_bucket_arn)[:resourceId][0]?
              if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
                if (::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:service], "s3-object-lambda")) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "accesspoint")) == true
                    if bound_access_point_name = (bound_bucket_arn)[:resourceId][1]?
                      if (!(::AWS::Endpoints::Builtins.equals_typed(bound_access_point_name, ""))) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          raise ::AWS::Endpoints::ResolutionError.new("S3 Object Lambda does not support Dual-stack")
                        end
                        if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                          raise ::AWS::Endpoints::ResolutionError.new("S3 Object Lambda does not support S3 Accelerate")
                        end
                        if (!(::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:region], ""))) == true
                          if (!(param_disable_access_points).nil?) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_disable_access_points, true)) == true
                              raise ::AWS::Endpoints::ResolutionError.new("Access points are not supported for this operation")
                            end
                          end
                          if (!(!((bound_bucket_arn)[:resourceId][2]?).nil?)) == true
                            if (!(param_use_arn_region).nil?) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_arn_region, false)) == true
                                if (!(::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}"))) == true
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid configuration: region from ARN `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}` does not match client region `#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}` and UseArnRegion is `false`")
                                end
                              end
                            end
                            if bound_bucket_partition = ::AWS::Endpoints::Builtins.aws_partition_typed((bound_bucket_arn)[:region])
                              if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                                if (::AWS::Endpoints::Builtins.equals_typed((bound_bucket_partition)[:name], (bound_partition_result)[:name])) == true
                                  if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_bucket_arn)[:region], true)) == true
                                    if (::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:accountId], "")) == true
                                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Missing account id")
                                    end
                                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_bucket_arn)[:accountId], false)) == true
                                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_access_point_name, false)) == true
                                        if (!(param_endpoint).nil?) == true
                                          if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-object-lambda", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                        end
                                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.s3-object-lambda-fips.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:dnsSuffix], "bucketPartition#dnsSuffix")}"),
                                            headers: {} of ::String => ::Array(::String),
                                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-object-lambda", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                          )
                                        end
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.s3-object-lambda.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:dnsSuffix], "bucketPartition#dnsSuffix")}"),
                                          headers: {} of ::String => ::Array(::String),
                                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-object-lambda", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The access point name may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}`")
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The account id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}`")
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid region in ARN: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}` (invalid DNS name)")
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}` but ARN (`#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}`) has `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:name], "bucketPartition#name")}`")
                              end
                            end
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN may only contain a single resource component after `accesspoint`.")
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: bucket ARN is missing a region")
                      end
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Expected a resource of the format `accesspoint:<accesspoint name>` but no name was provided")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Object Lambda ARNs only support `accesspoint` arn types, but found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_type, "arnType")}`")
                end
                if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "accesspoint")) == true
                  if bound_access_point_name = (bound_bucket_arn)[:resourceId][1]?
                    if (!(::AWS::Endpoints::Builtins.equals_typed(bound_access_point_name, ""))) == true
                      if (!(::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:region], ""))) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "accesspoint")) == true
                          if (!(::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:region], ""))) == true
                            if (!(param_disable_access_points).nil?) == true
                              if (::AWS::Endpoints::Builtins.equals_typed(param_disable_access_points, true)) == true
                                raise ::AWS::Endpoints::ResolutionError.new("Access points are not supported for this operation")
                              end
                            end
                            if (!(!((bound_bucket_arn)[:resourceId][2]?).nil?)) == true
                              if (!(param_use_arn_region).nil?) == true
                                if (::AWS::Endpoints::Builtins.equals_typed(param_use_arn_region, false)) == true
                                  if (!(::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}"))) == true
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid configuration: region from ARN `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}` does not match client region `#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}` and UseArnRegion is `false`")
                                  end
                                end
                              end
                              if bound_bucket_partition = ::AWS::Endpoints::Builtins.aws_partition_typed((bound_bucket_arn)[:region])
                                if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                                  if (::AWS::Endpoints::Builtins.equals_typed((bound_bucket_partition)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}")) == true
                                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_bucket_arn)[:region], true)) == true
                                      if (::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:service], "s3")) == true
                                        if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_bucket_arn)[:accountId], false)) == true
                                          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_access_point_name, false)) == true
                                            if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                                              raise ::AWS::Endpoints::ResolutionError.new("Access Points do not support S3 Accelerate")
                                            end
                                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.s3-accesspoint-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:dnsSuffix], "bucketPartition#dnsSuffix")}"),
                                                  headers: {} of ::String => ::Array(::String),
                                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                                )
                                              end
                                            end
                                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.s3-accesspoint-fips.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:dnsSuffix], "bucketPartition#dnsSuffix")}"),
                                                  headers: {} of ::String => ::Array(::String),
                                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                                )
                                              end
                                            end
                                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.s3-accesspoint.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:dnsSuffix], "bucketPartition#dnsSuffix")}"),
                                                  headers: {} of ::String => ::Array(::String),
                                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                                )
                                              end
                                            end
                                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                                                if (!(param_endpoint).nil?) == true
                                                  if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                      url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                                      headers: {} of ::String => ::Array(::String),
                                                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                                    )
                                                  end
                                                end
                                              end
                                            end
                                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                                              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                                  url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.s3-accesspoint.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:dnsSuffix], "bucketPartition#dnsSuffix")}"),
                                                  headers: {} of ::String => ::Array(::String),
                                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                                )
                                              end
                                            end
                                          end
                                          raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The access point name may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}`")
                                        end
                                        raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The account id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}`")
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN was not for the S3 service, found: #{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:service], "bucketArn#service")}")
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("Invalid region in ARN: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}` (invalid DNS name)")
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}` but ARN (`#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}`) has `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:name], "bucketPartition#name")}`")
                                end
                              end
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The ARN may only contain a single resource component after `accesspoint`.")
                          end
                        end
                      end
                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_access_point_name, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                          raise ::AWS::Endpoints::ResolutionError.new("S3 MRAP does not support dual-stack")
                        end
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                          raise ::AWS::Endpoints::ResolutionError.new("S3 MRAP does not support FIPS")
                        end
                        if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                          raise ::AWS::Endpoints::ResolutionError.new("S3 MRAP does not support S3 Accelerate")
                        end
                        if (::AWS::Endpoints::Builtins.equals_typed(param_disable_multi_region_access_points, true)) == true
                          raise ::AWS::Endpoints::ResolutionError.new("Invalid configuration: Multi-Region Access Point ARNs are disabled.")
                        end
                        if bound_mrap_partition = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_mrap_partition)[:name], (bound_bucket_arn)[:partition])) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}.accesspoint.s3-global.#{::AWS::Endpoints::Builtins.typed_template_string(bound_mrap_partition[:dnsSuffix], "mrapPartition#dnsSuffix")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "s3", disable_double_encoding: true, signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_mrap_partition[:name], "mrapPartition#name")}` but bucket referred to partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:partition], "bucketArn#partition")}`")
                        end
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Access Point Name")
                    end
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Expected a resource of the format `accesspoint:<accesspoint name>` but no name was provided")
                end
                if (::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:service], "s3-outposts")) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                    raise ::AWS::Endpoints::ResolutionError.new("S3 Outposts does not support Dual-stack")
                  end
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    raise ::AWS::Endpoints::ResolutionError.new("S3 Outposts does not support FIPS")
                  end
                  if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                    raise ::AWS::Endpoints::ResolutionError.new("S3 Outposts does not support S3 Accelerate")
                  end
                  if (!((bound_bucket_arn)[:resourceId][4]?).nil?) == true
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid Arn: Outpost Access Point ARN contains sub resources")
                  end
                  if bound_outpost_id = (bound_bucket_arn)[:resourceId][1]?
                    if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_outpost_id, false)) == true
                      if (!(param_use_arn_region).nil?) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_arn_region, false)) == true
                          if (!(::AWS::Endpoints::Builtins.equals_typed((bound_bucket_arn)[:region], "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}"))) == true
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid configuration: region from ARN `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}` does not match client region `#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}` and UseArnRegion is `false`")
                          end
                        end
                      end
                      if bound_bucket_partition = ::AWS::Endpoints::Builtins.aws_partition_typed((bound_bucket_arn)[:region])
                        if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_bucket_partition)[:name], (bound_partition_result)[:name])) == true
                            if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_bucket_arn)[:region], true)) == true
                              if (::AWS::Endpoints::Builtins.is_valid_host_label_typed((bound_bucket_arn)[:accountId], false)) == true
                                if bound_outpost_type = (bound_bucket_arn)[:resourceId][2]?
                                  if bound_access_point_name = (bound_bucket_arn)[:resourceId][3]?
                                    if (::AWS::Endpoints::Builtins.equals_typed(bound_outpost_type, "accesspoint")) == true
                                      if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(bound_access_point_name, false)) == true
                                        if (!(param_endpoint).nil?) == true
                                          if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}"),
                                              headers: {} of ::String => ::Array(::String),
                                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "s3-outposts", disable_double_encoding: true, signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                            )
                                          end
                                        end
                                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                                          url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}-#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}.s3-outposts.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:dnsSuffix], "bucketPartition#dnsSuffix")}"),
                                          headers: {} of ::String => ::Array(::String),
                                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "s3-outposts", disable_double_encoding: true, signing_region_set: ["*"] of ::String), ::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-outposts", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                                        )
                                      end
                                      raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The access point name may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_access_point_name, "accessPointName")}`")
                                    end
                                    raise ::AWS::Endpoints::ResolutionError.new("Expected an outpost type `accesspoint`, found #{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_type, "outpostType")}")
                                  end
                                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: expected an access point name")
                                end
                                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Expected a 4-component resource")
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The account id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:accountId], "bucketArn#accountId")}`")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid region in ARN: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_arn[:region], "bucketArn#region")}` (invalid DNS name)")
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}` but ARN (`#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}`) has `#{::AWS::Endpoints::Builtins.typed_template_string(bound_bucket_partition[:name], "bucketPartition#name")}`")
                        end
                      end
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The outpost Id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_outpost_id, "outpostId")}`")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: The Outpost Id was not set")
                end
                raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: Unrecognized format: #{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")} (type: #{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_type, "arnType")})")
              end
            end
            raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: No ARN type specified")
          end
        end
        if bound_arn_prefix = ::AWS::Endpoints::Builtins.substring_typed(param_bucket, 0, 4, false)
          if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_prefix, "arn:")) == true
            if (!(!(::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_bucket)).nil?)) == true
              raise ::AWS::Endpoints::ResolutionError.new("Invalid ARN: `#{::AWS::Endpoints::Builtins.typed_template_string(param_bucket, "Bucket")}` was not a valid ARN")
            end
          end
        end
        if (::AWS::Endpoints::Builtins.equals_typed(param_force_path_style, true)) == true
          if !(::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_bucket)).nil?
            raise ::AWS::Endpoints::ResolutionError.new("Path-style addressing cannot be used with ARN buckets")
          end
        end
        if bound_uri_encoded_bucket = ::AWS::Endpoints::Builtins.uri_encode_typed(param_bucket)
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3-fips.dualstack.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3-fips.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3.dualstack.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(param_endpoint).nil?) == true
                  if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:normalizedPath], "url#normalizedPath")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(param_endpoint).nil?) == true
                  if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                      if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                          if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:normalizedPath], "url#normalizedPath")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:normalizedPath], "url#normalizedPath")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(param_endpoint).nil?) == true
                  if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                      if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:normalizedPath], "url#normalizedPath")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}/#{::AWS::Endpoints::Builtins.typed_template_string(bound_uri_encoded_bucket, "uri_encoded_bucket")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
            end
            raise ::AWS::Endpoints::ResolutionError.new("Path-style addressing cannot be used with S3 Accelerate")
          end
        end
      end
      if (!(param_use_object_lambda_endpoint).nil?) == true
        if (::AWS::Endpoints::Builtins.equals_typed(param_use_object_lambda_endpoint, true)) == true
          if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
            if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                raise ::AWS::Endpoints::ResolutionError.new("S3 Object Lambda does not support Dual-stack")
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_accelerate, true)) == true
                raise ::AWS::Endpoints::ResolutionError.new("S3 Object Lambda does not support S3 Accelerate")
              end
              if (!(param_endpoint).nil?) == true
                if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                  return ::AWS::Endpoints::ResolvedEndpoint.new(
                    url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                    headers: {} of ::String => ::Array(::String),
                    auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-object-lambda", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                  )
                end
              end
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
                return ::AWS::Endpoints::ResolvedEndpoint.new(
                  url: ::URI.parse("https://s3-object-lambda-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                  headers: {} of ::String => ::Array(::String),
                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-object-lambda", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                )
              end
              return ::AWS::Endpoints::ResolvedEndpoint.new(
                url: ::URI.parse("https://s3-object-lambda.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                headers: {} of ::String => ::Array(::String),
                auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3-object-lambda", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
              )
            end
            raise ::AWS::Endpoints::ResolutionError.new("Invalid region: region was not a valid DNS name.")
          end
        end
      end
      if (!(!(param_bucket).nil?)) == true
        if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
          if (::AWS::Endpoints::Builtins.is_valid_host_label_typed(param_region, true)) == true
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3-fips.dualstack.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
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
                if (!(!(param_endpoint).nil?)) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3-fips.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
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
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3-fips.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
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
                if (!(!(param_endpoint).nil?)) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3-fips.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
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
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3.dualstack.us-east-1.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, true)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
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
                if (!(!(param_endpoint).nil?)) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3.dualstack.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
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
                if (!(param_endpoint).nil?) == true
                  if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                    if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(param_endpoint).nil?) == true
                  if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                        if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(param_endpoint).nil?) == true
                  if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                    if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                    end
                  end
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global")) == true
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "us-east-1", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                end
              end
            end
            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
              if (::AWS::Endpoints::Builtins.equals_typed(param_use_dual_stack, false)) == true
                if (!(!(param_endpoint).nil?)) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, true)) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_region, "us-east-1")) == true
                        return ::AWS::Endpoints::ResolvedEndpoint.new(
                          url: ::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                          headers: {} of ::String => ::Array(::String),
                          auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                        )
                      end
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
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
                if (!(!(param_endpoint).nil?)) == true
                  if (!(::AWS::Endpoints::Builtins.equals_typed(param_region, "aws-global"))) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_global_endpoint, false)) == true
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "partitionResult#dnsSuffix")}"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "s3", signing_region: "#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}", disable_double_encoding: true)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                  end
                end
              end
            end
          end
          raise ::AWS::Endpoints::ResolutionError.new("Invalid region: region was not a valid DNS name.")
        end
      end
    end
    raise ::AWS::Endpoints::ResolutionError.new("A region must be set when sending requests to S3.")
  end
end
