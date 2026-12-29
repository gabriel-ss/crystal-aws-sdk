require "../core/endpoints/rule_set"
require "../core/endpoints/builtins"

class AWS::CloudFrontKeyValueStore::Client
  struct EndpointParams
    getter kvs_arn : ::String?
    getter region : ::String?
    getter use_fips : ::Bool?
    getter endpoint : ::String?

    def initialize(
      @kvs_arn : ::String? = nil,
      @region : ::String? = nil,
      @use_fips : ::Bool? = nil,
      @endpoint : ::String? = nil,
    )
    end
  end

  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, "CloudFront KeyValueStore")
    param_kvs_arn = static_endpoint_params.kvs_arn
    param_kvs_arn ||= endpoint_params.kvs_arn
    param_region = static_endpoint_params.region
    param_region ||= endpoint_params.region
    param_region ||= config.region.presence
    param_use_fips = static_endpoint_params.use_fips
    param_use_fips = endpoint_params.use_fips if param_use_fips.nil?
    param_use_fips = config.use_fips? if param_use_fips.nil?
    param_use_fips = false if param_use_fips.nil?
    param_endpoint = static_endpoint_params.endpoint
    param_endpoint ||= endpoint_params.endpoint
    param_endpoint ||= __override_url

    if (!(param_kvs_arn).nil?) == true
      if bound_parsed_arn = ::AWS::Endpoints::Builtins.aws_parse_arn_typed(param_kvs_arn)
        if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:service], "cloudfront")) == true
          if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:region], "")) == true
            if bound_arn_type = (bound_parsed_arn)[:resourceId][0]?
              if (!(::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, ""))) == true
                if (::AWS::Endpoints::Builtins.equals_typed(bound_arn_type, "key-value-store")) == true
                  if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:partition], "aws")) == true
                    if (!(param_region).nil?) == true
                      if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                        if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:partition], "parsedArn#partition")}")) == true
                          if (!(param_endpoint).nil?) == true
                            if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                              if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "parsedArn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "cloudfront-keyvaluestore", signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Provided endpoint is not a valid URL")
                            end
                            raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS and custom endpoint are not supported")
                          end
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "parsedArn#accountId")}.cloudfront-kvs.global.api.aws"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "cloudfront-keyvaluestore", signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}` but Kvs ARN has `#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:partition], "parsedArn#partition")}`")
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("A valid partition could not be determined")
                    end
                    if (!(param_endpoint).nil?) == true
                      if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "parsedArn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "cloudfront-keyvaluestore", signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Provided endpoint is not a valid URL")
                      end
                      raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS and custom endpoint are not supported")
                    end
                    return ::AWS::Endpoints::ResolvedEndpoint.new(
                      url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "parsedArn#accountId")}.cloudfront-kvs.global.api.aws"),
                      headers: {} of ::String => ::Array(::String),
                      auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "cloudfront-keyvaluestore", signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                    )
                  end
                  if (::AWS::Endpoints::Builtins.equals_typed((bound_parsed_arn)[:partition], "aws-eusc")) == true
                    if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, false)) == true
                      if (!(param_region).nil?) == true
                        if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)
                          if (::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:partition], "parsedArn#partition")}")) == true
                            if (!(param_endpoint).nil?) == true
                              if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                                return ::AWS::Endpoints::ResolvedEndpoint.new(
                                  url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "parsedArn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                                  headers: {} of ::String => ::Array(::String),
                                  auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "cloudfront-keyvaluestore", signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                                )
                              end
                              raise ::AWS::Endpoints::ResolutionError.new("Provided endpoint is not a valid URL")
                            end
                            return ::AWS::Endpoints::ResolvedEndpoint.new(
                              url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "parsedArn#accountId")}.cloudfront-kvs.global.api.amazonwebservices.eu"),
                              headers: {} of ::String => ::Array(::String),
                              auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "cloudfront-keyvaluestore", signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                            )
                          end
                          raise ::AWS::Endpoints::ResolutionError.new("Client was configured for partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:name], "partitionResult#name")}` but Kvs ARN has `#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:partition], "parsedArn#partition")}`")
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("A valid partition could not be determined")
                      end
                      if (!(param_endpoint).nil?) == true
                        if bound_url = ::AWS::Endpoints::Builtins.parse_url_typed(param_endpoint)
                          return ::AWS::Endpoints::ResolvedEndpoint.new(
                            url: ::URI.parse("#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:scheme], "url#scheme")}://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "parsedArn#accountId")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:authority], "url#authority")}#{::AWS::Endpoints::Builtins.typed_template_string(bound_url[:path], "url#path")}"),
                            headers: {} of ::String => ::Array(::String),
                            auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "cloudfront-keyvaluestore", signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                          )
                        end
                        raise ::AWS::Endpoints::ResolutionError.new("Provided endpoint is not a valid URL")
                      end
                      return ::AWS::Endpoints::ResolvedEndpoint.new(
                        url: ::URI.parse("https://#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:accountId], "parsedArn#accountId")}.cloudfront-kvs.global.api.amazonwebservices.eu"),
                        headers: {} of ::String => ::Array(::String),
                        auth_schemes: [::AWS::Endpoints::AuthScheme.new(name: "sigv4a", signing_name: "cloudfront-keyvaluestore", signing_region_set: ["*"] of ::String)] of ::AWS::Endpoints::AuthScheme,
                      )
                    end
                    raise ::AWS::Endpoints::ResolutionError.new("Invalid Configuration: FIPS is not supported with CloudFront-KeyValueStore.")
                  end
                  raise ::AWS::Endpoints::ResolutionError.new("CloudFront-KeyValueStore is not supported in partition `#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:partition], "parsedArn#partition")}`")
                end
                raise ::AWS::Endpoints::ResolutionError.new("ARN resource type is invalid. Expected `key-value-store`, found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_arn_type, "arnType")}`")
              end
              raise ::AWS::Endpoints::ResolutionError.new("No resource type found in the KVS ARN. Resource type must be `key-value-store`.")
            end
            raise ::AWS::Endpoints::ResolutionError.new("No resource type found in the KVS ARN. Resource type must be `key-value-store`.")
          end
          raise ::AWS::Endpoints::ResolutionError.new("Provided ARN must be a global resource ARN. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:region], "parsedArn#region")}`")
        end
        raise ::AWS::Endpoints::ResolutionError.new("Provided ARN is not a valid CloudFront Service ARN. Found: `#{::AWS::Endpoints::Builtins.typed_template_string(bound_parsed_arn[:service], "parsedArn#service")}`")
      end
      raise ::AWS::Endpoints::ResolutionError.new("KVS ARN must be a valid ARN")
    end
    raise ::AWS::Endpoints::ResolutionError.new("KVS ARN must be provided to use this service")
  end
end
