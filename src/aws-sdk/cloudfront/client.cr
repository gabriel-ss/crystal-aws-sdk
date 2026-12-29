require "../core/clients/rest_xml"
require "../core/codecs/http_field"
require "../core/codecs/restxml_error_dispatch"
require "../core/codecs/xml_writer"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::CloudFront
  class Client
    include RestXMLClient

    def initialize(config = Config.default)
      super("cloudfront", config, sdk_id: "CloudFront")
    end

    # **Note:**
    #
    # The `AssociateAlias` API operation only supports standard
    # distributions. To move domains between distribution tenants and/or
    # standard distributions, we recommend that you use the
    # [UpdateDomainAssociation](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_UpdateDomainAssociation.html)
    # API operation instead.
    #
    # Associates an alias with a CloudFront standard distribution. An alias
    # is commonly known as a custom domain or vanity domain. It can also be
    # called a CNAME or alternate domain name.
    #
    # With this operation, you can move an alias that's already used for a
    # standard distribution to a different standard distribution. This
    # prevents the downtime that could occur if you first remove the alias
    # from one standard distribution and then separately add the alias to
    # another standard distribution.
    #
    # To use this operation, specify the alias and the ID of the target
    # standard distribution.
    #
    # For more information, including how to set up the target standard
    # distribution, prerequisites that you must complete, and other
    # restrictions, see [Moving an alternate domain name to a different
    # standard distribution or distribution
    # tenant](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/CNAMEs.html#alternate-domain-names-move)
    # in the *Amazon CloudFront Developer Guide*.
    def associate_alias(input : AssociateAliasRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.target_distribution_id, "AssociateAliasRequest", "target_distribution_id"))), "/associate-alias"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("PUT", path, "AssociateAlias", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "IllegalUpdate"             then raise IllegalUpdate.from_response(response, body)
      when "InvalidArgument"           then raise InvalidArgument.from_response(response, body)
      when "NoSuchDistribution"        then raise NoSuchDistribution.from_response(response, body)
      when "TooManyDistributionCNAMEs" then raise TooManyDistributionCNAMEs.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:associate_alias, ::AWS::CloudFront::AssociateAliasRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _associate_alias_request_parts(input : AssociateAliasRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.target_distribution_id, "AssociateAliasRequest", "target_distribution_id"))), "/associate-alias"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "AssociateAlias",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Associates the WAF web ACL with a distribution tenant.
    def associate_distribution_tenant_web_acl(input : AssociateDistributionTenantWebACLRequest) : AssociateDistributionTenantWebACLResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "AssociateDistributionTenantWebACLRequest", "id"))), "/associate-web-acl"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "AssociateDistributionTenantWebACL", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return AssociateDistributionTenantWebACLResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityLimitExceeded"   then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:associate_distribution_tenant_web_acl, ::AWS::CloudFront::AssociateDistributionTenantWebACLRequest, ::AWS::CloudFront::AssociateDistributionTenantWebACLResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _associate_distribution_tenant_web_acl_request_parts(input : AssociateDistributionTenantWebACLRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "AssociateDistributionTenantWebACLRequest", "id"))), "/associate-web-acl"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "AssociateDistributionTenantWebACL",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Associates the WAF web ACL with a distribution.
    def associate_distribution_web_acl(input : AssociateDistributionWebACLRequest) : AssociateDistributionWebACLResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "AssociateDistributionWebACLRequest", "id"))), "/associate-web-acl"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "AssociateDistributionWebACL", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return AssociateDistributionWebACLResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityLimitExceeded"   then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:associate_distribution_web_acl, ::AWS::CloudFront::AssociateDistributionWebACLRequest, ::AWS::CloudFront::AssociateDistributionWebACLResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _associate_distribution_web_acl_request_parts(input : AssociateDistributionWebACLRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "AssociateDistributionWebACLRequest", "id"))), "/associate-web-acl"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "AssociateDistributionWebACL",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a staging distribution using the configuration of the provided
    # primary distribution. A staging distribution is a copy of an existing
    # distribution (called the primary distribution) that you can use in a
    # continuous deployment workflow.
    #
    # After you create a staging distribution, you can use
    # `UpdateDistribution` to modify the staging distribution's
    # configuration. Then you can use `CreateContinuousDeploymentPolicy` to
    # incrementally move traffic to the staging distribution.
    #
    # This API operation requires the following IAM permissions:
    #
    # - [GetDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_GetDistribution.html)
    # - [CreateDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_CreateDistribution.html)
    # - [CopyDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_CopyDistribution.html)
    def copy_distribution(input : CopyDistributionRequest) : CopyDistributionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.primary_distribution_id, "CopyDistributionRequest", "primary_distribution_id"))), "/copy"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CopyDistribution", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CopyDistributionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                                  then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"                                            then raise CNAMEAlreadyExists.from_response(response, body)
      when "DistributionAlreadyExists"                                     then raise DistributionAlreadyExists.from_response(response, body)
      when "IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior" then raise IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior.from_response(response, body)
      when "InconsistentQuantities"                                        then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                                               then raise InvalidArgument.from_response(response, body)
      when "InvalidDefaultRootObject"                                      then raise InvalidDefaultRootObject.from_response(response, body)
      when "InvalidErrorCode"                                              then raise InvalidErrorCode.from_response(response, body)
      when "InvalidForwardCookies"                                         then raise InvalidForwardCookies.from_response(response, body)
      when "InvalidFunctionAssociation"                                    then raise InvalidFunctionAssociation.from_response(response, body)
      when "InvalidGeoRestrictionParameter"                                then raise InvalidGeoRestrictionParameter.from_response(response, body)
      when "InvalidHeadersForS3Origin"                                     then raise InvalidHeadersForS3Origin.from_response(response, body)
      when "InvalidIfMatchVersion"                                         then raise InvalidIfMatchVersion.from_response(response, body)
      when "InvalidLambdaFunctionAssociation"                              then raise InvalidLambdaFunctionAssociation.from_response(response, body)
      when "InvalidLocationCode"                                           then raise InvalidLocationCode.from_response(response, body)
      when "InvalidMinimumProtocolVersion"                                 then raise InvalidMinimumProtocolVersion.from_response(response, body)
      when "InvalidOrigin"                                                 then raise InvalidOrigin.from_response(response, body)
      when "InvalidOriginAccessControl"                                    then raise InvalidOriginAccessControl.from_response(response, body)
      when "InvalidOriginAccessIdentity"                                   then raise InvalidOriginAccessIdentity.from_response(response, body)
      when "InvalidOriginKeepaliveTimeout"                                 then raise InvalidOriginKeepaliveTimeout.from_response(response, body)
      when "InvalidOriginReadTimeout"                                      then raise InvalidOriginReadTimeout.from_response(response, body)
      when "InvalidProtocolSettings"                                       then raise InvalidProtocolSettings.from_response(response, body)
      when "InvalidQueryStringParameters"                                  then raise InvalidQueryStringParameters.from_response(response, body)
      when "InvalidRelativePath"                                           then raise InvalidRelativePath.from_response(response, body)
      when "InvalidRequiredProtocol"                                       then raise InvalidRequiredProtocol.from_response(response, body)
      when "InvalidResponseCode"                                           then raise InvalidResponseCode.from_response(response, body)
      when "InvalidTTLOrder"                                               then raise InvalidTTLOrder.from_response(response, body)
      when "InvalidViewerCertificate"                                      then raise InvalidViewerCertificate.from_response(response, body)
      when "InvalidWebACLId"                                               then raise InvalidWebACLId.from_response(response, body)
      when "MissingBody"                                                   then raise MissingBody.from_response(response, body)
      when "NoSuchCachePolicy"                                             then raise NoSuchCachePolicy.from_response(response, body)
      when "NoSuchDistribution"                                            then raise NoSuchDistribution.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig"                              then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      when "NoSuchOrigin"                                                  then raise NoSuchOrigin.from_response(response, body)
      when "NoSuchOriginRequestPolicy"                                     then raise NoSuchOriginRequestPolicy.from_response(response, body)
      when "NoSuchRealtimeLogConfig"                                       then raise NoSuchRealtimeLogConfig.from_response(response, body)
      when "NoSuchResponseHeadersPolicy"                                   then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      when "PreconditionFailed"                                            then raise PreconditionFailed.from_response(response, body)
      when "RealtimeLogConfigOwnerMismatch"                                then raise RealtimeLogConfigOwnerMismatch.from_response(response, body)
      when "TooManyCacheBehaviors"                                         then raise TooManyCacheBehaviors.from_response(response, body)
      when "TooManyCertificates"                                           then raise TooManyCertificates.from_response(response, body)
      when "TooManyCookieNamesInWhiteList"                                 then raise TooManyCookieNamesInWhiteList.from_response(response, body)
      when "TooManyDistributionCNAMEs"                                     then raise TooManyDistributionCNAMEs.from_response(response, body)
      when "TooManyDistributions"                                          then raise TooManyDistributions.from_response(response, body)
      when "TooManyDistributionsAssociatedToCachePolicy"                   then raise TooManyDistributionsAssociatedToCachePolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToFieldLevelEncryptionConfig"    then raise TooManyDistributionsAssociatedToFieldLevelEncryptionConfig.from_response(response, body)
      when "TooManyDistributionsAssociatedToKeyGroup"                      then raise TooManyDistributionsAssociatedToKeyGroup.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginAccessControl"           then raise TooManyDistributionsAssociatedToOriginAccessControl.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginRequestPolicy"           then raise TooManyDistributionsAssociatedToOriginRequestPolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToResponseHeadersPolicy"         then raise TooManyDistributionsAssociatedToResponseHeadersPolicy.from_response(response, body)
      when "TooManyDistributionsWithFunctionAssociations"                  then raise TooManyDistributionsWithFunctionAssociations.from_response(response, body)
      when "TooManyDistributionsWithLambdaAssociations"                    then raise TooManyDistributionsWithLambdaAssociations.from_response(response, body)
      when "TooManyDistributionsWithSingleFunctionARN"                     then raise TooManyDistributionsWithSingleFunctionARN.from_response(response, body)
      when "TooManyFunctionAssociations"                                   then raise TooManyFunctionAssociations.from_response(response, body)
      when "TooManyHeadersInForwardedValues"                               then raise TooManyHeadersInForwardedValues.from_response(response, body)
      when "TooManyKeyGroupsAssociatedToDistribution"                      then raise TooManyKeyGroupsAssociatedToDistribution.from_response(response, body)
      when "TooManyLambdaFunctionAssociations"                             then raise TooManyLambdaFunctionAssociations.from_response(response, body)
      when "TooManyOriginCustomHeaders"                                    then raise TooManyOriginCustomHeaders.from_response(response, body)
      when "TooManyOriginGroupsPerDistribution"                            then raise TooManyOriginGroupsPerDistribution.from_response(response, body)
      when "TooManyOrigins"                                                then raise TooManyOrigins.from_response(response, body)
      when "TooManyQueryStringParameters"                                  then raise TooManyQueryStringParameters.from_response(response, body)
      when "TooManyTrustedSigners"                                         then raise TooManyTrustedSigners.from_response(response, body)
      when "TrustedKeyGroupDoesNotExist"                                   then raise TrustedKeyGroupDoesNotExist.from_response(response, body)
      when "TrustedSignerDoesNotExist"                                     then raise TrustedSignerDoesNotExist.from_response(response, body)
      else                                                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:copy_distribution, ::AWS::CloudFront::CopyDistributionRequest, ::AWS::CloudFront::CopyDistributionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _copy_distribution_request_parts(input : CopyDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.primary_distribution_id, "CopyDistributionRequest", "primary_distribution_id"))), "/copy"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CopyDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates an Anycast static IP list.
    def create_anycast_ip_list(input : CreateAnycastIpListRequest) : CreateAnycastIpListResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/anycast-ip-list"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateAnycastIpList", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateAnycastIpListResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityAlreadyExists"  then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"  then raise EntityLimitExceeded.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "InvalidTagging"       then raise InvalidTagging.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_anycast_ip_list, ::AWS::CloudFront::CreateAnycastIpListRequest, ::AWS::CloudFront::CreateAnycastIpListResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_anycast_ip_list_request_parts(input : CreateAnycastIpListRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/anycast-ip-list"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateAnycastIpList",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a cache policy.
    #
    # After you create a cache policy, you can attach it to one or more
    # cache behaviors. When it's attached to a cache behavior, the cache
    # policy determines the following:
    #
    # - The values that CloudFront includes in the *cache key*. These values
    #   can include HTTP headers, cookies, and URL query strings. CloudFront
    #   uses the cache key to find an object in its cache that it can return
    #   to the viewer.
    # - The default, minimum, and maximum time to live (TTL) values that you
    #   want objects to stay in the CloudFront cache. If your minimum TTL is
    #   greater than 0, CloudFront will cache content for at least the
    #   duration specified in the cache policy's minimum TTL, even if the
    #   `Cache-Control: no-cache`, `no-store`, or `private` directives are
    #   present in the origin headers.
    #
    # The headers, cookies, and query strings that are included in the cache
    # key are also included in requests that CloudFront sends to the origin.
    # CloudFront sends a request when it can't find an object in its cache
    # that matches the request's cache key. If you want to send values to
    # the origin but *not* include them in the cache key, use
    # `OriginRequestPolicy`.
    #
    # For more information about cache policies, see [Controlling the cache
    # key](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/controlling-the-cache-key.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_cache_policy(input : CreateCachePolicyRequest) : CreateCachePolicyResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/cache-policy"
      headers = input.make_headers
      body = input.cache_policy_config.try(&.make_xml_body("CachePolicyConfig")) || ""
      response = exec("POST", path, "CreateCachePolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateCachePolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "CachePolicyAlreadyExists"         then raise CachePolicyAlreadyExists.from_response(response, body)
      when "InconsistentQuantities"           then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                  then raise InvalidArgument.from_response(response, body)
      when "TooManyCachePolicies"             then raise TooManyCachePolicies.from_response(response, body)
      when "TooManyCookiesInCachePolicy"      then raise TooManyCookiesInCachePolicy.from_response(response, body)
      when "TooManyHeadersInCachePolicy"      then raise TooManyHeadersInCachePolicy.from_response(response, body)
      when "TooManyQueryStringsInCachePolicy" then raise TooManyQueryStringsInCachePolicy.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_cache_policy, ::AWS::CloudFront::CreateCachePolicyRequest, ::AWS::CloudFront::CreateCachePolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_cache_policy_request_parts(input : CreateCachePolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/cache-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateCachePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.cache_policy_config.try(&.make_xml_body("CachePolicyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a new origin access identity. If you're using Amazon S3 for
    # your origin, you can use an origin access identity to require users to
    # access your content using a CloudFront URL instead of the Amazon S3
    # URL. For more information about how to use origin access identities,
    # see [Serving Private Content through
    # CloudFront](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/PrivateContent.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_cloud_front_origin_access_identity(input : CreateCloudFrontOriginAccessIdentityRequest) : CreateCloudFrontOriginAccessIdentityResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-access-identity/cloudfront"
      headers = input.make_headers
      body = input.cloud_front_origin_access_identity_config.try(&.make_xml_body("CloudFrontOriginAccessIdentityConfig")) || ""
      response = exec("POST", path, "CreateCloudFrontOriginAccessIdentity", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateCloudFrontOriginAccessIdentityResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "CloudFrontOriginAccessIdentityAlreadyExists" then raise CloudFrontOriginAccessIdentityAlreadyExists.from_response(response, body)
      when "InconsistentQuantities"                      then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                             then raise InvalidArgument.from_response(response, body)
      when "MissingBody"                                 then raise MissingBody.from_response(response, body)
      when "TooManyCloudFrontOriginAccessIdentities"     then raise TooManyCloudFrontOriginAccessIdentities.from_response(response, body)
      else                                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_cloud_front_origin_access_identity, ::AWS::CloudFront::CreateCloudFrontOriginAccessIdentityRequest, ::AWS::CloudFront::CreateCloudFrontOriginAccessIdentityResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_cloud_front_origin_access_identity_request_parts(input : CreateCloudFrontOriginAccessIdentityRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-access-identity/cloudfront"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateCloudFrontOriginAccessIdentity",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.cloud_front_origin_access_identity_config.try(&.make_xml_body("CloudFrontOriginAccessIdentityConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a connection function.
    def create_connection_function(input : CreateConnectionFunctionRequest) : CreateConnectionFunctionResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-function"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateConnectionFunction", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateConnectionFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"            then raise AccessDenied.from_response(response, body)
      when "EntityAlreadyExists"     then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"     then raise EntityLimitExceeded.from_response(response, body)
      when "EntitySizeLimitExceeded" then raise EntitySizeLimitExceeded.from_response(response, body)
      when "InvalidArgument"         then raise InvalidArgument.from_response(response, body)
      when "InvalidTagging"          then raise InvalidTagging.from_response(response, body)
      when "UnsupportedOperation"    then raise UnsupportedOperation.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_connection_function, ::AWS::CloudFront::CreateConnectionFunctionRequest, ::AWS::CloudFront::CreateConnectionFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_connection_function_request_parts(input : CreateConnectionFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-function"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateConnectionFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a connection group.
    def create_connection_group(input : CreateConnectionGroupRequest) : CreateConnectionGroupResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-group"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateConnectionGroup", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateConnectionGroupResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"        then raise AccessDenied.from_response(response, body)
      when "EntityAlreadyExists" then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded" then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"      then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"     then raise InvalidArgument.from_response(response, body)
      when "InvalidTagging"      then raise InvalidTagging.from_response(response, body)
      else                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_connection_group, ::AWS::CloudFront::CreateConnectionGroupRequest, ::AWS::CloudFront::CreateConnectionGroupResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_connection_group_request_parts(input : CreateConnectionGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-group"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateConnectionGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a continuous deployment policy that distributes traffic for a
    # custom domain name to two different CloudFront distributions.
    #
    # To use a continuous deployment policy, first use `CopyDistribution` to
    # create a staging distribution, then use `UpdateDistribution` to modify
    # the staging distribution's configuration.
    #
    # After you create and update a staging distribution, you can use a
    # continuous deployment policy to incrementally move traffic to the
    # staging distribution. This workflow enables you to test changes to a
    # distribution's configuration before moving all of your domain's
    # production traffic to the new configuration.
    def create_continuous_deployment_policy(input : CreateContinuousDeploymentPolicyRequest) : CreateContinuousDeploymentPolicyResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/continuous-deployment-policy"
      headers = input.make_headers
      body = input.continuous_deployment_policy_config.try(&.make_xml_body("ContinuousDeploymentPolicyConfig")) || ""
      response = exec("POST", path, "CreateContinuousDeploymentPolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateContinuousDeploymentPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                            then raise AccessDenied.from_response(response, body)
      when "ContinuousDeploymentPolicyAlreadyExists" then raise ContinuousDeploymentPolicyAlreadyExists.from_response(response, body)
      when "InconsistentQuantities"                  then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                         then raise InvalidArgument.from_response(response, body)
      when "StagingDistributionInUse"                then raise StagingDistributionInUse.from_response(response, body)
      when "TooManyContinuousDeploymentPolicies"     then raise TooManyContinuousDeploymentPolicies.from_response(response, body)
      else                                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_continuous_deployment_policy, ::AWS::CloudFront::CreateContinuousDeploymentPolicyRequest, ::AWS::CloudFront::CreateContinuousDeploymentPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_continuous_deployment_policy_request_parts(input : CreateContinuousDeploymentPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/continuous-deployment-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateContinuousDeploymentPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.continuous_deployment_policy_config.try(&.make_xml_body("ContinuousDeploymentPolicyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a CloudFront distribution.
    def create_distribution(input : CreateDistributionRequest) : CreateDistributionResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution"
      headers = input.make_headers
      body = input.distribution_config.try(&.make_xml_body("DistributionConfig")) || ""
      response = exec("POST", path, "CreateDistribution", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateDistributionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                                  then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"                                            then raise CNAMEAlreadyExists.from_response(response, body)
      when "ContinuousDeploymentPolicyInUse"                               then raise ContinuousDeploymentPolicyInUse.from_response(response, body)
      when "DistributionAlreadyExists"                                     then raise DistributionAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"                                           then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"                                                then raise EntityNotFound.from_response(response, body)
      when "IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior" then raise IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior.from_response(response, body)
      when "IllegalOriginAccessConfiguration"                              then raise IllegalOriginAccessConfiguration.from_response(response, body)
      when "InconsistentQuantities"                                        then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                                               then raise InvalidArgument.from_response(response, body)
      when "InvalidDefaultRootObject"                                      then raise InvalidDefaultRootObject.from_response(response, body)
      when "InvalidDomainNameForOriginAccessControl"                       then raise InvalidDomainNameForOriginAccessControl.from_response(response, body)
      when "InvalidErrorCode"                                              then raise InvalidErrorCode.from_response(response, body)
      when "InvalidForwardCookies"                                         then raise InvalidForwardCookies.from_response(response, body)
      when "InvalidFunctionAssociation"                                    then raise InvalidFunctionAssociation.from_response(response, body)
      when "InvalidGeoRestrictionParameter"                                then raise InvalidGeoRestrictionParameter.from_response(response, body)
      when "InvalidHeadersForS3Origin"                                     then raise InvalidHeadersForS3Origin.from_response(response, body)
      when "InvalidLambdaFunctionAssociation"                              then raise InvalidLambdaFunctionAssociation.from_response(response, body)
      when "InvalidLocationCode"                                           then raise InvalidLocationCode.from_response(response, body)
      when "InvalidMinimumProtocolVersion"                                 then raise InvalidMinimumProtocolVersion.from_response(response, body)
      when "InvalidOrigin"                                                 then raise InvalidOrigin.from_response(response, body)
      when "InvalidOriginAccessControl"                                    then raise InvalidOriginAccessControl.from_response(response, body)
      when "InvalidOriginAccessIdentity"                                   then raise InvalidOriginAccessIdentity.from_response(response, body)
      when "InvalidOriginKeepaliveTimeout"                                 then raise InvalidOriginKeepaliveTimeout.from_response(response, body)
      when "InvalidOriginReadTimeout"                                      then raise InvalidOriginReadTimeout.from_response(response, body)
      when "InvalidProtocolSettings"                                       then raise InvalidProtocolSettings.from_response(response, body)
      when "InvalidQueryStringParameters"                                  then raise InvalidQueryStringParameters.from_response(response, body)
      when "InvalidRelativePath"                                           then raise InvalidRelativePath.from_response(response, body)
      when "InvalidRequiredProtocol"                                       then raise InvalidRequiredProtocol.from_response(response, body)
      when "InvalidResponseCode"                                           then raise InvalidResponseCode.from_response(response, body)
      when "InvalidTTLOrder"                                               then raise InvalidTTLOrder.from_response(response, body)
      when "InvalidViewerCertificate"                                      then raise InvalidViewerCertificate.from_response(response, body)
      when "InvalidWebACLId"                                               then raise InvalidWebACLId.from_response(response, body)
      when "MissingBody"                                                   then raise MissingBody.from_response(response, body)
      when "NoSuchCachePolicy"                                             then raise NoSuchCachePolicy.from_response(response, body)
      when "NoSuchContinuousDeploymentPolicy"                              then raise NoSuchContinuousDeploymentPolicy.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig"                              then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      when "NoSuchOrigin"                                                  then raise NoSuchOrigin.from_response(response, body)
      when "NoSuchOriginRequestPolicy"                                     then raise NoSuchOriginRequestPolicy.from_response(response, body)
      when "NoSuchRealtimeLogConfig"                                       then raise NoSuchRealtimeLogConfig.from_response(response, body)
      when "NoSuchResponseHeadersPolicy"                                   then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      when "RealtimeLogConfigOwnerMismatch"                                then raise RealtimeLogConfigOwnerMismatch.from_response(response, body)
      when "TooManyCacheBehaviors"                                         then raise TooManyCacheBehaviors.from_response(response, body)
      when "TooManyCertificates"                                           then raise TooManyCertificates.from_response(response, body)
      when "TooManyCookieNamesInWhiteList"                                 then raise TooManyCookieNamesInWhiteList.from_response(response, body)
      when "TooManyDistributionCNAMEs"                                     then raise TooManyDistributionCNAMEs.from_response(response, body)
      when "TooManyDistributions"                                          then raise TooManyDistributions.from_response(response, body)
      when "TooManyDistributionsAssociatedToCachePolicy"                   then raise TooManyDistributionsAssociatedToCachePolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToFieldLevelEncryptionConfig"    then raise TooManyDistributionsAssociatedToFieldLevelEncryptionConfig.from_response(response, body)
      when "TooManyDistributionsAssociatedToKeyGroup"                      then raise TooManyDistributionsAssociatedToKeyGroup.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginAccessControl"           then raise TooManyDistributionsAssociatedToOriginAccessControl.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginRequestPolicy"           then raise TooManyDistributionsAssociatedToOriginRequestPolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToResponseHeadersPolicy"         then raise TooManyDistributionsAssociatedToResponseHeadersPolicy.from_response(response, body)
      when "TooManyDistributionsWithFunctionAssociations"                  then raise TooManyDistributionsWithFunctionAssociations.from_response(response, body)
      when "TooManyDistributionsWithLambdaAssociations"                    then raise TooManyDistributionsWithLambdaAssociations.from_response(response, body)
      when "TooManyDistributionsWithSingleFunctionARN"                     then raise TooManyDistributionsWithSingleFunctionARN.from_response(response, body)
      when "TooManyFunctionAssociations"                                   then raise TooManyFunctionAssociations.from_response(response, body)
      when "TooManyHeadersInForwardedValues"                               then raise TooManyHeadersInForwardedValues.from_response(response, body)
      when "TooManyKeyGroupsAssociatedToDistribution"                      then raise TooManyKeyGroupsAssociatedToDistribution.from_response(response, body)
      when "TooManyLambdaFunctionAssociations"                             then raise TooManyLambdaFunctionAssociations.from_response(response, body)
      when "TooManyOriginCustomHeaders"                                    then raise TooManyOriginCustomHeaders.from_response(response, body)
      when "TooManyOriginGroupsPerDistribution"                            then raise TooManyOriginGroupsPerDistribution.from_response(response, body)
      when "TooManyOrigins"                                                then raise TooManyOrigins.from_response(response, body)
      when "TooManyQueryStringParameters"                                  then raise TooManyQueryStringParameters.from_response(response, body)
      when "TooManyTrustedSigners"                                         then raise TooManyTrustedSigners.from_response(response, body)
      when "TrustedKeyGroupDoesNotExist"                                   then raise TrustedKeyGroupDoesNotExist.from_response(response, body)
      when "TrustedSignerDoesNotExist"                                     then raise TrustedSignerDoesNotExist.from_response(response, body)
      else                                                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_distribution, ::AWS::CloudFront::CreateDistributionRequest, ::AWS::CloudFront::CreateDistributionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_distribution_request_parts(input : CreateDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.distribution_config.try(&.make_xml_body("DistributionConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a distribution tenant.
    def create_distribution_tenant(input : CreateDistributionTenantRequest) : CreateDistributionTenantResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution-tenant"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateDistributionTenant", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateDistributionTenantResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"        then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"  then raise CNAMEAlreadyExists.from_response(response, body)
      when "EntityAlreadyExists" then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded" then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"      then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"     then raise InvalidArgument.from_response(response, body)
      when "InvalidAssociation"  then raise InvalidAssociation.from_response(response, body)
      when "InvalidTagging"      then raise InvalidTagging.from_response(response, body)
      else                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_distribution_tenant, ::AWS::CloudFront::CreateDistributionTenantRequest, ::AWS::CloudFront::CreateDistributionTenantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_distribution_tenant_request_parts(input : CreateDistributionTenantRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution-tenant"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateDistributionTenant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Create a new distribution with tags. This API operation requires the
    # following IAM permissions:
    #
    # - [CreateDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_CreateDistribution.html)
    # - [TagResource](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_TagResource.html)
    def create_distribution_with_tags(input : CreateDistributionWithTagsRequest) : CreateDistributionWithTagsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution?WithTags"
      headers = input.make_headers
      body = input.distribution_config_with_tags.try(&.make_xml_body("DistributionConfigWithTags")) || ""
      response = exec("POST", path, "CreateDistributionWithTags", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateDistributionWithTagsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                                  then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"                                            then raise CNAMEAlreadyExists.from_response(response, body)
      when "ContinuousDeploymentPolicyInUse"                               then raise ContinuousDeploymentPolicyInUse.from_response(response, body)
      when "DistributionAlreadyExists"                                     then raise DistributionAlreadyExists.from_response(response, body)
      when "EntityNotFound"                                                then raise EntityNotFound.from_response(response, body)
      when "IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior" then raise IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior.from_response(response, body)
      when "IllegalOriginAccessConfiguration"                              then raise IllegalOriginAccessConfiguration.from_response(response, body)
      when "InconsistentQuantities"                                        then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                                               then raise InvalidArgument.from_response(response, body)
      when "InvalidDefaultRootObject"                                      then raise InvalidDefaultRootObject.from_response(response, body)
      when "InvalidDomainNameForOriginAccessControl"                       then raise InvalidDomainNameForOriginAccessControl.from_response(response, body)
      when "InvalidErrorCode"                                              then raise InvalidErrorCode.from_response(response, body)
      when "InvalidForwardCookies"                                         then raise InvalidForwardCookies.from_response(response, body)
      when "InvalidFunctionAssociation"                                    then raise InvalidFunctionAssociation.from_response(response, body)
      when "InvalidGeoRestrictionParameter"                                then raise InvalidGeoRestrictionParameter.from_response(response, body)
      when "InvalidHeadersForS3Origin"                                     then raise InvalidHeadersForS3Origin.from_response(response, body)
      when "InvalidLambdaFunctionAssociation"                              then raise InvalidLambdaFunctionAssociation.from_response(response, body)
      when "InvalidLocationCode"                                           then raise InvalidLocationCode.from_response(response, body)
      when "InvalidMinimumProtocolVersion"                                 then raise InvalidMinimumProtocolVersion.from_response(response, body)
      when "InvalidOrigin"                                                 then raise InvalidOrigin.from_response(response, body)
      when "InvalidOriginAccessControl"                                    then raise InvalidOriginAccessControl.from_response(response, body)
      when "InvalidOriginAccessIdentity"                                   then raise InvalidOriginAccessIdentity.from_response(response, body)
      when "InvalidOriginKeepaliveTimeout"                                 then raise InvalidOriginKeepaliveTimeout.from_response(response, body)
      when "InvalidOriginReadTimeout"                                      then raise InvalidOriginReadTimeout.from_response(response, body)
      when "InvalidProtocolSettings"                                       then raise InvalidProtocolSettings.from_response(response, body)
      when "InvalidQueryStringParameters"                                  then raise InvalidQueryStringParameters.from_response(response, body)
      when "InvalidRelativePath"                                           then raise InvalidRelativePath.from_response(response, body)
      when "InvalidRequiredProtocol"                                       then raise InvalidRequiredProtocol.from_response(response, body)
      when "InvalidResponseCode"                                           then raise InvalidResponseCode.from_response(response, body)
      when "InvalidTagging"                                                then raise InvalidTagging.from_response(response, body)
      when "InvalidTTLOrder"                                               then raise InvalidTTLOrder.from_response(response, body)
      when "InvalidViewerCertificate"                                      then raise InvalidViewerCertificate.from_response(response, body)
      when "InvalidWebACLId"                                               then raise InvalidWebACLId.from_response(response, body)
      when "MissingBody"                                                   then raise MissingBody.from_response(response, body)
      when "NoSuchCachePolicy"                                             then raise NoSuchCachePolicy.from_response(response, body)
      when "NoSuchContinuousDeploymentPolicy"                              then raise NoSuchContinuousDeploymentPolicy.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig"                              then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      when "NoSuchOrigin"                                                  then raise NoSuchOrigin.from_response(response, body)
      when "NoSuchOriginRequestPolicy"                                     then raise NoSuchOriginRequestPolicy.from_response(response, body)
      when "NoSuchRealtimeLogConfig"                                       then raise NoSuchRealtimeLogConfig.from_response(response, body)
      when "NoSuchResponseHeadersPolicy"                                   then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      when "RealtimeLogConfigOwnerMismatch"                                then raise RealtimeLogConfigOwnerMismatch.from_response(response, body)
      when "TooManyCacheBehaviors"                                         then raise TooManyCacheBehaviors.from_response(response, body)
      when "TooManyCertificates"                                           then raise TooManyCertificates.from_response(response, body)
      when "TooManyCookieNamesInWhiteList"                                 then raise TooManyCookieNamesInWhiteList.from_response(response, body)
      when "TooManyDistributionCNAMEs"                                     then raise TooManyDistributionCNAMEs.from_response(response, body)
      when "TooManyDistributions"                                          then raise TooManyDistributions.from_response(response, body)
      when "TooManyDistributionsAssociatedToCachePolicy"                   then raise TooManyDistributionsAssociatedToCachePolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToFieldLevelEncryptionConfig"    then raise TooManyDistributionsAssociatedToFieldLevelEncryptionConfig.from_response(response, body)
      when "TooManyDistributionsAssociatedToKeyGroup"                      then raise TooManyDistributionsAssociatedToKeyGroup.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginAccessControl"           then raise TooManyDistributionsAssociatedToOriginAccessControl.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginRequestPolicy"           then raise TooManyDistributionsAssociatedToOriginRequestPolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToResponseHeadersPolicy"         then raise TooManyDistributionsAssociatedToResponseHeadersPolicy.from_response(response, body)
      when "TooManyDistributionsWithFunctionAssociations"                  then raise TooManyDistributionsWithFunctionAssociations.from_response(response, body)
      when "TooManyDistributionsWithLambdaAssociations"                    then raise TooManyDistributionsWithLambdaAssociations.from_response(response, body)
      when "TooManyDistributionsWithSingleFunctionARN"                     then raise TooManyDistributionsWithSingleFunctionARN.from_response(response, body)
      when "TooManyFunctionAssociations"                                   then raise TooManyFunctionAssociations.from_response(response, body)
      when "TooManyHeadersInForwardedValues"                               then raise TooManyHeadersInForwardedValues.from_response(response, body)
      when "TooManyKeyGroupsAssociatedToDistribution"                      then raise TooManyKeyGroupsAssociatedToDistribution.from_response(response, body)
      when "TooManyLambdaFunctionAssociations"                             then raise TooManyLambdaFunctionAssociations.from_response(response, body)
      when "TooManyOriginCustomHeaders"                                    then raise TooManyOriginCustomHeaders.from_response(response, body)
      when "TooManyOriginGroupsPerDistribution"                            then raise TooManyOriginGroupsPerDistribution.from_response(response, body)
      when "TooManyOrigins"                                                then raise TooManyOrigins.from_response(response, body)
      when "TooManyQueryStringParameters"                                  then raise TooManyQueryStringParameters.from_response(response, body)
      when "TooManyTrustedSigners"                                         then raise TooManyTrustedSigners.from_response(response, body)
      when "TrustedKeyGroupDoesNotExist"                                   then raise TrustedKeyGroupDoesNotExist.from_response(response, body)
      when "TrustedSignerDoesNotExist"                                     then raise TrustedSignerDoesNotExist.from_response(response, body)
      else                                                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_distribution_with_tags, ::AWS::CloudFront::CreateDistributionWithTagsRequest, ::AWS::CloudFront::CreateDistributionWithTagsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_distribution_with_tags_request_parts(input : CreateDistributionWithTagsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution?WithTags"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateDistributionWithTags",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.distribution_config_with_tags.try(&.make_xml_body("DistributionConfigWithTags")) || "",
        content_type: "application/xml",
      )
    end

    # Create a new field-level encryption configuration.
    def create_field_level_encryption_config(input : CreateFieldLevelEncryptionConfigRequest) : CreateFieldLevelEncryptionConfigResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/field-level-encryption"
      headers = input.make_headers
      body = input.field_level_encryption_config.try(&.make_xml_body("FieldLevelEncryptionConfig")) || ""
      response = exec("POST", path, "CreateFieldLevelEncryptionConfig", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateFieldLevelEncryptionConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "FieldLevelEncryptionConfigAlreadyExists"        then raise FieldLevelEncryptionConfigAlreadyExists.from_response(response, body)
      when "InconsistentQuantities"                         then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                                then raise InvalidArgument.from_response(response, body)
      when "NoSuchFieldLevelEncryptionProfile"              then raise NoSuchFieldLevelEncryptionProfile.from_response(response, body)
      when "QueryArgProfileEmpty"                           then raise QueryArgProfileEmpty.from_response(response, body)
      when "TooManyFieldLevelEncryptionConfigs"             then raise TooManyFieldLevelEncryptionConfigs.from_response(response, body)
      when "TooManyFieldLevelEncryptionContentTypeProfiles" then raise TooManyFieldLevelEncryptionContentTypeProfiles.from_response(response, body)
      when "TooManyFieldLevelEncryptionQueryArgProfiles"    then raise TooManyFieldLevelEncryptionQueryArgProfiles.from_response(response, body)
      else                                                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_field_level_encryption_config, ::AWS::CloudFront::CreateFieldLevelEncryptionConfigRequest, ::AWS::CloudFront::CreateFieldLevelEncryptionConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_field_level_encryption_config_request_parts(input : CreateFieldLevelEncryptionConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/field-level-encryption"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateFieldLevelEncryptionConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.field_level_encryption_config.try(&.make_xml_body("FieldLevelEncryptionConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Create a field-level encryption profile.
    def create_field_level_encryption_profile(input : CreateFieldLevelEncryptionProfileRequest) : CreateFieldLevelEncryptionProfileResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/field-level-encryption-profile"
      headers = input.make_headers
      body = input.field_level_encryption_profile_config.try(&.make_xml_body("FieldLevelEncryptionProfileConfig")) || ""
      response = exec("POST", path, "CreateFieldLevelEncryptionProfile", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateFieldLevelEncryptionProfileResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "FieldLevelEncryptionProfileAlreadyExists"      then raise FieldLevelEncryptionProfileAlreadyExists.from_response(response, body)
      when "FieldLevelEncryptionProfileSizeExceeded"       then raise FieldLevelEncryptionProfileSizeExceeded.from_response(response, body)
      when "InconsistentQuantities"                        then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                               then raise InvalidArgument.from_response(response, body)
      when "NoSuchPublicKey"                               then raise NoSuchPublicKey.from_response(response, body)
      when "TooManyFieldLevelEncryptionEncryptionEntities" then raise TooManyFieldLevelEncryptionEncryptionEntities.from_response(response, body)
      when "TooManyFieldLevelEncryptionFieldPatterns"      then raise TooManyFieldLevelEncryptionFieldPatterns.from_response(response, body)
      when "TooManyFieldLevelEncryptionProfiles"           then raise TooManyFieldLevelEncryptionProfiles.from_response(response, body)
      else                                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_field_level_encryption_profile, ::AWS::CloudFront::CreateFieldLevelEncryptionProfileRequest, ::AWS::CloudFront::CreateFieldLevelEncryptionProfileResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_field_level_encryption_profile_request_parts(input : CreateFieldLevelEncryptionProfileRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/field-level-encryption-profile"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateFieldLevelEncryptionProfile",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.field_level_encryption_profile_config.try(&.make_xml_body("FieldLevelEncryptionProfileConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a CloudFront function.
    #
    # To create a function, you provide the function code and some
    # configuration information about the function. The response contains an
    # Amazon Resource Name (ARN) that uniquely identifies the function.
    #
    # When you create a function, it's in the `DEVELOPMENT` stage. In this
    # stage, you can test the function with `TestFunction`, and update it
    # with `UpdateFunction`.
    #
    # When you're ready to use your function with a CloudFront distribution,
    # use `PublishFunction` to copy the function from the `DEVELOPMENT`
    # stage to `LIVE`. When it's live, you can attach the function to a
    # distribution's cache behavior, using the function's ARN.
    def create_function(input : CreateFunctionRequest) : CreateFunctionResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/function"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateFunction", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "FunctionAlreadyExists"     then raise FunctionAlreadyExists.from_response(response, body)
      when "FunctionSizeLimitExceeded" then raise FunctionSizeLimitExceeded.from_response(response, body)
      when "InvalidArgument"           then raise InvalidArgument.from_response(response, body)
      when "TooManyFunctions"          then raise TooManyFunctions.from_response(response, body)
      when "UnsupportedOperation"      then raise UnsupportedOperation.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_function, ::AWS::CloudFront::CreateFunctionRequest, ::AWS::CloudFront::CreateFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_function_request_parts(input : CreateFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/function"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Create a new invalidation. For more information, see [Invalidating
    # files](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/Invalidation.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_invalidation(input : CreateInvalidationRequest) : CreateInvalidationResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "CreateInvalidationRequest", "distribution_id"))), "/invalidation"}.join("")
      headers = input.make_headers
      body = input.invalidation_batch.try(&.make_xml_body("InvalidationBatch")) || ""
      response = exec("POST", path, "CreateInvalidation", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateInvalidationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                   then raise AccessDenied.from_response(response, body)
      when "BatchTooLarge"                  then raise BatchTooLarge.from_response(response, body)
      when "InconsistentQuantities"         then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                then raise InvalidArgument.from_response(response, body)
      when "MissingBody"                    then raise MissingBody.from_response(response, body)
      when "NoSuchDistribution"             then raise NoSuchDistribution.from_response(response, body)
      when "TooManyInvalidationsInProgress" then raise TooManyInvalidationsInProgress.from_response(response, body)
      else                                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_invalidation, ::AWS::CloudFront::CreateInvalidationRequest, ::AWS::CloudFront::CreateInvalidationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_invalidation_request_parts(input : CreateInvalidationRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "CreateInvalidationRequest", "distribution_id"))), "/invalidation"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateInvalidation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.invalidation_batch.try(&.make_xml_body("InvalidationBatch")) || "",
        content_type: "application/xml",
      )
    end

    # Creates an invalidation for a distribution tenant. For more
    # information, see [Invalidating
    # files](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/Invalidation.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_invalidation_for_distribution_tenant(input : CreateInvalidationForDistributionTenantRequest) : CreateInvalidationForDistributionTenantResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "CreateInvalidationForDistributionTenantRequest", "id"))), "/invalidation"}.join("")
      headers = input.make_headers
      body = input.invalidation_batch.try(&.make_xml_body("InvalidationBatch")) || ""
      response = exec("POST", path, "CreateInvalidationForDistributionTenant", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateInvalidationForDistributionTenantResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                   then raise AccessDenied.from_response(response, body)
      when "BatchTooLarge"                  then raise BatchTooLarge.from_response(response, body)
      when "EntityNotFound"                 then raise EntityNotFound.from_response(response, body)
      when "InconsistentQuantities"         then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                then raise InvalidArgument.from_response(response, body)
      when "MissingBody"                    then raise MissingBody.from_response(response, body)
      when "TooManyInvalidationsInProgress" then raise TooManyInvalidationsInProgress.from_response(response, body)
      else                                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_invalidation_for_distribution_tenant, ::AWS::CloudFront::CreateInvalidationForDistributionTenantRequest, ::AWS::CloudFront::CreateInvalidationForDistributionTenantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_invalidation_for_distribution_tenant_request_parts(input : CreateInvalidationForDistributionTenantRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "CreateInvalidationForDistributionTenantRequest", "id"))), "/invalidation"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateInvalidationForDistributionTenant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.invalidation_batch.try(&.make_xml_body("InvalidationBatch")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a key group that you can use with [CloudFront signed URLs and
    # signed
    # cookies](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/PrivateContent.html).
    #
    # To create a key group, you must specify at least one public key for
    # the key group. After you create a key group, you can reference it from
    # one or more cache behaviors. When you reference a key group in a cache
    # behavior, CloudFront requires signed URLs or signed cookies for all
    # requests that match the cache behavior. The URLs or cookies must be
    # signed with a private key whose corresponding public key is in the key
    # group. The signed URL or cookie contains information about which
    # public key CloudFront should use to verify the signature. For more
    # information, see [Serving private
    # content](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/PrivateContent.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_key_group(input : CreateKeyGroupRequest) : CreateKeyGroupResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/key-group"
      headers = input.make_headers
      body = input.key_group_config.try(&.make_xml_body("KeyGroupConfig")) || ""
      response = exec("POST", path, "CreateKeyGroup", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateKeyGroupResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"             then raise InvalidArgument.from_response(response, body)
      when "KeyGroupAlreadyExists"       then raise KeyGroupAlreadyExists.from_response(response, body)
      when "TooManyKeyGroups"            then raise TooManyKeyGroups.from_response(response, body)
      when "TooManyPublicKeysInKeyGroup" then raise TooManyPublicKeysInKeyGroup.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_key_group, ::AWS::CloudFront::CreateKeyGroupRequest, ::AWS::CloudFront::CreateKeyGroupResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_key_group_request_parts(input : CreateKeyGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/key-group"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateKeyGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.key_group_config.try(&.make_xml_body("KeyGroupConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Specifies the key value store resource to add to your account. In your
    # account, the key value store names must be unique. You can also import
    # key value store data in JSON format from an S3 bucket by providing a
    # valid `ImportSource` that you own.
    def create_key_value_store(input : CreateKeyValueStoreRequest) : CreateKeyValueStoreResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/key-value-store"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateKeyValueStore", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateKeyValueStoreResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"            then raise AccessDenied.from_response(response, body)
      when "EntityAlreadyExists"     then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"     then raise EntityLimitExceeded.from_response(response, body)
      when "EntitySizeLimitExceeded" then raise EntitySizeLimitExceeded.from_response(response, body)
      when "InvalidArgument"         then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation"    then raise UnsupportedOperation.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_key_value_store, ::AWS::CloudFront::CreateKeyValueStoreRequest, ::AWS::CloudFront::CreateKeyValueStoreResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_key_value_store_request_parts(input : CreateKeyValueStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/key-value-store"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateKeyValueStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Enables or disables additional Amazon CloudWatch metrics for the
    # specified CloudFront distribution. The additional metrics incur an
    # additional cost.
    #
    # For more information, see [Viewing additional CloudFront distribution
    # metrics](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/viewing-cloudfront-metrics.html#monitoring-console.distributions-additional)
    # in the *Amazon CloudFront Developer Guide*.
    def create_monitoring_subscription(input : CreateMonitoringSubscriptionRequest) : CreateMonitoringSubscriptionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "CreateMonitoringSubscriptionRequest", "distribution_id"))), "/monitoring-subscription"}.join("")
      headers = input.make_headers
      body = input.monitoring_subscription.try(&.make_xml_body("MonitoringSubscription")) || ""
      response = exec("POST", path, "CreateMonitoringSubscription", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateMonitoringSubscriptionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                        then raise AccessDenied.from_response(response, body)
      when "MonitoringSubscriptionAlreadyExists" then raise MonitoringSubscriptionAlreadyExists.from_response(response, body)
      when "NoSuchDistribution"                  then raise NoSuchDistribution.from_response(response, body)
      when "UnsupportedOperation"                then raise UnsupportedOperation.from_response(response, body)
      else                                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_monitoring_subscription, ::AWS::CloudFront::CreateMonitoringSubscriptionRequest, ::AWS::CloudFront::CreateMonitoringSubscriptionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_monitoring_subscription_request_parts(input : CreateMonitoringSubscriptionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "CreateMonitoringSubscriptionRequest", "distribution_id"))), "/monitoring-subscription"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateMonitoringSubscription",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.monitoring_subscription.try(&.make_xml_body("MonitoringSubscription")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a new origin access control in CloudFront. After you create an
    # origin access control, you can add it to an origin in a CloudFront
    # distribution so that CloudFront sends authenticated (signed) requests
    # to the origin.
    #
    # This makes it possible to block public access to the origin, allowing
    # viewers (users) to access the origin's content only through
    # CloudFront.
    #
    # For more information about using a CloudFront origin access control,
    # see [Restricting access to an Amazon Web Services
    # origin](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/private-content-restricting-access-to-origin.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_origin_access_control(input : CreateOriginAccessControlRequest) : CreateOriginAccessControlResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-access-control"
      headers = input.make_headers
      body = input.origin_access_control_config.try(&.make_xml_body("OriginAccessControlConfig")) || ""
      response = exec("POST", path, "CreateOriginAccessControl", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateOriginAccessControlResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"                  then raise InvalidArgument.from_response(response, body)
      when "OriginAccessControlAlreadyExists" then raise OriginAccessControlAlreadyExists.from_response(response, body)
      when "TooManyOriginAccessControls"      then raise TooManyOriginAccessControls.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_origin_access_control, ::AWS::CloudFront::CreateOriginAccessControlRequest, ::AWS::CloudFront::CreateOriginAccessControlResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_origin_access_control_request_parts(input : CreateOriginAccessControlRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-access-control"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateOriginAccessControl",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.origin_access_control_config.try(&.make_xml_body("OriginAccessControlConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Creates an origin request policy.
    #
    # After you create an origin request policy, you can attach it to one or
    # more cache behaviors. When it's attached to a cache behavior, the
    # origin request policy determines the values that CloudFront includes
    # in requests that it sends to the origin. Each request that CloudFront
    # sends to the origin includes the following:
    #
    # - The request body and the URL path (without the domain name) from the
    #   viewer request.
    # - The headers that CloudFront automatically includes in every origin
    #   request, including `Host`, `User-Agent`, and `X-Amz-Cf-Id`.
    # - All HTTP headers, cookies, and URL query strings that are specified
    #   in the cache policy or the origin request policy. These can include
    #   items from the viewer request and, in the case of headers,
    #   additional ones that are added by CloudFront.
    #
    # CloudFront sends a request when it can't find a valid object in its
    # cache that matches the request. If you want to send values to the
    # origin and also include them in the cache key, use `CachePolicy`.
    #
    # For more information about origin request policies, see [Controlling
    # origin
    # requests](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/controlling-origin-requests.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_origin_request_policy(input : CreateOriginRequestPolicyRequest) : CreateOriginRequestPolicyResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-request-policy"
      headers = input.make_headers
      body = input.origin_request_policy_config.try(&.make_xml_body("OriginRequestPolicyConfig")) || ""
      response = exec("POST", path, "CreateOriginRequestPolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateOriginRequestPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                             then raise AccessDenied.from_response(response, body)
      when "InconsistentQuantities"                   then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                          then raise InvalidArgument.from_response(response, body)
      when "OriginRequestPolicyAlreadyExists"         then raise OriginRequestPolicyAlreadyExists.from_response(response, body)
      when "TooManyCookiesInOriginRequestPolicy"      then raise TooManyCookiesInOriginRequestPolicy.from_response(response, body)
      when "TooManyHeadersInOriginRequestPolicy"      then raise TooManyHeadersInOriginRequestPolicy.from_response(response, body)
      when "TooManyOriginRequestPolicies"             then raise TooManyOriginRequestPolicies.from_response(response, body)
      when "TooManyQueryStringsInOriginRequestPolicy" then raise TooManyQueryStringsInOriginRequestPolicy.from_response(response, body)
      else                                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_origin_request_policy, ::AWS::CloudFront::CreateOriginRequestPolicyRequest, ::AWS::CloudFront::CreateOriginRequestPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_origin_request_policy_request_parts(input : CreateOriginRequestPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-request-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateOriginRequestPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.origin_request_policy_config.try(&.make_xml_body("OriginRequestPolicyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Uploads a public key to CloudFront that you can use with [signed URLs
    # and signed
    # cookies](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/PrivateContent.html),
    # or with [field-level
    # encryption](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/field-level-encryption.html).
    def create_public_key(input : CreatePublicKeyRequest) : CreatePublicKeyResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/public-key"
      headers = input.make_headers
      body = input.public_key_config.try(&.make_xml_body("PublicKeyConfig")) || ""
      response = exec("POST", path, "CreatePublicKey", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreatePublicKeyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"        then raise InvalidArgument.from_response(response, body)
      when "PublicKeyAlreadyExists" then raise PublicKeyAlreadyExists.from_response(response, body)
      when "TooManyPublicKeys"      then raise TooManyPublicKeys.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_public_key, ::AWS::CloudFront::CreatePublicKeyRequest, ::AWS::CloudFront::CreatePublicKeyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_public_key_request_parts(input : CreatePublicKeyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/public-key"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreatePublicKey",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.public_key_config.try(&.make_xml_body("PublicKeyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a real-time log configuration.
    #
    # After you create a real-time log configuration, you can attach it to
    # one or more cache behaviors to send real-time log data to the
    # specified Amazon Kinesis data stream.
    #
    # For more information about real-time log configurations, see
    # [Real-time
    # logs](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/real-time-logs.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_realtime_log_config(input : CreateRealtimeLogConfigRequest) : CreateRealtimeLogConfigResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/realtime-log-config"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateRealtimeLogConfig", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateRealtimeLogConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                   then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"                then raise InvalidArgument.from_response(response, body)
      when "RealtimeLogConfigAlreadyExists" then raise RealtimeLogConfigAlreadyExists.from_response(response, body)
      when "TooManyRealtimeLogConfigs"      then raise TooManyRealtimeLogConfigs.from_response(response, body)
      else                                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_realtime_log_config, ::AWS::CloudFront::CreateRealtimeLogConfigRequest, ::AWS::CloudFront::CreateRealtimeLogConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_realtime_log_config_request_parts(input : CreateRealtimeLogConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/realtime-log-config"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateRealtimeLogConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a response headers policy.
    #
    # A response headers policy contains information about a set of HTTP
    # headers. To create a response headers policy, you provide some
    # metadata about the policy and a set of configurations that specify the
    # headers.
    #
    # After you create a response headers policy, you can use its ID to
    # attach it to one or more cache behaviors in a CloudFront distribution.
    # When it's attached to a cache behavior, the response headers policy
    # affects the HTTP headers that CloudFront includes in HTTP responses to
    # requests that match the cache behavior. CloudFront adds or removes
    # response headers according to the configuration of the response
    # headers policy.
    #
    # For more information, see [Adding or removing HTTP headers in
    # CloudFront
    # responses](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/modifying-response-headers.html)
    # in the *Amazon CloudFront Developer Guide*.
    def create_response_headers_policy(input : CreateResponseHeadersPolicyRequest) : CreateResponseHeadersPolicyResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/response-headers-policy"
      headers = input.make_headers
      body = input.response_headers_policy_config.try(&.make_xml_body("ResponseHeadersPolicyConfig")) || ""
      response = exec("POST", path, "CreateResponseHeadersPolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateResponseHeadersPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                then raise AccessDenied.from_response(response, body)
      when "InconsistentQuantities"                      then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                             then raise InvalidArgument.from_response(response, body)
      when "ResponseHeadersPolicyAlreadyExists"          then raise ResponseHeadersPolicyAlreadyExists.from_response(response, body)
      when "TooLongCSPInResponseHeadersPolicy"           then raise TooLongCSPInResponseHeadersPolicy.from_response(response, body)
      when "TooManyCustomHeadersInResponseHeadersPolicy" then raise TooManyCustomHeadersInResponseHeadersPolicy.from_response(response, body)
      when "TooManyRemoveHeadersInResponseHeadersPolicy" then raise TooManyRemoveHeadersInResponseHeadersPolicy.from_response(response, body)
      when "TooManyResponseHeadersPolicies"              then raise TooManyResponseHeadersPolicies.from_response(response, body)
      else                                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_response_headers_policy, ::AWS::CloudFront::CreateResponseHeadersPolicyRequest, ::AWS::CloudFront::CreateResponseHeadersPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_response_headers_policy_request_parts(input : CreateResponseHeadersPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/response-headers-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateResponseHeadersPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.response_headers_policy_config.try(&.make_xml_body("ResponseHeadersPolicyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # This API is deprecated. Amazon CloudFront is deprecating real-time
    # messaging protocol (RTMP) distributions on December 31, 2020. For more
    # information, [read the
    # announcement](http://forums.aws.amazon.com/ann.jspa?annID=7356) on the
    # Amazon CloudFront discussion forum.
    def create_streaming_distribution(input : CreateStreamingDistributionRequest) : CreateStreamingDistributionResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/streaming-distribution"
      headers = input.make_headers
      body = input.streaming_distribution_config.try(&.make_xml_body("StreamingDistributionConfig")) || ""
      response = exec("POST", path, "CreateStreamingDistribution", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateStreamingDistributionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                       then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"                 then raise CNAMEAlreadyExists.from_response(response, body)
      when "InconsistentQuantities"             then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                    then raise InvalidArgument.from_response(response, body)
      when "InvalidOrigin"                      then raise InvalidOrigin.from_response(response, body)
      when "InvalidOriginAccessControl"         then raise InvalidOriginAccessControl.from_response(response, body)
      when "InvalidOriginAccessIdentity"        then raise InvalidOriginAccessIdentity.from_response(response, body)
      when "MissingBody"                        then raise MissingBody.from_response(response, body)
      when "StreamingDistributionAlreadyExists" then raise StreamingDistributionAlreadyExists.from_response(response, body)
      when "TooManyStreamingDistributionCNAMEs" then raise TooManyStreamingDistributionCNAMEs.from_response(response, body)
      when "TooManyStreamingDistributions"      then raise TooManyStreamingDistributions.from_response(response, body)
      when "TooManyTrustedSigners"              then raise TooManyTrustedSigners.from_response(response, body)
      when "TrustedSignerDoesNotExist"          then raise TrustedSignerDoesNotExist.from_response(response, body)
      else                                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_streaming_distribution, ::AWS::CloudFront::CreateStreamingDistributionRequest, ::AWS::CloudFront::CreateStreamingDistributionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_streaming_distribution_request_parts(input : CreateStreamingDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/streaming-distribution"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateStreamingDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.streaming_distribution_config.try(&.make_xml_body("StreamingDistributionConfig")) || "",
        content_type: "application/xml",
      )
    end

    # This API is deprecated. Amazon CloudFront is deprecating real-time
    # messaging protocol (RTMP) distributions on December 31, 2020. For more
    # information, [read the
    # announcement](http://forums.aws.amazon.com/ann.jspa?annID=7356) on the
    # Amazon CloudFront discussion forum.
    def create_streaming_distribution_with_tags(input : CreateStreamingDistributionWithTagsRequest) : CreateStreamingDistributionWithTagsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/streaming-distribution?WithTags"
      headers = input.make_headers
      body = input.streaming_distribution_config_with_tags.try(&.make_xml_body("StreamingDistributionConfigWithTags")) || ""
      response = exec("POST", path, "CreateStreamingDistributionWithTags", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateStreamingDistributionWithTagsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                       then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"                 then raise CNAMEAlreadyExists.from_response(response, body)
      when "InconsistentQuantities"             then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                    then raise InvalidArgument.from_response(response, body)
      when "InvalidOrigin"                      then raise InvalidOrigin.from_response(response, body)
      when "InvalidOriginAccessControl"         then raise InvalidOriginAccessControl.from_response(response, body)
      when "InvalidOriginAccessIdentity"        then raise InvalidOriginAccessIdentity.from_response(response, body)
      when "InvalidTagging"                     then raise InvalidTagging.from_response(response, body)
      when "MissingBody"                        then raise MissingBody.from_response(response, body)
      when "StreamingDistributionAlreadyExists" then raise StreamingDistributionAlreadyExists.from_response(response, body)
      when "TooManyStreamingDistributionCNAMEs" then raise TooManyStreamingDistributionCNAMEs.from_response(response, body)
      when "TooManyStreamingDistributions"      then raise TooManyStreamingDistributions.from_response(response, body)
      when "TooManyTrustedSigners"              then raise TooManyTrustedSigners.from_response(response, body)
      when "TrustedSignerDoesNotExist"          then raise TrustedSignerDoesNotExist.from_response(response, body)
      else                                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_streaming_distribution_with_tags, ::AWS::CloudFront::CreateStreamingDistributionWithTagsRequest, ::AWS::CloudFront::CreateStreamingDistributionWithTagsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_streaming_distribution_with_tags_request_parts(input : CreateStreamingDistributionWithTagsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/streaming-distribution?WithTags"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateStreamingDistributionWithTags",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.streaming_distribution_config_with_tags.try(&.make_xml_body("StreamingDistributionConfigWithTags")) || "",
        content_type: "application/xml",
      )
    end

    # Creates a trust store.
    def create_trust_store(input : CreateTrustStoreRequest) : CreateTrustStoreResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/trust-store"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateTrustStore", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateTrustStoreResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"        then raise AccessDenied.from_response(response, body)
      when "EntityAlreadyExists" then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded" then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"      then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"     then raise InvalidArgument.from_response(response, body)
      when "InvalidTagging"      then raise InvalidTagging.from_response(response, body)
      else                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_trust_store, ::AWS::CloudFront::CreateTrustStoreRequest, ::AWS::CloudFront::CreateTrustStoreResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_trust_store_request_parts(input : CreateTrustStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/trust-store"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateTrustStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Create an Amazon CloudFront VPC origin.
    def create_vpc_origin(input : CreateVpcOriginRequest) : CreateVpcOriginResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/vpc-origin"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateVpcOrigin", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return CreateVpcOriginResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"           then raise AccessDenied.from_response(response, body)
      when "EntityAlreadyExists"    then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"    then raise EntityLimitExceeded.from_response(response, body)
      when "InconsistentQuantities" then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"        then raise InvalidArgument.from_response(response, body)
      when "InvalidTagging"         then raise InvalidTagging.from_response(response, body)
      when "UnsupportedOperation"   then raise UnsupportedOperation.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_vpc_origin, ::AWS::CloudFront::CreateVpcOriginRequest, ::AWS::CloudFront::CreateVpcOriginResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_vpc_origin_request_parts(input : CreateVpcOriginRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/vpc-origin"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateVpcOrigin",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Deletes an Anycast static IP list.
    def delete_anycast_ip_list(input : DeleteAnycastIpListRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/anycast-ip-list/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteAnycastIpListRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAnycastIpList", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "CannotDeleteEntityWhileInUse" then raise CannotDeleteEntityWhileInUse.from_response(response, body)
      when "EntityNotFound"               then raise EntityNotFound.from_response(response, body)
      when "IllegalDelete"                then raise IllegalDelete.from_response(response, body)
      when "InvalidArgument"              then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"        then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"           then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"         then raise UnsupportedOperation.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_anycast_ip_list, ::AWS::CloudFront::DeleteAnycastIpListRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_anycast_ip_list_request_parts(input : DeleteAnycastIpListRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/anycast-ip-list/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteAnycastIpListRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAnycastIpList",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a cache policy.
    #
    # You cannot delete a cache policy if it's attached to a cache behavior.
    # First update your distributions to remove the cache policy from all
    # cache behaviors, then delete the cache policy.
    #
    # To delete a cache policy, you must provide the policy's identifier and
    # version. To get these values, you can use `ListCachePolicies` or
    # `GetCachePolicy`.
    def delete_cache_policy(input : DeleteCachePolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/cache-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteCachePolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteCachePolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "CachePolicyInUse"      then raise CachePolicyInUse.from_response(response, body)
      when "IllegalDelete"         then raise IllegalDelete.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchCachePolicy"     then raise NoSuchCachePolicy.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_cache_policy, ::AWS::CloudFront::DeleteCachePolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_cache_policy_request_parts(input : DeleteCachePolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/cache-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteCachePolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteCachePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Delete an origin access identity.
    def delete_cloud_front_origin_access_identity(input : DeleteCloudFrontOriginAccessIdentityRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-identity/cloudfront/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteCloudFrontOriginAccessIdentityRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteCloudFrontOriginAccessIdentity", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                         then raise AccessDenied.from_response(response, body)
      when "CloudFrontOriginAccessIdentityInUse"  then raise CloudFrontOriginAccessIdentityInUse.from_response(response, body)
      when "InvalidIfMatchVersion"                then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchCloudFrontOriginAccessIdentity" then raise NoSuchCloudFrontOriginAccessIdentity.from_response(response, body)
      when "PreconditionFailed"                   then raise PreconditionFailed.from_response(response, body)
      else                                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_cloud_front_origin_access_identity, ::AWS::CloudFront::DeleteCloudFrontOriginAccessIdentityRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_cloud_front_origin_access_identity_request_parts(input : DeleteCloudFrontOriginAccessIdentityRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-identity/cloudfront/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteCloudFrontOriginAccessIdentityRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteCloudFrontOriginAccessIdentity",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a connection function.
    def delete_connection_function(input : DeleteConnectionFunctionRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteConnectionFunctionRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteConnectionFunction", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "CannotDeleteEntityWhileInUse" then raise CannotDeleteEntityWhileInUse.from_response(response, body)
      when "EntityNotFound"               then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"              then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"        then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"           then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"         then raise UnsupportedOperation.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_connection_function, ::AWS::CloudFront::DeleteConnectionFunctionRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_connection_function_request_parts(input : DeleteConnectionFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteConnectionFunctionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteConnectionFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a connection group.
    def delete_connection_group(input : DeleteConnectionGroupRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteConnectionGroupRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteConnectionGroup", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "CannotDeleteEntityWhileInUse" then raise CannotDeleteEntityWhileInUse.from_response(response, body)
      when "EntityNotFound"               then raise EntityNotFound.from_response(response, body)
      when "InvalidIfMatchVersion"        then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"           then raise PreconditionFailed.from_response(response, body)
      when "ResourceNotDisabled"          then raise ResourceNotDisabled.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_connection_group, ::AWS::CloudFront::DeleteConnectionGroupRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_connection_group_request_parts(input : DeleteConnectionGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteConnectionGroupRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteConnectionGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a continuous deployment policy.
    #
    # You cannot delete a continuous deployment policy that's attached to a
    # primary distribution. First update your distribution to remove the
    # continuous deployment policy, then you can delete the policy.
    def delete_continuous_deployment_policy(input : DeleteContinuousDeploymentPolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/continuous-deployment-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteContinuousDeploymentPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteContinuousDeploymentPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "ContinuousDeploymentPolicyInUse"  then raise ContinuousDeploymentPolicyInUse.from_response(response, body)
      when "InvalidArgument"                  then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"            then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchContinuousDeploymentPolicy" then raise NoSuchContinuousDeploymentPolicy.from_response(response, body)
      when "PreconditionFailed"               then raise PreconditionFailed.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_continuous_deployment_policy, ::AWS::CloudFront::DeleteContinuousDeploymentPolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_continuous_deployment_policy_request_parts(input : DeleteContinuousDeploymentPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/continuous-deployment-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteContinuousDeploymentPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteContinuousDeploymentPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Delete a distribution.
    #
    # **Important:**
    #
    # Before you can delete a distribution, you must disable it, which
    # requires permission to update the distribution. Once deleted, a
    # distribution cannot be recovered.
    def delete_distribution(input : DeleteDistributionRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteDistributionRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteDistribution", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"            then raise AccessDenied.from_response(response, body)
      when "DistributionNotDisabled" then raise DistributionNotDisabled.from_response(response, body)
      when "InvalidIfMatchVersion"   then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchDistribution"      then raise NoSuchDistribution.from_response(response, body)
      when "PreconditionFailed"      then raise PreconditionFailed.from_response(response, body)
      when "ResourceInUse"           then raise ResourceInUse.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_distribution, ::AWS::CloudFront::DeleteDistributionRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_distribution_request_parts(input : DeleteDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteDistributionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a distribution tenant. If you use this API operation to delete
    # a distribution tenant that is currently enabled, the request will
    # fail.
    #
    # To delete a distribution tenant, you must first disable the
    # distribution tenant by using the `UpdateDistributionTenant` API
    # operation.
    def delete_distribution_tenant(input : DeleteDistributionTenantRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteDistributionTenantRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteDistributionTenant", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "ResourceNotDisabled"   then raise ResourceNotDisabled.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_distribution_tenant, ::AWS::CloudFront::DeleteDistributionTenantRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_distribution_tenant_request_parts(input : DeleteDistributionTenantRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteDistributionTenantRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteDistributionTenant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Remove a field-level encryption configuration.
    def delete_field_level_encryption_config(input : DeleteFieldLevelEncryptionConfigRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteFieldLevelEncryptionConfigRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteFieldLevelEncryptionConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "FieldLevelEncryptionConfigInUse"  then raise FieldLevelEncryptionConfigInUse.from_response(response, body)
      when "InvalidIfMatchVersion"            then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig" then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      when "PreconditionFailed"               then raise PreconditionFailed.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_field_level_encryption_config, ::AWS::CloudFront::DeleteFieldLevelEncryptionConfigRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_field_level_encryption_config_request_parts(input : DeleteFieldLevelEncryptionConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteFieldLevelEncryptionConfigRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteFieldLevelEncryptionConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Remove a field-level encryption profile.
    def delete_field_level_encryption_profile(input : DeleteFieldLevelEncryptionProfileRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption-profile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteFieldLevelEncryptionProfileRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteFieldLevelEncryptionProfile", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                      then raise AccessDenied.from_response(response, body)
      when "FieldLevelEncryptionProfileInUse"  then raise FieldLevelEncryptionProfileInUse.from_response(response, body)
      when "InvalidIfMatchVersion"             then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchFieldLevelEncryptionProfile" then raise NoSuchFieldLevelEncryptionProfile.from_response(response, body)
      when "PreconditionFailed"                then raise PreconditionFailed.from_response(response, body)
      else                                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_field_level_encryption_profile, ::AWS::CloudFront::DeleteFieldLevelEncryptionProfileRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_field_level_encryption_profile_request_parts(input : DeleteFieldLevelEncryptionProfileRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption-profile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteFieldLevelEncryptionProfileRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteFieldLevelEncryptionProfile",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a CloudFront function.
    #
    # You cannot delete a function if it's associated with a cache behavior.
    # First, update your distributions to remove the function association
    # from all cache behaviors, then delete the function.
    #
    # To delete a function, you must provide the function's name and version
    # (`ETag` value). To get these values, you can use `ListFunctions` and
    # `DescribeFunction`.
    def delete_function(input : DeleteFunctionRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteFunctionRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteFunction", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "FunctionInUse"         then raise FunctionInUse.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchFunctionExists"  then raise NoSuchFunctionExists.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"  then raise UnsupportedOperation.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_function, ::AWS::CloudFront::DeleteFunctionRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_function_request_parts(input : DeleteFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteFunctionRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a key group.
    #
    # You cannot delete a key group that is referenced in a cache behavior.
    # First update your distributions to remove the key group from all cache
    # behaviors, then delete the key group.
    #
    # To delete a key group, you must provide the key group's identifier and
    # version. To get these values, use `ListKeyGroups` followed by
    # `GetKeyGroup` or `GetKeyGroupConfig`.
    def delete_key_group(input : DeleteKeyGroupRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteKeyGroupRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteKeyGroup", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchResource"        then raise NoSuchResource.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "ResourceInUse"         then raise ResourceInUse.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_key_group, ::AWS::CloudFront::DeleteKeyGroupRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_key_group_request_parts(input : DeleteKeyGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteKeyGroupRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteKeyGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Specifies the key value store to delete.
    def delete_key_value_store(input : DeleteKeyValueStoreRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-value-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteKeyValueStoreRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteKeyValueStore", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "CannotDeleteEntityWhileInUse" then raise CannotDeleteEntityWhileInUse.from_response(response, body)
      when "EntityNotFound"               then raise EntityNotFound.from_response(response, body)
      when "InvalidIfMatchVersion"        then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"           then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"         then raise UnsupportedOperation.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_key_value_store, ::AWS::CloudFront::DeleteKeyValueStoreRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_key_value_store_request_parts(input : DeleteKeyValueStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-value-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteKeyValueStoreRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteKeyValueStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Disables additional CloudWatch metrics for the specified CloudFront
    # distribution.
    def delete_monitoring_subscription(input : DeleteMonitoringSubscriptionRequest) : DeleteMonitoringSubscriptionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "DeleteMonitoringSubscriptionRequest", "distribution_id"))), "/monitoring-subscription"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteMonitoringSubscription", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return DeleteMonitoringSubscriptionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "NoSuchDistribution"           then raise NoSuchDistribution.from_response(response, body)
      when "NoSuchMonitoringSubscription" then raise NoSuchMonitoringSubscription.from_response(response, body)
      when "UnsupportedOperation"         then raise UnsupportedOperation.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_monitoring_subscription, ::AWS::CloudFront::DeleteMonitoringSubscriptionRequest, ::AWS::CloudFront::DeleteMonitoringSubscriptionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_monitoring_subscription_request_parts(input : DeleteMonitoringSubscriptionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "DeleteMonitoringSubscriptionRequest", "distribution_id"))), "/monitoring-subscription"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteMonitoringSubscription",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a CloudFront origin access control.
    #
    # You cannot delete an origin access control if it's in use. First,
    # update all distributions to remove the origin access control from all
    # origins, then delete the origin access control.
    def delete_origin_access_control(input : DeleteOriginAccessControlRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-control/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteOriginAccessControlRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteOriginAccessControl", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "InvalidIfMatchVersion"     then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchOriginAccessControl" then raise NoSuchOriginAccessControl.from_response(response, body)
      when "OriginAccessControlInUse"  then raise OriginAccessControlInUse.from_response(response, body)
      when "PreconditionFailed"        then raise PreconditionFailed.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_origin_access_control, ::AWS::CloudFront::DeleteOriginAccessControlRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_origin_access_control_request_parts(input : DeleteOriginAccessControlRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-control/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteOriginAccessControlRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteOriginAccessControl",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes an origin request policy.
    #
    # You cannot delete an origin request policy if it's attached to any
    # cache behaviors. First update your distributions to remove the origin
    # request policy from all cache behaviors, then delete the origin
    # request policy.
    #
    # To delete an origin request policy, you must provide the policy's
    # identifier and version. To get the identifier, you can use
    # `ListOriginRequestPolicies` or `GetOriginRequestPolicy`.
    def delete_origin_request_policy(input : DeleteOriginRequestPolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-request-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteOriginRequestPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteOriginRequestPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "IllegalDelete"             then raise IllegalDelete.from_response(response, body)
      when "InvalidIfMatchVersion"     then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchOriginRequestPolicy" then raise NoSuchOriginRequestPolicy.from_response(response, body)
      when "OriginRequestPolicyInUse"  then raise OriginRequestPolicyInUse.from_response(response, body)
      when "PreconditionFailed"        then raise PreconditionFailed.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_origin_request_policy, ::AWS::CloudFront::DeleteOriginRequestPolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_origin_request_policy_request_parts(input : DeleteOriginRequestPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-request-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteOriginRequestPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteOriginRequestPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Remove a public key you previously added to CloudFront.
    def delete_public_key(input : DeletePublicKeyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/public-key/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeletePublicKeyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeletePublicKey", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchPublicKey"       then raise NoSuchPublicKey.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "PublicKeyInUse"        then raise PublicKeyInUse.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_public_key, ::AWS::CloudFront::DeletePublicKeyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_public_key_request_parts(input : DeletePublicKeyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/public-key/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeletePublicKeyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeletePublicKey",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a real-time log configuration.
    #
    # You cannot delete a real-time log configuration if it's attached to a
    # cache behavior. First update your distributions to remove the
    # real-time log configuration from all cache behaviors, then delete the
    # real-time log configuration.
    #
    # To delete a real-time log configuration, you can provide the
    # configuration's name or its Amazon Resource Name (ARN). You must
    # provide at least one. If you provide both, CloudFront uses the name to
    # identify the real-time log configuration to delete.
    def delete_realtime_log_config(input : DeleteRealtimeLogConfigRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/2020-05-31/delete-realtime-log-config"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "DeleteRealtimeLogConfig", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"            then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"         then raise InvalidArgument.from_response(response, body)
      when "NoSuchRealtimeLogConfig" then raise NoSuchRealtimeLogConfig.from_response(response, body)
      when "RealtimeLogConfigInUse"  then raise RealtimeLogConfigInUse.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_realtime_log_config, ::AWS::CloudFront::DeleteRealtimeLogConfigRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_realtime_log_config_request_parts(input : DeleteRealtimeLogConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/delete-realtime-log-config"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DeleteRealtimeLogConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Deletes the resource policy attached to the CloudFront resource.
    def delete_resource_policy(input : DeleteResourcePolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/2020-05-31/delete-resource-policy"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "DeleteResourcePolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "IllegalDelete"        then raise IllegalDelete.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "PreconditionFailed"   then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_resource_policy, ::AWS::CloudFront::DeleteResourcePolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_resource_policy_request_parts(input : DeleteResourcePolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/delete-resource-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DeleteResourcePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Deletes a response headers policy.
    #
    # You cannot delete a response headers policy if it's attached to a
    # cache behavior. First update your distributions to remove the response
    # headers policy from all cache behaviors, then delete the response
    # headers policy.
    #
    # To delete a response headers policy, you must provide the policy's
    # identifier and version. To get these values, you can use
    # `ListResponseHeadersPolicies` or `GetResponseHeadersPolicy`.
    def delete_response_headers_policy(input : DeleteResponseHeadersPolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/response-headers-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteResponseHeadersPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteResponseHeadersPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                then raise AccessDenied.from_response(response, body)
      when "IllegalDelete"               then raise IllegalDelete.from_response(response, body)
      when "InvalidIfMatchVersion"       then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchResponseHeadersPolicy" then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      when "PreconditionFailed"          then raise PreconditionFailed.from_response(response, body)
      when "ResponseHeadersPolicyInUse"  then raise ResponseHeadersPolicyInUse.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_response_headers_policy, ::AWS::CloudFront::DeleteResponseHeadersPolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_response_headers_policy_request_parts(input : DeleteResponseHeadersPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/response-headers-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteResponseHeadersPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteResponseHeadersPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Delete a streaming distribution. To delete an RTMP distribution using
    # the CloudFront API, perform the following steps.
    #
    # **To delete an RTMP distribution using the CloudFront API**:
    #
    # - Disable the RTMP distribution.
    # - Submit a `GET Streaming Distribution Config` request to get the
    #   current configuration and the `Etag` header for the distribution.
    # - Update the XML document that was returned in the response to your
    #   `GET Streaming Distribution Config` request to change the value of
    #   `Enabled` to `false`.
    # - Submit a `PUT Streaming Distribution Config` request to update the
    #   configuration for your distribution. In the request body, include
    #   the XML document that you updated in Step 3. Then set the value of
    #   the HTTP `If-Match` header to the value of the `ETag` header that
    #   CloudFront returned when you submitted the `GET Streaming
    #   Distribution Config` request in Step 2.
    # - Review the response to the `PUT Streaming Distribution Config`
    #   request to confirm that the distribution was successfully disabled.
    # - Submit a `GET Streaming Distribution Config` request to confirm that
    #   your changes have propagated. When propagation is complete, the
    #   value of `Status` is `Deployed`.
    # - Submit a `DELETE Streaming Distribution` request. Set the value of
    #   the HTTP `If-Match` header to the value of the `ETag` header that
    #   CloudFront returned when you submitted the `GET Streaming
    #   Distribution Config` request in Step 2.
    # - Review the response to your `DELETE Streaming Distribution` request
    #   to confirm that the distribution was successfully deleted.
    #
    # For information about deleting a distribution using the CloudFront
    # console, see [Deleting a
    # Distribution](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/HowToDeleteDistribution.html)
    # in the *Amazon CloudFront Developer Guide*.
    def delete_streaming_distribution(input : DeleteStreamingDistributionRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/streaming-distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteStreamingDistributionRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteStreamingDistribution", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "InvalidIfMatchVersion"            then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchStreamingDistribution"      then raise NoSuchStreamingDistribution.from_response(response, body)
      when "PreconditionFailed"               then raise PreconditionFailed.from_response(response, body)
      when "StreamingDistributionNotDisabled" then raise StreamingDistributionNotDisabled.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_streaming_distribution, ::AWS::CloudFront::DeleteStreamingDistributionRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_streaming_distribution_request_parts(input : DeleteStreamingDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/streaming-distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteStreamingDistributionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteStreamingDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a trust store.
    def delete_trust_store(input : DeleteTrustStoreRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/trust-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteTrustStoreRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteTrustStore", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "CannotDeleteEntityWhileInUse" then raise CannotDeleteEntityWhileInUse.from_response(response, body)
      when "EntityNotFound"               then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"              then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"        then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"           then raise PreconditionFailed.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_trust_store, ::AWS::CloudFront::DeleteTrustStoreRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_trust_store_request_parts(input : DeleteTrustStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/trust-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteTrustStoreRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteTrustStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Delete an Amazon CloudFront VPC origin.
    def delete_vpc_origin(input : DeleteVpcOriginRequest) : DeleteVpcOriginResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/vpc-origin/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteVpcOriginRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteVpcOrigin", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return DeleteVpcOriginResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "CannotDeleteEntityWhileInUse" then raise CannotDeleteEntityWhileInUse.from_response(response, body)
      when "EntityNotFound"               then raise EntityNotFound.from_response(response, body)
      when "IllegalDelete"                then raise IllegalDelete.from_response(response, body)
      when "InvalidArgument"              then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"        then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"           then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"         then raise UnsupportedOperation.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_vpc_origin, ::AWS::CloudFront::DeleteVpcOriginRequest, ::AWS::CloudFront::DeleteVpcOriginResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_vpc_origin_request_parts(input : DeleteVpcOriginRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/vpc-origin/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteVpcOriginRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteVpcOrigin",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Describes a connection function.
    def describe_connection_function(input : DescribeConnectionFunctionRequest) : DescribeConnectionFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "DescribeConnectionFunctionRequest", "identifier"))), "/describe"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "DescribeConnectionFunction", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return DescribeConnectionFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:describe_connection_function, ::AWS::CloudFront::DescribeConnectionFunctionRequest, ::AWS::CloudFront::DescribeConnectionFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _describe_connection_function_request_parts(input : DescribeConnectionFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "DescribeConnectionFunctionRequest", "identifier"))), "/describe"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "DescribeConnectionFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets configuration information and metadata about a CloudFront
    # function, but not the function's code. To get a function's code, use
    # `GetFunction`.
    #
    # To get configuration information and metadata about a function, you
    # must provide the function's name and stage. To get these values, you
    # can use `ListFunctions`.
    def describe_function(input : DescribeFunctionRequest) : DescribeFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DescribeFunctionRequest", "name"))), "/describe"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "DescribeFunction", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return DescribeFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "NoSuchFunctionExists" then raise NoSuchFunctionExists.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:describe_function, ::AWS::CloudFront::DescribeFunctionRequest, ::AWS::CloudFront::DescribeFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _describe_function_request_parts(input : DescribeFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DescribeFunctionRequest", "name"))), "/describe"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "DescribeFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Specifies the key value store and its configuration.
    def describe_key_value_store(input : DescribeKeyValueStoreRequest) : DescribeKeyValueStoreResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-value-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DescribeKeyValueStoreRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "DescribeKeyValueStore", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return DescribeKeyValueStoreResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:describe_key_value_store, ::AWS::CloudFront::DescribeKeyValueStoreRequest, ::AWS::CloudFront::DescribeKeyValueStoreResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _describe_key_value_store_request_parts(input : DescribeKeyValueStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-value-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DescribeKeyValueStoreRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "DescribeKeyValueStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Disassociates a distribution tenant from the WAF web ACL.
    def disassociate_distribution_tenant_web_acl(input : DisassociateDistributionTenantWebACLRequest) : DisassociateDistributionTenantWebACLResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DisassociateDistributionTenantWebACLRequest", "id"))), "/disassociate-web-acl"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("PUT", path, "DisassociateDistributionTenantWebACL", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return DisassociateDistributionTenantWebACLResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:disassociate_distribution_tenant_web_acl, ::AWS::CloudFront::DisassociateDistributionTenantWebACLRequest, ::AWS::CloudFront::DisassociateDistributionTenantWebACLResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _disassociate_distribution_tenant_web_acl_request_parts(input : DisassociateDistributionTenantWebACLRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DisassociateDistributionTenantWebACLRequest", "id"))), "/disassociate-web-acl"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "DisassociateDistributionTenantWebACL",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Disassociates a distribution from the WAF web ACL.
    def disassociate_distribution_web_acl(input : DisassociateDistributionWebACLRequest) : DisassociateDistributionWebACLResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DisassociateDistributionWebACLRequest", "id"))), "/disassociate-web-acl"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("PUT", path, "DisassociateDistributionWebACL", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return DisassociateDistributionWebACLResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:disassociate_distribution_web_acl, ::AWS::CloudFront::DisassociateDistributionWebACLRequest, ::AWS::CloudFront::DisassociateDistributionWebACLResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _disassociate_distribution_web_acl_request_parts(input : DisassociateDistributionWebACLRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DisassociateDistributionWebACLRequest", "id"))), "/disassociate-web-acl"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "DisassociateDistributionWebACL",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets an Anycast static IP list.
    def get_anycast_ip_list(input : GetAnycastIpListRequest) : GetAnycastIpListResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/anycast-ip-list/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetAnycastIpListRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAnycastIpList", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetAnycastIpListResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_anycast_ip_list, ::AWS::CloudFront::GetAnycastIpListRequest, ::AWS::CloudFront::GetAnycastIpListResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_anycast_ip_list_request_parts(input : GetAnycastIpListRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/anycast-ip-list/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetAnycastIpListRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAnycastIpList",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a cache policy, including the following metadata:
    #
    # - The policy's identifier.
    # - The date and time when the policy was last modified.
    #
    # To get a cache policy, you must provide the policy's identifier. If
    # the cache policy is attached to a distribution's cache behavior, you
    # can get the policy's identifier using `ListDistributions` or
    # `GetDistribution`. If the cache policy is not attached to a cache
    # behavior, you can get the identifier using `ListCachePolicies`.
    def get_cache_policy(input : GetCachePolicyRequest) : GetCachePolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/cache-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetCachePolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetCachePolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetCachePolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"      then raise AccessDenied.from_response(response, body)
      when "NoSuchCachePolicy" then raise NoSuchCachePolicy.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_cache_policy, ::AWS::CloudFront::GetCachePolicyRequest, ::AWS::CloudFront::GetCachePolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_cache_policy_request_parts(input : GetCachePolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/cache-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetCachePolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetCachePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a cache policy configuration.
    #
    # To get a cache policy configuration, you must provide the policy's
    # identifier. If the cache policy is attached to a distribution's cache
    # behavior, you can get the policy's identifier using
    # `ListDistributions` or `GetDistribution`. If the cache policy is not
    # attached to a cache behavior, you can get the identifier using
    # `ListCachePolicies`.
    def get_cache_policy_config(input : GetCachePolicyConfigRequest) : GetCachePolicyConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/cache-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetCachePolicyConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetCachePolicyConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetCachePolicyConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"      then raise AccessDenied.from_response(response, body)
      when "NoSuchCachePolicy" then raise NoSuchCachePolicy.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_cache_policy_config, ::AWS::CloudFront::GetCachePolicyConfigRequest, ::AWS::CloudFront::GetCachePolicyConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_cache_policy_config_request_parts(input : GetCachePolicyConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/cache-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetCachePolicyConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetCachePolicyConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the information about an origin access identity.
    def get_cloud_front_origin_access_identity(input : GetCloudFrontOriginAccessIdentityRequest) : GetCloudFrontOriginAccessIdentityResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-identity/cloudfront/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetCloudFrontOriginAccessIdentityRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetCloudFrontOriginAccessIdentity", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetCloudFrontOriginAccessIdentityResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                         then raise AccessDenied.from_response(response, body)
      when "NoSuchCloudFrontOriginAccessIdentity" then raise NoSuchCloudFrontOriginAccessIdentity.from_response(response, body)
      else                                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_cloud_front_origin_access_identity, ::AWS::CloudFront::GetCloudFrontOriginAccessIdentityRequest, ::AWS::CloudFront::GetCloudFrontOriginAccessIdentityResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_cloud_front_origin_access_identity_request_parts(input : GetCloudFrontOriginAccessIdentityRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-identity/cloudfront/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetCloudFrontOriginAccessIdentityRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetCloudFrontOriginAccessIdentity",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the configuration information about an origin access identity.
    def get_cloud_front_origin_access_identity_config(input : GetCloudFrontOriginAccessIdentityConfigRequest) : GetCloudFrontOriginAccessIdentityConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-identity/cloudfront/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetCloudFrontOriginAccessIdentityConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetCloudFrontOriginAccessIdentityConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetCloudFrontOriginAccessIdentityConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                         then raise AccessDenied.from_response(response, body)
      when "NoSuchCloudFrontOriginAccessIdentity" then raise NoSuchCloudFrontOriginAccessIdentity.from_response(response, body)
      else                                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_cloud_front_origin_access_identity_config, ::AWS::CloudFront::GetCloudFrontOriginAccessIdentityConfigRequest, ::AWS::CloudFront::GetCloudFrontOriginAccessIdentityConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_cloud_front_origin_access_identity_config_request_parts(input : GetCloudFrontOriginAccessIdentityConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-identity/cloudfront/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetCloudFrontOriginAccessIdentityConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetCloudFrontOriginAccessIdentityConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a connection function.
    def get_connection_function(input : GetConnectionFunctionRequest) : GetConnectionFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetConnectionFunctionRequest", "identifier")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetConnectionFunction", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetConnectionFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_connection_function, ::AWS::CloudFront::GetConnectionFunctionRequest, ::AWS::CloudFront::GetConnectionFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_connection_function_request_parts(input : GetConnectionFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetConnectionFunctionRequest", "identifier")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetConnectionFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a connection group.
    def get_connection_group(input : GetConnectionGroupRequest) : GetConnectionGroupResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetConnectionGroupRequest", "identifier")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetConnectionGroup", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetConnectionGroupResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"   then raise AccessDenied.from_response(response, body)
      when "EntityNotFound" then raise EntityNotFound.from_response(response, body)
      else                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_connection_group, ::AWS::CloudFront::GetConnectionGroupRequest, ::AWS::CloudFront::GetConnectionGroupResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_connection_group_request_parts(input : GetConnectionGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetConnectionGroupRequest", "identifier")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetConnectionGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a connection group by using the endpoint that
    # you specify.
    def get_connection_group_by_routing_endpoint(input : GetConnectionGroupByRoutingEndpointRequest) : GetConnectionGroupByRoutingEndpointResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-group"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetConnectionGroupByRoutingEndpoint", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetConnectionGroupByRoutingEndpointResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"   then raise AccessDenied.from_response(response, body)
      when "EntityNotFound" then raise EntityNotFound.from_response(response, body)
      else                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_connection_group_by_routing_endpoint, ::AWS::CloudFront::GetConnectionGroupByRoutingEndpointRequest, ::AWS::CloudFront::GetConnectionGroupByRoutingEndpointResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_connection_group_by_routing_endpoint_request_parts(input : GetConnectionGroupByRoutingEndpointRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-group"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetConnectionGroupByRoutingEndpoint",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a continuous deployment policy, including metadata (the policy's
    # identifier and the date and time when the policy was last modified).
    def get_continuous_deployment_policy(input : GetContinuousDeploymentPolicyRequest) : GetContinuousDeploymentPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/continuous-deployment-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetContinuousDeploymentPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetContinuousDeploymentPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetContinuousDeploymentPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "NoSuchContinuousDeploymentPolicy" then raise NoSuchContinuousDeploymentPolicy.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_continuous_deployment_policy, ::AWS::CloudFront::GetContinuousDeploymentPolicyRequest, ::AWS::CloudFront::GetContinuousDeploymentPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_continuous_deployment_policy_request_parts(input : GetContinuousDeploymentPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/continuous-deployment-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetContinuousDeploymentPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetContinuousDeploymentPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets configuration information about a continuous deployment policy.
    def get_continuous_deployment_policy_config(input : GetContinuousDeploymentPolicyConfigRequest) : GetContinuousDeploymentPolicyConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/continuous-deployment-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetContinuousDeploymentPolicyConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetContinuousDeploymentPolicyConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetContinuousDeploymentPolicyConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "NoSuchContinuousDeploymentPolicy" then raise NoSuchContinuousDeploymentPolicy.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_continuous_deployment_policy_config, ::AWS::CloudFront::GetContinuousDeploymentPolicyConfigRequest, ::AWS::CloudFront::GetContinuousDeploymentPolicyConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_continuous_deployment_policy_config_request_parts(input : GetContinuousDeploymentPolicyConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/continuous-deployment-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetContinuousDeploymentPolicyConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetContinuousDeploymentPolicyConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the information about a distribution.
    def get_distribution(input : GetDistributionRequest) : GetDistributionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetDistributionRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetDistribution", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetDistributionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"       then raise AccessDenied.from_response(response, body)
      when "NoSuchDistribution" then raise NoSuchDistribution.from_response(response, body)
      else                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_distribution, ::AWS::CloudFront::GetDistributionRequest, ::AWS::CloudFront::GetDistributionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_distribution_request_parts(input : GetDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetDistributionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the configuration information about a distribution.
    def get_distribution_config(input : GetDistributionConfigRequest) : GetDistributionConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetDistributionConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetDistributionConfig", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetDistributionConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"       then raise AccessDenied.from_response(response, body)
      when "NoSuchDistribution" then raise NoSuchDistribution.from_response(response, body)
      else                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_distribution_config, ::AWS::CloudFront::GetDistributionConfigRequest, ::AWS::CloudFront::GetDistributionConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_distribution_config_request_parts(input : GetDistributionConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetDistributionConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetDistributionConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a distribution tenant.
    def get_distribution_tenant(input : GetDistributionTenantRequest) : GetDistributionTenantResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetDistributionTenantRequest", "identifier")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetDistributionTenant", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetDistributionTenantResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"   then raise AccessDenied.from_response(response, body)
      when "EntityNotFound" then raise EntityNotFound.from_response(response, body)
      else                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_distribution_tenant, ::AWS::CloudFront::GetDistributionTenantRequest, ::AWS::CloudFront::GetDistributionTenantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_distribution_tenant_request_parts(input : GetDistributionTenantRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetDistributionTenantRequest", "identifier")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetDistributionTenant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a distribution tenant by the associated domain.
    def get_distribution_tenant_by_domain(input : GetDistributionTenantByDomainRequest) : GetDistributionTenantByDomainResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution-tenant"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetDistributionTenantByDomain", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetDistributionTenantByDomainResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"   then raise AccessDenied.from_response(response, body)
      when "EntityNotFound" then raise EntityNotFound.from_response(response, body)
      else                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_distribution_tenant_by_domain, ::AWS::CloudFront::GetDistributionTenantByDomainRequest, ::AWS::CloudFront::GetDistributionTenantByDomainResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_distribution_tenant_by_domain_request_parts(input : GetDistributionTenantByDomainRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution-tenant"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetDistributionTenantByDomain",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the field-level encryption configuration information.
    def get_field_level_encryption(input : GetFieldLevelEncryptionRequest) : GetFieldLevelEncryptionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetFieldLevelEncryptionRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetFieldLevelEncryption", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetFieldLevelEncryptionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig" then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_field_level_encryption, ::AWS::CloudFront::GetFieldLevelEncryptionRequest, ::AWS::CloudFront::GetFieldLevelEncryptionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_field_level_encryption_request_parts(input : GetFieldLevelEncryptionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetFieldLevelEncryptionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetFieldLevelEncryption",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the field-level encryption configuration information.
    def get_field_level_encryption_config(input : GetFieldLevelEncryptionConfigRequest) : GetFieldLevelEncryptionConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetFieldLevelEncryptionConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetFieldLevelEncryptionConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetFieldLevelEncryptionConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig" then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_field_level_encryption_config, ::AWS::CloudFront::GetFieldLevelEncryptionConfigRequest, ::AWS::CloudFront::GetFieldLevelEncryptionConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_field_level_encryption_config_request_parts(input : GetFieldLevelEncryptionConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetFieldLevelEncryptionConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetFieldLevelEncryptionConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the field-level encryption profile information.
    def get_field_level_encryption_profile(input : GetFieldLevelEncryptionProfileRequest) : GetFieldLevelEncryptionProfileResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption-profile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetFieldLevelEncryptionProfileRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetFieldLevelEncryptionProfile", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetFieldLevelEncryptionProfileResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                      then raise AccessDenied.from_response(response, body)
      when "NoSuchFieldLevelEncryptionProfile" then raise NoSuchFieldLevelEncryptionProfile.from_response(response, body)
      else                                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_field_level_encryption_profile, ::AWS::CloudFront::GetFieldLevelEncryptionProfileRequest, ::AWS::CloudFront::GetFieldLevelEncryptionProfileResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_field_level_encryption_profile_request_parts(input : GetFieldLevelEncryptionProfileRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption-profile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetFieldLevelEncryptionProfileRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetFieldLevelEncryptionProfile",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the field-level encryption profile configuration information.
    def get_field_level_encryption_profile_config(input : GetFieldLevelEncryptionProfileConfigRequest) : GetFieldLevelEncryptionProfileConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption-profile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetFieldLevelEncryptionProfileConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetFieldLevelEncryptionProfileConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetFieldLevelEncryptionProfileConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                      then raise AccessDenied.from_response(response, body)
      when "NoSuchFieldLevelEncryptionProfile" then raise NoSuchFieldLevelEncryptionProfile.from_response(response, body)
      else                                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_field_level_encryption_profile_config, ::AWS::CloudFront::GetFieldLevelEncryptionProfileConfigRequest, ::AWS::CloudFront::GetFieldLevelEncryptionProfileConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_field_level_encryption_profile_config_request_parts(input : GetFieldLevelEncryptionProfileConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption-profile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetFieldLevelEncryptionProfileConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetFieldLevelEncryptionProfileConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the code of a CloudFront function. To get configuration
    # information and metadata about a function, use `DescribeFunction`.
    #
    # To get a function's code, you must provide the function's name and
    # stage. To get these values, you can use `ListFunctions`.
    def get_function(input : GetFunctionRequest) : GetFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetFunctionRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetFunction", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "NoSuchFunctionExists" then raise NoSuchFunctionExists.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_function, ::AWS::CloudFront::GetFunctionRequest, ::AWS::CloudFront::GetFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_function_request_parts(input : GetFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetFunctionRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the information about an invalidation.
    def get_invalidation(input : GetInvalidationRequest) : GetInvalidationResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "GetInvalidationRequest", "distribution_id"))), "/invalidation/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetInvalidationRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetInvalidation", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetInvalidationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"       then raise AccessDenied.from_response(response, body)
      when "NoSuchDistribution" then raise NoSuchDistribution.from_response(response, body)
      when "NoSuchInvalidation" then raise NoSuchInvalidation.from_response(response, body)
      else                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_invalidation, ::AWS::CloudFront::GetInvalidationRequest, ::AWS::CloudFront::GetInvalidationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_invalidation_request_parts(input : GetInvalidationRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "GetInvalidationRequest", "distribution_id"))), "/invalidation/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetInvalidationRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetInvalidation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a specific invalidation for a distribution
    # tenant.
    def get_invalidation_for_distribution_tenant(input : GetInvalidationForDistributionTenantRequest) : GetInvalidationForDistributionTenantResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_tenant_id, "GetInvalidationForDistributionTenantRequest", "distribution_tenant_id"))), "/invalidation/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetInvalidationForDistributionTenantRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetInvalidationForDistributionTenant", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetInvalidationForDistributionTenantResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"       then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"     then raise EntityNotFound.from_response(response, body)
      when "NoSuchInvalidation" then raise NoSuchInvalidation.from_response(response, body)
      else                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_invalidation_for_distribution_tenant, ::AWS::CloudFront::GetInvalidationForDistributionTenantRequest, ::AWS::CloudFront::GetInvalidationForDistributionTenantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_invalidation_for_distribution_tenant_request_parts(input : GetInvalidationForDistributionTenantRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_tenant_id, "GetInvalidationForDistributionTenantRequest", "distribution_tenant_id"))), "/invalidation/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetInvalidationForDistributionTenantRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetInvalidationForDistributionTenant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a key group, including the date and time when the key group was
    # last modified.
    #
    # To get a key group, you must provide the key group's identifier. If
    # the key group is referenced in a distribution's cache behavior, you
    # can get the key group's identifier using `ListDistributions` or
    # `GetDistribution`. If the key group is not referenced in a cache
    # behavior, you can get the identifier using `ListKeyGroups`.
    def get_key_group(input : GetKeyGroupRequest) : GetKeyGroupResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetKeyGroupRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetKeyGroup", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetKeyGroupResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "NoSuchResource" then raise NoSuchResource.from_response(response, body)
      else                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_key_group, ::AWS::CloudFront::GetKeyGroupRequest, ::AWS::CloudFront::GetKeyGroupResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_key_group_request_parts(input : GetKeyGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetKeyGroupRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetKeyGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a key group configuration.
    #
    # To get a key group configuration, you must provide the key group's
    # identifier. If the key group is referenced in a distribution's cache
    # behavior, you can get the key group's identifier using
    # `ListDistributions` or `GetDistribution`. If the key group is not
    # referenced in a cache behavior, you can get the identifier using
    # `ListKeyGroups`.
    def get_key_group_config(input : GetKeyGroupConfigRequest) : GetKeyGroupConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetKeyGroupConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetKeyGroupConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetKeyGroupConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "NoSuchResource" then raise NoSuchResource.from_response(response, body)
      else                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_key_group_config, ::AWS::CloudFront::GetKeyGroupConfigRequest, ::AWS::CloudFront::GetKeyGroupConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_key_group_config_request_parts(input : GetKeyGroupConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetKeyGroupConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetKeyGroupConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets details about the CloudFront managed ACM certificate.
    def get_managed_certificate_details(input : GetManagedCertificateDetailsRequest) : GetManagedCertificateDetailsResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/managed-certificate/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetManagedCertificateDetailsRequest", "identifier")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetManagedCertificateDetails", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetManagedCertificateDetailsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"   then raise AccessDenied.from_response(response, body)
      when "EntityNotFound" then raise EntityNotFound.from_response(response, body)
      else                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_managed_certificate_details, ::AWS::CloudFront::GetManagedCertificateDetailsRequest, ::AWS::CloudFront::GetManagedCertificateDetailsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_managed_certificate_details_request_parts(input : GetManagedCertificateDetailsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/managed-certificate/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetManagedCertificateDetailsRequest", "identifier")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetManagedCertificateDetails",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about whether additional CloudWatch metrics are
    # enabled for the specified CloudFront distribution.
    def get_monitoring_subscription(input : GetMonitoringSubscriptionRequest) : GetMonitoringSubscriptionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "GetMonitoringSubscriptionRequest", "distribution_id"))), "/monitoring-subscription"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetMonitoringSubscription", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetMonitoringSubscriptionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "NoSuchDistribution"           then raise NoSuchDistribution.from_response(response, body)
      when "NoSuchMonitoringSubscription" then raise NoSuchMonitoringSubscription.from_response(response, body)
      when "UnsupportedOperation"         then raise UnsupportedOperation.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_monitoring_subscription, ::AWS::CloudFront::GetMonitoringSubscriptionRequest, ::AWS::CloudFront::GetMonitoringSubscriptionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_monitoring_subscription_request_parts(input : GetMonitoringSubscriptionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "GetMonitoringSubscriptionRequest", "distribution_id"))), "/monitoring-subscription"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetMonitoringSubscription",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a CloudFront origin access control, including its unique
    # identifier.
    def get_origin_access_control(input : GetOriginAccessControlRequest) : GetOriginAccessControlResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-control/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetOriginAccessControlRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetOriginAccessControl", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetOriginAccessControlResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "NoSuchOriginAccessControl" then raise NoSuchOriginAccessControl.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_origin_access_control, ::AWS::CloudFront::GetOriginAccessControlRequest, ::AWS::CloudFront::GetOriginAccessControlResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_origin_access_control_request_parts(input : GetOriginAccessControlRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-control/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetOriginAccessControlRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetOriginAccessControl",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a CloudFront origin access control configuration.
    def get_origin_access_control_config(input : GetOriginAccessControlConfigRequest) : GetOriginAccessControlConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-control/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetOriginAccessControlConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetOriginAccessControlConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetOriginAccessControlConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "NoSuchOriginAccessControl" then raise NoSuchOriginAccessControl.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_origin_access_control_config, ::AWS::CloudFront::GetOriginAccessControlConfigRequest, ::AWS::CloudFront::GetOriginAccessControlConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_origin_access_control_config_request_parts(input : GetOriginAccessControlConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-control/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetOriginAccessControlConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetOriginAccessControlConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets an origin request policy, including the following metadata:
    #
    # - The policy's identifier.
    # - The date and time when the policy was last modified.
    #
    # To get an origin request policy, you must provide the policy's
    # identifier. If the origin request policy is attached to a
    # distribution's cache behavior, you can get the policy's identifier
    # using `ListDistributions` or `GetDistribution`. If the origin request
    # policy is not attached to a cache behavior, you can get the identifier
    # using `ListOriginRequestPolicies`.
    def get_origin_request_policy(input : GetOriginRequestPolicyRequest) : GetOriginRequestPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-request-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetOriginRequestPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetOriginRequestPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetOriginRequestPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "NoSuchOriginRequestPolicy" then raise NoSuchOriginRequestPolicy.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_origin_request_policy, ::AWS::CloudFront::GetOriginRequestPolicyRequest, ::AWS::CloudFront::GetOriginRequestPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_origin_request_policy_request_parts(input : GetOriginRequestPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-request-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetOriginRequestPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetOriginRequestPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets an origin request policy configuration.
    #
    # To get an origin request policy configuration, you must provide the
    # policy's identifier. If the origin request policy is attached to a
    # distribution's cache behavior, you can get the policy's identifier
    # using `ListDistributions` or `GetDistribution`. If the origin request
    # policy is not attached to a cache behavior, you can get the identifier
    # using `ListOriginRequestPolicies`.
    def get_origin_request_policy_config(input : GetOriginRequestPolicyConfigRequest) : GetOriginRequestPolicyConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-request-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetOriginRequestPolicyConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetOriginRequestPolicyConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetOriginRequestPolicyConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "NoSuchOriginRequestPolicy" then raise NoSuchOriginRequestPolicy.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_origin_request_policy_config, ::AWS::CloudFront::GetOriginRequestPolicyConfigRequest, ::AWS::CloudFront::GetOriginRequestPolicyConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_origin_request_policy_config_request_parts(input : GetOriginRequestPolicyConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-request-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetOriginRequestPolicyConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetOriginRequestPolicyConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a public key.
    def get_public_key(input : GetPublicKeyRequest) : GetPublicKeyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/public-key/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetPublicKeyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetPublicKey", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetPublicKeyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "NoSuchPublicKey" then raise NoSuchPublicKey.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_public_key, ::AWS::CloudFront::GetPublicKeyRequest, ::AWS::CloudFront::GetPublicKeyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_public_key_request_parts(input : GetPublicKeyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/public-key/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetPublicKeyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetPublicKey",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a public key configuration.
    def get_public_key_config(input : GetPublicKeyConfigRequest) : GetPublicKeyConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/public-key/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetPublicKeyConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetPublicKeyConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetPublicKeyConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "NoSuchPublicKey" then raise NoSuchPublicKey.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_public_key_config, ::AWS::CloudFront::GetPublicKeyConfigRequest, ::AWS::CloudFront::GetPublicKeyConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_public_key_config_request_parts(input : GetPublicKeyConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/public-key/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetPublicKeyConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetPublicKeyConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a real-time log configuration.
    #
    # To get a real-time log configuration, you can provide the
    # configuration's name or its Amazon Resource Name (ARN). You must
    # provide at least one. If you provide both, CloudFront uses the name to
    # identify the real-time log configuration to get.
    def get_realtime_log_config(input : GetRealtimeLogConfigRequest) : GetRealtimeLogConfigResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/get-realtime-log-config"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "GetRealtimeLogConfig", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetRealtimeLogConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"            then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"         then raise InvalidArgument.from_response(response, body)
      when "NoSuchRealtimeLogConfig" then raise NoSuchRealtimeLogConfig.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_realtime_log_config, ::AWS::CloudFront::GetRealtimeLogConfigRequest, ::AWS::CloudFront::GetRealtimeLogConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_realtime_log_config_request_parts(input : GetRealtimeLogConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/get-realtime-log-config"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "GetRealtimeLogConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Retrieves the resource policy for the specified CloudFront resource
    # that you own and have shared.
    def get_resource_policy(input : GetResourcePolicyRequest) : GetResourcePolicyResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/get-resource-policy"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "GetResourcePolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetResourcePolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_resource_policy, ::AWS::CloudFront::GetResourcePolicyRequest, ::AWS::CloudFront::GetResourcePolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_resource_policy_request_parts(input : GetResourcePolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/get-resource-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "GetResourcePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Gets a response headers policy, including metadata (the policy's
    # identifier and the date and time when the policy was last modified).
    #
    # To get a response headers policy, you must provide the policy's
    # identifier. If the response headers policy is attached to a
    # distribution's cache behavior, you can get the policy's identifier
    # using `ListDistributions` or `GetDistribution`. If the response
    # headers policy is not attached to a cache behavior, you can get the
    # identifier using `ListResponseHeadersPolicies`.
    def get_response_headers_policy(input : GetResponseHeadersPolicyRequest) : GetResponseHeadersPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/response-headers-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetResponseHeadersPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetResponseHeadersPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetResponseHeadersPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                then raise AccessDenied.from_response(response, body)
      when "NoSuchResponseHeadersPolicy" then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_response_headers_policy, ::AWS::CloudFront::GetResponseHeadersPolicyRequest, ::AWS::CloudFront::GetResponseHeadersPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_response_headers_policy_request_parts(input : GetResponseHeadersPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/response-headers-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetResponseHeadersPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetResponseHeadersPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a response headers policy configuration.
    #
    # To get a response headers policy configuration, you must provide the
    # policy's identifier. If the response headers policy is attached to a
    # distribution's cache behavior, you can get the policy's identifier
    # using `ListDistributions` or `GetDistribution`. If the response
    # headers policy is not attached to a cache behavior, you can get the
    # identifier using `ListResponseHeadersPolicies`.
    def get_response_headers_policy_config(input : GetResponseHeadersPolicyConfigRequest) : GetResponseHeadersPolicyConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/response-headers-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetResponseHeadersPolicyConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetResponseHeadersPolicyConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetResponseHeadersPolicyConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                then raise AccessDenied.from_response(response, body)
      when "NoSuchResponseHeadersPolicy" then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_response_headers_policy_config, ::AWS::CloudFront::GetResponseHeadersPolicyConfigRequest, ::AWS::CloudFront::GetResponseHeadersPolicyConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_response_headers_policy_config_request_parts(input : GetResponseHeadersPolicyConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/response-headers-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetResponseHeadersPolicyConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetResponseHeadersPolicyConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a specified RTMP distribution, including the
    # distribution configuration.
    def get_streaming_distribution(input : GetStreamingDistributionRequest) : GetStreamingDistributionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/streaming-distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetStreamingDistributionRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetStreamingDistribution", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetStreamingDistributionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                then raise AccessDenied.from_response(response, body)
      when "NoSuchStreamingDistribution" then raise NoSuchStreamingDistribution.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_streaming_distribution, ::AWS::CloudFront::GetStreamingDistributionRequest, ::AWS::CloudFront::GetStreamingDistributionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_streaming_distribution_request_parts(input : GetStreamingDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/streaming-distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetStreamingDistributionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetStreamingDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the configuration information about a streaming distribution.
    def get_streaming_distribution_config(input : GetStreamingDistributionConfigRequest) : GetStreamingDistributionConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/streaming-distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetStreamingDistributionConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetStreamingDistributionConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetStreamingDistributionConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                then raise AccessDenied.from_response(response, body)
      when "NoSuchStreamingDistribution" then raise NoSuchStreamingDistribution.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_streaming_distribution_config, ::AWS::CloudFront::GetStreamingDistributionConfigRequest, ::AWS::CloudFront::GetStreamingDistributionConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_streaming_distribution_config_request_parts(input : GetStreamingDistributionConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/streaming-distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetStreamingDistributionConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetStreamingDistributionConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a trust store.
    def get_trust_store(input : GetTrustStoreRequest) : GetTrustStoreResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/trust-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetTrustStoreRequest", "identifier")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetTrustStore", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetTrustStoreResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_trust_store, ::AWS::CloudFront::GetTrustStoreRequest, ::AWS::CloudFront::GetTrustStoreResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_trust_store_request_parts(input : GetTrustStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/trust-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.identifier, "GetTrustStoreRequest", "identifier")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetTrustStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Get the details of an Amazon CloudFront VPC origin.
    def get_vpc_origin(input : GetVpcOriginRequest) : GetVpcOriginResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/vpc-origin/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetVpcOriginRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetVpcOrigin", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return GetVpcOriginResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_vpc_origin, ::AWS::CloudFront::GetVpcOriginRequest, ::AWS::CloudFront::GetVpcOriginResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_vpc_origin_request_parts(input : GetVpcOriginRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/vpc-origin/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetVpcOriginRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetVpcOrigin",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists your Anycast static IP lists.
    def list_anycast_ip_lists(input : ListAnycastIpListsRequest) : ListAnycastIpListsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/anycast-ip-list"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListAnycastIpLists", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListAnycastIpListsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_anycast_ip_lists, ::AWS::CloudFront::ListAnycastIpListsRequest, ::AWS::CloudFront::ListAnycastIpListsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_anycast_ip_lists_request_parts(input : ListAnycastIpListsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/anycast-ip-list"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListAnycastIpLists",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of cache policies.
    #
    # You can optionally apply a filter to return only the managed policies
    # created by Amazon Web Services, or only the custom policies created in
    # your Amazon Web Services account.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_cache_policies(input : ListCachePoliciesRequest) : ListCachePoliciesResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/cache-policy"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListCachePolicies", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListCachePoliciesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"      then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"   then raise InvalidArgument.from_response(response, body)
      when "NoSuchCachePolicy" then raise NoSuchCachePolicy.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_cache_policies, ::AWS::CloudFront::ListCachePoliciesRequest, ::AWS::CloudFront::ListCachePoliciesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_cache_policies_request_parts(input : ListCachePoliciesRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/cache-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListCachePolicies",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists origin access identities.
    def list_cloud_front_origin_access_identities(input : ListCloudFrontOriginAccessIdentitiesRequest) : ListCloudFrontOriginAccessIdentitiesResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-access-identity/cloudfront"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListCloudFrontOriginAccessIdentities", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListCloudFrontOriginAccessIdentitiesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_cloud_front_origin_access_identities, ::AWS::CloudFront::ListCloudFrontOriginAccessIdentitiesRequest, ::AWS::CloudFront::ListCloudFrontOriginAccessIdentitiesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_cloud_front_origin_access_identities_request_parts(input : ListCloudFrontOriginAccessIdentitiesRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-access-identity/cloudfront"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListCloudFrontOriginAccessIdentities",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # **Note:**
    #
    # The `ListConflictingAliases` API operation only supports standard
    # distributions. To list domain conflicts for both standard
    # distributions and distribution tenants, we recommend that you use the
    # [ListDomainConflicts](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_ListDomainConflicts.html)
    # API operation instead.
    #
    # Gets a list of aliases that conflict or overlap with the provided
    # alias, and the associated CloudFront standard distribution and Amazon
    # Web Services accounts for each conflicting alias. An alias is commonly
    # known as a custom domain or vanity domain. It can also be called a
    # CNAME or alternate domain name.
    #
    # In the returned list, the standard distribution and account IDs are
    # partially hidden, which allows you to identify the standard
    # distribution and accounts that you own, and helps to protect the
    # information of ones that you don't own.
    #
    # Use this operation to find aliases that are in use in CloudFront that
    # conflict or overlap with the provided alias. For example, if you
    # provide `www.example.com` as input, the returned list can include
    # `www.example.com` and the overlapping wildcard alternate domain name
    # (`*.example.com`), if they exist. If you provide `*.example.com` as
    # input, the returned list can include `*.example.com` and any alternate
    # domain names covered by that wildcard (for example, `www.example.com`,
    # `test.example.com`, `dev.example.com`, and so on), if they exist.
    #
    # To list conflicting aliases, specify the alias to search and the ID of
    # a standard distribution in your account that has an attached TLS
    # certificate that includes the provided alias. For more information,
    # including how to set up the standard distribution and certificate, see
    # [Moving an alternate domain name to a different standard distribution
    # or distribution
    # tenant](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/CNAMEs.html#alternate-domain-names-move)
    # in the *Amazon CloudFront Developer Guide*.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_conflicting_aliases(input : ListConflictingAliasesRequest) : ListConflictingAliasesResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/conflicting-alias"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListConflictingAliases", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListConflictingAliasesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"    then raise InvalidArgument.from_response(response, body)
      when "NoSuchDistribution" then raise NoSuchDistribution.from_response(response, body)
      else                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_conflicting_aliases, ::AWS::CloudFront::ListConflictingAliasesRequest, ::AWS::CloudFront::ListConflictingAliasesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_conflicting_aliases_request_parts(input : ListConflictingAliasesRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/conflicting-alias"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListConflictingAliases",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists connection functions.
    def list_connection_functions(input : ListConnectionFunctionsRequest) : ListConnectionFunctionsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-functions"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ListConnectionFunctions", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListConnectionFunctionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_connection_functions, ::AWS::CloudFront::ListConnectionFunctionsRequest, ::AWS::CloudFront::ListConnectionFunctionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_connection_functions_request_parts(input : ListConnectionFunctionsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-functions"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ListConnectionFunctions",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Lists the connection groups in your Amazon Web Services account.
    def list_connection_groups(input : ListConnectionGroupsRequest) : ListConnectionGroupsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-groups"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ListConnectionGroups", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListConnectionGroupsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_connection_groups, ::AWS::CloudFront::ListConnectionGroupsRequest, ::AWS::CloudFront::ListConnectionGroupsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_connection_groups_request_parts(input : ListConnectionGroupsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/connection-groups"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ListConnectionGroups",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Gets a list of the continuous deployment policies in your Amazon Web
    # Services account.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_continuous_deployment_policies(input : ListContinuousDeploymentPoliciesRequest) : ListContinuousDeploymentPoliciesResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/continuous-deployment-policy"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListContinuousDeploymentPolicies", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListContinuousDeploymentPoliciesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"                  then raise InvalidArgument.from_response(response, body)
      when "NoSuchContinuousDeploymentPolicy" then raise NoSuchContinuousDeploymentPolicy.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_continuous_deployment_policies, ::AWS::CloudFront::ListContinuousDeploymentPoliciesRequest, ::AWS::CloudFront::ListContinuousDeploymentPoliciesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_continuous_deployment_policies_request_parts(input : ListContinuousDeploymentPoliciesRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/continuous-deployment-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListContinuousDeploymentPolicies",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # List CloudFront distributions.
    def list_distributions(input : ListDistributionsRequest) : ListDistributionsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributions", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions, ::AWS::CloudFront::ListDistributionsRequest, ::AWS::CloudFront::ListDistributionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_request_parts(input : ListDistributionsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributions",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the distributions in your account that are associated with the
    # specified `AnycastIpListId`.
    def list_distributions_by_anycast_ip_list_id(input : ListDistributionsByAnycastIpListIdRequest) : ListDistributionsByAnycastIpListIdResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByAnycastIpListId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.anycast_ip_list_id, "ListDistributionsByAnycastIpListIdRequest", "anycast_ip_list_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByAnycastIpListId", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByAnycastIpListIdResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_anycast_ip_list_id, ::AWS::CloudFront::ListDistributionsByAnycastIpListIdRequest, ::AWS::CloudFront::ListDistributionsByAnycastIpListIdResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_anycast_ip_list_id_request_parts(input : ListDistributionsByAnycastIpListIdRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByAnycastIpListId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.anycast_ip_list_id, "ListDistributionsByAnycastIpListIdRequest", "anycast_ip_list_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByAnycastIpListId",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of distribution IDs for distributions that have a cache
    # behavior that's associated with the specified cache policy.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_distributions_by_cache_policy_id(input : ListDistributionsByCachePolicyIdRequest) : ListDistributionsByCachePolicyIdResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByCachePolicyId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.cache_policy_id, "ListDistributionsByCachePolicyIdRequest", "cache_policy_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByCachePolicyId", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByCachePolicyIdResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"      then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"   then raise InvalidArgument.from_response(response, body)
      when "NoSuchCachePolicy" then raise NoSuchCachePolicy.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_cache_policy_id, ::AWS::CloudFront::ListDistributionsByCachePolicyIdRequest, ::AWS::CloudFront::ListDistributionsByCachePolicyIdResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_cache_policy_id_request_parts(input : ListDistributionsByCachePolicyIdRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByCachePolicyId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.cache_policy_id, "ListDistributionsByCachePolicyIdRequest", "cache_policy_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByCachePolicyId",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists distributions by connection function.
    def list_distributions_by_connection_function(input : ListDistributionsByConnectionFunctionRequest) : ListDistributionsByConnectionFunctionResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distributionsByConnectionFunction"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByConnectionFunction", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByConnectionFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_connection_function, ::AWS::CloudFront::ListDistributionsByConnectionFunctionRequest, ::AWS::CloudFront::ListDistributionsByConnectionFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_connection_function_request_parts(input : ListDistributionsByConnectionFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distributionsByConnectionFunction"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByConnectionFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the distributions by the connection mode that you specify.
    def list_distributions_by_connection_mode(input : ListDistributionsByConnectionModeRequest) : ListDistributionsByConnectionModeResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByConnectionMode/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.connection_mode, "ListDistributionsByConnectionModeRequest", "connection_mode")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByConnectionMode", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByConnectionModeResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_connection_mode, ::AWS::CloudFront::ListDistributionsByConnectionModeRequest, ::AWS::CloudFront::ListDistributionsByConnectionModeResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_connection_mode_request_parts(input : ListDistributionsByConnectionModeRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByConnectionMode/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.connection_mode, "ListDistributionsByConnectionModeRequest", "connection_mode")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByConnectionMode",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of distribution IDs for distributions that have a cache
    # behavior that references the specified key group.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_distributions_by_key_group(input : ListDistributionsByKeyGroupRequest) : ListDistributionsByKeyGroupResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByKeyGroupId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.key_group_id, "ListDistributionsByKeyGroupRequest", "key_group_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByKeyGroup", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByKeyGroupResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      when "NoSuchResource"  then raise NoSuchResource.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_key_group, ::AWS::CloudFront::ListDistributionsByKeyGroupRequest, ::AWS::CloudFront::ListDistributionsByKeyGroupResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_key_group_request_parts(input : ListDistributionsByKeyGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByKeyGroupId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.key_group_id, "ListDistributionsByKeyGroupRequest", "key_group_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByKeyGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of distribution IDs for distributions that have a cache
    # behavior that's associated with the specified origin request policy.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_distributions_by_origin_request_policy_id(input : ListDistributionsByOriginRequestPolicyIdRequest) : ListDistributionsByOriginRequestPolicyIdResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByOriginRequestPolicyId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.origin_request_policy_id, "ListDistributionsByOriginRequestPolicyIdRequest", "origin_request_policy_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByOriginRequestPolicyId", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByOriginRequestPolicyIdResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"           then raise InvalidArgument.from_response(response, body)
      when "NoSuchOriginRequestPolicy" then raise NoSuchOriginRequestPolicy.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_origin_request_policy_id, ::AWS::CloudFront::ListDistributionsByOriginRequestPolicyIdRequest, ::AWS::CloudFront::ListDistributionsByOriginRequestPolicyIdResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_origin_request_policy_id_request_parts(input : ListDistributionsByOriginRequestPolicyIdRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByOriginRequestPolicyId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.origin_request_policy_id, "ListDistributionsByOriginRequestPolicyIdRequest", "origin_request_policy_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByOriginRequestPolicyId",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the CloudFront distributions that are associated with the
    # specified resource that you own.
    def list_distributions_by_owned_resource(input : ListDistributionsByOwnedResourceRequest) : ListDistributionsByOwnedResourceResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByOwnedResource/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_arn, "ListDistributionsByOwnedResourceRequest", "resource_arn")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByOwnedResource", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByOwnedResourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_owned_resource, ::AWS::CloudFront::ListDistributionsByOwnedResourceRequest, ::AWS::CloudFront::ListDistributionsByOwnedResourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_owned_resource_request_parts(input : ListDistributionsByOwnedResourceRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByOwnedResource/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_arn, "ListDistributionsByOwnedResourceRequest", "resource_arn")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByOwnedResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of distributions that have a cache behavior that's
    # associated with the specified real-time log configuration.
    #
    # You can specify the real-time log configuration by its name or its
    # Amazon Resource Name (ARN). You must provide at least one. If you
    # provide both, CloudFront uses the name to identify the real-time log
    # configuration to list distributions for.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_distributions_by_realtime_log_config(input : ListDistributionsByRealtimeLogConfigRequest) : ListDistributionsByRealtimeLogConfigResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distributionsByRealtimeLogConfig"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ListDistributionsByRealtimeLogConfig", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByRealtimeLogConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_realtime_log_config, ::AWS::CloudFront::ListDistributionsByRealtimeLogConfigRequest, ::AWS::CloudFront::ListDistributionsByRealtimeLogConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_realtime_log_config_request_parts(input : ListDistributionsByRealtimeLogConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distributionsByRealtimeLogConfig"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ListDistributionsByRealtimeLogConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Gets a list of distribution IDs for distributions that have a cache
    # behavior that's associated with the specified response headers policy.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_distributions_by_response_headers_policy_id(input : ListDistributionsByResponseHeadersPolicyIdRequest) : ListDistributionsByResponseHeadersPolicyIdResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByResponseHeadersPolicyId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.response_headers_policy_id, "ListDistributionsByResponseHeadersPolicyIdRequest", "response_headers_policy_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByResponseHeadersPolicyId", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByResponseHeadersPolicyIdResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"             then raise InvalidArgument.from_response(response, body)
      when "NoSuchResponseHeadersPolicy" then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_response_headers_policy_id, ::AWS::CloudFront::ListDistributionsByResponseHeadersPolicyIdRequest, ::AWS::CloudFront::ListDistributionsByResponseHeadersPolicyIdResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_response_headers_policy_id_request_parts(input : ListDistributionsByResponseHeadersPolicyIdRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByResponseHeadersPolicyId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.response_headers_policy_id, "ListDistributionsByResponseHeadersPolicyIdRequest", "response_headers_policy_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByResponseHeadersPolicyId",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists distributions by trust store.
    def list_distributions_by_trust_store(input : ListDistributionsByTrustStoreRequest) : ListDistributionsByTrustStoreResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distributionsByTrustStore"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByTrustStore", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByTrustStoreResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_trust_store, ::AWS::CloudFront::ListDistributionsByTrustStoreRequest, ::AWS::CloudFront::ListDistributionsByTrustStoreResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_trust_store_request_parts(input : ListDistributionsByTrustStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distributionsByTrustStore"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByTrustStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # List CloudFront distributions by their VPC origin ID.
    def list_distributions_by_vpc_origin_id(input : ListDistributionsByVpcOriginIdRequest) : ListDistributionsByVpcOriginIdResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByVpcOriginId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.vpc_origin_id, "ListDistributionsByVpcOriginIdRequest", "vpc_origin_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByVpcOriginId", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByVpcOriginIdResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_vpc_origin_id, ::AWS::CloudFront::ListDistributionsByVpcOriginIdRequest, ::AWS::CloudFront::ListDistributionsByVpcOriginIdResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_vpc_origin_id_request_parts(input : ListDistributionsByVpcOriginIdRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByVpcOriginId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.vpc_origin_id, "ListDistributionsByVpcOriginIdRequest", "vpc_origin_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByVpcOriginId",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # List the distributions that are associated with a specified WAF web
    # ACL.
    def list_distributions_by_web_acl_id(input : ListDistributionsByWebACLIdRequest) : ListDistributionsByWebACLIdResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByWebACLId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.web_acl_id, "ListDistributionsByWebACLIdRequest", "web_acl_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListDistributionsByWebACLId", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionsByWebACLIdResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      when "InvalidWebACLId" then raise InvalidWebACLId.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distributions_by_web_acl_id, ::AWS::CloudFront::ListDistributionsByWebACLIdRequest, ::AWS::CloudFront::ListDistributionsByWebACLIdResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distributions_by_web_acl_id_request_parts(input : ListDistributionsByWebACLIdRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distributionsByWebACLId/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.web_acl_id, "ListDistributionsByWebACLIdRequest", "web_acl_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListDistributionsByWebACLId",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the distribution tenants in your Amazon Web Services account.
    def list_distribution_tenants(input : ListDistributionTenantsRequest) : ListDistributionTenantsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution-tenants"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ListDistributionTenants", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionTenantsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distribution_tenants, ::AWS::CloudFront::ListDistributionTenantsRequest, ::AWS::CloudFront::ListDistributionTenantsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distribution_tenants_request_parts(input : ListDistributionTenantsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution-tenants"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ListDistributionTenants",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Lists distribution tenants by the customization that you specify.
    #
    # You must specify either the `CertificateArn` parameter or `WebACLArn`
    # parameter, but not both in the same request.
    def list_distribution_tenants_by_customization(input : ListDistributionTenantsByCustomizationRequest) : ListDistributionTenantsByCustomizationResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution-tenants-by-customization"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ListDistributionTenantsByCustomization", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDistributionTenantsByCustomizationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_distribution_tenants_by_customization, ::AWS::CloudFront::ListDistributionTenantsByCustomizationRequest, ::AWS::CloudFront::ListDistributionTenantsByCustomizationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_distribution_tenants_by_customization_request_parts(input : ListDistributionTenantsByCustomizationRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/distribution-tenants-by-customization"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ListDistributionTenantsByCustomization",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # We recommend that you use the `ListDomainConflicts` API operation to
    # check for domain conflicts, as it supports both standard distributions
    # and distribution tenants.
    # [ListConflictingAliases](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_ListConflictingAliases.html)
    # performs similar checks but only supports standard distributions.
    #
    # Lists existing domain associations that conflict with the domain that
    # you specify.
    #
    # You can use this API operation to identify potential domain conflicts
    # when moving domains between standard distributions and/or distribution
    # tenants. Domain conflicts must be resolved first before they can be
    # moved.
    #
    # For example, if you provide `www.example.com` as input, the returned
    # list can include `www.example.com` and the overlapping wildcard
    # alternate domain name (`*.example.com`), if they exist. If you provide
    # `*.example.com` as input, the returned list can include
    # `*.example.com` and any alternate domain names covered by that
    # wildcard (for example, `www.example.com`, `test.example.com`,
    # `dev.example.com`, and so on), if they exist.
    #
    # To list conflicting domains, specify the following:
    #
    # - The domain to search for
    # - The ID of a standard distribution or distribution tenant in your
    #   account that has an attached TLS certificate, which covers the
    #   specified domain
    #
    # For more information, including how to set up the standard
    # distribution or distribution tenant, and the certificate, see [Moving
    # an alternate domain name to a different standard distribution or
    # distribution
    # tenant](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/CNAMEs.html#alternate-domain-names-move)
    # in the *Amazon CloudFront Developer Guide*.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_domain_conflicts(input : ListDomainConflictsRequest) : ListDomainConflictsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/domain-conflicts"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ListDomainConflicts", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListDomainConflictsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_domain_conflicts, ::AWS::CloudFront::ListDomainConflictsRequest, ::AWS::CloudFront::ListDomainConflictsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_domain_conflicts_request_parts(input : ListDomainConflictsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/domain-conflicts"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ListDomainConflicts",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # List all field-level encryption configurations that have been created
    # in CloudFront for this account.
    def list_field_level_encryption_configs(input : ListFieldLevelEncryptionConfigsRequest) : ListFieldLevelEncryptionConfigsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/field-level-encryption"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListFieldLevelEncryptionConfigs", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListFieldLevelEncryptionConfigsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_field_level_encryption_configs, ::AWS::CloudFront::ListFieldLevelEncryptionConfigsRequest, ::AWS::CloudFront::ListFieldLevelEncryptionConfigsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_field_level_encryption_configs_request_parts(input : ListFieldLevelEncryptionConfigsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/field-level-encryption"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListFieldLevelEncryptionConfigs",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Request a list of field-level encryption profiles that have been
    # created in CloudFront for this account.
    def list_field_level_encryption_profiles(input : ListFieldLevelEncryptionProfilesRequest) : ListFieldLevelEncryptionProfilesResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/field-level-encryption-profile"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListFieldLevelEncryptionProfiles", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListFieldLevelEncryptionProfilesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_field_level_encryption_profiles, ::AWS::CloudFront::ListFieldLevelEncryptionProfilesRequest, ::AWS::CloudFront::ListFieldLevelEncryptionProfilesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_field_level_encryption_profiles_request_parts(input : ListFieldLevelEncryptionProfilesRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/field-level-encryption-profile"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListFieldLevelEncryptionProfiles",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of all CloudFront functions in your Amazon Web Services
    # account.
    #
    # You can optionally apply a filter to return only the functions that
    # are in the specified stage, either `DEVELOPMENT` or `LIVE`.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_functions(input : ListFunctionsRequest) : ListFunctionsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/function"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListFunctions", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListFunctionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_functions, ::AWS::CloudFront::ListFunctionsRequest, ::AWS::CloudFront::ListFunctionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_functions_request_parts(input : ListFunctionsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/function"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListFunctions",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists invalidation batches.
    def list_invalidations(input : ListInvalidationsRequest) : ListInvalidationsResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "ListInvalidationsRequest", "distribution_id"))), "/invalidation"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListInvalidations", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListInvalidationsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"       then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"    then raise InvalidArgument.from_response(response, body)
      when "NoSuchDistribution" then raise NoSuchDistribution.from_response(response, body)
      else                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_invalidations, ::AWS::CloudFront::ListInvalidationsRequest, ::AWS::CloudFront::ListInvalidationsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_invalidations_request_parts(input : ListInvalidationsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.distribution_id, "ListInvalidationsRequest", "distribution_id"))), "/invalidation"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListInvalidations",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the invalidations for a distribution tenant.
    def list_invalidations_for_distribution_tenant(input : ListInvalidationsForDistributionTenantRequest) : ListInvalidationsForDistributionTenantResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "ListInvalidationsForDistributionTenantRequest", "id"))), "/invalidation"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListInvalidationsForDistributionTenant", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListInvalidationsForDistributionTenantResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_invalidations_for_distribution_tenant, ::AWS::CloudFront::ListInvalidationsForDistributionTenantRequest, ::AWS::CloudFront::ListInvalidationsForDistributionTenantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_invalidations_for_distribution_tenant_request_parts(input : ListInvalidationsForDistributionTenantRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "ListInvalidationsForDistributionTenantRequest", "id"))), "/invalidation"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListInvalidationsForDistributionTenant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of key groups.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_key_groups(input : ListKeyGroupsRequest) : ListKeyGroupsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/key-group"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListKeyGroups", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListKeyGroupsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_key_groups, ::AWS::CloudFront::ListKeyGroupsRequest, ::AWS::CloudFront::ListKeyGroupsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_key_groups_request_parts(input : ListKeyGroupsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/key-group"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListKeyGroups",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Specifies the key value stores to list.
    def list_key_value_stores(input : ListKeyValueStoresRequest) : ListKeyValueStoresResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/key-value-store"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListKeyValueStores", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListKeyValueStoresResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_key_value_stores, ::AWS::CloudFront::ListKeyValueStoresRequest, ::AWS::CloudFront::ListKeyValueStoresResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_key_value_stores_request_parts(input : ListKeyValueStoresRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/key-value-store"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListKeyValueStores",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the list of CloudFront origin access controls (OACs) in this
    # Amazon Web Services account.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send another request that
    # specifies the `NextMarker` value from the current response as the
    # `Marker` value in the next request.
    #
    # **Note:**
    #
    # If you're not using origin access controls for your Amazon Web
    # Services account, the `ListOriginAccessControls` operation doesn't
    # return the `Items` element in the response.
    def list_origin_access_controls(input : ListOriginAccessControlsRequest) : ListOriginAccessControlsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-access-control"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListOriginAccessControls", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListOriginAccessControlsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_origin_access_controls, ::AWS::CloudFront::ListOriginAccessControlsRequest, ::AWS::CloudFront::ListOriginAccessControlsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_origin_access_controls_request_parts(input : ListOriginAccessControlsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-access-control"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListOriginAccessControls",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of origin request policies.
    #
    # You can optionally apply a filter to return only the managed policies
    # created by Amazon Web Services, or only the custom policies created in
    # your Amazon Web Services account.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_origin_request_policies(input : ListOriginRequestPoliciesRequest) : ListOriginRequestPoliciesResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-request-policy"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListOriginRequestPolicies", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListOriginRequestPoliciesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"              then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"           then raise InvalidArgument.from_response(response, body)
      when "NoSuchOriginRequestPolicy" then raise NoSuchOriginRequestPolicy.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_origin_request_policies, ::AWS::CloudFront::ListOriginRequestPoliciesRequest, ::AWS::CloudFront::ListOriginRequestPoliciesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_origin_request_policies_request_parts(input : ListOriginRequestPoliciesRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/origin-request-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListOriginRequestPolicies",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # List all public keys that have been added to CloudFront for this
    # account.
    def list_public_keys(input : ListPublicKeysRequest) : ListPublicKeysResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/public-key"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListPublicKeys", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListPublicKeysResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_public_keys, ::AWS::CloudFront::ListPublicKeysRequest, ::AWS::CloudFront::ListPublicKeysResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_public_keys_request_parts(input : ListPublicKeysRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/public-key"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListPublicKeys",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of real-time log configurations.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_realtime_log_configs(input : ListRealtimeLogConfigsRequest) : ListRealtimeLogConfigsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/realtime-log-config"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListRealtimeLogConfigs", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListRealtimeLogConfigsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"            then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"         then raise InvalidArgument.from_response(response, body)
      when "NoSuchRealtimeLogConfig" then raise NoSuchRealtimeLogConfig.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_realtime_log_configs, ::AWS::CloudFront::ListRealtimeLogConfigsRequest, ::AWS::CloudFront::ListRealtimeLogConfigsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_realtime_log_configs_request_parts(input : ListRealtimeLogConfigsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/realtime-log-config"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListRealtimeLogConfigs",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of response headers policies.
    #
    # You can optionally apply a filter to get only the managed policies
    # created by Amazon Web Services, or only the custom policies created in
    # your Amazon Web Services account.
    #
    # You can optionally specify the maximum number of items to receive in
    # the response. If the total number of items in the list exceeds the
    # maximum that you specify, or the default maximum, the response is
    # paginated. To get the next page of items, send a subsequent request
    # that specifies the `NextMarker` value from the current response as the
    # `Marker` value in the subsequent request.
    def list_response_headers_policies(input : ListResponseHeadersPoliciesRequest) : ListResponseHeadersPoliciesResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/response-headers-policy"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListResponseHeadersPolicies", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListResponseHeadersPoliciesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"             then raise InvalidArgument.from_response(response, body)
      when "NoSuchResponseHeadersPolicy" then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_response_headers_policies, ::AWS::CloudFront::ListResponseHeadersPoliciesRequest, ::AWS::CloudFront::ListResponseHeadersPoliciesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_response_headers_policies_request_parts(input : ListResponseHeadersPoliciesRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/response-headers-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListResponseHeadersPolicies",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # List streaming distributions.
    def list_streaming_distributions(input : ListStreamingDistributionsRequest) : ListStreamingDistributionsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/streaming-distribution"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListStreamingDistributions", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListStreamingDistributionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_streaming_distributions, ::AWS::CloudFront::ListStreamingDistributionsRequest, ::AWS::CloudFront::ListStreamingDistributionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_streaming_distributions_request_parts(input : ListStreamingDistributionsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/streaming-distribution"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListStreamingDistributions",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # List tags for a CloudFront resource. For more information, see
    # [Tagging a
    # distribution](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/tagging.html)
    # in the *Amazon CloudFront Developer Guide*.
    def list_tags_for_resource(input : ListTagsForResourceRequest) : ListTagsForResourceResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/tagging"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListTagsForResource", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListTagsForResourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      when "InvalidTagging"  then raise InvalidTagging.from_response(response, body)
      when "NoSuchResource"  then raise NoSuchResource.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_tags_for_resource, ::AWS::CloudFront::ListTagsForResourceRequest, ::AWS::CloudFront::ListTagsForResourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_tags_for_resource_request_parts(input : ListTagsForResourceRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/tagging"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListTagsForResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists trust stores.
    def list_trust_stores(input : ListTrustStoresRequest) : ListTrustStoresResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/trust-stores"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ListTrustStores", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListTrustStoresResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_trust_stores, ::AWS::CloudFront::ListTrustStoresRequest, ::AWS::CloudFront::ListTrustStoresResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_trust_stores_request_parts(input : ListTrustStoresRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/trust-stores"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ListTrustStores",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # List the CloudFront VPC origins in your account.
    def list_vpc_origins(input : ListVpcOriginsRequest) : ListVpcOriginsResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/vpc-origin"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListVpcOrigins", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return ListVpcOriginsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_vpc_origins, ::AWS::CloudFront::ListVpcOriginsRequest, ::AWS::CloudFront::ListVpcOriginsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_vpc_origins_request_parts(input : ListVpcOriginsRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/vpc-origin"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListVpcOrigins",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Publishes a connection function.
    def publish_connection_function(input : PublishConnectionFunctionRequest) : PublishConnectionFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "PublishConnectionFunctionRequest", "id"))), "/publish"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "PublishConnectionFunction", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return PublishConnectionFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"  then raise UnsupportedOperation.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:publish_connection_function, ::AWS::CloudFront::PublishConnectionFunctionRequest, ::AWS::CloudFront::PublishConnectionFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _publish_connection_function_request_parts(input : PublishConnectionFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "PublishConnectionFunctionRequest", "id"))), "/publish"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "PublishConnectionFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Publishes a CloudFront function by copying the function code from the
    # `DEVELOPMENT` stage to `LIVE`. This automatically updates all cache
    # behaviors that are using this function to use the newly published copy
    # in the `LIVE` stage.
    #
    # When a function is published to the `LIVE` stage, you can attach the
    # function to a distribution's cache behavior, using the function's
    # Amazon Resource Name (ARN).
    #
    # To publish a function, you must provide the function's name and
    # version (`ETag` value). To get these values, you can use
    # `ListFunctions` and `DescribeFunction`.
    def publish_function(input : PublishFunctionRequest) : PublishFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PublishFunctionRequest", "name"))), "/publish"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "PublishFunction", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return PublishFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchFunctionExists"  then raise NoSuchFunctionExists.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"  then raise UnsupportedOperation.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:publish_function, ::AWS::CloudFront::PublishFunctionRequest, ::AWS::CloudFront::PublishFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _publish_function_request_parts(input : PublishFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PublishFunctionRequest", "name"))), "/publish"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "PublishFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Creates a resource control policy for a given CloudFront resource.
    def put_resource_policy(input : PutResourcePolicyRequest) : PutResourcePolicyResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/put-resource-policy"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "PutResourcePolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return PutResourcePolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"         then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"       then raise EntityNotFound.from_response(response, body)
      when "IllegalUpdate"        then raise IllegalUpdate.from_response(response, body)
      when "InvalidArgument"      then raise InvalidArgument.from_response(response, body)
      when "PreconditionFailed"   then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation" then raise UnsupportedOperation.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:put_resource_policy, ::AWS::CloudFront::PutResourcePolicyRequest, ::AWS::CloudFront::PutResourcePolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_resource_policy_request_parts(input : PutResourcePolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/put-resource-policy"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "PutResourcePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Add tags to a CloudFront resource. For more information, see [Tagging
    # a
    # distribution](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/tagging.html)
    # in the *Amazon CloudFront Developer Guide*.
    def tag_resource(input : TagResourceRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/2020-05-31/tagging?Operation=Tag"
      headers = input.make_headers
      body = input.tags.try(&.make_xml_body("Tags")) || ""
      response = exec("POST", path, "TagResource", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      when "InvalidTagging"  then raise InvalidTagging.from_response(response, body)
      when "NoSuchResource"  then raise NoSuchResource.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:tag_resource, ::AWS::CloudFront::TagResourceRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _tag_resource_request_parts(input : TagResourceRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/tagging?Operation=Tag"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "TagResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.tags.try(&.make_xml_body("Tags")) || "",
        content_type: "application/xml",
      )
    end

    # Tests a connection function.
    def test_connection_function(input : TestConnectionFunctionRequest) : TestConnectionFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "TestConnectionFunctionRequest", "id"))), "/test"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "TestConnectionFunction", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return TestConnectionFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "TestFunctionFailed"    then raise TestFunctionFailed.from_response(response, body)
      when "UnsupportedOperation"  then raise UnsupportedOperation.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:test_connection_function, ::AWS::CloudFront::TestConnectionFunctionRequest, ::AWS::CloudFront::TestConnectionFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _test_connection_function_request_parts(input : TestConnectionFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "TestConnectionFunctionRequest", "id"))), "/test"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "TestConnectionFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Tests a CloudFront function.
    #
    # To test a function, you provide an *event object* that represents an
    # HTTP request or response that your CloudFront distribution could
    # receive in production. CloudFront runs the function, passing it the
    # event object that you provided, and returns the function's result (the
    # modified event object) in the response. The response also contains
    # function logs and error messages, if any exist. For more information
    # about testing functions, see [Testing
    # functions](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/managing-functions.html#test-function)
    # in the *Amazon CloudFront Developer Guide*.
    #
    # To test a function, you provide the function's name and version
    # (`ETag` value) along with the event object. To get the function's name
    # and version, you can use `ListFunctions` and `DescribeFunction`.
    def test_function(input : TestFunctionRequest) : TestFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "TestFunctionRequest", "name"))), "/test"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "TestFunction", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return TestFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchFunctionExists"  then raise NoSuchFunctionExists.from_response(response, body)
      when "TestFunctionFailed"    then raise TestFunctionFailed.from_response(response, body)
      when "UnsupportedOperation"  then raise UnsupportedOperation.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:test_function, ::AWS::CloudFront::TestFunctionRequest, ::AWS::CloudFront::TestFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _test_function_request_parts(input : TestFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "TestFunctionRequest", "name"))), "/test"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "TestFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Remove tags from a CloudFront resource. For more information, see
    # [Tagging a
    # distribution](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/tagging.html)
    # in the *Amazon CloudFront Developer Guide*.
    def untag_resource(input : UntagResourceRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/2020-05-31/tagging?Operation=Untag"
      headers = input.make_headers
      body = input.tag_keys.try(&.make_xml_body("TagKeys")) || ""
      response = exec("POST", path, "UntagResource", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      when "InvalidTagging"  then raise InvalidTagging.from_response(response, body)
      when "NoSuchResource"  then raise NoSuchResource.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:untag_resource, ::AWS::CloudFront::UntagResourceRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _untag_resource_request_parts(input : UntagResourceRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/tagging?Operation=Untag"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UntagResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.tag_keys.try(&.make_xml_body("TagKeys")) || "",
        content_type: "application/xml",
      )
    end

    # Updates an Anycast static IP list.
    def update_anycast_ip_list(input : UpdateAnycastIpListRequest) : UpdateAnycastIpListResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/anycast-ip-list/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateAnycastIpListRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateAnycastIpList", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateAnycastIpListResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"  then raise UnsupportedOperation.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_anycast_ip_list, ::AWS::CloudFront::UpdateAnycastIpListRequest, ::AWS::CloudFront::UpdateAnycastIpListResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_anycast_ip_list_request_parts(input : UpdateAnycastIpListRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/anycast-ip-list/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateAnycastIpListRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateAnycastIpList",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates a cache policy configuration.
    #
    # When you update a cache policy configuration, all the fields are
    # updated with the values provided in the request. You cannot update
    # some fields independent of others. To update a cache policy
    # configuration:
    #
    # - Use `GetCachePolicyConfig` to get the current configuration.
    # - Locally modify the fields in the cache policy configuration that you
    #   want to update.
    # - Call `UpdateCachePolicy` by providing the entire cache policy
    #   configuration, including the fields that you modified and those that
    #   you didn't.
    #
    # **Important:**
    #
    # If your minimum TTL is greater than 0, CloudFront will cache content
    # for at least the duration specified in the cache policy's minimum TTL,
    # even if the `Cache-Control: no-cache`, `no-store`, or `private`
    # directives are present in the origin headers.
    def update_cache_policy(input : UpdateCachePolicyRequest) : UpdateCachePolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/cache-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateCachePolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.cache_policy_config.try(&.make_xml_body("CachePolicyConfig")) || ""
      response = exec("PUT", path, "UpdateCachePolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateCachePolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "CachePolicyAlreadyExists"         then raise CachePolicyAlreadyExists.from_response(response, body)
      when "IllegalUpdate"                    then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"           then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                  then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"            then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchCachePolicy"                then raise NoSuchCachePolicy.from_response(response, body)
      when "PreconditionFailed"               then raise PreconditionFailed.from_response(response, body)
      when "TooManyCookiesInCachePolicy"      then raise TooManyCookiesInCachePolicy.from_response(response, body)
      when "TooManyHeadersInCachePolicy"      then raise TooManyHeadersInCachePolicy.from_response(response, body)
      when "TooManyQueryStringsInCachePolicy" then raise TooManyQueryStringsInCachePolicy.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_cache_policy, ::AWS::CloudFront::UpdateCachePolicyRequest, ::AWS::CloudFront::UpdateCachePolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_cache_policy_request_parts(input : UpdateCachePolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/cache-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateCachePolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateCachePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.cache_policy_config.try(&.make_xml_body("CachePolicyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Update an origin access identity.
    def update_cloud_front_origin_access_identity(input : UpdateCloudFrontOriginAccessIdentityRequest) : UpdateCloudFrontOriginAccessIdentityResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-identity/cloudfront/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateCloudFrontOriginAccessIdentityRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = input.cloud_front_origin_access_identity_config.try(&.make_xml_body("CloudFrontOriginAccessIdentityConfig")) || ""
      response = exec("PUT", path, "UpdateCloudFrontOriginAccessIdentity", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateCloudFrontOriginAccessIdentityResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                         then raise AccessDenied.from_response(response, body)
      when "IllegalUpdate"                        then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"               then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                      then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"                then raise InvalidIfMatchVersion.from_response(response, body)
      when "MissingBody"                          then raise MissingBody.from_response(response, body)
      when "NoSuchCloudFrontOriginAccessIdentity" then raise NoSuchCloudFrontOriginAccessIdentity.from_response(response, body)
      when "PreconditionFailed"                   then raise PreconditionFailed.from_response(response, body)
      else                                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_cloud_front_origin_access_identity, ::AWS::CloudFront::UpdateCloudFrontOriginAccessIdentityRequest, ::AWS::CloudFront::UpdateCloudFrontOriginAccessIdentityResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_cloud_front_origin_access_identity_request_parts(input : UpdateCloudFrontOriginAccessIdentityRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-identity/cloudfront/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateCloudFrontOriginAccessIdentityRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateCloudFrontOriginAccessIdentity",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.cloud_front_origin_access_identity_config.try(&.make_xml_body("CloudFrontOriginAccessIdentityConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Updates a connection function.
    def update_connection_function(input : UpdateConnectionFunctionRequest) : UpdateConnectionFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateConnectionFunctionRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateConnectionFunction", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateConnectionFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"            then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"          then raise EntityNotFound.from_response(response, body)
      when "EntitySizeLimitExceeded" then raise EntitySizeLimitExceeded.from_response(response, body)
      when "InvalidArgument"         then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"   then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"      then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"    then raise UnsupportedOperation.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_connection_function, ::AWS::CloudFront::UpdateConnectionFunctionRequest, ::AWS::CloudFront::UpdateConnectionFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_connection_function_request_parts(input : UpdateConnectionFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateConnectionFunctionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateConnectionFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates a connection group.
    def update_connection_group(input : UpdateConnectionGroupRequest) : UpdateConnectionGroupResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateConnectionGroupRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateConnectionGroup", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateConnectionGroupResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityAlreadyExists"   then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"   then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "ResourceInUse"         then raise ResourceInUse.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_connection_group, ::AWS::CloudFront::UpdateConnectionGroupRequest, ::AWS::CloudFront::UpdateConnectionGroupResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_connection_group_request_parts(input : UpdateConnectionGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/connection-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateConnectionGroupRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateConnectionGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates a continuous deployment policy. You can update a continuous
    # deployment policy to enable or disable it, to change the percentage of
    # traffic that it sends to the staging distribution, or to change the
    # staging distribution that it sends traffic to.
    #
    # When you update a continuous deployment policy configuration, all the
    # fields are updated with the values that are provided in the request.
    # You cannot update some fields independent of others. To update a
    # continuous deployment policy configuration:
    #
    # - Use `GetContinuousDeploymentPolicyConfig` to get the current
    #   configuration.
    # - Locally modify the fields in the continuous deployment policy
    #   configuration that you want to update.
    # - Use `UpdateContinuousDeploymentPolicy`, providing the entire
    #   continuous deployment policy configuration, including the fields
    #   that you modified and those that you didn't.
    def update_continuous_deployment_policy(input : UpdateContinuousDeploymentPolicyRequest) : UpdateContinuousDeploymentPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/continuous-deployment-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateContinuousDeploymentPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.continuous_deployment_policy_config.try(&.make_xml_body("ContinuousDeploymentPolicyConfig")) || ""
      response = exec("PUT", path, "UpdateContinuousDeploymentPolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateContinuousDeploymentPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "InconsistentQuantities"           then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                  then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"            then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchContinuousDeploymentPolicy" then raise NoSuchContinuousDeploymentPolicy.from_response(response, body)
      when "PreconditionFailed"               then raise PreconditionFailed.from_response(response, body)
      when "StagingDistributionInUse"         then raise StagingDistributionInUse.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_continuous_deployment_policy, ::AWS::CloudFront::UpdateContinuousDeploymentPolicyRequest, ::AWS::CloudFront::UpdateContinuousDeploymentPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_continuous_deployment_policy_request_parts(input : UpdateContinuousDeploymentPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/continuous-deployment-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateContinuousDeploymentPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateContinuousDeploymentPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.continuous_deployment_policy_config.try(&.make_xml_body("ContinuousDeploymentPolicyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Updates the configuration for a CloudFront distribution.
    #
    # The update process includes getting the current distribution
    # configuration, updating it to make your changes, and then submitting
    # an `UpdateDistribution` request to make the updates.
    #
    # **To update a web distribution using the CloudFront API**
    #
    # - Use `GetDistributionConfig` to get the current configuration,
    #   including the version identifier (`ETag`).
    # - Update the distribution configuration that was returned in the
    #   response. Note the following important requirements and
    #   restrictions: - You must copy the `ETag` field value from the
    #   response. (You'll use it for the `IfMatch` parameter in your
    #   request.) Then, remove the `ETag` field from the distribution
    #   configuration. - You can't change the value of `CallerReference`.
    # - Submit an `UpdateDistribution` request, providing the updated
    #   distribution configuration. The new configuration replaces the
    #   existing configuration. The values that you specify in an
    #   `UpdateDistribution` request are not merged into your existing
    #   configuration. Make sure to include all fields: the ones that you
    #   modified and also the ones that you didn't.
    def update_distribution(input : UpdateDistributionRequest) : UpdateDistributionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateDistributionRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = input.distribution_config.try(&.make_xml_body("DistributionConfig")) || ""
      response = exec("PUT", path, "UpdateDistribution", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateDistributionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                                  then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"                                            then raise CNAMEAlreadyExists.from_response(response, body)
      when "ContinuousDeploymentPolicyInUse"                               then raise ContinuousDeploymentPolicyInUse.from_response(response, body)
      when "EntityLimitExceeded"                                           then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"                                                then raise EntityNotFound.from_response(response, body)
      when "IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior" then raise IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior.from_response(response, body)
      when "IllegalOriginAccessConfiguration"                              then raise IllegalOriginAccessConfiguration.from_response(response, body)
      when "IllegalUpdate"                                                 then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"                                        then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                                               then raise InvalidArgument.from_response(response, body)
      when "InvalidDefaultRootObject"                                      then raise InvalidDefaultRootObject.from_response(response, body)
      when "InvalidDomainNameForOriginAccessControl"                       then raise InvalidDomainNameForOriginAccessControl.from_response(response, body)
      when "InvalidErrorCode"                                              then raise InvalidErrorCode.from_response(response, body)
      when "InvalidForwardCookies"                                         then raise InvalidForwardCookies.from_response(response, body)
      when "InvalidFunctionAssociation"                                    then raise InvalidFunctionAssociation.from_response(response, body)
      when "InvalidGeoRestrictionParameter"                                then raise InvalidGeoRestrictionParameter.from_response(response, body)
      when "InvalidHeadersForS3Origin"                                     then raise InvalidHeadersForS3Origin.from_response(response, body)
      when "InvalidIfMatchVersion"                                         then raise InvalidIfMatchVersion.from_response(response, body)
      when "InvalidLambdaFunctionAssociation"                              then raise InvalidLambdaFunctionAssociation.from_response(response, body)
      when "InvalidLocationCode"                                           then raise InvalidLocationCode.from_response(response, body)
      when "InvalidMinimumProtocolVersion"                                 then raise InvalidMinimumProtocolVersion.from_response(response, body)
      when "InvalidOriginAccessControl"                                    then raise InvalidOriginAccessControl.from_response(response, body)
      when "InvalidOriginAccessIdentity"                                   then raise InvalidOriginAccessIdentity.from_response(response, body)
      when "InvalidOriginKeepaliveTimeout"                                 then raise InvalidOriginKeepaliveTimeout.from_response(response, body)
      when "InvalidOriginReadTimeout"                                      then raise InvalidOriginReadTimeout.from_response(response, body)
      when "InvalidQueryStringParameters"                                  then raise InvalidQueryStringParameters.from_response(response, body)
      when "InvalidRelativePath"                                           then raise InvalidRelativePath.from_response(response, body)
      when "InvalidRequiredProtocol"                                       then raise InvalidRequiredProtocol.from_response(response, body)
      when "InvalidResponseCode"                                           then raise InvalidResponseCode.from_response(response, body)
      when "InvalidTTLOrder"                                               then raise InvalidTTLOrder.from_response(response, body)
      when "InvalidViewerCertificate"                                      then raise InvalidViewerCertificate.from_response(response, body)
      when "InvalidWebACLId"                                               then raise InvalidWebACLId.from_response(response, body)
      when "MissingBody"                                                   then raise MissingBody.from_response(response, body)
      when "NoSuchCachePolicy"                                             then raise NoSuchCachePolicy.from_response(response, body)
      when "NoSuchContinuousDeploymentPolicy"                              then raise NoSuchContinuousDeploymentPolicy.from_response(response, body)
      when "NoSuchDistribution"                                            then raise NoSuchDistribution.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig"                              then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      when "NoSuchOrigin"                                                  then raise NoSuchOrigin.from_response(response, body)
      when "NoSuchOriginRequestPolicy"                                     then raise NoSuchOriginRequestPolicy.from_response(response, body)
      when "NoSuchRealtimeLogConfig"                                       then raise NoSuchRealtimeLogConfig.from_response(response, body)
      when "NoSuchResponseHeadersPolicy"                                   then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      when "PreconditionFailed"                                            then raise PreconditionFailed.from_response(response, body)
      when "RealtimeLogConfigOwnerMismatch"                                then raise RealtimeLogConfigOwnerMismatch.from_response(response, body)
      when "StagingDistributionInUse"                                      then raise StagingDistributionInUse.from_response(response, body)
      when "TooManyCacheBehaviors"                                         then raise TooManyCacheBehaviors.from_response(response, body)
      when "TooManyCertificates"                                           then raise TooManyCertificates.from_response(response, body)
      when "TooManyCookieNamesInWhiteList"                                 then raise TooManyCookieNamesInWhiteList.from_response(response, body)
      when "TooManyDistributionCNAMEs"                                     then raise TooManyDistributionCNAMEs.from_response(response, body)
      when "TooManyDistributionsAssociatedToCachePolicy"                   then raise TooManyDistributionsAssociatedToCachePolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToFieldLevelEncryptionConfig"    then raise TooManyDistributionsAssociatedToFieldLevelEncryptionConfig.from_response(response, body)
      when "TooManyDistributionsAssociatedToKeyGroup"                      then raise TooManyDistributionsAssociatedToKeyGroup.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginAccessControl"           then raise TooManyDistributionsAssociatedToOriginAccessControl.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginRequestPolicy"           then raise TooManyDistributionsAssociatedToOriginRequestPolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToResponseHeadersPolicy"         then raise TooManyDistributionsAssociatedToResponseHeadersPolicy.from_response(response, body)
      when "TooManyDistributionsWithFunctionAssociations"                  then raise TooManyDistributionsWithFunctionAssociations.from_response(response, body)
      when "TooManyDistributionsWithLambdaAssociations"                    then raise TooManyDistributionsWithLambdaAssociations.from_response(response, body)
      when "TooManyDistributionsWithSingleFunctionARN"                     then raise TooManyDistributionsWithSingleFunctionARN.from_response(response, body)
      when "TooManyFunctionAssociations"                                   then raise TooManyFunctionAssociations.from_response(response, body)
      when "TooManyHeadersInForwardedValues"                               then raise TooManyHeadersInForwardedValues.from_response(response, body)
      when "TooManyKeyGroupsAssociatedToDistribution"                      then raise TooManyKeyGroupsAssociatedToDistribution.from_response(response, body)
      when "TooManyLambdaFunctionAssociations"                             then raise TooManyLambdaFunctionAssociations.from_response(response, body)
      when "TooManyOriginCustomHeaders"                                    then raise TooManyOriginCustomHeaders.from_response(response, body)
      when "TooManyOriginGroupsPerDistribution"                            then raise TooManyOriginGroupsPerDistribution.from_response(response, body)
      when "TooManyOrigins"                                                then raise TooManyOrigins.from_response(response, body)
      when "TooManyQueryStringParameters"                                  then raise TooManyQueryStringParameters.from_response(response, body)
      when "TooManyTrustedSigners"                                         then raise TooManyTrustedSigners.from_response(response, body)
      when "TrustedKeyGroupDoesNotExist"                                   then raise TrustedKeyGroupDoesNotExist.from_response(response, body)
      when "TrustedSignerDoesNotExist"                                     then raise TrustedSignerDoesNotExist.from_response(response, body)
      else                                                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_distribution, ::AWS::CloudFront::UpdateDistributionRequest, ::AWS::CloudFront::UpdateDistributionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_distribution_request_parts(input : UpdateDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateDistributionRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.distribution_config.try(&.make_xml_body("DistributionConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Updates a distribution tenant.
    def update_distribution_tenant(input : UpdateDistributionTenantRequest) : UpdateDistributionTenantResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateDistributionTenantRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateDistributionTenant", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateDistributionTenantResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"    then raise CNAMEAlreadyExists.from_response(response, body)
      when "EntityAlreadyExists"   then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"   then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidAssociation"    then raise InvalidAssociation.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_distribution_tenant, ::AWS::CloudFront::UpdateDistributionTenantRequest, ::AWS::CloudFront::UpdateDistributionTenantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_distribution_tenant_request_parts(input : UpdateDistributionTenantRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution-tenant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateDistributionTenantRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateDistributionTenant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Copies the staging distribution's configuration to its corresponding
    # primary distribution. The primary distribution retains its `Aliases`
    # (also known as alternate domain names or CNAMEs) and
    # `ContinuousDeploymentPolicyId` value, but otherwise its configuration
    # is overwritten to match the staging distribution.
    #
    # You can use this operation in a continuous deployment workflow after
    # you have tested configuration changes on the staging distribution.
    # After using a continuous deployment policy to move a portion of your
    # domain name's traffic to the staging distribution and verifying that
    # it works as intended, you can use this operation to copy the staging
    # distribution's configuration to the primary distribution. This action
    # will disable the continuous deployment policy and move your domain's
    # traffic back to the primary distribution.
    #
    # This API operation requires the following IAM permissions:
    #
    # - [GetDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_GetDistribution.html)
    # - [UpdateDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_UpdateDistribution.html)
    def update_distribution_with_staging_config(input : UpdateDistributionWithStagingConfigRequest) : UpdateDistributionWithStagingConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateDistributionWithStagingConfigRequest", "id"))), "/promote-staging-config"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("PUT", path, "UpdateDistributionWithStagingConfig", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true), endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateDistributionWithStagingConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                                  then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"                                            then raise CNAMEAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"                                           then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"                                                then raise EntityNotFound.from_response(response, body)
      when "IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior" then raise IllegalFieldLevelEncryptionConfigAssociationWithCacheBehavior.from_response(response, body)
      when "IllegalUpdate"                                                 then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"                                        then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                                               then raise InvalidArgument.from_response(response, body)
      when "InvalidDefaultRootObject"                                      then raise InvalidDefaultRootObject.from_response(response, body)
      when "InvalidErrorCode"                                              then raise InvalidErrorCode.from_response(response, body)
      when "InvalidForwardCookies"                                         then raise InvalidForwardCookies.from_response(response, body)
      when "InvalidFunctionAssociation"                                    then raise InvalidFunctionAssociation.from_response(response, body)
      when "InvalidGeoRestrictionParameter"                                then raise InvalidGeoRestrictionParameter.from_response(response, body)
      when "InvalidHeadersForS3Origin"                                     then raise InvalidHeadersForS3Origin.from_response(response, body)
      when "InvalidIfMatchVersion"                                         then raise InvalidIfMatchVersion.from_response(response, body)
      when "InvalidLambdaFunctionAssociation"                              then raise InvalidLambdaFunctionAssociation.from_response(response, body)
      when "InvalidLocationCode"                                           then raise InvalidLocationCode.from_response(response, body)
      when "InvalidMinimumProtocolVersion"                                 then raise InvalidMinimumProtocolVersion.from_response(response, body)
      when "InvalidOriginAccessControl"                                    then raise InvalidOriginAccessControl.from_response(response, body)
      when "InvalidOriginAccessIdentity"                                   then raise InvalidOriginAccessIdentity.from_response(response, body)
      when "InvalidOriginKeepaliveTimeout"                                 then raise InvalidOriginKeepaliveTimeout.from_response(response, body)
      when "InvalidOriginReadTimeout"                                      then raise InvalidOriginReadTimeout.from_response(response, body)
      when "InvalidQueryStringParameters"                                  then raise InvalidQueryStringParameters.from_response(response, body)
      when "InvalidRelativePath"                                           then raise InvalidRelativePath.from_response(response, body)
      when "InvalidRequiredProtocol"                                       then raise InvalidRequiredProtocol.from_response(response, body)
      when "InvalidResponseCode"                                           then raise InvalidResponseCode.from_response(response, body)
      when "InvalidTTLOrder"                                               then raise InvalidTTLOrder.from_response(response, body)
      when "InvalidViewerCertificate"                                      then raise InvalidViewerCertificate.from_response(response, body)
      when "InvalidWebACLId"                                               then raise InvalidWebACLId.from_response(response, body)
      when "MissingBody"                                                   then raise MissingBody.from_response(response, body)
      when "NoSuchCachePolicy"                                             then raise NoSuchCachePolicy.from_response(response, body)
      when "NoSuchDistribution"                                            then raise NoSuchDistribution.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig"                              then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      when "NoSuchOrigin"                                                  then raise NoSuchOrigin.from_response(response, body)
      when "NoSuchOriginRequestPolicy"                                     then raise NoSuchOriginRequestPolicy.from_response(response, body)
      when "NoSuchRealtimeLogConfig"                                       then raise NoSuchRealtimeLogConfig.from_response(response, body)
      when "NoSuchResponseHeadersPolicy"                                   then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      when "PreconditionFailed"                                            then raise PreconditionFailed.from_response(response, body)
      when "RealtimeLogConfigOwnerMismatch"                                then raise RealtimeLogConfigOwnerMismatch.from_response(response, body)
      when "TooManyCacheBehaviors"                                         then raise TooManyCacheBehaviors.from_response(response, body)
      when "TooManyCertificates"                                           then raise TooManyCertificates.from_response(response, body)
      when "TooManyCookieNamesInWhiteList"                                 then raise TooManyCookieNamesInWhiteList.from_response(response, body)
      when "TooManyDistributionCNAMEs"                                     then raise TooManyDistributionCNAMEs.from_response(response, body)
      when "TooManyDistributionsAssociatedToCachePolicy"                   then raise TooManyDistributionsAssociatedToCachePolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToFieldLevelEncryptionConfig"    then raise TooManyDistributionsAssociatedToFieldLevelEncryptionConfig.from_response(response, body)
      when "TooManyDistributionsAssociatedToKeyGroup"                      then raise TooManyDistributionsAssociatedToKeyGroup.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginAccessControl"           then raise TooManyDistributionsAssociatedToOriginAccessControl.from_response(response, body)
      when "TooManyDistributionsAssociatedToOriginRequestPolicy"           then raise TooManyDistributionsAssociatedToOriginRequestPolicy.from_response(response, body)
      when "TooManyDistributionsAssociatedToResponseHeadersPolicy"         then raise TooManyDistributionsAssociatedToResponseHeadersPolicy.from_response(response, body)
      when "TooManyDistributionsWithFunctionAssociations"                  then raise TooManyDistributionsWithFunctionAssociations.from_response(response, body)
      when "TooManyDistributionsWithLambdaAssociations"                    then raise TooManyDistributionsWithLambdaAssociations.from_response(response, body)
      when "TooManyDistributionsWithSingleFunctionARN"                     then raise TooManyDistributionsWithSingleFunctionARN.from_response(response, body)
      when "TooManyFunctionAssociations"                                   then raise TooManyFunctionAssociations.from_response(response, body)
      when "TooManyHeadersInForwardedValues"                               then raise TooManyHeadersInForwardedValues.from_response(response, body)
      when "TooManyKeyGroupsAssociatedToDistribution"                      then raise TooManyKeyGroupsAssociatedToDistribution.from_response(response, body)
      when "TooManyLambdaFunctionAssociations"                             then raise TooManyLambdaFunctionAssociations.from_response(response, body)
      when "TooManyOriginCustomHeaders"                                    then raise TooManyOriginCustomHeaders.from_response(response, body)
      when "TooManyOriginGroupsPerDistribution"                            then raise TooManyOriginGroupsPerDistribution.from_response(response, body)
      when "TooManyOrigins"                                                then raise TooManyOrigins.from_response(response, body)
      when "TooManyQueryStringParameters"                                  then raise TooManyQueryStringParameters.from_response(response, body)
      when "TooManyTrustedSigners"                                         then raise TooManyTrustedSigners.from_response(response, body)
      when "TrustedKeyGroupDoesNotExist"                                   then raise TrustedKeyGroupDoesNotExist.from_response(response, body)
      when "TrustedSignerDoesNotExist"                                     then raise TrustedSignerDoesNotExist.from_response(response, body)
      else                                                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_distribution_with_staging_config, ::AWS::CloudFront::UpdateDistributionWithStagingConfigRequest, ::AWS::CloudFront::UpdateDistributionWithStagingConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_distribution_with_staging_config_request_parts(input : UpdateDistributionWithStagingConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateDistributionWithStagingConfigRequest", "id"))), "/promote-staging-config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateDistributionWithStagingConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: nil,
      )
    end

    # **Note:**
    #
    # We recommend that you use the `UpdateDomainAssociation` API operation
    # to move a domain association, as it supports both standard
    # distributions and distribution tenants.
    # [AssociateAlias](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_AssociateAlias.html)
    # performs similar checks but only supports standard distributions.
    #
    # Moves a domain from its current standard distribution or distribution
    # tenant to another one.
    #
    # You must first disable the source distribution (standard distribution
    # or distribution tenant) and then separately call this operation to
    # move the domain to another target distribution (standard distribution
    # or distribution tenant).
    #
    # To use this operation, specify the domain and the ID of the target
    # resource (standard distribution or distribution tenant). For more
    # information, including how to set up the target resource,
    # prerequisites that you must complete, and other restrictions, see
    # [Moving an alternate domain name to a different standard distribution
    # or distribution
    # tenant](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/CNAMEs.html#alternate-domain-names-move)
    # in the *Amazon CloudFront Developer Guide*.
    def update_domain_association(input : UpdateDomainAssociationRequest) : UpdateDomainAssociationResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/domain-association"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "UpdateDomainAssociation", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateDomainAssociationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityLimitExceeded"   then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "IllegalUpdate"         then raise IllegalUpdate.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidAssociation"    then raise InvalidAssociation.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_domain_association, ::AWS::CloudFront::UpdateDomainAssociationRequest, ::AWS::CloudFront::UpdateDomainAssociationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_domain_association_request_parts(input : UpdateDomainAssociationRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/domain-association"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateDomainAssociation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Update a field-level encryption configuration.
    def update_field_level_encryption_config(input : UpdateFieldLevelEncryptionConfigRequest) : UpdateFieldLevelEncryptionConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateFieldLevelEncryptionConfigRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = input.field_level_encryption_config.try(&.make_xml_body("FieldLevelEncryptionConfig")) || ""
      response = exec("PUT", path, "UpdateFieldLevelEncryptionConfig", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateFieldLevelEncryptionConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                   then raise AccessDenied.from_response(response, body)
      when "IllegalUpdate"                                  then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"                         then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                                then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"                          then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchFieldLevelEncryptionConfig"               then raise NoSuchFieldLevelEncryptionConfig.from_response(response, body)
      when "NoSuchFieldLevelEncryptionProfile"              then raise NoSuchFieldLevelEncryptionProfile.from_response(response, body)
      when "PreconditionFailed"                             then raise PreconditionFailed.from_response(response, body)
      when "QueryArgProfileEmpty"                           then raise QueryArgProfileEmpty.from_response(response, body)
      when "TooManyFieldLevelEncryptionContentTypeProfiles" then raise TooManyFieldLevelEncryptionContentTypeProfiles.from_response(response, body)
      when "TooManyFieldLevelEncryptionQueryArgProfiles"    then raise TooManyFieldLevelEncryptionQueryArgProfiles.from_response(response, body)
      else                                                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_field_level_encryption_config, ::AWS::CloudFront::UpdateFieldLevelEncryptionConfigRequest, ::AWS::CloudFront::UpdateFieldLevelEncryptionConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_field_level_encryption_config_request_parts(input : UpdateFieldLevelEncryptionConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateFieldLevelEncryptionConfigRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateFieldLevelEncryptionConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.field_level_encryption_config.try(&.make_xml_body("FieldLevelEncryptionConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Update a field-level encryption profile.
    def update_field_level_encryption_profile(input : UpdateFieldLevelEncryptionProfileRequest) : UpdateFieldLevelEncryptionProfileResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption-profile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateFieldLevelEncryptionProfileRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = input.field_level_encryption_profile_config.try(&.make_xml_body("FieldLevelEncryptionProfileConfig")) || ""
      response = exec("PUT", path, "UpdateFieldLevelEncryptionProfile", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateFieldLevelEncryptionProfileResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                  then raise AccessDenied.from_response(response, body)
      when "FieldLevelEncryptionProfileAlreadyExists"      then raise FieldLevelEncryptionProfileAlreadyExists.from_response(response, body)
      when "FieldLevelEncryptionProfileSizeExceeded"       then raise FieldLevelEncryptionProfileSizeExceeded.from_response(response, body)
      when "IllegalUpdate"                                 then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"                        then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                               then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"                         then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchFieldLevelEncryptionProfile"             then raise NoSuchFieldLevelEncryptionProfile.from_response(response, body)
      when "NoSuchPublicKey"                               then raise NoSuchPublicKey.from_response(response, body)
      when "PreconditionFailed"                            then raise PreconditionFailed.from_response(response, body)
      when "TooManyFieldLevelEncryptionEncryptionEntities" then raise TooManyFieldLevelEncryptionEncryptionEntities.from_response(response, body)
      when "TooManyFieldLevelEncryptionFieldPatterns"      then raise TooManyFieldLevelEncryptionFieldPatterns.from_response(response, body)
      else                                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_field_level_encryption_profile, ::AWS::CloudFront::UpdateFieldLevelEncryptionProfileRequest, ::AWS::CloudFront::UpdateFieldLevelEncryptionProfileResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_field_level_encryption_profile_request_parts(input : UpdateFieldLevelEncryptionProfileRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/field-level-encryption-profile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateFieldLevelEncryptionProfileRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateFieldLevelEncryptionProfile",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.field_level_encryption_profile_config.try(&.make_xml_body("FieldLevelEncryptionProfileConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Updates a CloudFront function.
    #
    # You can update a function's code or the comment that describes the
    # function. You cannot update a function's name.
    #
    # To update a function, you provide the function's name and version
    # (`ETag` value) along with the updated function code. To get the name
    # and version, you can use `ListFunctions` and `DescribeFunction`.
    def update_function(input : UpdateFunctionRequest) : UpdateFunctionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "UpdateFunctionRequest", "name")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateFunction", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateFunctionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "FunctionSizeLimitExceeded" then raise FunctionSizeLimitExceeded.from_response(response, body)
      when "InvalidArgument"           then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"     then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchFunctionExists"      then raise NoSuchFunctionExists.from_response(response, body)
      when "PreconditionFailed"        then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"      then raise UnsupportedOperation.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_function, ::AWS::CloudFront::UpdateFunctionRequest, ::AWS::CloudFront::UpdateFunctionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_function_request_parts(input : UpdateFunctionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/function/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "UpdateFunctionRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateFunction",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates a key group.
    #
    # When you update a key group, all the fields are updated with the
    # values provided in the request. You cannot update some fields
    # independent of others. To update a key group:
    #
    # - Get the current key group with `GetKeyGroup` or `GetKeyGroupConfig`.
    # - Locally modify the fields in the key group that you want to update.
    #   For example, add or remove public key IDs.
    # - Call `UpdateKeyGroup` with the entire key group object, including
    #   the fields that you modified and those that you didn't.
    def update_key_group(input : UpdateKeyGroupRequest) : UpdateKeyGroupResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateKeyGroupRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.key_group_config.try(&.make_xml_body("KeyGroupConfig")) || ""
      response = exec("PUT", path, "UpdateKeyGroup", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateKeyGroupResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"             then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"       then raise InvalidIfMatchVersion.from_response(response, body)
      when "KeyGroupAlreadyExists"       then raise KeyGroupAlreadyExists.from_response(response, body)
      when "NoSuchResource"              then raise NoSuchResource.from_response(response, body)
      when "PreconditionFailed"          then raise PreconditionFailed.from_response(response, body)
      when "TooManyPublicKeysInKeyGroup" then raise TooManyPublicKeysInKeyGroup.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_key_group, ::AWS::CloudFront::UpdateKeyGroupRequest, ::AWS::CloudFront::UpdateKeyGroupResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_key_group_request_parts(input : UpdateKeyGroupRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-group/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateKeyGroupRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateKeyGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.key_group_config.try(&.make_xml_body("KeyGroupConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Specifies the key value store to update.
    def update_key_value_store(input : UpdateKeyValueStoreRequest) : UpdateKeyValueStoreResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-value-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "UpdateKeyValueStoreRequest", "name")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateKeyValueStore", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateKeyValueStoreResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"  then raise UnsupportedOperation.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_key_value_store, ::AWS::CloudFront::UpdateKeyValueStoreRequest, ::AWS::CloudFront::UpdateKeyValueStoreResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_key_value_store_request_parts(input : UpdateKeyValueStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/key-value-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "UpdateKeyValueStoreRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateKeyValueStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates a CloudFront origin access control.
    def update_origin_access_control(input : UpdateOriginAccessControlRequest) : UpdateOriginAccessControlResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-control/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateOriginAccessControlRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = input.origin_access_control_config.try(&.make_xml_body("OriginAccessControlConfig")) || ""
      response = exec("PUT", path, "UpdateOriginAccessControl", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateOriginAccessControlResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                     then raise AccessDenied.from_response(response, body)
      when "IllegalUpdate"                    then raise IllegalUpdate.from_response(response, body)
      when "InvalidArgument"                  then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"            then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchOriginAccessControl"        then raise NoSuchOriginAccessControl.from_response(response, body)
      when "OriginAccessControlAlreadyExists" then raise OriginAccessControlAlreadyExists.from_response(response, body)
      when "PreconditionFailed"               then raise PreconditionFailed.from_response(response, body)
      else                                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_origin_access_control, ::AWS::CloudFront::UpdateOriginAccessControlRequest, ::AWS::CloudFront::UpdateOriginAccessControlResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_origin_access_control_request_parts(input : UpdateOriginAccessControlRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-access-control/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateOriginAccessControlRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateOriginAccessControl",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.origin_access_control_config.try(&.make_xml_body("OriginAccessControlConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Updates an origin request policy configuration.
    #
    # When you update an origin request policy configuration, all the fields
    # are updated with the values provided in the request. You cannot update
    # some fields independent of others. To update an origin request policy
    # configuration:
    #
    # - Use `GetOriginRequestPolicyConfig` to get the current configuration.
    # - Locally modify the fields in the origin request policy configuration
    #   that you want to update.
    # - Call `UpdateOriginRequestPolicy` by providing the entire origin
    #   request policy configuration, including the fields that you modified
    #   and those that you didn't.
    def update_origin_request_policy(input : UpdateOriginRequestPolicyRequest) : UpdateOriginRequestPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-request-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateOriginRequestPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.origin_request_policy_config.try(&.make_xml_body("OriginRequestPolicyConfig")) || ""
      response = exec("PUT", path, "UpdateOriginRequestPolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateOriginRequestPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                             then raise AccessDenied.from_response(response, body)
      when "IllegalUpdate"                            then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"                   then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                          then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"                    then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchOriginRequestPolicy"                then raise NoSuchOriginRequestPolicy.from_response(response, body)
      when "OriginRequestPolicyAlreadyExists"         then raise OriginRequestPolicyAlreadyExists.from_response(response, body)
      when "PreconditionFailed"                       then raise PreconditionFailed.from_response(response, body)
      when "TooManyCookiesInOriginRequestPolicy"      then raise TooManyCookiesInOriginRequestPolicy.from_response(response, body)
      when "TooManyHeadersInOriginRequestPolicy"      then raise TooManyHeadersInOriginRequestPolicy.from_response(response, body)
      when "TooManyQueryStringsInOriginRequestPolicy" then raise TooManyQueryStringsInOriginRequestPolicy.from_response(response, body)
      else                                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_origin_request_policy, ::AWS::CloudFront::UpdateOriginRequestPolicyRequest, ::AWS::CloudFront::UpdateOriginRequestPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_origin_request_policy_request_parts(input : UpdateOriginRequestPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/origin-request-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateOriginRequestPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateOriginRequestPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.origin_request_policy_config.try(&.make_xml_body("OriginRequestPolicyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Update public key information. Note that the only value you can change
    # is the comment.
    def update_public_key(input : UpdatePublicKeyRequest) : UpdatePublicKeyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/public-key/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdatePublicKeyRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = input.public_key_config.try(&.make_xml_body("PublicKeyConfig")) || ""
      response = exec("PUT", path, "UpdatePublicKey", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdatePublicKeyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                         then raise AccessDenied.from_response(response, body)
      when "CannotChangeImmutablePublicKeyFields" then raise CannotChangeImmutablePublicKeyFields.from_response(response, body)
      when "IllegalUpdate"                        then raise IllegalUpdate.from_response(response, body)
      when "InvalidArgument"                      then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"                then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchPublicKey"                      then raise NoSuchPublicKey.from_response(response, body)
      when "PreconditionFailed"                   then raise PreconditionFailed.from_response(response, body)
      else                                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_public_key, ::AWS::CloudFront::UpdatePublicKeyRequest, ::AWS::CloudFront::UpdatePublicKeyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_public_key_request_parts(input : UpdatePublicKeyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/public-key/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdatePublicKeyRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdatePublicKey",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.public_key_config.try(&.make_xml_body("PublicKeyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Updates a real-time log configuration.
    #
    # When you update a real-time log configuration, all the parameters are
    # updated with the values provided in the request. You cannot update
    # some parameters independent of others. To update a real-time log
    # configuration:
    #
    # - Call `GetRealtimeLogConfig` to get the current real-time log
    #   configuration.
    # - Locally modify the parameters in the real-time log configuration
    #   that you want to update.
    # - Call this API (`UpdateRealtimeLogConfig`) by providing the entire
    #   real-time log configuration, including the parameters that you
    #   modified and those that you didn't.
    #
    # You cannot update a real-time log configuration's `Name` or `ARN`.
    def update_realtime_log_config(input : UpdateRealtimeLogConfigRequest) : UpdateRealtimeLogConfigResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/realtime-log-config"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateRealtimeLogConfig", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateRealtimeLogConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"            then raise AccessDenied.from_response(response, body)
      when "InvalidArgument"         then raise InvalidArgument.from_response(response, body)
      when "NoSuchRealtimeLogConfig" then raise NoSuchRealtimeLogConfig.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_realtime_log_config, ::AWS::CloudFront::UpdateRealtimeLogConfigRequest, ::AWS::CloudFront::UpdateRealtimeLogConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_realtime_log_config_request_parts(input : UpdateRealtimeLogConfigRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/realtime-log-config"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateRealtimeLogConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates a response headers policy.
    #
    # When you update a response headers policy, the entire policy is
    # replaced. You cannot update some policy fields independent of others.
    # To update a response headers policy configuration:
    #
    # - Use `GetResponseHeadersPolicyConfig` to get the current policy's
    #   configuration.
    # - Modify the fields in the response headers policy configuration that
    #   you want to update.
    # - Call `UpdateResponseHeadersPolicy`, providing the entire response
    #   headers policy configuration, including the fields that you modified
    #   and those that you didn't.
    def update_response_headers_policy(input : UpdateResponseHeadersPolicyRequest) : UpdateResponseHeadersPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/response-headers-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateResponseHeadersPolicyRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.response_headers_policy_config.try(&.make_xml_body("ResponseHeadersPolicyConfig")) || ""
      response = exec("PUT", path, "UpdateResponseHeadersPolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateResponseHeadersPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                                then raise AccessDenied.from_response(response, body)
      when "IllegalUpdate"                               then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"                      then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                             then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"                       then raise InvalidIfMatchVersion.from_response(response, body)
      when "NoSuchResponseHeadersPolicy"                 then raise NoSuchResponseHeadersPolicy.from_response(response, body)
      when "PreconditionFailed"                          then raise PreconditionFailed.from_response(response, body)
      when "ResponseHeadersPolicyAlreadyExists"          then raise ResponseHeadersPolicyAlreadyExists.from_response(response, body)
      when "TooLongCSPInResponseHeadersPolicy"           then raise TooLongCSPInResponseHeadersPolicy.from_response(response, body)
      when "TooManyCustomHeadersInResponseHeadersPolicy" then raise TooManyCustomHeadersInResponseHeadersPolicy.from_response(response, body)
      when "TooManyRemoveHeadersInResponseHeadersPolicy" then raise TooManyRemoveHeadersInResponseHeadersPolicy.from_response(response, body)
      else                                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_response_headers_policy, ::AWS::CloudFront::UpdateResponseHeadersPolicyRequest, ::AWS::CloudFront::UpdateResponseHeadersPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_response_headers_policy_request_parts(input : UpdateResponseHeadersPolicyRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/response-headers-policy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateResponseHeadersPolicyRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateResponseHeadersPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.response_headers_policy_config.try(&.make_xml_body("ResponseHeadersPolicyConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Update a streaming distribution.
    def update_streaming_distribution(input : UpdateStreamingDistributionRequest) : UpdateStreamingDistributionResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/streaming-distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateStreamingDistributionRequest", "id"))), "/config"}.join("")
      headers = input.make_headers
      body = input.streaming_distribution_config.try(&.make_xml_body("StreamingDistributionConfig")) || ""
      response = exec("PUT", path, "UpdateStreamingDistribution", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateStreamingDistributionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                       then raise AccessDenied.from_response(response, body)
      when "CNAMEAlreadyExists"                 then raise CNAMEAlreadyExists.from_response(response, body)
      when "IllegalUpdate"                      then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"             then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"                    then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"              then raise InvalidIfMatchVersion.from_response(response, body)
      when "InvalidOriginAccessControl"         then raise InvalidOriginAccessControl.from_response(response, body)
      when "InvalidOriginAccessIdentity"        then raise InvalidOriginAccessIdentity.from_response(response, body)
      when "MissingBody"                        then raise MissingBody.from_response(response, body)
      when "NoSuchStreamingDistribution"        then raise NoSuchStreamingDistribution.from_response(response, body)
      when "PreconditionFailed"                 then raise PreconditionFailed.from_response(response, body)
      when "TooManyStreamingDistributionCNAMEs" then raise TooManyStreamingDistributionCNAMEs.from_response(response, body)
      when "TooManyTrustedSigners"              then raise TooManyTrustedSigners.from_response(response, body)
      when "TrustedSignerDoesNotExist"          then raise TrustedSignerDoesNotExist.from_response(response, body)
      else                                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_streaming_distribution, ::AWS::CloudFront::UpdateStreamingDistributionRequest, ::AWS::CloudFront::UpdateStreamingDistributionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_streaming_distribution_request_parts(input : UpdateStreamingDistributionRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/streaming-distribution/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateStreamingDistributionRequest", "id"))), "/config"}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateStreamingDistribution",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.streaming_distribution_config.try(&.make_xml_body("StreamingDistributionConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Updates a trust store.
    def update_trust_store(input : UpdateTrustStoreRequest) : UpdateTrustStoreResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/trust-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateTrustStoreRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.ca_certificates_bundle_source.try { |__u| ::String.build { |__io| __b = ::XML::Builder.new(__io); __b.start_document("1.0", "UTF-8"); CaCertificatesBundleSource.to_xml(__u, __b, "CaCertificatesBundleSource", ::Hash{"xmlns" => "http://cloudfront.amazonaws.com/doc/2020-05-31/"}); __b.end_document } } || ""
      response = exec("PUT", path, "UpdateTrustStore", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateTrustStoreResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"          then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"        then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument"       then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion" then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"    then raise PreconditionFailed.from_response(response, body)
      else                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_trust_store, ::AWS::CloudFront::UpdateTrustStoreRequest, ::AWS::CloudFront::UpdateTrustStoreResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_trust_store_request_parts(input : UpdateTrustStoreRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/trust-store/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateTrustStoreRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateTrustStore",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.ca_certificates_bundle_source.try { |__u| ::String.build { |__io| __b = ::XML::Builder.new(__io); __b.start_document("1.0", "UTF-8"); CaCertificatesBundleSource.to_xml(__u, __b, "CaCertificatesBundleSource", ::Hash{"xmlns" => "http://cloudfront.amazonaws.com/doc/2020-05-31/"}); __b.end_document } } || "",
        content_type: "application/xml",
      )
    end

    # Update an Amazon CloudFront VPC origin in your account.
    def update_vpc_origin(input : UpdateVpcOriginRequest) : UpdateVpcOriginResponse
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/vpc-origin/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateVpcOriginRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.vpc_origin_endpoint_config.try(&.make_xml_body("VpcOriginEndpointConfig")) || ""
      response = exec("PUT", path, "UpdateVpcOrigin", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return UpdateVpcOriginResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"                 then raise AccessDenied.from_response(response, body)
      when "CannotUpdateEntityWhileInUse" then raise CannotUpdateEntityWhileInUse.from_response(response, body)
      when "EntityAlreadyExists"          then raise EntityAlreadyExists.from_response(response, body)
      when "EntityLimitExceeded"          then raise EntityLimitExceeded.from_response(response, body)
      when "EntityNotFound"               then raise EntityNotFound.from_response(response, body)
      when "IllegalUpdate"                then raise IllegalUpdate.from_response(response, body)
      when "InconsistentQuantities"       then raise InconsistentQuantities.from_response(response, body)
      when "InvalidArgument"              then raise InvalidArgument.from_response(response, body)
      when "InvalidIfMatchVersion"        then raise InvalidIfMatchVersion.from_response(response, body)
      when "PreconditionFailed"           then raise PreconditionFailed.from_response(response, body)
      when "UnsupportedOperation"         then raise UnsupportedOperation.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_vpc_origin, ::AWS::CloudFront::UpdateVpcOriginRequest, ::AWS::CloudFront::UpdateVpcOriginResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_vpc_origin_request_parts(input : UpdateVpcOriginRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2020-05-31/vpc-origin/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateVpcOriginRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateVpcOrigin",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.vpc_origin_endpoint_config.try(&.make_xml_body("VpcOriginEndpointConfig")) || "",
        content_type: "application/xml",
      )
    end

    # Verify the DNS configuration for your domain names. This API operation
    # checks whether your domain name points to the correct routing endpoint
    # of the connection group, such as d111111abcdef8.cloudfront.net. You
    # can use this API operation to troubleshoot and resolve DNS
    # configuration issues.
    def verify_dns_configuration(input : VerifyDnsConfigurationRequest) : VerifyDnsConfigurationResponse
      input.validate! if @config.validate_input?
      path = "/2020-05-31/verify-dns-configuration"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "VerifyDnsConfiguration", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new, static_endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new)
      body = response.body
      return VerifyDnsConfigurationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "AccessDenied"    then raise AccessDenied.from_response(response, body)
      when "EntityNotFound"  then raise EntityNotFound.from_response(response, body)
      when "InvalidArgument" then raise InvalidArgument.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:verify_dns_configuration, ::AWS::CloudFront::VerifyDnsConfigurationRequest, ::AWS::CloudFront::VerifyDnsConfigurationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _verify_dns_configuration_request_parts(input : VerifyDnsConfigurationRequest) : ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2020-05-31/verify-dns-configuration"
      ::AWS::PreparedRequest(::AWS::CloudFront::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "VerifyDnsConfiguration",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CloudFront::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def list_cloud_front_origin_access_identities_pages(input : ListCloudFrontOriginAccessIdentitiesRequest) : ::Iterator(ListCloudFrontOriginAccessIdentitiesResponse)
      Paginators::ListCloudFrontOriginAccessIdentities.new(self, input)
    end

    define_kwargs_overload(:list_cloud_front_origin_access_identities_pages, ListCloudFrontOriginAccessIdentitiesRequest, ::Iterator(ListCloudFrontOriginAccessIdentitiesResponse))

    def list_cloud_front_origin_access_identities_each_item(input : ListCloudFrontOriginAccessIdentitiesRequest) : ::Iterator(CloudFrontOriginAccessIdentitySummary)
      list_cloud_front_origin_access_identities_pages(input).flat_map do |page|
        page.cloud_front_origin_access_identity_list.try(&.items) || ::Array(CloudFrontOriginAccessIdentitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cloud_front_origin_access_identities_each_item, ListCloudFrontOriginAccessIdentitiesRequest, ::Iterator(CloudFrontOriginAccessIdentitySummary))

    def list_connection_functions_pages(input : ListConnectionFunctionsRequest) : ::Iterator(ListConnectionFunctionsResponse)
      Paginators::ListConnectionFunctions.new(self, input)
    end

    define_kwargs_overload(:list_connection_functions_pages, ListConnectionFunctionsRequest, ::Iterator(ListConnectionFunctionsResponse))

    def list_connection_functions_each_item(input : ListConnectionFunctionsRequest) : ::Iterator(ConnectionFunctionSummary)
      list_connection_functions_pages(input).flat_map do |page|
        page.connection_functions || ::Array(ConnectionFunctionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connection_functions_each_item, ListConnectionFunctionsRequest, ::Iterator(ConnectionFunctionSummary))

    def list_connection_groups_pages(input : ListConnectionGroupsRequest) : ::Iterator(ListConnectionGroupsResponse)
      Paginators::ListConnectionGroups.new(self, input)
    end

    define_kwargs_overload(:list_connection_groups_pages, ListConnectionGroupsRequest, ::Iterator(ListConnectionGroupsResponse))

    def list_connection_groups_each_item(input : ListConnectionGroupsRequest) : ::Iterator(ConnectionGroupSummary)
      list_connection_groups_pages(input).flat_map do |page|
        page.connection_groups || ::Array(ConnectionGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connection_groups_each_item, ListConnectionGroupsRequest, ::Iterator(ConnectionGroupSummary))

    def list_distributions_pages(input : ListDistributionsRequest) : ::Iterator(ListDistributionsResponse)
      Paginators::ListDistributions.new(self, input)
    end

    define_kwargs_overload(:list_distributions_pages, ListDistributionsRequest, ::Iterator(ListDistributionsResponse))

    def list_distributions_each_item(input : ListDistributionsRequest) : ::Iterator(DistributionSummary)
      list_distributions_pages(input).flat_map do |page|
        page.distribution_list.try(&.items) || ::Array(DistributionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_distributions_each_item, ListDistributionsRequest, ::Iterator(DistributionSummary))

    def list_distributions_by_connection_function_pages(input : ListDistributionsByConnectionFunctionRequest) : ::Iterator(ListDistributionsByConnectionFunctionResponse)
      Paginators::ListDistributionsByConnectionFunction.new(self, input)
    end

    define_kwargs_overload(:list_distributions_by_connection_function_pages, ListDistributionsByConnectionFunctionRequest, ::Iterator(ListDistributionsByConnectionFunctionResponse))

    def list_distributions_by_connection_function_each_item(input : ListDistributionsByConnectionFunctionRequest) : ::Iterator(DistributionSummary)
      list_distributions_by_connection_function_pages(input).flat_map do |page|
        page.distribution_list.try(&.items) || ::Array(DistributionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_distributions_by_connection_function_each_item, ListDistributionsByConnectionFunctionRequest, ::Iterator(DistributionSummary))

    def list_distributions_by_connection_mode_pages(input : ListDistributionsByConnectionModeRequest) : ::Iterator(ListDistributionsByConnectionModeResponse)
      Paginators::ListDistributionsByConnectionMode.new(self, input)
    end

    define_kwargs_overload(:list_distributions_by_connection_mode_pages, ListDistributionsByConnectionModeRequest, ::Iterator(ListDistributionsByConnectionModeResponse))

    def list_distributions_by_connection_mode_each_item(input : ListDistributionsByConnectionModeRequest) : ::Iterator(DistributionSummary)
      list_distributions_by_connection_mode_pages(input).flat_map do |page|
        page.distribution_list.try(&.items) || ::Array(DistributionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_distributions_by_connection_mode_each_item, ListDistributionsByConnectionModeRequest, ::Iterator(DistributionSummary))

    def list_distributions_by_trust_store_pages(input : ListDistributionsByTrustStoreRequest) : ::Iterator(ListDistributionsByTrustStoreResponse)
      Paginators::ListDistributionsByTrustStore.new(self, input)
    end

    define_kwargs_overload(:list_distributions_by_trust_store_pages, ListDistributionsByTrustStoreRequest, ::Iterator(ListDistributionsByTrustStoreResponse))

    def list_distributions_by_trust_store_each_item(input : ListDistributionsByTrustStoreRequest) : ::Iterator(DistributionSummary)
      list_distributions_by_trust_store_pages(input).flat_map do |page|
        page.distribution_list.try(&.items) || ::Array(DistributionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_distributions_by_trust_store_each_item, ListDistributionsByTrustStoreRequest, ::Iterator(DistributionSummary))

    def list_distribution_tenants_pages(input : ListDistributionTenantsRequest) : ::Iterator(ListDistributionTenantsResponse)
      Paginators::ListDistributionTenants.new(self, input)
    end

    define_kwargs_overload(:list_distribution_tenants_pages, ListDistributionTenantsRequest, ::Iterator(ListDistributionTenantsResponse))

    def list_distribution_tenants_each_item(input : ListDistributionTenantsRequest) : ::Iterator(DistributionTenantSummary)
      list_distribution_tenants_pages(input).flat_map do |page|
        page.distribution_tenant_list || ::Array(DistributionTenantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_distribution_tenants_each_item, ListDistributionTenantsRequest, ::Iterator(DistributionTenantSummary))

    def list_distribution_tenants_by_customization_pages(input : ListDistributionTenantsByCustomizationRequest) : ::Iterator(ListDistributionTenantsByCustomizationResponse)
      Paginators::ListDistributionTenantsByCustomization.new(self, input)
    end

    define_kwargs_overload(:list_distribution_tenants_by_customization_pages, ListDistributionTenantsByCustomizationRequest, ::Iterator(ListDistributionTenantsByCustomizationResponse))

    def list_distribution_tenants_by_customization_each_item(input : ListDistributionTenantsByCustomizationRequest) : ::Iterator(DistributionTenantSummary)
      list_distribution_tenants_by_customization_pages(input).flat_map do |page|
        page.distribution_tenant_list || ::Array(DistributionTenantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_distribution_tenants_by_customization_each_item, ListDistributionTenantsByCustomizationRequest, ::Iterator(DistributionTenantSummary))

    def list_domain_conflicts_pages(input : ListDomainConflictsRequest) : ::Iterator(ListDomainConflictsResponse)
      Paginators::ListDomainConflicts.new(self, input)
    end

    define_kwargs_overload(:list_domain_conflicts_pages, ListDomainConflictsRequest, ::Iterator(ListDomainConflictsResponse))

    def list_domain_conflicts_each_item(input : ListDomainConflictsRequest) : ::Iterator(DomainConflict)
      list_domain_conflicts_pages(input).flat_map do |page|
        page.domain_conflicts || ::Array(DomainConflict?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_conflicts_each_item, ListDomainConflictsRequest, ::Iterator(DomainConflict))

    def list_invalidations_pages(input : ListInvalidationsRequest) : ::Iterator(ListInvalidationsResponse)
      Paginators::ListInvalidations.new(self, input)
    end

    define_kwargs_overload(:list_invalidations_pages, ListInvalidationsRequest, ::Iterator(ListInvalidationsResponse))

    def list_invalidations_each_item(input : ListInvalidationsRequest) : ::Iterator(InvalidationSummary)
      list_invalidations_pages(input).flat_map do |page|
        page.invalidation_list.try(&.items) || ::Array(InvalidationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invalidations_each_item, ListInvalidationsRequest, ::Iterator(InvalidationSummary))

    def list_invalidations_for_distribution_tenant_pages(input : ListInvalidationsForDistributionTenantRequest) : ::Iterator(ListInvalidationsForDistributionTenantResponse)
      Paginators::ListInvalidationsForDistributionTenant.new(self, input)
    end

    define_kwargs_overload(:list_invalidations_for_distribution_tenant_pages, ListInvalidationsForDistributionTenantRequest, ::Iterator(ListInvalidationsForDistributionTenantResponse))

    def list_invalidations_for_distribution_tenant_each_item(input : ListInvalidationsForDistributionTenantRequest) : ::Iterator(InvalidationSummary)
      list_invalidations_for_distribution_tenant_pages(input).flat_map do |page|
        page.invalidation_list.try(&.items) || ::Array(InvalidationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invalidations_for_distribution_tenant_each_item, ListInvalidationsForDistributionTenantRequest, ::Iterator(InvalidationSummary))

    def list_key_value_stores_pages(input : ListKeyValueStoresRequest) : ::Iterator(ListKeyValueStoresResponse)
      Paginators::ListKeyValueStores.new(self, input)
    end

    define_kwargs_overload(:list_key_value_stores_pages, ListKeyValueStoresRequest, ::Iterator(ListKeyValueStoresResponse))

    def list_key_value_stores_each_item(input : ListKeyValueStoresRequest) : ::Iterator(KeyValueStore)
      list_key_value_stores_pages(input).flat_map do |page|
        page.key_value_store_list.try(&.items) || ::Array(KeyValueStore?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_key_value_stores_each_item, ListKeyValueStoresRequest, ::Iterator(KeyValueStore))

    def list_origin_access_controls_pages(input : ListOriginAccessControlsRequest) : ::Iterator(ListOriginAccessControlsResponse)
      Paginators::ListOriginAccessControls.new(self, input)
    end

    define_kwargs_overload(:list_origin_access_controls_pages, ListOriginAccessControlsRequest, ::Iterator(ListOriginAccessControlsResponse))

    def list_origin_access_controls_each_item(input : ListOriginAccessControlsRequest) : ::Iterator(OriginAccessControlSummary)
      list_origin_access_controls_pages(input).flat_map do |page|
        page.origin_access_control_list.try(&.items) || ::Array(OriginAccessControlSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_origin_access_controls_each_item, ListOriginAccessControlsRequest, ::Iterator(OriginAccessControlSummary))

    def list_public_keys_pages(input : ListPublicKeysRequest) : ::Iterator(ListPublicKeysResponse)
      Paginators::ListPublicKeys.new(self, input)
    end

    define_kwargs_overload(:list_public_keys_pages, ListPublicKeysRequest, ::Iterator(ListPublicKeysResponse))

    def list_public_keys_each_item(input : ListPublicKeysRequest) : ::Iterator(PublicKeySummary)
      list_public_keys_pages(input).flat_map do |page|
        page.public_key_list.try(&.items) || ::Array(PublicKeySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_public_keys_each_item, ListPublicKeysRequest, ::Iterator(PublicKeySummary))

    def list_streaming_distributions_pages(input : ListStreamingDistributionsRequest) : ::Iterator(ListStreamingDistributionsResponse)
      Paginators::ListStreamingDistributions.new(self, input)
    end

    define_kwargs_overload(:list_streaming_distributions_pages, ListStreamingDistributionsRequest, ::Iterator(ListStreamingDistributionsResponse))

    def list_streaming_distributions_each_item(input : ListStreamingDistributionsRequest) : ::Iterator(StreamingDistributionSummary)
      list_streaming_distributions_pages(input).flat_map do |page|
        page.streaming_distribution_list.try(&.items) || ::Array(StreamingDistributionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_streaming_distributions_each_item, ListStreamingDistributionsRequest, ::Iterator(StreamingDistributionSummary))

    def list_trust_stores_pages(input : ListTrustStoresRequest) : ::Iterator(ListTrustStoresResponse)
      Paginators::ListTrustStores.new(self, input)
    end

    define_kwargs_overload(:list_trust_stores_pages, ListTrustStoresRequest, ::Iterator(ListTrustStoresResponse))

    def list_trust_stores_each_item(input : ListTrustStoresRequest) : ::Iterator(TrustStoreSummary)
      list_trust_stores_pages(input).flat_map do |page|
        page.trust_store_list || ::Array(TrustStoreSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trust_stores_each_item, ListTrustStoresRequest, ::Iterator(TrustStoreSummary))

    # Wait until a distribution is deployed.
    def wait_until_distribution_deployed(input : GetDistributionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetDistributionResponse
      AWS::Waiters.poll(
        waiter_name: "DistributionDeployed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 2100.seconds,
      ) do
        __output : GetDistributionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_distribution(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.distribution).try(&.status).try { |__v| __v.to_s == "Deployed" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetDistributionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_distribution_deployed, GetDistributionRequest, GetDistributionResponse)

    # Wait until an invalidation has completed.
    def wait_until_invalidation_completed(input : GetInvalidationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetInvalidationResponse
      AWS::Waiters.poll(
        waiter_name: "InvalidationCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetInvalidationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_invalidation(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.invalidation).try(&.status).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetInvalidationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_invalidation_completed, GetInvalidationRequest, GetInvalidationResponse)

    # Wait until an invalidation for distribution tenant has completed.
    def wait_until_invalidation_for_distribution_tenant_completed(input : GetInvalidationForDistributionTenantRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetInvalidationForDistributionTenantResponse
      AWS::Waiters.poll(
        waiter_name: "InvalidationForDistributionTenantCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetInvalidationForDistributionTenantResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_invalidation_for_distribution_tenant(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.invalidation).try(&.status).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetInvalidationForDistributionTenantResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_invalidation_for_distribution_tenant_completed, GetInvalidationForDistributionTenantRequest, GetInvalidationForDistributionTenantResponse)

    # Wait until a streaming distribution is deployed.
    def wait_until_streaming_distribution_deployed(input : GetStreamingDistributionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetStreamingDistributionResponse
      AWS::Waiters.poll(
        waiter_name: "StreamingDistributionDeployed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 1500.seconds,
      ) do
        __output : GetStreamingDistributionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_streaming_distribution(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.streaming_distribution).try(&.status).try { |__v| __v.to_s == "Deployed" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetStreamingDistributionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_streaming_distribution_deployed, GetStreamingDistributionRequest, GetStreamingDistributionResponse)
    OPERATIONS = {
      {name: :associate_alias, input: AssociateAliasRequest, output: Nil, kind: :request},
      {name: :associate_distribution_tenant_web_acl, input: AssociateDistributionTenantWebACLRequest, output: AssociateDistributionTenantWebACLResponse, kind: :request},
      {name: :associate_distribution_web_acl, input: AssociateDistributionWebACLRequest, output: AssociateDistributionWebACLResponse, kind: :request},
      {name: :copy_distribution, input: CopyDistributionRequest, output: CopyDistributionResponse, kind: :request},
      {name: :create_anycast_ip_list, input: CreateAnycastIpListRequest, output: CreateAnycastIpListResponse, kind: :request},
      {name: :create_cache_policy, input: CreateCachePolicyRequest, output: CreateCachePolicyResponse, kind: :request},
      {name: :create_cloud_front_origin_access_identity, input: CreateCloudFrontOriginAccessIdentityRequest, output: CreateCloudFrontOriginAccessIdentityResponse, kind: :request},
      {name: :create_connection_function, input: CreateConnectionFunctionRequest, output: CreateConnectionFunctionResponse, kind: :request},
      {name: :create_connection_group, input: CreateConnectionGroupRequest, output: CreateConnectionGroupResponse, kind: :request},
      {name: :create_continuous_deployment_policy, input: CreateContinuousDeploymentPolicyRequest, output: CreateContinuousDeploymentPolicyResponse, kind: :request},
      {name: :create_distribution, input: CreateDistributionRequest, output: CreateDistributionResponse, kind: :request},
      {name: :create_distribution_tenant, input: CreateDistributionTenantRequest, output: CreateDistributionTenantResponse, kind: :request},
      {name: :create_distribution_with_tags, input: CreateDistributionWithTagsRequest, output: CreateDistributionWithTagsResponse, kind: :request},
      {name: :create_field_level_encryption_config, input: CreateFieldLevelEncryptionConfigRequest, output: CreateFieldLevelEncryptionConfigResponse, kind: :request},
      {name: :create_field_level_encryption_profile, input: CreateFieldLevelEncryptionProfileRequest, output: CreateFieldLevelEncryptionProfileResponse, kind: :request},
      {name: :create_function, input: CreateFunctionRequest, output: CreateFunctionResponse, kind: :request},
      {name: :create_invalidation, input: CreateInvalidationRequest, output: CreateInvalidationResponse, kind: :request},
      {name: :create_invalidation_for_distribution_tenant, input: CreateInvalidationForDistributionTenantRequest, output: CreateInvalidationForDistributionTenantResponse, kind: :request},
      {name: :create_key_group, input: CreateKeyGroupRequest, output: CreateKeyGroupResponse, kind: :request},
      {name: :create_key_value_store, input: CreateKeyValueStoreRequest, output: CreateKeyValueStoreResponse, kind: :request},
      {name: :create_monitoring_subscription, input: CreateMonitoringSubscriptionRequest, output: CreateMonitoringSubscriptionResponse, kind: :request},
      {name: :create_origin_access_control, input: CreateOriginAccessControlRequest, output: CreateOriginAccessControlResponse, kind: :request},
      {name: :create_origin_request_policy, input: CreateOriginRequestPolicyRequest, output: CreateOriginRequestPolicyResponse, kind: :request},
      {name: :create_public_key, input: CreatePublicKeyRequest, output: CreatePublicKeyResponse, kind: :request},
      {name: :create_realtime_log_config, input: CreateRealtimeLogConfigRequest, output: CreateRealtimeLogConfigResponse, kind: :request},
      {name: :create_response_headers_policy, input: CreateResponseHeadersPolicyRequest, output: CreateResponseHeadersPolicyResponse, kind: :request},
      {name: :create_streaming_distribution, input: CreateStreamingDistributionRequest, output: CreateStreamingDistributionResponse, kind: :request},
      {name: :create_streaming_distribution_with_tags, input: CreateStreamingDistributionWithTagsRequest, output: CreateStreamingDistributionWithTagsResponse, kind: :request},
      {name: :create_trust_store, input: CreateTrustStoreRequest, output: CreateTrustStoreResponse, kind: :request},
      {name: :create_vpc_origin, input: CreateVpcOriginRequest, output: CreateVpcOriginResponse, kind: :request},
      {name: :delete_anycast_ip_list, input: DeleteAnycastIpListRequest, output: Nil, kind: :request},
      {name: :delete_cache_policy, input: DeleteCachePolicyRequest, output: Nil, kind: :request},
      {name: :delete_cloud_front_origin_access_identity, input: DeleteCloudFrontOriginAccessIdentityRequest, output: Nil, kind: :request},
      {name: :delete_connection_function, input: DeleteConnectionFunctionRequest, output: Nil, kind: :request},
      {name: :delete_connection_group, input: DeleteConnectionGroupRequest, output: Nil, kind: :request},
      {name: :delete_continuous_deployment_policy, input: DeleteContinuousDeploymentPolicyRequest, output: Nil, kind: :request},
      {name: :delete_distribution, input: DeleteDistributionRequest, output: Nil, kind: :request},
      {name: :delete_distribution_tenant, input: DeleteDistributionTenantRequest, output: Nil, kind: :request},
      {name: :delete_field_level_encryption_config, input: DeleteFieldLevelEncryptionConfigRequest, output: Nil, kind: :request},
      {name: :delete_field_level_encryption_profile, input: DeleteFieldLevelEncryptionProfileRequest, output: Nil, kind: :request},
      {name: :delete_function, input: DeleteFunctionRequest, output: Nil, kind: :request},
      {name: :delete_key_group, input: DeleteKeyGroupRequest, output: Nil, kind: :request},
      {name: :delete_key_value_store, input: DeleteKeyValueStoreRequest, output: Nil, kind: :request},
      {name: :delete_monitoring_subscription, input: DeleteMonitoringSubscriptionRequest, output: DeleteMonitoringSubscriptionResponse, kind: :request},
      {name: :delete_origin_access_control, input: DeleteOriginAccessControlRequest, output: Nil, kind: :request},
      {name: :delete_origin_request_policy, input: DeleteOriginRequestPolicyRequest, output: Nil, kind: :request},
      {name: :delete_public_key, input: DeletePublicKeyRequest, output: Nil, kind: :request},
      {name: :delete_realtime_log_config, input: DeleteRealtimeLogConfigRequest, output: Nil, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: Nil, kind: :request},
      {name: :delete_response_headers_policy, input: DeleteResponseHeadersPolicyRequest, output: Nil, kind: :request},
      {name: :delete_streaming_distribution, input: DeleteStreamingDistributionRequest, output: Nil, kind: :request},
      {name: :delete_trust_store, input: DeleteTrustStoreRequest, output: Nil, kind: :request},
      {name: :delete_vpc_origin, input: DeleteVpcOriginRequest, output: DeleteVpcOriginResponse, kind: :request},
      {name: :describe_connection_function, input: DescribeConnectionFunctionRequest, output: DescribeConnectionFunctionResponse, kind: :request},
      {name: :describe_function, input: DescribeFunctionRequest, output: DescribeFunctionResponse, kind: :request},
      {name: :describe_key_value_store, input: DescribeKeyValueStoreRequest, output: DescribeKeyValueStoreResponse, kind: :request},
      {name: :disassociate_distribution_tenant_web_acl, input: DisassociateDistributionTenantWebACLRequest, output: DisassociateDistributionTenantWebACLResponse, kind: :request},
      {name: :disassociate_distribution_web_acl, input: DisassociateDistributionWebACLRequest, output: DisassociateDistributionWebACLResponse, kind: :request},
      {name: :get_anycast_ip_list, input: GetAnycastIpListRequest, output: GetAnycastIpListResponse, kind: :request},
      {name: :get_cache_policy, input: GetCachePolicyRequest, output: GetCachePolicyResponse, kind: :request},
      {name: :get_cache_policy_config, input: GetCachePolicyConfigRequest, output: GetCachePolicyConfigResponse, kind: :request},
      {name: :get_cloud_front_origin_access_identity, input: GetCloudFrontOriginAccessIdentityRequest, output: GetCloudFrontOriginAccessIdentityResponse, kind: :request},
      {name: :get_cloud_front_origin_access_identity_config, input: GetCloudFrontOriginAccessIdentityConfigRequest, output: GetCloudFrontOriginAccessIdentityConfigResponse, kind: :request},
      {name: :get_connection_function, input: GetConnectionFunctionRequest, output: GetConnectionFunctionResponse, kind: :request},
      {name: :get_connection_group, input: GetConnectionGroupRequest, output: GetConnectionGroupResponse, kind: :request},
      {name: :get_connection_group_by_routing_endpoint, input: GetConnectionGroupByRoutingEndpointRequest, output: GetConnectionGroupByRoutingEndpointResponse, kind: :request},
      {name: :get_continuous_deployment_policy, input: GetContinuousDeploymentPolicyRequest, output: GetContinuousDeploymentPolicyResponse, kind: :request},
      {name: :get_continuous_deployment_policy_config, input: GetContinuousDeploymentPolicyConfigRequest, output: GetContinuousDeploymentPolicyConfigResponse, kind: :request},
      {name: :get_distribution, input: GetDistributionRequest, output: GetDistributionResponse, kind: :request},
      {name: :get_distribution_config, input: GetDistributionConfigRequest, output: GetDistributionConfigResponse, kind: :request},
      {name: :get_distribution_tenant, input: GetDistributionTenantRequest, output: GetDistributionTenantResponse, kind: :request},
      {name: :get_distribution_tenant_by_domain, input: GetDistributionTenantByDomainRequest, output: GetDistributionTenantByDomainResponse, kind: :request},
      {name: :get_field_level_encryption, input: GetFieldLevelEncryptionRequest, output: GetFieldLevelEncryptionResponse, kind: :request},
      {name: :get_field_level_encryption_config, input: GetFieldLevelEncryptionConfigRequest, output: GetFieldLevelEncryptionConfigResponse, kind: :request},
      {name: :get_field_level_encryption_profile, input: GetFieldLevelEncryptionProfileRequest, output: GetFieldLevelEncryptionProfileResponse, kind: :request},
      {name: :get_field_level_encryption_profile_config, input: GetFieldLevelEncryptionProfileConfigRequest, output: GetFieldLevelEncryptionProfileConfigResponse, kind: :request},
      {name: :get_function, input: GetFunctionRequest, output: GetFunctionResponse, kind: :request},
      {name: :get_invalidation, input: GetInvalidationRequest, output: GetInvalidationResponse, kind: :request},
      {name: :get_invalidation_for_distribution_tenant, input: GetInvalidationForDistributionTenantRequest, output: GetInvalidationForDistributionTenantResponse, kind: :request},
      {name: :get_key_group, input: GetKeyGroupRequest, output: GetKeyGroupResponse, kind: :request},
      {name: :get_key_group_config, input: GetKeyGroupConfigRequest, output: GetKeyGroupConfigResponse, kind: :request},
      {name: :get_managed_certificate_details, input: GetManagedCertificateDetailsRequest, output: GetManagedCertificateDetailsResponse, kind: :request},
      {name: :get_monitoring_subscription, input: GetMonitoringSubscriptionRequest, output: GetMonitoringSubscriptionResponse, kind: :request},
      {name: :get_origin_access_control, input: GetOriginAccessControlRequest, output: GetOriginAccessControlResponse, kind: :request},
      {name: :get_origin_access_control_config, input: GetOriginAccessControlConfigRequest, output: GetOriginAccessControlConfigResponse, kind: :request},
      {name: :get_origin_request_policy, input: GetOriginRequestPolicyRequest, output: GetOriginRequestPolicyResponse, kind: :request},
      {name: :get_origin_request_policy_config, input: GetOriginRequestPolicyConfigRequest, output: GetOriginRequestPolicyConfigResponse, kind: :request},
      {name: :get_public_key, input: GetPublicKeyRequest, output: GetPublicKeyResponse, kind: :request},
      {name: :get_public_key_config, input: GetPublicKeyConfigRequest, output: GetPublicKeyConfigResponse, kind: :request},
      {name: :get_realtime_log_config, input: GetRealtimeLogConfigRequest, output: GetRealtimeLogConfigResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_response_headers_policy, input: GetResponseHeadersPolicyRequest, output: GetResponseHeadersPolicyResponse, kind: :request},
      {name: :get_response_headers_policy_config, input: GetResponseHeadersPolicyConfigRequest, output: GetResponseHeadersPolicyConfigResponse, kind: :request},
      {name: :get_streaming_distribution, input: GetStreamingDistributionRequest, output: GetStreamingDistributionResponse, kind: :request},
      {name: :get_streaming_distribution_config, input: GetStreamingDistributionConfigRequest, output: GetStreamingDistributionConfigResponse, kind: :request},
      {name: :get_trust_store, input: GetTrustStoreRequest, output: GetTrustStoreResponse, kind: :request},
      {name: :get_vpc_origin, input: GetVpcOriginRequest, output: GetVpcOriginResponse, kind: :request},
      {name: :list_anycast_ip_lists, input: ListAnycastIpListsRequest, output: ListAnycastIpListsResponse, kind: :request},
      {name: :list_cache_policies, input: ListCachePoliciesRequest, output: ListCachePoliciesResponse, kind: :request},
      {name: :list_cloud_front_origin_access_identities, input: ListCloudFrontOriginAccessIdentitiesRequest, output: ListCloudFrontOriginAccessIdentitiesResponse, kind: :request},
      {name: :list_conflicting_aliases, input: ListConflictingAliasesRequest, output: ListConflictingAliasesResponse, kind: :request},
      {name: :list_connection_functions, input: ListConnectionFunctionsRequest, output: ListConnectionFunctionsResponse, kind: :request},
      {name: :list_connection_groups, input: ListConnectionGroupsRequest, output: ListConnectionGroupsResponse, kind: :request},
      {name: :list_continuous_deployment_policies, input: ListContinuousDeploymentPoliciesRequest, output: ListContinuousDeploymentPoliciesResponse, kind: :request},
      {name: :list_distributions, input: ListDistributionsRequest, output: ListDistributionsResponse, kind: :request},
      {name: :list_distributions_by_anycast_ip_list_id, input: ListDistributionsByAnycastIpListIdRequest, output: ListDistributionsByAnycastIpListIdResponse, kind: :request},
      {name: :list_distributions_by_cache_policy_id, input: ListDistributionsByCachePolicyIdRequest, output: ListDistributionsByCachePolicyIdResponse, kind: :request},
      {name: :list_distributions_by_connection_function, input: ListDistributionsByConnectionFunctionRequest, output: ListDistributionsByConnectionFunctionResponse, kind: :request},
      {name: :list_distributions_by_connection_mode, input: ListDistributionsByConnectionModeRequest, output: ListDistributionsByConnectionModeResponse, kind: :request},
      {name: :list_distributions_by_key_group, input: ListDistributionsByKeyGroupRequest, output: ListDistributionsByKeyGroupResponse, kind: :request},
      {name: :list_distributions_by_origin_request_policy_id, input: ListDistributionsByOriginRequestPolicyIdRequest, output: ListDistributionsByOriginRequestPolicyIdResponse, kind: :request},
      {name: :list_distributions_by_owned_resource, input: ListDistributionsByOwnedResourceRequest, output: ListDistributionsByOwnedResourceResponse, kind: :request},
      {name: :list_distributions_by_realtime_log_config, input: ListDistributionsByRealtimeLogConfigRequest, output: ListDistributionsByRealtimeLogConfigResponse, kind: :request},
      {name: :list_distributions_by_response_headers_policy_id, input: ListDistributionsByResponseHeadersPolicyIdRequest, output: ListDistributionsByResponseHeadersPolicyIdResponse, kind: :request},
      {name: :list_distributions_by_trust_store, input: ListDistributionsByTrustStoreRequest, output: ListDistributionsByTrustStoreResponse, kind: :request},
      {name: :list_distributions_by_vpc_origin_id, input: ListDistributionsByVpcOriginIdRequest, output: ListDistributionsByVpcOriginIdResponse, kind: :request},
      {name: :list_distributions_by_web_acl_id, input: ListDistributionsByWebACLIdRequest, output: ListDistributionsByWebACLIdResponse, kind: :request},
      {name: :list_distribution_tenants, input: ListDistributionTenantsRequest, output: ListDistributionTenantsResponse, kind: :request},
      {name: :list_distribution_tenants_by_customization, input: ListDistributionTenantsByCustomizationRequest, output: ListDistributionTenantsByCustomizationResponse, kind: :request},
      {name: :list_domain_conflicts, input: ListDomainConflictsRequest, output: ListDomainConflictsResponse, kind: :request},
      {name: :list_field_level_encryption_configs, input: ListFieldLevelEncryptionConfigsRequest, output: ListFieldLevelEncryptionConfigsResponse, kind: :request},
      {name: :list_field_level_encryption_profiles, input: ListFieldLevelEncryptionProfilesRequest, output: ListFieldLevelEncryptionProfilesResponse, kind: :request},
      {name: :list_functions, input: ListFunctionsRequest, output: ListFunctionsResponse, kind: :request},
      {name: :list_invalidations, input: ListInvalidationsRequest, output: ListInvalidationsResponse, kind: :request},
      {name: :list_invalidations_for_distribution_tenant, input: ListInvalidationsForDistributionTenantRequest, output: ListInvalidationsForDistributionTenantResponse, kind: :request},
      {name: :list_key_groups, input: ListKeyGroupsRequest, output: ListKeyGroupsResponse, kind: :request},
      {name: :list_key_value_stores, input: ListKeyValueStoresRequest, output: ListKeyValueStoresResponse, kind: :request},
      {name: :list_origin_access_controls, input: ListOriginAccessControlsRequest, output: ListOriginAccessControlsResponse, kind: :request},
      {name: :list_origin_request_policies, input: ListOriginRequestPoliciesRequest, output: ListOriginRequestPoliciesResponse, kind: :request},
      {name: :list_public_keys, input: ListPublicKeysRequest, output: ListPublicKeysResponse, kind: :request},
      {name: :list_realtime_log_configs, input: ListRealtimeLogConfigsRequest, output: ListRealtimeLogConfigsResponse, kind: :request},
      {name: :list_response_headers_policies, input: ListResponseHeadersPoliciesRequest, output: ListResponseHeadersPoliciesResponse, kind: :request},
      {name: :list_streaming_distributions, input: ListStreamingDistributionsRequest, output: ListStreamingDistributionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_trust_stores, input: ListTrustStoresRequest, output: ListTrustStoresResponse, kind: :request},
      {name: :list_vpc_origins, input: ListVpcOriginsRequest, output: ListVpcOriginsResponse, kind: :request},
      {name: :publish_connection_function, input: PublishConnectionFunctionRequest, output: PublishConnectionFunctionResponse, kind: :request},
      {name: :publish_function, input: PublishFunctionRequest, output: PublishFunctionResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :test_connection_function, input: TestConnectionFunctionRequest, output: TestConnectionFunctionResponse, kind: :request},
      {name: :test_function, input: TestFunctionRequest, output: TestFunctionResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_anycast_ip_list, input: UpdateAnycastIpListRequest, output: UpdateAnycastIpListResponse, kind: :request},
      {name: :update_cache_policy, input: UpdateCachePolicyRequest, output: UpdateCachePolicyResponse, kind: :request},
      {name: :update_cloud_front_origin_access_identity, input: UpdateCloudFrontOriginAccessIdentityRequest, output: UpdateCloudFrontOriginAccessIdentityResponse, kind: :request},
      {name: :update_connection_function, input: UpdateConnectionFunctionRequest, output: UpdateConnectionFunctionResponse, kind: :request},
      {name: :update_connection_group, input: UpdateConnectionGroupRequest, output: UpdateConnectionGroupResponse, kind: :request},
      {name: :update_continuous_deployment_policy, input: UpdateContinuousDeploymentPolicyRequest, output: UpdateContinuousDeploymentPolicyResponse, kind: :request},
      {name: :update_distribution, input: UpdateDistributionRequest, output: UpdateDistributionResponse, kind: :request},
      {name: :update_distribution_tenant, input: UpdateDistributionTenantRequest, output: UpdateDistributionTenantResponse, kind: :request},
      {name: :update_distribution_with_staging_config, input: UpdateDistributionWithStagingConfigRequest, output: UpdateDistributionWithStagingConfigResponse, kind: :request},
      {name: :update_domain_association, input: UpdateDomainAssociationRequest, output: UpdateDomainAssociationResponse, kind: :request},
      {name: :update_field_level_encryption_config, input: UpdateFieldLevelEncryptionConfigRequest, output: UpdateFieldLevelEncryptionConfigResponse, kind: :request},
      {name: :update_field_level_encryption_profile, input: UpdateFieldLevelEncryptionProfileRequest, output: UpdateFieldLevelEncryptionProfileResponse, kind: :request},
      {name: :update_function, input: UpdateFunctionRequest, output: UpdateFunctionResponse, kind: :request},
      {name: :update_key_group, input: UpdateKeyGroupRequest, output: UpdateKeyGroupResponse, kind: :request},
      {name: :update_key_value_store, input: UpdateKeyValueStoreRequest, output: UpdateKeyValueStoreResponse, kind: :request},
      {name: :update_origin_access_control, input: UpdateOriginAccessControlRequest, output: UpdateOriginAccessControlResponse, kind: :request},
      {name: :update_origin_request_policy, input: UpdateOriginRequestPolicyRequest, output: UpdateOriginRequestPolicyResponse, kind: :request},
      {name: :update_public_key, input: UpdatePublicKeyRequest, output: UpdatePublicKeyResponse, kind: :request},
      {name: :update_realtime_log_config, input: UpdateRealtimeLogConfigRequest, output: UpdateRealtimeLogConfigResponse, kind: :request},
      {name: :update_response_headers_policy, input: UpdateResponseHeadersPolicyRequest, output: UpdateResponseHeadersPolicyResponse, kind: :request},
      {name: :update_streaming_distribution, input: UpdateStreamingDistributionRequest, output: UpdateStreamingDistributionResponse, kind: :request},
      {name: :update_trust_store, input: UpdateTrustStoreRequest, output: UpdateTrustStoreResponse, kind: :request},
      {name: :update_vpc_origin, input: UpdateVpcOriginRequest, output: UpdateVpcOriginResponse, kind: :request},
      {name: :verify_dns_configuration, input: VerifyDnsConfigurationRequest, output: VerifyDnsConfigurationResponse, kind: :request},
    }
  end
end
